cask "jellyfin-rpc" do
  arch arm: "arm64", intel: "amd64"

  version "1.15.1"
  sha256 arm:   "71324af9570f7202b9934f06e57e1927ceceb12d1c7e6ccdbdfb55752aa23c58",
         intel: "7768c47e72a652f2ee2e147cca9addee9aeda57f38473a2f800b7a5162b8d867"

  url "https://github.com/kennethsible/jellyfin-rpc/releases/download/v#{version}/jellyfin-rpc-#{version}-macos-#{arch}.zip"
  name "Jellyfin RPC"
  desc "Discord Rich Presence (RPC) for Jellyfin"
  homepage "https://github.com/kennethsible/jellyfin-rpc"

  depends_on :macos

  app "Jellyfin RPC.app"

  zap trash: "~/Library/Application Support/Jellyfin RPC"
end
