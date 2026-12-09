cask "claude-code-punctilio" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  # Anthropic uploaded this release at 2026-12-09T17:56:12.637352Z
  version "2.1.341"
  sha256 arm:          "d8764aa714ef64a5b11dfc56015586a1c93f9d013444c721a86d9bc8b1fbebcd",
         x86_64:       "d2977486f82fc6ae92767a0858195e8cac62b68f21d83824f79ede195cd22f33",
         arm64_linux:  "b406fb810df10643416b6699bcab0c64a4bb6c7a766b5c09a591ae0f7d3f6b91",
         x86_64_linux: "7ed575937424744e244f16560d71438c1f4e77f3d1487b24d153d2750eb4baaa"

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
