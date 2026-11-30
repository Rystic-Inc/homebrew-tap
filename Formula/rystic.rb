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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.117/rystic_0.0.117_darwin_arm64.tar.gz"
      sha256 "db12d9b2283e67c3154adf1a96dac5634c5b42e68613247bd309f665849d7bbf"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.117/rystic_0.0.117_darwin_amd64.tar.gz"
      sha256 "e922cb1b45aef20606c2e357250b42200ed700143dd9c152a95c5b1af5e4dd88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.117/rystic_0.0.117_linux_arm64.tar.gz"
      sha256 "ee0e9f7ffadbe15d089e13b50fd176c31a68fbb14d0b5e890a4187c02c0bbf3a"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.117/rystic_0.0.117_linux_amd64.tar.gz"
      sha256 "57c57759dad7e5f51acb1fffeb50058d944263a4d47643cd0c90bf28374ef429"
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
