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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.144/rystic_0.0.144_darwin_arm64.tar.gz"
      sha256 "cc697a7ea47917d7d604eb01e1b8f8b7207686d2a2139a51bdbaebfc43b08951"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.144/rystic_0.0.144_darwin_amd64.tar.gz"
      sha256 "46f1b473c301ad9ba6596d186bc2a1eadf3860ceabbf266ca3c654ef6fb5c43e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.144/rystic_0.0.144_linux_arm64.tar.gz"
      sha256 "9cd3a9bb430c5aae739e6ecb6fd13241cfabce561a16cba019434238dbd51ed4"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.144/rystic_0.0.144_linux_amd64.tar.gz"
      sha256 "bd53776a9b764edf0cb407d6608028082e609fea1fa59f2babbcd5bff132ee9a"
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
