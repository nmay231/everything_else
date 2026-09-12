#!/bin/bash

echo Last updated January 10, 2020
echo This script must be run as root
sleep 1.5
echo -n Install optional Python packages? \(y/N\)
read INSTALL_PYTHON_PACKS

CUR_DIR=pwd
cd ~

apt update
apt -y upgrade
apt -y install audacity # Sound manipulation program
apt -y install blender # 3D rendering software
apt -y install calibre # EBook Library maintainer
apt -y install curl # A simple utility to make requests
apt -y install discord # Gamer's chat
apt -y install docker # Run apps in containerized "VMs"
apt -y install dolphin # File manager
apt -y install gimp # Image processing program
apt -y install git # Git, duh
apt -y install golly # Game Of Life and other automaton simulator
apt -y install guake # Dropdown terminal
apt -y install ipython3 # Python convenience REPL
apt -y install k3b # CD/DVD Ripping software
apt -y install keepassx # Password management system
apt -y install konquest # Simple 2d space conquest game
apt -y install lmms # Simple music maker
apt -y install multimc # Minecraft client for modded MC
apt -y install pdftk # CLI for manipulating pdfs
apt -y install python3 python3-pip ipython3 # python, pip and IPython REPL necessities
apt -y install sar # A system activity/monitoring utility
apt -y install sgt-puzzles # A collection of simple but intricate puzzles
apt -y install steam # Popular Game installation program
apt -y install sublime-text # Simple editor for day to day things
apt -y install taskwarrior # CLI task manager
apt -y install texmaker # LaTex editor and compiler
apt -y install virtualbox # Vitual Machine manager
apt -y install vim # Terminal editor
apt -y install yarn # Alternate Node package manager to NPM
snap install spotify # Music
snap install postman # REST API testing thingy
# Compare postman to postwoman


echo -e '\n'Installing Pyenv Python version manager
curl https://pyenv.run | bash
exec $SHELL

cd ~
pyenv install 3.8.0
pyenv local 3.8.0

pip install bs4 # HTML parser that uses...
pip install click # CLI builder
pip install lxml # lxml to parse HTML/XML
pip install numpy # Multidimensional array munipulation and much more
pip install pipenv # Python venv/package manager
pip install requests # HTTP lib for humans :p
pip install tqdm # Utility to create text-based progress bar

if [ INSTALL_PYTHON_PACKS == 'y' ] || [ INSTALL_PYTHON_PACKS == 'Y' ]; then
	# Some are easier to install with apt
	apt -y install python3-pyqt5 python3-tk
	pip install better_exceptions sympy scipy django flask
fi

echo -e '\n'Installing Poetry Python package manager
curl -sSL https://raw.githubusercontent.com/python-poetry/poetry/master/get-poetry.py | python

echo -e '\n'Install Node, NPM, and NVM \(https://github.com/nvm-sh/nvm\)
git clone https://github.com/nvm-sh/nvm.git ~/.nvm
cd ~/.nvm
git checkout $(git describe --tags) # Checkout latest tagged version
source nvm.sh
nvm install --lts --latest-npm

apt update
apt -y upgrade

echo -e '\n\nYou might want to open another terminal to run all these commands\n'

echo -e "\nTo install VSCode, visit https://code.visualstudio.com/Download or run\n$ sudo snap install vscode"

echo -e "\nInstall Settings Sync vscode extension: \(Ctrl-P\)\next install Shan.code-settings-sync\n"

echo -e "\nSet VIM as default editor:\nexport EDITOR='vim'; export VISUAL='vim' # Include in bashrc\n"

echo -e "\nLoad NVM at startup\nsource ~/.nvm/nvm.sh # Include in bashrc\n"

echo -e "\nRefresh your environment:\n$ source ~/.bashrc\n"

git clone https://github.com/gmarik/Vundle.vim.git ~/.vim/bundle/Vundle.vim
echo -e '\nConfigure Vundle, the vim plug-in manager (https://github.com/VundleVim/Vundle.vim)\n'

echo '\nSetup using sudo without password. Run `sudo visudo` and add the following lines:'
echo 'nmay    ALL=(ALL) NOPASSWD: ALL'

echo -e "\nDon't forget to add guake to the default startup applications..."

echo -e '\nOPTIONAL: install OBS Studio \n$ sudo add-apt-repository ppa:obsproject/obs-studio\n$ sudo apt install obs-studio'

echo -e '\nInstall postman, REST API request builder $ sudo snap install postman\nOr consider using postwoman https://postwoman.io/ (you can install PWA)'

echo -e '\n'

cd $CUR_DIR

