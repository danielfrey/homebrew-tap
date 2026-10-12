# Homebrew formula for inspector_claude.
#
# Ships the prebuilt macOS binaries attached to the GitHub Release, so no Go
# toolchain is needed at install time. The sha256 values below must match the
# assets of the release named in VERSION; see RELEASING.md in this repo.
class InspectorClaude < Formula
  desc "Terminal browser and full-text search for Claude Code transcripts"
  homepage "https://github.com/danielfrey/inspector_claude"
  version "0.2.0"
  license "MIT"

  # Only macOS binaries are published for now; Linux users get a clear error
  # instead of a confusing download failure.
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/danielfrey/inspector_claude/releases/download/v0.2.0/inspector_claude-darwin-arm64"
      sha256 "04ef9631a5119e6c0920c3ce7ac44892efdbce7b622fe23f59fbef8ea3821852"

      def install
        bin.install "inspector_claude-darwin-arm64" => "inspector_claude"
      end
    end

    on_intel do
      url "https://github.com/danielfrey/inspector_claude/releases/download/v0.2.0/inspector_claude-darwin-amd64"
      sha256 "5234996e464e8ae433c5256d0400af31d74db06d2eefed758d78eca059ef629c"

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
