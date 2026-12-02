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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.130/rystic_0.0.130_darwin_arm64.tar.gz"
      sha256 "c560cb35221bea6371f48a2e557463248a7b6fcfcf49f024d9b34f32ade87d12"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.130/rystic_0.0.130_darwin_amd64.tar.gz"
      sha256 "d76ce5d11888320278294c825d2a059feab45fe8d151a42695ae8aaa559bd3b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.130/rystic_0.0.130_linux_arm64.tar.gz"
      sha256 "41fecb53b3600e741afd1104c02613edb5cf37727228b6ca475fde3d1f3637ee"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.130/rystic_0.0.130_linux_amd64.tar.gz"
      sha256 "6dcb78d67f5f172ac02a9d884df58315f4f721407443799e479de65b17c2b7e9"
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
