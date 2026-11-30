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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.114/rystic_0.0.114_darwin_arm64.tar.gz"
      sha256 "8ba90c0075bbb443a61431e60696a68d1564ee101a0b3e85924497f66bd74e24"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.114/rystic_0.0.114_darwin_amd64.tar.gz"
      sha256 "8ade90b4c904f22b0cb854f39404582a77496f74215d2a6a112cae38f0d55940"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.114/rystic_0.0.114_linux_arm64.tar.gz"
      sha256 "4a2f145d91c5812a1624a0126d6849b5085ccf2123f7822109ad92bd4f464231"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.114/rystic_0.0.114_linux_amd64.tar.gz"
      sha256 "2a21bd89560217c9a283eb1dfd8cef1e9b59bf55dcf1e6243a66fc5952d49bab"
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
