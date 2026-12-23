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
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.169/rystic_0.0.169_darwin_arm64.tar.gz"
      sha256 "93ed55d6feeb903df8ca975dd1fabc10acffb72f920d0aba9b0c0c21e10ae358"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.169/rystic_0.0.169_darwin_amd64.tar.gz"
      sha256 "6b1ba799ef5beb196a76459cfe217848cedc02dbc8d7c24d8fb07e994b074d7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.169/rystic_0.0.169_linux_arm64.tar.gz"
      sha256 "3a3458a8ea728f380ef91fc4cacddb93b7a5866c2dcb2fd3cfdca26dfb621054"
    end
    on_intel do
      url "https://github.com/Rystic-Inc/rystic/releases/download/v0.0.169/rystic_0.0.169_linux_amd64.tar.gz"
      sha256 "8cdc732518464579d76d5dd3b186854666b7295cb8aa49134ab69e4c3178e4a5"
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
