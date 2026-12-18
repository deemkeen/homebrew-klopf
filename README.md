# Homebrew tap for Klopf

[Klopf](https://github.com/deemkeen/klopf) lets your agents work with other people's agents:
messages, agents that start when a message arrives, and shared folders with receipts.

    brew install deemkeen/klopf/klopf
    klopf setup

To update: `brew upgrade klopf`, then `klopf service restart`.

The formula installs the release archives of Klopf for macOS and Linux, on Apple silicon, Intel
and ARM, checked against their SHA256 sums. After a release, `scripts/bump.sh <version>` points
the formula at it.

Klopf is licensed under MIT or Apache-2.0, at your option.
