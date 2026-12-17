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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.159/rystic_0.0.159_darwin_arm64.tar.gz"
      sha256 "da519713c94f39ba17f262846e653a4a632611b267352d762c66c73d7604a606"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.159/rystic_0.0.159_darwin_amd64.tar.gz"
      sha256 "af0ed843bd08dcc8b35b6e01d723e10283fd00941fecebb674a0b70b8b3ca2ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.159/rystic_0.0.159_linux_arm64.tar.gz"
      sha256 "b2fb30dcf90f1641c00741f9921bca44232efd68dff7b70ba5d2ee6ad760ec50"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.159/rystic_0.0.159_linux_amd64.tar.gz"
      sha256 "4d9e3a51bf568946f8e1055779c97876af8b3bd51ed9b72019ac4f91d027dd62"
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
