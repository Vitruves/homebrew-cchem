# homebrew-cchem

Official [Homebrew](https://brew.sh) tap for **[cchem](https://github.com/Vitruves/cchem)** — high-performance cheminformatics engine in plain C11.

## Install

```bash
brew tap vitruves/cchem
brew install cchem
```

Or in a single command:

```bash
brew install vitruves/cchem/cchem
```

To build directly from `main`:

```bash
brew install --HEAD vitruves/cchem/cchem
```

Verify the installation:

```bash
cchem --version
cchem canonicalize -S "OCC"
cchem compute -S "CC(=O)Oc1ccccc1C(=O)O" -d MolecularWeight,WCLogP,QED
```

## Upgrade & Uninstall

```bash
brew upgrade cchem
brew uninstall cchem
```

## Links

- **Website:** https://vitruves.github.io/cchem/
- **Source & Releases:** https://github.com/Vitruves/cchem
- **Issues:** https://github.com/Vitruves/cchem/issues
