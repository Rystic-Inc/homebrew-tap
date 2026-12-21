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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.163/rystic_0.0.163_darwin_arm64.tar.gz"
      sha256 "b8ae1ac0edc8bbe2a1f694a7a1bd0f3b79771367971e526e41456e9cab602a94"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.163/rystic_0.0.163_darwin_amd64.tar.gz"
      sha256 "55786b199067f5bf3e12485c4b0598648bf6aafd0ad6b2ac1f258b92377367eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.163/rystic_0.0.163_linux_arm64.tar.gz"
      sha256 "13b28a9f5f46d8aff117248cc96c9a8bc1d1d1c880b421128464bb28192c3b46"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.163/rystic_0.0.163_linux_amd64.tar.gz"
      sha256 "54d9fa9b307c004ac1b1e2b7575ac8d17d90bd867012aeb5a961b3e78e3bf76e"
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
