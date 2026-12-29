#!/usr/bin/env python3
"""Writes src/*.lua as one small file. Every script run downloads and compiles it, so all that only a reader needs
stays behind: comments, spaces, and the names of locals, which become one or two letters.

    python3 tools/bundle.py Library.lua build/Library.map.lua

The second file is the same program with its own names, line for line, and where each line comes from. An error
that names a line of Library.lua is on the same line there. Property, field and global names never change, and
tools/build.sh compiles both files to check that they are the same program.
"""
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
KEYWORDS = set("and break do else elseif end false for function if in local nil not or repeat return then true until while".split())
AVOID = KEYWORDS | {"continue", "type", "export", "typeof", "self"}
TOKEN = re.compile(r"""
    (?P<space>\s+) | (?P<comment>--\[(?P<ce>=*)\[.*?\](?P=ce)\]|--[^\n]*)
  | (?P<string>"(?:\\.|[^"\\\n])*"|'(?:\\.|[^'\\\n])*'|\[(?P<se>=*)\[.*?\](?P=se)\])
  | (?P<number>0[xX][0-9a-fA-F_]+|0[bB][01_]+|(?:\d[\d_]*\.?[\d_]*|\.\d[\d_]*)(?:[eE][+-]?\d+)?)
  | (?P<name>[A-Za-z_]\w*)
  | (?P<op>\.\.\.|\.\.=|//=|\.\.|==|~=|<=|>=|//|[-+*/%^]=|::|[-+*/%^\#<>=(){}\[\];:,.])
""", re.X | re.S)
BINARY = {"or": 1, "and": 2, "<": 3, ">": 3, "<=": 3, ">=": 3, "~=": 3, "==": 3, "..": 5, "+": 6, "-": 6, "*": 7, "/": 7, "//": 7, "%": 7, "^": 10}
ASSIGN = {"=", "+=", "-=", "*=", "/=", "//=", "%=", "^=", "..="}


class Token:
    __slots__ = ("kind", "text", "at", "starts", "local", "gone")

    def __init__(self, kind, text, at):
        self.kind, self.text, self.at = kind, text, at
        self.starts = False  # the first of a statement: it gets a line of its own
        self.local = None  # the local it names
        self.gone = False


class Local:
    __slots__ = ("name", "uses", "top", "short", "around")

    def __init__(self, name, top, around):
        self.name, self.uses, self.top, self.short, self.around = name, 1, top, None, around


def read(path):
    text, tokens, pos = path.read_text(), [], 0
    while pos < len(text):
        m = TOKEN.match(text, pos)
        if not m:
            sys.exit(f"{path.name}:{text.count(chr(10), 0, pos) + 1}: tools/bundle.py can't read {text[pos:pos + 20]!r}")
        if m.lastgroup not in ("space", "comment"):
            kind = next(k for k in ("string", "number", "name", "op") if m.group(k) is not None)
            tokens.append(Token(kind, m.group(), (path.name, text.count("\n", 0, pos) + 1)))
        pos = m.end()
    return tokens


