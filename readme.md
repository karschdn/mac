# Install own extensions:

1. git clone https://git.i.mercedes-benz.com/KGAMPE5/mac.git to home dir
2. add .kgrc to .zshrc by adding "echo 'source ~/mac/.kgrc' >> ~/.zshrc"

# zsh setup:
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-autosuggestions $ZSH_CUSTOM/plugins/zsh-autosuggestions
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k

# Set git settings:
git config --global credential.helper store
git config --global user.email "karsten.gampe@mercedes-benz.com"
git config --global user.name "Karsten Gampe"

Setup Azure Kubernetes access:
brew update && brew install azure-cli
brew update && brew install k9s
brew install Azure/kubelogin/kubelogin
brew install node npm yarn

