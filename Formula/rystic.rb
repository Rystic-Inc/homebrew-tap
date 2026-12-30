class Rystic < Formula
  desc "Run stateful simulators of real APIs for agent testing"
  homepage "https://www.rystic.ai/"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.178/rystic_0.0.178_darwin_arm64.tar.gz"
      sha256 "46c3407ac75c915bd8a03e586408c88af3a6736b1f25002aa3e87d34194edae7"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.178/rystic_0.0.178_darwin_amd64.tar.gz"
      sha256 "01302eed6242b7063689c89b965232b94653864e5e1d8a9528351e0132da8f2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.178/rystic_0.0.178_linux_arm64.tar.gz"
      sha256 "366c4faaafb15c56e293d9577ac455babbed7aa3567632eab7951d78f33e4d49"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.178/rystic_0.0.178_linux_amd64.tar.gz"
      sha256 "f99ef5b11c8c3094b55e7c86c9e53e22a59a8d4b408ccc36afedf0b947f8843b"
    end
  end

  def install
    bin.install "rystic"
  end

  def caveats
    <<~EOS
      Upgrade with `brew upgrade rystic`, not `rystic self-update`.

      If macOS says Apple could not verify rystic, clear the download
      quarantine after each install or upgrade, before running rystic:
        chmod u+w #{opt_bin}/rystic
        xattr -d com.apple.quarantine #{opt_bin}/rystic
      If macOS already moved rystic to the Trash, run `brew reinstall rystic`
      first.
    EOS
  end

  test do
    assert_match "rystic #{version}", shell_output("#{bin}/rystic --version")
  end
end
