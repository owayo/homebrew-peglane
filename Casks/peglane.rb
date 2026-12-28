cask "peglane" do
  version "26.12.107"
  sha256 "f084e6dc97d270e1333913cd6cfd96a69a57f594ed22f373eb0f56ed8f00d768"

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
