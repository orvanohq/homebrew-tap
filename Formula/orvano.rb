# Written by the Orvano release workflow (spec 0077) for v0.3.0-beta.3. Do not edit: the next release replaces it.
class Orvano < Formula
  desc "Command-line tool for the Orvano backend"
  homepage "https://orvano.dev/docs/cli/quickstart/"
  # Stated although the URL carries it, because a prerelease name may not parse from the URL.
  version "0.3.0-beta.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.3/orvano-cli-0.3.0-beta.3-osx-arm64.tar.gz"
      sha256 "8935798f11c18f779bba2e0ba89351a78889524d5d24cf292b2caa2d29a18511"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.3/orvano-cli-0.3.0-beta.3-osx-x64.tar.gz"
      sha256 "7b31f0e705447d91dcc9d7ec46e17f45ac83c273efe30bbe7e040fce79a5ccf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.3/orvano-cli-0.3.0-beta.3-linux-arm64.tar.gz"
      sha256 "9b1ee9659865d09c3d5fc05f1c4404cb751e976b638a42823b47a60efe37eb2a"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-beta.3/orvano-cli-0.3.0-beta.3-linux-x64.tar.gz"
      sha256 "e6c2f4b594be1c6b73b3602d499683623e4138d67ef34abeaa6aae6e5befae48"
    end
  end

  def install
    bin.install "orvano"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orvano --version").strip
  end
end
