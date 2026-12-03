# tree-sitter-mulle-objc

[![pypi](https://img.shields.io/pypi/v/tree-sitter-mulle-objc.svg)](https://pypi.org/project/tree-sitter-mulle-objc)

[mulle-objc Objective C](https://www.mulle-kybernetik.com/de-re-mulle-objc/)
grammar for [tree-sitter](https://tree-sitter.github.io).

The distribution name is `tree-sitter-mulle-objc`; the Python import name is
`tree_sitter_mulle_objc` and the C symbol is `tree_sitter_mulle_objc`.

## Installation

```bash
pip install tree-sitter-mulle-objc
```

```python
import tree_sitter, tree_sitter_mulle_objc

language = tree_sitter.Language(tree_sitter_mulle_objc.language())
parser = tree_sitter.Parser(language)
tree = parser.parse(b"@interface Foo : NSObject\n@end\n")
```

Other bindings live under `bindings/`: C, Node, Rust, Go and Swift.

## Development

Requires Node.js and the tree-sitter CLI (0.24+); building the Python
extension also needs a C compiler.

```bash
git clone https://github.com/mulle-cc/tree-sitter-mulle-objc.git
cd tree-sitter-mulle-objc

npm install
npx tree-sitter generate
npx tree-sitter test

# build + install the Python bindings for local use
pip install -e .

# smoke test
python -c "import tree_sitter, tree_sitter_mulle_objc as m; \
           print(tree_sitter.Language(m.language()))"
```

`pip install -e .` provides `tree-sitter-mulle-objc>=0.0.4`, which is what
[roam-code](https://github.com/Cranot/roam-code)'s Objective-C support expects.

## License

MIT
