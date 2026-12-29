cask "peglane" do
  version "26.12.108"
  sha256 "ac947015313699f73cc786f0ebf2ea2dcd30d7c2f9012ecca94f271470dd8beb"

  url "https://github.com/owayo/peglane/releases/download/v#{version}/peglane-#{version}-macos-arm64.pkg"
  name "Peglane"
  desc "Shared Kanban board for Claude Code and Codex"
  homepage "https://github.com/owayo/peglane"

  depends_on arch: :arm64

  pkg "peglane-#{version}-macos-arm64.pkg"

  # The packaged uninstaller stops the user's LaunchAgent and requests sudo only for system files.
  uninstall script: {
    executable: "/bin/bash",
    args:       ["/Applications/Peglane.app/Contents/Resources/agent.sh", "uninstall"],
  }
end
