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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.146/rystic_0.0.146_darwin_arm64.tar.gz"
      sha256 "02711434d1b54dfe174c1406eda664362b6f4f212e72df0a5f2e5e6b2a318610"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.146/rystic_0.0.146_darwin_amd64.tar.gz"
      sha256 "3ede2b50e9d1226f2247d06518d8cf398d91ca2fc6e531ba2e635c470b938ddc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.146/rystic_0.0.146_linux_arm64.tar.gz"
      sha256 "34b0c6e735065075c9c4158b6c1f4ba1f5f620dad3c77969c264305d512beb9c"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.146/rystic_0.0.146_linux_amd64.tar.gz"
      sha256 "a6c3279a3cc615894a4d7f72b9f59b5cb3381f08370c97a8d54d121de50f4565"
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
