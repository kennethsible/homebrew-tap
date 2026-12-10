cask "jellyfin-rpc" do
  arch arm: "arm64", intel: "amd64"

  version "1.15.0"
  sha256 arm:   "6830adc738843b0086e35577a063ba02fcf37ac2f98e9416825d18d889b9cec9",
         intel: "77a448738dcf100b046bf7f9d0410496c892b231bacb2ce24acdb656b457da0a"

  url "https://github.com/kennethsible/jellyfin-rpc/releases/download/v#{version}/jellyfin-rpc-#{version}-macos-#{arch}.zip"
  name "Jellyfin RPC"
  desc "Discord Rich Presence (RPC) for Jellyfin"
  homepage "https://github.com/kennethsible/jellyfin-rpc"

  depends_on :macos

  app "Jellyfin RPC.app"

  zap trash: "~/Library/Application Support/Jellyfin RPC"
end
