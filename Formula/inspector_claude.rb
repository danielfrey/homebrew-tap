# Homebrew formula for inspector_claude.
#
# Ships the prebuilt macOS binaries attached to the GitHub Release, so no Go
# toolchain is needed at install time. The sha256 values below must match the
# assets of the release named in VERSION; see RELEASING.md in this repo.
class InspectorClaude < Formula
  desc "Terminal browser and full-text search for Claude Code transcripts"
  homepage "https://github.com/danielfrey/inspector_claude"
  version "0.3.0"
  license "MIT"

  # Only macOS binaries are published for now; Linux users get a clear error
  # instead of a confusing download failure.
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/danielfrey/inspector_claude/releases/download/v0.3.0/inspector_claude-darwin-arm64"
      sha256 "4257534abdab5dc55819dfb1d52bfb539794bf73392610d9a5251078122408a7"

      def install
        bin.install "inspector_claude-darwin-arm64" => "inspector_claude"
      end
    end

    on_intel do
      url "https://github.com/danielfrey/inspector_claude/releases/download/v0.3.0/inspector_claude-darwin-amd64"
      sha256 "9b34c9d0c78e52cfef76589d61a631c82a798228ba30ef7968f2d3d0e105f451"

      def install
        bin.install "inspector_claude-darwin-amd64" => "inspector_claude"
      end
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inspector_claude --version")
  end
end
