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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.121/rystic_0.0.121_darwin_arm64.tar.gz"
      sha256 "a33694025a3bfb3a3cd31c3304246046d8a58c4e693897a9c565feca5afe8f3a"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.121/rystic_0.0.121_darwin_amd64.tar.gz"
      sha256 "f5cb463032975a95bea3b2349417baaf18a488e0f30d51a76397eff6e94eb5ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.121/rystic_0.0.121_linux_arm64.tar.gz"
      sha256 "3767476475d31207f93f54be18bfc79f820f93aa7fba96a527cf653c2f8f0deb"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.121/rystic_0.0.121_linux_amd64.tar.gz"
      sha256 "a6b04b4d7dfed85527870fc517115d0e2441cc3b04f6449ff38c1da76122d19c"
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
