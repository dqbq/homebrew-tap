# Homebrew formula for Leech (Rust port).
#
# Publish by copying this file to Formula/leech-rs.rb in the
# turjaun985123/homebrew-tap repository; users then install with:
#   brew install turjaun985123/tap/leech-rs
# The in-app updater probes this token (FORMULA in src/engine/updates.rs)
# with `brew info --json=v2` and upgrades with `brew upgrade`.
#
# Binary formula: installs the prebuilt release asset for the platform.
# macOS is a universal (x86_64 + arm64) CLI tarball; the app bundle
# itself is the cask. The running copy classifies as a Homebrew
# formula install from its Cellar/opt path.
#
# sha256 values from the v0.3.1 release SHA256SUMS (verified
# by fresh download). Bump version + hashes together per release.

class LeechRs < Formula
  desc "Disk explorer that maps what is eating your disk"
  homepage "https://github.com/dqbq/leech-rs"
  version "0.3.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    url "https://github.com/dqbq/leech-rs/releases/download/v#{version}/leech-rs-#{version}-macos-universal.tar.gz"
    sha256 "04af33751e4078727fd73d6d5d92d549cccdf8140d9b2f19a3e8872a6754dea7"
  end

  on_linux do
    on_intel do
      url "https://github.com/dqbq/leech-rs/releases/download/v#{version}/leech-rs-#{version}-linux-x86_64"
      sha256 "9b5dccc18bc75fec891586e918b0e1a739de53ebd0aa256829be171db903f1c9"
    end

    on_arm do
      url "https://github.com/dqbq/leech-rs/releases/download/v#{version}/leech-rs-#{version}-linux-arm64"
      sha256 "949baabd2bc9709b52ead17bd6c88cde5ce547eca013fbc9c9d37ad5ab5ae6cc"
    end
  end

  def install
    if OS.mac?
      bin.install "leech-rs"
    else
      binary = Dir["leech-rs-#{version}-linux-*"].first
      odie "no Linux binary in release asset" if binary.nil?

      bin.install binary => "leech-rs"
    end
  end

  test do
    assert_match "Usage: leech-rs", shell_output("#{bin}/leech-rs --help")
  end
end
