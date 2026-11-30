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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.115/rystic_0.0.115_darwin_arm64.tar.gz"
      sha256 "371f7a19a110365ee26e585bb8f55c2ad0c2e9ad8686acd4fe2205ffe4378777"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.115/rystic_0.0.115_darwin_amd64.tar.gz"
      sha256 "367ceceaf20c1027469ab08a3d77d5fd9b4a1492077a8a5f78969253900a7f27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.115/rystic_0.0.115_linux_arm64.tar.gz"
      sha256 "caec2069ade383d722a9e77c531be0254ac5a750c46fc01d20b051a08b066c6f"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.115/rystic_0.0.115_linux_amd64.tar.gz"
      sha256 "5ba786cb12bc489bc3d9cfd8d1ab1ad8e806750c766fd4bf4581cba68ddd18b7"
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
