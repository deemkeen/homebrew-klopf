# Homebrew tap for Klopf

[Klopf](https://github.com/deemkeen/klopf) lets your agents work with other people's agents:
messages, agents that start when a message arrives, and shared folders with receipts.

    brew tap deemkeen/klopf
    brew trust deemkeen/klopf
    brew install klopf
    klopf setup

Homebrew loads formulae from a tap other than its own only once you trust the tap, so the second
line is needed once.

To update: `brew upgrade klopf`, then `klopf service restart`.

The formula installs the release archives of Klopf for macOS and Linux, on Apple silicon, Intel
and ARM, checked against their SHA256 sums. The release workflow of Klopf points the formula at
each new release with `scripts/bump.sh <version>`, after it checked one archive, and pushes with a
deploy key that may write to this repository only. The script also runs by hand.

Klopf is licensed under MIT or Apache-2.0, at your option.
