#!/data/data/com.termux/files/usr/bin/bash
# Install the `lily` command in Termux
set -e
pkg install -y python git >/dev/null 2>&1 || true
if [ ! -d "$HOME/lily" ]; then
  git clone https://github.com/k3lick/lily.git "$HOME/lily"
fi
cat > "$PREFIX/bin/lily" <<'EOS'
#!/data/data/com.termux/files/usr/bin/bash
cd "$HOME/lily" && bash run.sh
EOS
chmod +x "$PREFIX/bin/lily"
echo "Installed. Run: lily"
