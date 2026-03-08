# Venice

Venice is a dark Vim colorscheme for readable code and structured Markdown.

It is built around a restrained charcoal base with green, gold, and orange accents:

- green for readable content, strings, types, and Markdown body structure
- orange for active syntax and Markdown markers
- gold for top-level emphasis, values, and search

The theme is tuned first for classic Vim and long reading sessions, especially prose-heavy notes with embedded code.

## Install

### Vim

Copy [`colors/venice.vim`](colors/venice.vim) into your Vim colors directory:

```sh
mkdir -p ~/.vim/colors
cp colors/venice.vim ~/.vim/colors/venice.vim
```

Then add this to your `~/.vimrc`:

```vim
set termguicolors
colorscheme venice
```

### Neovim

Venice is a plain Vim colorscheme and also works in Neovim:

```sh
mkdir -p ~/.config/nvim/colors
cp colors/venice.vim ~/.config/nvim/colors/venice.vim
```

Then load it from `init.vim` or `init.lua`.

## Design Notes

- neutral punctuation stays quiet unless it needs attention
- Markdown headings stay related rather than wildly color-coded
- fenced code is readable without heavy boxing
- language-specific groups for TypeScript and Python avoid turning control flow into one flat color lane

## Demo Files

The [`demo`](demo) directory includes sample files for checking the theme against real content:

- Markdown: [`demo/venice-demo.md`](demo/venice-demo.md)
- TypeScript: [`demo/venice-demo.ts`](demo/venice-demo.ts)
- Python: [`demo/venice-demo.py`](demo/venice-demo.py)
- JSON: [`demo/venice-demo.json`](demo/venice-demo.json)

## License

[MIT](LICENSE)
