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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.157/rystic_0.0.157_darwin_arm64.tar.gz"
      sha256 "fc85a847facc07da5102eb8aac7ae30fedb2aa66e6bf5066898670152a544626"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.157/rystic_0.0.157_darwin_amd64.tar.gz"
      sha256 "5101337b05846a85240370bebc263d4cf83308942b6b1370e23be6b888433368"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.157/rystic_0.0.157_linux_arm64.tar.gz"
      sha256 "f9a3f38b99e17c186106390e4fe306e3a54815597d86b75ad5754bc832f6db44"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.157/rystic_0.0.157_linux_amd64.tar.gz"
      sha256 "9c3303611ce11467a1d52d5ebdfca837f007a79ca0aa13f0fab1ec69990e4b60"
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
