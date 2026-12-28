# Written by the Orvano release workflow (spec 0077) for v0.3.0-alpha.4. Do not edit: the next release replaces it.
class Orvano < Formula
  desc "Command-line tool for the Orvano backend"
  homepage "https://orvano.dev/docs/cli/quickstart/"
  # Stated although the URL carries it, because a prerelease name may not parse from the URL.
  version "0.3.0-alpha.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-alpha.4/orvano-cli-0.3.0-alpha.4-osx-arm64.tar.gz"
      sha256 "3c2d659a3efbe4cc8a76524286608d33b7c75fcd89f6b71f1b9436442d4a8a6d"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-alpha.4/orvano-cli-0.3.0-alpha.4-osx-x64.tar.gz"
      sha256 "addf033378f2eb4def2433cb46cf1ee938c39922d68493852f436dad6fbd254c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-alpha.4/orvano-cli-0.3.0-alpha.4-linux-arm64.tar.gz"
      sha256 "9f571819830192d39a255196d6e4d96176318522d0e98006d002bdf674650db0"
    end
    on_intel do
      url "https://github.com/orvanohq/orvano/releases/download/v0.3.0-alpha.4/orvano-cli-0.3.0-alpha.4-linux-x64.tar.gz"
      sha256 "d315a4920b0c9f4a76afee1e85bce9aa477469f328c1d9fe0018b6eeb26e14f9"
    end
  end

  def install
    bin.install "orvano"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orvano --version").strip
  end
end