class Scopes:
    """Walks the program and finds out which local every name means."""

    def __init__(self, tokens):
        self.t, self.i = tokens, 0
        self.scope, self.locals, self.globals, self.depth = [{}], [], set(), 0

    # reading
    def peek(self, *texts):
        return self.i < len(self.t) and self.t[self.i].kind != "string" and self.t[self.i].text in texts

    def take(self, *texts):
        token = self.t[self.i]
        if texts and (token.kind == "string" or token.text not in texts):
            sys.exit(f"{token.at[0]}:{token.at[1]}: expected {' or '.join(texts)}, found {token.text!r}")
        self.i += 1
        return token

    def name(self):
        if self.t[self.i].kind != "name" or self.t[self.i].text in KEYWORDS:
            self.take("a name")
        return self.take()

    # scopes
    def declare(self, token):
        around = [entry for scope in self.scope for entry in scope.values() if entry]
        local = Local(token.text, len(self.scope) == 1, around)
        self.locals.append(local)
        # A name used twice in one scope: the first one is still there for whoever holds on to it.
        if local.name in self.scope[-1]:
            self.scope[-1][object()] = self.scope[-1].pop(local.name)
        self.scope[-1][local.name] = token.local = local

    def use(self, token):
        for scope in reversed(self.scope):
            if token.text in scope:
                token.local = scope[token.text]  # None for the self of a method, which has to keep its name
                if token.local:
                    token.local.uses += 1
                return
        self.globals.add(token.text.split(".")[0])

    # statements
    def block(self, *ends):
        self.scope.append({})
        self.body(*ends)
        self.scope.pop()

    def body(self, *ends):
        while self.i < len(self.t) and not self.peek(*ends):
            if self.peek(";"):
                self.take().gone = True
                continue
            self.t[self.i].starts = True
            self.statement()

    def statement(self):
        if self.peek("local"):
            self.take()
            if self.peek("function"):
                self.take()
                self.declare(self.name())
                return self.function()
            names = [self.name()]
            while self.peek(","):
                self.take()
                names.append(self.name())
            if self.peek("="):
                self.take()
                self.expressions()
            for token in names:
                self.declare(token)
        elif self.peek("function"):
            self.take()
            self.use(self.name())
            method = False
            while self.peek(".", ":"):
                method = self.take().text == ":"
                self.name()
            self.function(method)
        elif self.peek("if"):
            self.take()
            self.expression()
            self.take("then")
            self.block("elseif", "else", "end")
            while self.peek("elseif"):
                self.take()
                self.expression()
                self.take("then")
                self.block("elseif", "else", "end")
            if self.peek("else"):
                self.take()
                self.block("end")
            self.take("end")
        elif self.peek("while"):
            self.take()
            self.expression()
            self.take("do")
            self.block("end")
            self.take("end")
        elif self.peek("do"):
            self.take()
            self.block("end")
            self.take("end")
        elif self.peek("for"):
            self.take()
            names = [self.name()]
            while self.peek(","):
                self.take()
                names.append(self.name())
            self.take("=", "in")
            self.expressions()
            self.take("do")
            self.scope.append({})
            for token in names:
                self.declare(token)
            self.block("end")
            self.scope.pop()
            self.take("end")
        elif self.peek("repeat"):
            self.take()
            self.scope.append({})
            self.body("until")
            self.take("until")
            self.expression()
            self.scope.pop()
        elif self.peek("return"):
            self.take()
            if not self.peek("end", "else", "elseif", "until", ";") and self.i < len(self.t):
                self.expressions()
        elif self.peek("break"):
            self.take()
        elif self.peek("continue") and not (self.t[self.i + 1].text in ASSIGN | {"(", ".", ":", "[", ","}):
            self.take()
        else:
            self.suffixed()
            while self.peek(","):
                self.take()
                self.suffixed()
            if self.peek(*ASSIGN):
                self.take()
                self.expressions()

    # expressions
    def function(self, method=False):
        self.scope.append({})
        if method:
            self.scope[-1]["self"] = None
        self.take("(")
        while not self.peek(")"):
            if self.peek("..."):
                self.take()
            else:
                self.declare(self.name())
            if self.peek(","):
                self.take()
        self.take(")")
        self.block("end")
        self.scope.pop()
        self.take("end")

    def expressions(self):
        self.expression()
        while self.peek(","):
            self.take()
            self.expression()

    def expression(self, least=0):
        if self.peek("not", "-", "#"):
            self.take()
            self.expression(8)
        else:
            self.simple()
        while self.i < len(self.t) and self.t[self.i].kind != "string" and BINARY.get(self.t[self.i].text, -1) > least:
            power = BINARY[self.take().text]
            self.expression(power)

    def simple(self):
        token = self.t[self.i]
        if token.kind in ("string", "number") or self.peek("nil", "true", "false", "..."):
            self.take()
        elif self.peek("{"):
            self.table()
        elif self.peek("function"):
            self.take()
            self.function()
        elif self.peek("if"):
            self.take()
            self.expression()
            self.take("then")
            self.expression()
            while self.peek("elseif"):
                self.take()
                self.expression()
                self.take("then")
                self.expression()
            self.take("else")
            self.expression()
        else:
            self.suffixed()

    def table(self):
        self.take("{")
        while not self.peek("}"):
            if self.peek("["):
                self.take()
                self.expression()
                self.take("]")
                self.take("=")
            elif self.t[self.i].kind == "name" and self.t[self.i + 1].text == "=" and self.t[self.i + 1].kind == "op":
                self.name()
                self.take("=")
            self.expression()
            if self.peek(",", ";"):
                comma = self.take()
                comma.gone = self.peek("}")
        self.take("}")

    def suffixed(self):
        if self.peek("("):
            self.take()
            self.expression()
            self.take(")")
        else:
            self.use(self.name())
        while self.i < len(self.t):
            if self.peek("."):
                self.take()
                self.name()
            elif self.peek("["):
                self.take()
                self.expression()
                self.take("]")
            elif self.peek(":"):
                self.take()
                self.name()
                self.arguments()
            elif self.peek("(", "{") or self.t[self.i].kind == "string":
                self.arguments()
            else:
                return

    def arguments(self):
        if not self.peek("("):
            return self.table() if self.peek("{") else self.take()
        opened, first = self.take(), self.i
        if not self.peek(")"):
            self.expressions()
        closed = self.take(")")
        # f({ ... }) and f("...") mean the same without the brackets.
        opened.gone = closed.gone = self.alone(first, self.i - 2)

    def alone(self, first, last):  # is this one string, or one table from its first bracket to its last?
        if self.t[first].kind == "string":
            return first == last
        depth = 0
        for i in range(first, last + 1):
            if self.t[i].kind == "op":
                depth += (self.t[i].text == "{") - (self.t[i].text == "}")
            if depth == 0:
                return i == last and i > first
        return False


