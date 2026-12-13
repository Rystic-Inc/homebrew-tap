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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.153/rystic_0.0.153_darwin_arm64.tar.gz"
      sha256 "92a7001e440585e265e2e6cc811ac3ef42af18b4e1f1f8256e60346e27dca251"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.153/rystic_0.0.153_darwin_amd64.tar.gz"
      sha256 "77c12e26405bf06a21e674d3850147e2ab0abe339072bdf6679d936b1fe6b3bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.153/rystic_0.0.153_linux_arm64.tar.gz"
      sha256 "4632a86ea997d668b55abbccf439aab7acfce450fae887083a04f88fb8af5214"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.153/rystic_0.0.153_linux_amd64.tar.gz"
      sha256 "5d3cfbc9796fda4a027f0cf3a12cdcc083c61ce2f4b84e835e5e929df429b91c"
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
