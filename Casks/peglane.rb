cask "peglane" do
  version "26.12.111"
  sha256 "9f12b07fec1f9a7688dc0da00dec43204970516a52b0fff64c741200697dc169"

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
