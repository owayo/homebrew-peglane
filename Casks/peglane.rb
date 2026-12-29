cask "peglane" do
  version "26.12.109"
  sha256 "8bcfab55b61f52c8abb17e03cacdb1d5fca6bb01d7986a03a5ae70b4230c2a50"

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
