cask "peglane" do
  version "26.12.104"
  sha256 "8881577690c8e4b4ec851194df53c1d9b02ea7b5406369f480a4930dbc355552"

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
