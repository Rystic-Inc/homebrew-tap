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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.171/rystic_0.0.171_darwin_arm64.tar.gz"
      sha256 "651e9b8af8b6f3e6921d8bb42b3c8d877ab1d22edf7faca1eebd442d46e67d23"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.171/rystic_0.0.171_darwin_amd64.tar.gz"
      sha256 "973608ebdf4ef6d07d7022af21de0810e0d5d5488b74f89126276ae54b23272f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.171/rystic_0.0.171_linux_arm64.tar.gz"
      sha256 "96b8f0dca900b842a40127ad7454c47846279bf9d132e5d29e6207c7c1165774"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.171/rystic_0.0.171_linux_amd64.tar.gz"
      sha256 "82fff78b5ff7b71815f72443f5d1037227361beda4ac45423eb515ebefbd0924"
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
