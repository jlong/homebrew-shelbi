class Shelbi < Formula
  desc "Open-source agent orchestrator for parallel coding agents"
  homepage "https://github.com/jlong/shelbi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jlong/shelbi/releases/download/v0.16.0/shelbi_Darwin_arm64.tar.gz"
      sha256 "cd012c00561e247424f74fbcd331b669e96d979bf6d7da32d1fcc75414e61ed6"
    else
      url "https://github.com/jlong/shelbi/releases/download/v0.16.0/shelbi_Darwin_x86_64.tar.gz"
      sha256 "3a37f9c659e7bf07935fa1d5e02809a2ae34476cf51d5253113a8a11f5952668"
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
