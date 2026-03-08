# Venice Theme Demo

This file is for reading, not just checking boxes. It puts headings, lists, links, blockquotes, inline code, and fenced code in the same place so you can see how the theme behaves under real note-taking conditions.

## Reading Notes

The current design leans on a dark neutral base with warm structure and green content. The goal is to make **important landmarks** easy to spot without turning the page into a carnival of accents.

### What To Look For

- Can you scan the page top to bottom without getting stuck on punctuation?
- Do [links](https://example.com/venice-theme) feel easy to spot without outshouting the text around them?
- Does inline code like `rg --files`, `:colorscheme venice`, or `set termguicolors` feel distinct enough inside prose?
- Do blockquotes feel meaningfully separate from body text?

#### Small Structural Note

This heading level is intentionally close to the one above it. In Markdown, the `#` markers already do a lot of structural work, so the hierarchy does not need to become a rainbow to remain usable.

##### Quiet Heading

Some sections should recede naturally.

###### Almost Body Text

This level should feel like a side-note, not a chapter title.

## Lists And Links

- Primary item with a direct link to [Neovim](https://neovim.io/)
- Secondary item referencing [`init.vim`](https://neovim.io/doc/user/starting.html)
- Task marker style should still be readable even when the text is dense

1. Ordered lists should be easy to scan quickly.
2. The marker should help the eye find the next line.
3. The content itself should still carry most of the weight.

Reference-style links should also render cleanly: [theme repo][repo] and [design notes][notes].

## Quotes And Callouts

> A blockquote should feel like quoted or reflective material.
> It should not disappear into the body text, but it also should not become a fake callout box.

> Inline code inside a quote, like `vim +"set ft=markdown"`, should still read as code.
>
> This extra line is here to show a longer blockquote paragraph with enough body text to judge whether the quote styling feels distinct without becoming theatrical.
>
> - quoted list item one
> - quoted list item two with `inline code`

Regular paragraph after the quote, so you can compare the transition back to body prose immediately.

## Inline Code

Short snippets should stand out just enough:

- `:set number`
- `:hi Keyword`
- `markdownCodeDelimiter`
- `Keyword`, `Function`, and `Type`
- `rg -n 'gold' ~/.vim/colors/venice.vim`

The main question is whether inline code feels readable without becoming louder than the sentence around it.

## Fenced Code

```vim
" inspect a highlight group
:hi Keyword

" reload the colorscheme
:colorscheme venice

" re-source your config from inside Vim
:source ~/.vimrc
```

```lua
local palette = {
  bg = "#0e1415",
  fg = "#d7dbc7",
  leaf = "#a8c46a",
  sage = "#b7c78e",
  gold = "#d9b56d",
  orange = "#d08a3d",
}

return palette
```

```sh
vim -Nu ~/.vimrc
rg -n "markdown" ~/.vim/colors/venice.vim
```

## Mixed Content

When a document mixes prose, code, and references, the page should still feel stable:

- Use `leaf` for content-heavy or code-heavy emphasis.
- Use `orange` for active structure, links, and directional markers.
- Use `gold` sparingly for the strongest emphasis.

Here is a sentence with everything in it: see [the repo][repo], compare `markdownCode` with `markdownBlockquote`, and note how the heading markers behave above this paragraph.

## Footnotes

Footnotes should be discoverable, but they should not pull focus away from the paragraph.[^readability]

Another sentence can carry a second note without breaking rhythm.[^palette]

## Table

| Group | Role | Expected Feeling |
| --- | --- | --- |
| `Keyword` | control flow | active, warm, readable |
| `Function` | navigational landmark | strong, green, useful |
| `Type` | structural support | calm, legible, secondary |
| `markdownLinkText` | clickable structure | visible, not screaming |

## Final Check

If the theme is doing its job, this file should let you answer a few practical questions:

- Is the page easy to read for several minutes?
- Can you find links and code instantly?
- Do headings feel ordered without feeling theatrical?
- Does the syntax support the content rather than hijack it?

[repo]: https://github.com/oskarnurm/koda.nvim
[notes]: https://example.com/theme-notes

[^readability]: This note exists to show footnote markers and footnote definition styling.
[^palette]: This note is here so you can judge whether footnotes feel integrated or distracting.
