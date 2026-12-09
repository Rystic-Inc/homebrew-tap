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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.147/rystic_0.0.147_darwin_arm64.tar.gz"
      sha256 "41db5abe0722f5c448b69c854605c93bbccfb23dcd791f499146df4ed2521bf2"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.147/rystic_0.0.147_darwin_amd64.tar.gz"
      sha256 "5bf338bcf31b976d6532af5793dd9579be74f349e789c841e34b8ce3315dcc38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.147/rystic_0.0.147_linux_arm64.tar.gz"
      sha256 "9e1a99da97e6a52b0f1ee9308869115c6e3697851a6e990c33ac71bcfceff4f8"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.147/rystic_0.0.147_linux_amd64.tar.gz"
      sha256 "35d5e5d95478aac02d785c6e3cc1d9659734d50c6d9a2ba31e81782481fb947c"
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
