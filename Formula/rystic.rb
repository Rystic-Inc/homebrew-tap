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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.164/rystic_0.0.164_darwin_arm64.tar.gz"
      sha256 "c515cf6cbc59e6d6995f6608435a7fb4b3705e2ca1187215de7b647be8fd5780"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.164/rystic_0.0.164_darwin_amd64.tar.gz"
      sha256 "1c13c0555b5d656a0ecc920302ca96dc135a744fdff99a66fc6833a5cf2edf82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.164/rystic_0.0.164_linux_arm64.tar.gz"
      sha256 "ff18df8cadedb45060171eea8e28296c12eacbeebac7625a6ff5d8157e8bb4e1"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.164/rystic_0.0.164_linux_amd64.tar.gz"
      sha256 "f8bcd2d868b5c3aa66bd97459598b032df3edbcc9a552669bfcc912acb1163a0"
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
