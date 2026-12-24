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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.172/rystic_0.0.172_darwin_arm64.tar.gz"
      sha256 "8758c6485cc2cdcea556d5a993ff76537ad24b388528f69648fd0ed7c4802a3c"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.172/rystic_0.0.172_darwin_amd64.tar.gz"
      sha256 "e8c439c6f1efed28e6515d01f8a7002d7ca3f948c98b81f41ea884851c1bb107"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.172/rystic_0.0.172_linux_arm64.tar.gz"
      sha256 "00b76d3d22b09eb2f04227a7a9d645f1ec6ea0c93ec3ed5ec7e66664b00a3a45"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.172/rystic_0.0.172_linux_amd64.tar.gz"
      sha256 "e63bc541a9a50b2fa316635bb60805c05c7c7cfa04f07a6d1fd7b593d9554cad"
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
