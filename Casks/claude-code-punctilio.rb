cask "claude-code-punctilio" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  # Anthropic uploaded this release at 2026-12-22T18:08:30.645611Z
  version "2.1.356"
  sha256 arm:          "6e3536ff43e92a74117c7cd83fabdcbc48e9cabdc95eec742eb73c231e262f7d",
         x86_64:       "7ea2cced258ba38229d4dc640c134ab3b3b31e93bb848445cc8509f7544873a6",
         arm64_linux:  "2efbdee23bb8df854289dd31c3a52cb898038fc076142d737e514508b56842b2",
         x86_64_linux: "556830751c7013615cc6a1effdffc6fa8b6f7e851ac618426c58cc319fff68bc"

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
