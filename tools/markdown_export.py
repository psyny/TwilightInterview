"""Turn Typst's HTML export of a book into lightweight Markdown: headings, paragraphs, lists and tables,
no images. The Markdown copy is meant for AI tools (e.g. an assistant that helps players build characters).

build.py compiles each book a second time with `--format html --input target=web` (the theme then emits plain,
semantic content), converts the HTML with `html_to_markdown()` and deletes the HTML. Only the .md is kept.
"""

import re
from html.parser import HTMLParser

VOID = {"img", "br", "hr", "meta", "link", "input", "col", "source", "wbr"}
SKIP = {"head", "script", "style", "svg", "img", "title", "template"}
BLOCK = {"html", "body", "div", "section", "article", "main", "nav", "header", "footer", "aside", "figure",
         "p", "h1", "h2", "h3", "h4", "h5", "h6", "ul", "ol", "li", "table", "blockquote", "hr", "dl", "pre"}


class Node:
    __slots__ = ("tag", "attrs", "children")

    def __init__(self, tag, attrs=None):
        self.tag = tag
        self.attrs = dict(attrs or {})
        self.children = []


class TreeBuilder(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.root = Node("root")
        self.stack = [self.root]

    def handle_starttag(self, tag, attrs):
        node = Node(tag, attrs)
        self.stack[-1].children.append(node)
        if tag not in VOID:
            self.stack.append(node)

    def handle_startendtag(self, tag, attrs):
        self.stack[-1].children.append(Node(tag, attrs))

    def handle_endtag(self, tag):
        for i in range(len(self.stack) - 1, 0, -1):
            if self.stack[i].tag == tag:
                del self.stack[i:]
                break

    def handle_data(self, data):
        self.stack[-1].children.append(data)


def _wrap(mark, text):
    core = text.strip()
    if not core:
        return text
    lead = text[: len(text) - len(text.lstrip())]
    trail = text[len(text.rstrip()):]
    return f"{lead}{mark}{core}{mark}{trail}"


def inline(node):
    """Markdown for inline content (block children are flattened)."""
    if isinstance(node, str):
        return re.sub(r"\s+", " ", node)
    if node.tag in SKIP:
        return ""
    if node.tag == "br":
        return "\n"
    inner = "".join(inline(c) for c in node.children)
    if node.tag in ("strong", "b"):
        return _wrap("**", inner)
    if node.tag in ("em", "i"):
        return _wrap("*", inner)
    if node.tag == "code":
        return _wrap("`", inner)
    if node.tag in BLOCK:
        return " " + inner + " "
    return inner


def _clean(text):
    lines = [re.sub(r" {2,}", " ", line).strip() for line in text.split("\n")]
    return "\n".join(line for line in lines if line)


def _table(node):
    rows = []

    def collect(n):
        for c in n.children:
            if isinstance(c, Node):
                if c.tag == "tr":
                    rows.append([_clean(inline(cell)).replace("\n", " ").replace("|", "\\|")
                                 for cell in c.children if isinstance(cell, Node) and cell.tag in ("th", "td")])
                elif c.tag in ("thead", "tbody", "tfoot"):
                    collect(c)

    collect(node)
    rows = [r for r in rows if r]
    if not rows:
        return ""
    width = max(len(r) for r in rows)
    rows = [r + [""] * (width - len(r)) for r in rows]
    out = ["| " + " | ".join(rows[0]) + " |", "|" + "---|" * width]
    out += ["| " + " | ".join(r) + " |" for r in rows[1:]]
    return "\n".join(out)


def _list(node, ordered):
    items, n = [], 0
    for c in node.children:
        if not (isinstance(c, Node) and c.tag == "li"):
            continue
        n += 1
        marker = f"{n}. " if ordered else "- "
        body = "\n\n".join(blocks(c)) or ""
        lines = body.split("\n")
        pad = " " * len(marker)
        items.append(marker + lines[0] + "".join("\n" + (pad + l if l else "") for l in lines[1:]))
    return "\n".join(items)


def blocks(node):
    """Markdown blocks (paragraphs, headings, lists, tables) for a node's children."""
    out, run = [], []

    def flush():
        text = _clean("".join(run))
        if text:
            out.append(text)
        run.clear()

    for c in node.children:
        if isinstance(c, str) or c.tag not in BLOCK:
            if not (isinstance(c, Node) and c.tag in SKIP):
                run.append(inline(c))
            continue
        flush()
        tag = c.tag
        if tag in ("h1", "h2", "h3", "h4", "h5", "h6"):
            text = _clean(inline(c)).replace("\n", " ")
            if text:
                out.append("#" * max(1, int(tag[1]) - _HEADING_SHIFT) + " " + text)
        elif tag == "p":
            text = _clean(inline(c))
            if text:
                out.append(text)
        elif tag in ("ul", "ol"):
            text = _list(c, tag == "ol")
            if text:
                out.append(text)
        elif tag == "table":
            text = _table(c)
            if text:
                out.append(text)
        elif tag == "blockquote":
            inner = "\n\n".join(blocks(c))
            if inner:
                out.append("\n".join("> " + l if l else ">" for l in inner.split("\n")))
        elif tag == "hr":
            out.append("---")
        else:
            out.extend(blocks(c))
    flush()
    return out


_HEADING_SHIFT = 0


def html_to_markdown(html, header=None):
    global _HEADING_SHIFT
    builder = TreeBuilder()
    builder.feed(html)
    body = next((n for n in _walk(builder.root) if n.tag == "body"), builder.root)
    # Typst's HTML export starts headings at <h2> (<h1> is the document title); shift so chapters are "#".
    levels = [int(n.tag[1]) for n in _walk(body) if n.tag in ("h1", "h2", "h3", "h4", "h5", "h6")]
    _HEADING_SHIFT = min(levels) - 1 if levels else 0
    text = "\n\n".join(blocks(body))
    text = re.sub(r"\n{3,}", "\n\n", text).strip() + "\n"
    return (header + "\n\n" + text) if header else text


def _walk(node):
    yield node
    for c in node.children:
        if isinstance(c, Node):
            yield from _walk(c)