# What the engine and Luau call often enough that a local of its own is shorter. Luau still sees through these.
OFTEN = """UDim2.new UDim2.fromOffset UDim2.fromScale UDim.new Vector2.new Color3.new math.max math.min math.clamp math.floor math.abs table.insert
Enum.TextXAlignment task.delay ipairs typeof Enum.AutomaticSize Enum.UserInputType ColorSequenceKeypoint.new
Enum.TextTruncate table.clear ColorSequence.new tostring Enum.Font Enum.ScrollingDirection Enum.ApplyStrokeMode""".split()


# Luau's compiler reads this line. Compiling is most of what a load costs, and two thirds of that is optimizing code of
# which nearly every line runs once or on a click. Without it the file is read in in about 0.6 of the time, and a step of
# a slider takes a few millionths of a second longer (tools/speed/run.sh time).
QUICK = "--!optimize 0"


def alias(tokens):
    """Reads the library functions in OFTEN once, at the top, and uses them from there."""
    out, i = [], 0
    while i < len(tokens):
        many = 1 if tokens[i].text in OFTEN else 3
        whole = "".join(token.text for token in tokens[i:i + many])
        if whole in OFTEN and tokens[i].kind == "name" and not (out and out[-1].text in (".", ":")):
            out.append(Token("name", whole.replace(".", "_"), tokens[i].at))
            i += many
        else:
            out.append(tokens[i])
            i += 1
    at = tokens[0].at
    first = [Token("name", "local", at)]
    for name in OFTEN:
        first += [Token("name", name.replace(".", "_"), at), Token("op", ",", at)]
    first[-1] = Token("op", "=", at)
    for name in OFTEN:
        first += [Token("name", name, at), Token("op", ",", at)]
    return first[:-1] + out


def shorten(walk):
    """A name is free where no local in sight and no global has it. The busiest of the file's own get one letter."""
    letters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_"
    pool = list(letters) + [a + b for a in letters for b in letters + "0123456789"]
    pool = [name for name in pool if name not in AVOID and name not in walk.globals]
    top = sorted((local for local in walk.locals if local.top), key=lambda local: -local.uses)
    ones = sum(len(name) == 1 for name in pool)
    keep = 8  # letters for the whole file; the other ones go round inside its functions
    for i, local in enumerate(top):
        local.short = pool[i] if i < keep else pool[ones + i - keep]
    for local in walk.locals:
        if local.top:
            continue
        taken = {other.short for other in local.around}
        local.short = next(name for name in pool[keep:] if name not in taken)


def write(tokens, short):
    lines, line, last, kind = [], "", None, None
    for token in tokens:
        if token.gone:
            continue
        text = token.text
        if token.local:
            text = token.local.short if short else token.local.name
        if token.kind == "number":
            text = re.sub(r"^0(?=\.\d)", "", text)
        if token.starts and line:
            lines.append((line, at))
            line, last = "", None
        if not line:
            at = token.at
        if last:
            words = re.match(r"\w", last[-1]) and re.match(r"\w", text[0]) and "string" not in (kind, token.kind)
            if words or text[0] == "." and (last[-1] == "." or kind == "number") or last[-1] == text[0] and text[0] in "-[":
                line += " "
        line += text
        last, kind = text, token.kind
    lines.append((line, at))
    return lines


def main():
    out, names = Path(sys.argv[1]), Path(sys.argv[2])
    files = sorted((ROOT / "src").glob("*.lua"))
    header = re.match(r"--\[\[.*?\]\]", files[0].read_text(), re.S).group()
    tokens = alias([token for path in files for token in read(path)])
    walk = Scopes(tokens)
    walk.body()
    shorten(walk)
    top = f"{QUICK}\n-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.\n{header}\n"
    out.write_text(top + "\n".join(line for line, _ in write(tokens, True)) + "\n")
    names.parent.mkdir(exist_ok=True)
    names.write_text(top + "\n".join(f"{line} -- {at[0]}:{at[1]}" for line, at in write(tokens, False)) + "\n")


if __name__ == "__main__":
    main()
