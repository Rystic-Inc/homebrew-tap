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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.150/rystic_0.0.150_darwin_arm64.tar.gz"
      sha256 "60424f354a659eed3c1d2a2de33d5f7d0e44eabe46870d754a50df4365994332"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.150/rystic_0.0.150_darwin_amd64.tar.gz"
      sha256 "dabee440c2e3c8bd43d4e6a96ced5e4b2aab99323c138117a73c8e1024c1a2c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.150/rystic_0.0.150_linux_arm64.tar.gz"
      sha256 "bb7609b74363f9610c9e346978152be8da57d00d3eeac19715a254bf41f634d3"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.150/rystic_0.0.150_linux_amd64.tar.gz"
      sha256 "7f21bf80ae2ef202cabd61c24e2d2694c4561aafb6c7bd51950e1885f182b015"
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
