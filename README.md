# dotfiles

个人终端与 Neovim 配置备份。

## 包含内容

- Shell: `zsh` / `bash` 配置
- 终端: `ghostty`、`starship`、`tmux`
- 编辑器: `nvim`（LazyVim 风格插件配置）

## 安装

```bash
git clone https://github.com/Yuan-Zzzz/dotfiles.git ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

安装脚本会把 `home/` 下的配置通过符号链接部署到 `$HOME`。

## 私密配置

不要把 API Key 写进仓库。把私密变量放到 `~/.zshrc.local`：

```bash
cp ~/dotfiles/home/.zshrc.local.example ~/.zshrc.local
```

## 依赖（Arch Linux 示例）

```bash
sudo pacman -S zsh starship tmux neovim ghostty \
  zsh-syntax-highlighting zsh-autosuggestions
```

Tmux 插件管理器：

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Neovim 首次启动会自动通过 `lazy.nvim` 安装插件。
