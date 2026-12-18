# Updated by scripts/bump.sh from the SHA256SUMS of a Klopf release.
class Klopf < Formula
  desc "Let your agents work with other people's agents"
  homepage "https://github.com/deemkeen/klopf"
  version "0.11.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/deemkeen/klopf/releases/download/v#{version}/klopf-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d5b8fa02f6f0caf95e9e4fb96a6f34a17eee66408a0193ce4eaefa4bf409cb45"
    end
    on_intel do
      url "https://github.com/deemkeen/klopf/releases/download/v#{version}/klopf-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ed1c649ffb68755496bcd94f13a12a74133361f1a736a35fbda9adddc464670d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deemkeen/klopf/releases/download/v#{version}/klopf-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b05c2bacb676039dfbc2df4b832a49684fc99d31fc2a3fcf98e81aa78391689f"
    end
    on_intel do
      url "https://github.com/deemkeen/klopf/releases/download/v#{version}/klopf-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6412d142fc07cce991f925c7e2fda6d998b936ffad5b5616765dff204ebc8aa1"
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
