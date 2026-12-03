package tree_sitter_mulle_objc_test

import (
	"testing"

	tree_sitter_mulle_objc "github.com/mulle-cc/tree-sitter-mulle-objc/bindings/go"
	tree_sitter "github.com/tree-sitter/go-tree-sitter"
)

func TestCanLoadGrammar(t *testing.T) {
	language := tree_sitter.NewLanguage(tree_sitter_mulle_objc.Language())
	if language == nil {
		t.Errorf("Error loading Objective-C grammar")
	}
}
