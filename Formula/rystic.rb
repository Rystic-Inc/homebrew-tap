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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.155/rystic_0.0.155_darwin_arm64.tar.gz"
      sha256 "4f8c6d30f7afadcef6a0366c3e1280203c010c007d998cc56850b389a41ec858"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.155/rystic_0.0.155_darwin_amd64.tar.gz"
      sha256 "a6c3a37cd8005b620abc3f2e30bad0b43357b4917cafe108079d9bc288781338"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.155/rystic_0.0.155_linux_arm64.tar.gz"
      sha256 "6e828ce1906bcd003b616b4cde84c3581eb6dad371a368ae5cf0c463cbea7979"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.155/rystic_0.0.155_linux_amd64.tar.gz"
      sha256 "182098e1cd150b873352bd3af82d2d5ac6674ab64e9536ada8c345c600eab7e9"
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
