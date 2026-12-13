package main

import "github.com/Shougo/goda-cmp.vim/cmp"

// configure holds the settings, like the patchGlobal calls of a ddc.ts.
// The settings can also be changed from Vim script at any time, for example
// goda_cmp#patch_global({'ui': 'pum'}); see the README.
func configure(b *cmp.Builder) {
	b.PatchGlobal(cmp.Config{
		UI:      "pum", // a UI added in main.go: "native" or "pum"
		CmdlineSources: map[string][]string{
			":" : {"cmdline", "cmdlinehistory", "shellnative", "shell", "vim", "file", "skk", "skkokuri"},
		},
		Sources: []string{"bashls", "powershell_es", "rust-analyzer", "gopls", "around", "buffer", "file", "skk", "skkokuri"},
		SourceOptions: map[string]cmp.SourceOption{
			"_": {
				Matchers:   []string{"matcherhead"},
				Sorters:    []string{"sorterlength"},
				Converters: []string{"convertertruncateabbr"},
			},
			"around": {Mark: "around"},
			"buffer": {Mark: "buffer"},
			"file": {Mark: "file"},
			"cmdline": {Mark: "cmdline"},
			"cmdlinehistory": {Mark: "cmdlinehistory"},
			"shellnative": {Mark: "shellnative"},
			"shell": {Mark: "shell"},
			"vim": {Mark: "vim"},
			"gopls": {Mark: "lsp",ForceCompletionPattern: `\.\w*|::\w*|->\w*`,},
			"rust-analyzer": {Mark: "lsp",ForceCompletionPattern: `\.\w*|::\w*|->\w*`,},
			"powershell_es": {Mark: "lsp",ForceCompletionPattern: `\.\w*|::\w*|->\w*`,},
			"bashls": {Mark: "lsp",ForceCompletionPattern: `\.\w*|::\w*|->\w*`,},
			// In the order of the input method, all of them.
			"skk":      {Mark: "skk", Matchers: []string{}, Sorters: []string{}},
			"skkokuri": {Mark: "skkokuri", Matchers: []string{}, Sorters: []string{}},
		},
		AutoCompleteDelay: new(10),
	})

	b.PatchFiletypes([]string{"gitcommit", "text"}, cmp.Config{
		AutoCompleteDelay: new(100),
	})
}
