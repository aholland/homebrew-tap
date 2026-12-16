cask "claude-code-punctilio" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  # Anthropic uploaded this release at 2026-12-16T14:53:38.583834Z
  version "2.1.349"
  sha256 arm:          "772efbb8ed75c3506235e2fcdeb5a2cb823f8dc660971e0f9e6316b36c8b9e5f",
         x86_64:       "e071c4859ec7997a08d976bc32356475323cdb4bf2472f6fb62033cb8fbe4c11",
         arm64_linux:  "04e4f30230071b9005c16cd71534edfa5f6f29bee98593d072c0755250363593",
         x86_64_linux: "860a4ba3e232a69cc8d1df0870a9475d0b00ababbed4fad692e49f82a8c470c4"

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
