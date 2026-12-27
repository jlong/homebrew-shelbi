class Shelbi < Formula
  desc "Open-source agent orchestrator for parallel coding agents"
  homepage "https://github.com/jlong/shelbi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jlong/shelbi/releases/download/v0.18.0/shelbi_Darwin_arm64.tar.gz"
      sha256 "7009eef9839ec354531a8fa5c6c50a7a89b66403591c3078322290a88d7ce02d"
    else
      url "https://github.com/jlong/shelbi/releases/download/v0.18.0/shelbi_Darwin_x86_64.tar.gz"
      sha256 "3efa69ea302bbbc0b571ded5a775760628e5daaf1c27d96baa25c9bb1decee08"
    end
  end

  def install
    bin.install "shelbi"
    pkgshare.install "plugins"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shelbi --version")
    assert_path_exists pkgshare/"plugins/update-shelbi-configuration/.claude-plugin/plugin.json"
    assert_path_exists pkgshare/"plugins/update-shelbi-configuration/.codex-plugin/plugin.json"
    assert_path_exists pkgshare/"plugins/update-shelbi-configuration/skills/update-shelbi-configuration/SKILL.md"
    assert_path_exists pkgshare/"plugins/shelbi-awareness/.claude-plugin/plugin.json"
    assert_path_exists pkgshare/"plugins/shelbi-awareness/hooks/hooks.json"
    assert_path_exists pkgshare/"plugins/shelbi-awareness/monitors/monitors.json"
    assert_path_exists pkgshare/"plugins/shelbi-docs/skills/shelbi-docs/SKILL.md"
  end
end
