### Prerequisite
```bash
sudo apt install neovim git ripgrep fd-find gcc make unzip
```
#### Runtime
```bash
sudo apt install nodejs npm golang python3 python3-pip
```

#### Linters
```bash
sudo apt install shellcheck pylint
go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
sudo npm install -g eslint
```

```bash
go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
```

Add to your shell
For bash:
```bash
echo 'export PATH="$PATH:$HOME/go/bin"' >> ~/.bashrc
source ~/.bashrc
```
For zsh:
```
echo 'export PATH="$PATH:$HOME/go/bin"' >> ~/.zshrc
source ~/.zshrc
```

#### Lazygit
```bash
LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"

tar xf lazygit.tar.gz lazygit
install lazygit -D -t /usr/local/bin/
```

### Startup
1. Start `nvim`
2. Run `:Lazy sync`