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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.145/rystic_0.0.145_darwin_arm64.tar.gz"
      sha256 "93927813ad0ada89cd75d8c4df7d150df2e5d0a57778be3f019d048873f6f533"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.145/rystic_0.0.145_darwin_amd64.tar.gz"
      sha256 "428c17f2b3fbb46b72d42f799d5fca8adaa2c99c823f91b60b70f79d61058e7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.145/rystic_0.0.145_linux_arm64.tar.gz"
      sha256 "fdc9013ba682861257a791b8b04676726ac4efc1b611b9cbe3c56325307c479d"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.145/rystic_0.0.145_linux_amd64.tar.gz"
      sha256 "01a8597050045afcd06a48ad37984270a508ae2f854f8f66c2971140c801d89a"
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
