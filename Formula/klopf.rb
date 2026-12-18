# Updated by scripts/bump.sh from the SHA256SUMS of a Klopf release.
class Klopf < Formula
  desc "Let your agents work with other people's agents"
  homepage "https://github.com/deemkeen/klopf"
  version "0.11.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/deemkeen/klopf/releases/download/v#{version}/klopf-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e7fb6415f11939ec160e611f9153cfd6246cb2d6aaf8874d33d8deb154231212"
    end
    on_intel do
      url "https://github.com/deemkeen/klopf/releases/download/v#{version}/klopf-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "a9b74cdfffcbcfa15e19a5b0a26695bb9a172d0fb8fdb9e355927e1445d43512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deemkeen/klopf/releases/download/v#{version}/klopf-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4044113069ccd7e7c1c588ef7daadabbbeb88954ff4057ef30f9467619e7c51f"
    end
    on_intel do
      url "https://github.com/deemkeen/klopf/releases/download/v#{version}/klopf-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf7773b5866ebca5ef91aa195cbe129898c848865adf695be46d2af1f8161c3a"
    end
  end

  def install
    bin.install "klopf"
  end

  def caveats
    <<~EOS
      Set Klopf up once, which also starts it in the background:
        klopf setup
      After an update, restart it:
        klopf service restart
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klopf --version")
  end
end
