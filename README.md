# homebrew-usageboard

Homebrew tap for [dennisokko/UsageBoard](https://github.com/dennisokko/UsageBoard).

## Install

```bash
brew tap dennisokko/usageboard
brew install --cask usageboard
```

## Update cask after releasing

After building a new release with `scripts/release.sh`:

```bash
# 1. Build release
cd ../UsageBoard
bash scripts/release.sh <version>

# 2. Get SHA256 of the zip
SHA=$(shasum -a 256 dist/UsageBoard-<version>.zip | cut -d' ' -f1)

# 3. Update cask
cd ../homebrew-usageboard
sed -i '' "s/version \".*\"/version \"<version>\"/" Casks/usageboard.rb
sed -i '' "s/sha256 \".*\"/sha256 \"$SHA\"/" Casks/usageboard.rb

# 4. Commit and push
git add Casks/usageboard.rb
git commit -m "Update to v<version>"
git push
```
