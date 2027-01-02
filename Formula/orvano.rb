# Written by the Orvano release workflow (spec 0077) for v0.3.0-beta.4. Do not edit: the next release replaces it.
class Orvano < Formula
  desc "Command-line tool for the Orvano backend"
  homepage "https://orvano.dev/docs/cli/quickstart/"
  # Stated although the URL carries it, because a prerelease name may not parse from the URL.
  version "0.3.0-beta.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.4/orvano-cli-0.3.0-beta.4-osx-arm64.tar.gz"
      sha256 "e4454f0433df1f5df65222d5e380d1c33a0734c253461fd2cff17f9a7c5bc8e9"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.4/orvano-cli-0.3.0-beta.4-osx-x64.tar.gz"
      sha256 "4c73d114426293f8ec1ca7ba017e2ed96e207dc26979d9f337d0b28a251ebd7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.4/orvano-cli-0.3.0-beta.4-linux-arm64.tar.gz"
      sha256 "23f5e8df31ec7584761bdaf91fa2eaa86b2cfe7adc1487d7636923b7ab34a358"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.4/orvano-cli-0.3.0-beta.4-linux-x64.tar.gz"
      sha256 "87566c3c0a03f635689c74245dbdcfc2d9ff35f3075d342124b6d37d27b10f4a"
    end
  end

  def install
    bin.install "orvano"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orvano --version").strip
  end
end
