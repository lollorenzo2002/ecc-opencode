# Everything Claude Code (ECC)

This sandbox runs OpenCode with Everything Claude Code (ECC) installed via
the `ecc-opencode-ecc-mixin` kit.

## What is installed

ECC (https://github.com/affaan-m/ECC) is installed under
`~/.config/opencode` of the sandbox agent user, with:

- profile: `full`
- hooks: enabled (`--enable-hooks`)
- agents, hooks and plugins directories present under `~/.config/opencode`

## How to use

- OpenCode loads ECC agents, hooks and plugins from `~/.config/opencode`.
- Existing OpenCode configuration (`opencode.json`, etc.) is preserved — ECC
  does not overwrite it.
- Verify the installation inside the sandbox:

    ls ~/.config/opencode/agents ~/.config/opencode/hooks ~/.config/opencode/plugins

- Re-run setup if needed:

    setup-ecc.sh

- Verify at any time:

    verify-ecc.sh

## Network

ECC downloads from github.com during build. At runtime, ECC may contact
github.com and registry.npmjs.org; ensure the sandbox network policy allows
these hosts.
