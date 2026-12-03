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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.133/rystic_0.0.133_darwin_arm64.tar.gz"
      sha256 "29d1070bd57746a182948665d82f0a995dc627113306f3aea341603a9396cfc5"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.133/rystic_0.0.133_darwin_amd64.tar.gz"
      sha256 "c950dde5419ff9d97421920b8922eaee943f888898cef845e446441add1fbcbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.133/rystic_0.0.133_linux_arm64.tar.gz"
      sha256 "eeb00e6f1d117e1c09bb08d6227cfcd843725b1f1f3a6b8faf62bde01795ba9d"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.133/rystic_0.0.133_linux_amd64.tar.gz"
      sha256 "502ab06f23695edd6083951c5fbf26fe4353384370243ac019f7e1c781a7d0a7"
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
