# Written by the Orvano release workflow (spec 0077) for v0.3.0-beta.2. Do not edit: the next release replaces it.
class Orvano < Formula
  desc "Command-line tool for the Orvano backend"
  homepage "https://orvano.dev/docs/cli/quickstart/"
  # Stated although the URL carries it, because a prerelease name may not parse from the URL.
  version "0.3.0-beta.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.2/orvano-cli-0.3.0-beta.2-osx-arm64.tar.gz"
      sha256 "1c358113200797fe6929efdc6377af807d833393b41834661d13c98694cd33a9"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.2/orvano-cli-0.3.0-beta.2-osx-x64.tar.gz"
      sha256 "056278cb7a4c1482cd7513961eeb2fefad9740e8098ccd3da35c138ac8b4820d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.2/orvano-cli-0.3.0-beta.2-linux-arm64.tar.gz"
      sha256 "b82957e520eaee4c8ad2b65ece6d99b9893b99cf74e7cbc67b7daab00cac72af"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.2/orvano-cli-0.3.0-beta.2-linux-x64.tar.gz"
      sha256 "621282b060d747748265f2adc3c55e6bb8aa7ed5e23785a1f4044e458ed82834"
    end
  end

  def install
    bin.install "orvano"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orvano --version").strip
  end
end
