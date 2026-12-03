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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.132/rystic_0.0.132_darwin_arm64.tar.gz"
      sha256 "8a7ea7c6f7dd97df1cb86dcedd351d84b23dcce7b473fec80cc47671c93404f8"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.132/rystic_0.0.132_darwin_amd64.tar.gz"
      sha256 "825433fba085375bef218ef0de1eb0974141fa596aa915dfe2ffa0957bf72162"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.132/rystic_0.0.132_linux_arm64.tar.gz"
      sha256 "5c28583dd140a623a9fbfabce5f45a85976698e221cbb64f16a2ff129120d7b9"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.132/rystic_0.0.132_linux_amd64.tar.gz"
      sha256 "2364167d4df4368584b04d349998ebd3fd8298776da6829edd8acc9ea3ec96f5"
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
