# Homebrew cask for Leech (Rust port), macOS universal app bundle.
#
# Publish by copying this file to Casks/leech-rs.rb in the
# turjaun985123/homebrew-tap repository; users then install with:
#   brew install --cask turjaun985123/tap/leech-rs
# The in-app updater probes this token (CASK in src/engine/updates.rs)
# with `brew info --json=v2 --cask` and upgrades with
# `brew upgrade --cask`. The running copy classifies as a Homebrew cask
# install from its Caskroom path.
#
# sha256 values from the v0.3.1 release SHA256SUMS (verified
# by fresh download). Bump version + hashes together per release.

cask "leech-rs" do
  version "0.3.1"
  sha256 "065ddb6a20d78ac7836d1c002bdcbbec968d75a94af79be2be0e015acafc733a"

  url "https://github.com/dqbq/leech-rs/releases/download/v#{version}/leech-rs-#{version}-macos-universal.zip"
  name "Leech"
  desc "Disk explorer that maps what is eating your disk"
  homepage "https://github.com/dqbq/leech-rs"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Leech.app"

  uninstall quit: "com.github.turjaun985123.leech-rs"

  zap trash: [
    "~/Library/Caches/leech-rs",
    "~/.config/leech-rs",
  ]
end
