class Shelbi < Formula
  desc "Open-source agent orchestrator for parallel coding agents"
  homepage "https://github.com/jlong/shelbi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jlong/shelbi/releases/download/v0.17.0/shelbi_Darwin_arm64.tar.gz"
      sha256 "fd44da82b2b885d6ed1aa89a49cdb5f647fcc810409e09eb83ff93a5c8730b61"
    else
      url "https://github.com/jlong/shelbi/releases/download/v0.17.0/shelbi_Darwin_x86_64.tar.gz"
      sha256 "ed81e785066e5bb323d660f6c7028c8e2db00d8fadb7d285de50aaa5abc5dbcc"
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
