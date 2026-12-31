# homebrew-tap

Custom Homebrew tap for `tacogips` packages.

The `api/formula/` and `api/cask/` directories publish generated Homebrew JSON
metadata so clients such as mise can resolve packages directly from this tap.
Metadata is regenerated automatically whenever a formula or cask changes.

## Available formulae

- `anydoc-swift`
- `google-calendar-gateway`
- `ai-usage-gauge`
- `divedra`
- `ign`
- `kinko`
- `riela`

## Available casks

- `bifrost-gauge`
- `google-calendar-gateway`
- `chilla`
- `ai-usage-gauge`
- `nodetto`
- `kaiba`
- `riela`
- `stria`
- `konbu`

## Usage

```bash
brew tap tacogips/tap
brew install anydoc-swift
brew install google-calendar-gateway
brew install ai-usage-gauge
brew install divedra
brew install ign
brew install kinko
brew install riela
brew install --cask bifrost-gauge
brew install --cask google-calendar-gateway
brew install --cask chilla
brew install --cask ai-usage-gauge
brew install --cask nodetto
brew install --cask kaiba
brew install --cask riela
brew install --cask stria
brew install --cask konbu
```
