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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.139/rystic_0.0.139_darwin_arm64.tar.gz"
      sha256 "65376ce11c83cf3145bca037fb4874411fc24be63fc6bf8103aef5fc244580b1"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.139/rystic_0.0.139_darwin_amd64.tar.gz"
      sha256 "06931f08f42b34fd3f0a9285983def94afb34a3a1b8e80ddc76fb0270b5e59e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.139/rystic_0.0.139_linux_arm64.tar.gz"
      sha256 "ccdc29c7e8be1b39c4d5366914d37384a5aebe3471c3092ed4ba08717c9c10b2"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.139/rystic_0.0.139_linux_amd64.tar.gz"
      sha256 "6fc7070e07b844d7fd3c3aa46e0e2f6eaf7cddfaf51ba9eef072ae75668968c0"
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
