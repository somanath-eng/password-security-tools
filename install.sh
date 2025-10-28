#!/bin/bash
echo "Installing Password Security Tools..."

mkdir -p ~/bin
for tool in password-*.sh; do
    if [ -f "$tool" ]; then
        cp "$tool" ~/bin/
        chmod +x ~/bin/"$tool"
        echo "Installed: $tool"
    fi
done

if [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
    echo "Added ~/bin to PATH in ~/.bashrc"
    echo "Run: source ~/.bashrc or restart your terminal"
fi

echo "Installation complete!"
echo "Available commands:"
ls ~/bin/password-*.sh 2>/dev/null | xargs -n1 basename
