#!/bin/bash

printf "Removing Node.js, please wait...\n\n"

if [ "$(uname)" = "Linux" ]; then
    set -x

    # remove nodejs from apt
    apt-get remove -y nodejs

    # remove common npm files
    rm -rf /root/.npmrc
    rm -rf /root/.nvm
    rm -rf /root/.npm
    rm -rf /home/*/.npmrc
    rm -rf /home/*/.nvm
    rm -rf /home/*/.npm

    # remove npm settings from profiles
    for PROFILE_FILE in .bash_profile .bashrc .profile .zprofile .zshrc; do
        [ -f ~/$PROFILE_FILE ] && sed -i '/npm-global/d' ~/$PROFILE_FILE
        [ -f ~/$PROFILE_FILE ] && sed -i '/NPM_CONFIG_PREFIX/d' ~/$PROFILE_FILE
        [ -f ~/$PROFILE_FILE ] && sed -i '/NVM/d' ~/$PROFILE_FILE
        [ -f /home/homebridge/$PROFILE_FILE ] && sed -i '/npm-global/d' /home/homebridge/$PROFILE_FILE
        [ -f /home/homebridge/$PROFILE_FILE ] && sed -i '/npm_config_prefix/d' /home/homebridge/$PROFILE_FILE
        [ -f /home/homebridge/$PROFILE_FILE ] && sed -i '/NVM/d' /home/homebridge/$PROFILE_FILE
        [ -f /home/pi/$PROFILE_FILE ] && sed -i '/npm-global/d' /home/pi/$PROFILE_FILE
        [ -f /home/pi/$PROFILE_FILE ] && sed -i '/npm_config_prefix/d' /home/pi/$PROFILE_FILE
        [ -f /home/pi/$PROFILE_FILE ] && sed -i '/NVM/d' /home/pi/$PROFILE_FILE
    done

    set +x
fi

if [ "$(uname)" = "Darwin" ]; then
    if [ "$(id -u)" = "0" ]; then
        echo "Do not run this script as root."
        exit 1;
    else
        printf "Please enter your sudo password if prompted.\n\n"
    fi

    set -x

    # stop old service type
    if [ -f ~/Library/LaunchAgents/com.homebridge.server.plist ]; then
        launchctl unload ~/Library/LaunchAgents/com.homebridge.server.plist
        sudo rm -rf ~/Library/LaunchAgents/com.homebridge.server.plist
    fi

    # remove brew install node
    brew uninstall --force node
    brew uninstall --force node@8
    brew uninstall --force node@9
    brew uninstall --force node@10
    brew uninstall --force node@11
    brew uninstall --force node@12
    brew uninstall --force node@13
    brew uninstall --force node@14
    brew cleanup node

    # remove common npm files
    sudo rm -rf /var/root/.npmrc
    sudo rm -rf /var/root/.nvm
    sudo rm -rf /var/root/.npm
    sudo rm -rf ~/.npmrc
    sudo rm -rf ~/.nvm
    sudo rm -rf ~/.npm

    # remove npm settings from profiles
    for PROFILE_FILE in .bash_profile .bashrc .profile .zprofile .zshrc; do
        [ -f ~/$PROFILE_FILE ] && sed -i '' '/npm-global/d' ~/$PROFILE_FILE
        [ -f ~/$PROFILE_FILE ] && sed -i '' '/NPM_CONFIG_PREFIX/d' ~/$PROFILE_FILE
        [ -f ~/$PROFILE_FILE ] && sed -i '' '/NVM/d' ~/$PROFILE_FILE
    done

    set +x
fi

for PREFIX in /usr /usr/local; do
  set -x
  sudo rm -rf $PREFIX/bin/{node,npm,npx,homebridge,homebridge-config-ui-x,hb-service}
  sudo rm -rf $PREFIX/include/node
  sudo rm -rf $PREFIX/Cellar/node
  sudo rm -rf $PREFIX/lib/dtrace/node.d
  sudo rm -rf $PREFIX/lib/node_modules
  sudo rm -rf $PREFIX/share/doc/node
  sudo rm -rf $PREFIX/share/man/man1/node.1
  sudo rm -rf $PREFIX/systemtap/tapset/node.stp
  sudo rm -rf $PREFIX/n
  set +x
done

printf "\n\nNode.js has been removed. Please follow the Homebridge wiki guide to install Node.js and Homebridge again.\n"

if [ "$(uname)" = "Darwin" ]; then
    echo "https://github.com/homebridge/homebridge/wiki/Install-Homebridge-on-macOS"
fi

if [ "$(uname)" = "Linux" ]; then
    echo "https://github.com/homebridge/homebridge/wiki/Install-Homebridge-on-Debian-or-Ubuntu-Linux"
fi

printf "\n\nPLEASE EXIT THIS TERMINAL SESSION NOW TO REFRESH YOUR PATH / PROFILE\n\n"