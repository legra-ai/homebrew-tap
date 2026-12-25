class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.71"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.71/dotenvage-aarch64-apple-darwin.zip"
      sha256 "6e1141a3dd5ff10b9a50742f172433f0df9205150d232330541a5d7040f6a61d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.71/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "f679d53f43669f52e7c45c6069c6b6fe3a8427baa48cd9455def8885c0b746d6"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.71/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "b36ea5bdd959c01706a40ee11e8eb927db0ce72bae85b4175f12af95a9c141be"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
