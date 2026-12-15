# dotfiles 🧑‍🔧

## Setup

1. Import SSH key for git from _iCloud Drive/Backup/ssh key_ and add it to
   [ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent#adding-your-ssh-key-to-the-ssh-agent)

```sh
eval "$(ssh-agent -s)"
mkdir -p ~/.ssh
cp id_ed25519 ~/.ssh/id_ed25519
cp id_ed25519.pub ~/.ssh/id_ed25519.pub
cat << EOF > ~/.ssh/config
Host github.com
   AddKeysToAgent yes
   IdentityFile ~/.ssh/id_ed25519
EOF
ssh-add ~/.ssh/id_ed25519
```

2. Install [Homebrew](https://brew.sh). Add brew to your **PATH** in current
   zsh session: `eval "$(/opt/homebrew/bin/brew shellenv zsh)"`

3. Run:

```sh
mkdir Developer && cd Developer
git clone https://github.com/kirillvakalov/dotfiles.git
cd dotfiles
brew bundle
```

4. Run to install Krew kubectl plugins and JADX AI MCP
   (https://github.com/zinja-coder/jadx-ai-mcp):

```sh
kubectl krew upgrade && kubectl krew install ctx cnpg
jadx plugins --install "github:zinja-coder:jadx-ai-mcp"
```

Then install JADX MCP server manually (`uv tool install` installation method
from README doesn't work, published package do not include files from `src/`).
Download the source archive and unpack it to `~/.local/share/jadx-mcp-server`:

```sh
mkdir -p ~/.local/share
curl -L https://github.com/zinja-coder/jadx-mcp-server/archive/refs/heads/main.tar.gz \
  | tar -xz -C ~/.local/share
rm -rf ~/.local/share/jadx-mcp-server
mv ~/.local/share/jadx-mcp-server-main ~/.local/share/jadx-mcp-server
```

To update server just rerun the commands above.

Install OpenCode Browse:

```sh
curl -fsSL https://opencode.ai/browse/install | bash -s -- --no-modify-path
```

5. Install dotfiles:

```sh
./install
```

6. Install the agent skills below.

**[fframes](https://fframes.studio) for Codex, OpenCode and Antigravity**

```sh
npx --yes skills add https://fframes.studio --skill fframes-video \
  --global --agent opencode codex antigravity-cli --copy --yes
```

**[REA](https://github.com/morluto/rea/releases/tag/rea-agents-7.1.0) for OpenCode only**

[OpenCode](config/opencode/opencode.json) already starts the REA MCP server.
Keep the skill and server versions in sync when upgrading.

```sh
npx --yes rea-agents@7.1.0 setup --skill-client opencode --yes
```

7. Install NoMachine app manually (brew cask is not working) from
   https://download.nomachine.com/download/?id=117&platform=mac for connecting
   to remote desktop VMs.

### Tips

#### Open new Finder windows in Downloads instead of Recents

```sh
defaults write com.apple.finder NewWindowTarget -string PfLo
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/Downloads/"
```

#### Workaround for [mission control showing too small windows](https://nikitabobko.github.io/AeroSpace/guide#a-note-on-mission-control) when using tiling window managers

```sh
defaults write com.apple.dock expose-group-apps -bool true && killall Dock
```

#### Remove Slack from macOS menu bar

```sh
defaults write com.tinyspeck.slackmacgap "NSStatusItem Visible Item-0" -bool false
```

#### To close Google Chrome instantly on pressing _⌘Q_

Select _Chrome_ in the menu bar and select to un-check _Warn before Quitting (⌘Q)_

#### Show Emoji & Symbols on pressing _fn (globe) key_

Go to System Settings → Keyboard → Press _globe key_ to → Show Emoji & Symbols

#### Open Spotlight in Applications mode with _⌘Space_

Go to _System Settings → Keyboard → Keyboard Shortcuts → Spotlight_, un-check
_Show Spotlight search_, check _Show Apps_ and set it to _⌘Space_.
Note: Press _Esc_ in Applications mode to switch back to default Spotlight
search mode.

#### Add shortcut to macOS menu bar

Go to _System Settings → Menu Bar → Add Controls → Shortcuts_, click _Run
Shortcut_, choose _Add to Menu Bar_, then select your shortcut.

#### Install custom themes in Rex

Rex keeps its theme in app preferences instead of init.lua config, to install
custom theme do this:

Rex → _Settings…_ (_⌘,_) → _Themes_ → _Import Theme_ → _Import a Ghostty or
iTerm theme file_ → Select one of the themes from `config/ghostty/themes`.
