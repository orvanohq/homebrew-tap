# Written by the Orvano release workflow (spec 0077) for v0.3.0-beta.1. Do not edit: the next release replaces it.
class Orvano < Formula
  desc "Command-line tool for the Orvano backend"
  homepage "https://orvano.dev/docs/cli/quickstart/"
  # Stated although the URL carries it, because a prerelease name may not parse from the URL.
  version "0.3.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.1/orvano-cli-0.3.0-beta.1-osx-arm64.tar.gz"
      sha256 "4bae9a16e30196dca5b14fbf1ecdb0ea2800de957a17a38496558d4672ded21c"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.1/orvano-cli-0.3.0-beta.1-osx-x64.tar.gz"
      sha256 "c37fa4e64ff7d7ee6561268584dea0fbe68dca8f8a29da4f0376da9f393ceb0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.1/orvano-cli-0.3.0-beta.1-linux-arm64.tar.gz"
      sha256 "116a99854c44790d3bb688bb6d07e45532d10e77f5bedfff187df03325703c78"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.1/orvano-cli-0.3.0-beta.1-linux-x64.tar.gz"
      sha256 "23dabdb1559c2475d54e682141687187b9581438efbd2c2045360460f9fdf28f"
    end
  end

  def install
    bin.install "orvano"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orvano --version").strip
  end
end
