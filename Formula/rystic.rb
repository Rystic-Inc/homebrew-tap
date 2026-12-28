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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.177/rystic_0.0.177_darwin_arm64.tar.gz"
      sha256 "f4d5ffabd8af440949fa3746fcbea9306e3a929d2a859a9e03d78e5c5477114f"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.177/rystic_0.0.177_darwin_amd64.tar.gz"
      sha256 "ac6a43aa86e0bce5280632e2edfc8f666839a3799212298c74790fe3710acbdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.177/rystic_0.0.177_linux_arm64.tar.gz"
      sha256 "a5a6b9b6a9e15a6336a620b5a46d1b2ece39b674d3afb9b0a97964966f0eb54e"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.177/rystic_0.0.177_linux_amd64.tar.gz"
      sha256 "3a97c9183df44653dd013882c47ecedecd9a18cda804cc3aae517fd03e1e3cad"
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
