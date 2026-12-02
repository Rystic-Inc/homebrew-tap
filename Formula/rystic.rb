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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.129/rystic_0.0.129_darwin_arm64.tar.gz"
      sha256 "44447a76920cd5f82e61c2cffba55dadaaee4d130f7d7302a8e5e1784474bb72"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.129/rystic_0.0.129_darwin_amd64.tar.gz"
      sha256 "69562e3e1510f6960a58ace0ec699bf771d7f68f3fef5c2561407f961abdeebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.129/rystic_0.0.129_linux_arm64.tar.gz"
      sha256 "3441098937222be9cd0c5b7ba39cc12db6e7acfd747f176dbd0e056662243509"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.129/rystic_0.0.129_linux_amd64.tar.gz"
      sha256 "7d22efffcee1219cb63daaa7ea8a8606b71f1d4022c7e34f75e1c4e714d656cc"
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
