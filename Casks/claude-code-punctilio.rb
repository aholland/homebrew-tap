cask "claude-code-punctilio" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  # Anthropic uploaded this release at 2026-12-23T02:24:10.057779Z
  version "2.1.357"
  sha256 arm:          "c48f67bce7a56f3ee13922cb03cc0e5eaf5ced60bd23b4b367d9c77e6dc9d091",
         x86_64:       "e391db5626b40e5423be5dbf42ab45edcb13b23557098286a8226768111917a9",
         arm64_linux:  "24c6673a7169401174a57bda888e38ed27fa0d8823b6214db9c90d907b285754",
         x86_64_linux: "13a0a73b1ffac5dd027d6ae91715fe2d23f5c64d6a48ddf70b7012f9ece5dc62"

  url "https://downloads.claude.ai/claude-code-releases/#{version}/#{os}-#{arch}/claude"
  name "Claude Code"
  desc "Terminal-based AI coding assistant"
  homepage "https://claude.com/product/claude-code"

  # This tap publishes each release as soon as Anthropic uploads it, which is
  # before the "latest" pointer moves, so livecheck would always look behind.
  livecheck do
    skip "Updated by this tap's own watcher"
  end

  conflicts_with cask: [
    "claude-code",
    "claude-code@latest",
  ]

  binary "claude"

  zap trash: [
    "~/.cache/claude",
    "~/.claude",
    "~/.claude.json*",
    "~/.config/claude",
    "~/.local/bin/claude",
    "~/.local/share/claude",
    "~/.local/state/claude",
    "~/Library/Caches/claude-cli-nodejs",
  ]
end
