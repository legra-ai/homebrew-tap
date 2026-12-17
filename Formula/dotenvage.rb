class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.61"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.61/dotenvage-aarch64-apple-darwin.zip"
      sha256 "2c14c8ded6e0c5ddc4e28959bd4e5396bd73ca146e8e141642413e751cc9771f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.61/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "91c4d9f593ef06c5454eacc2c92b0eee2c68bd1073cb3615c1a91e122e95ad01"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.61/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "597a83dcdc4c314523c69b71fe2df169528d74d176cc5c57d15e764e6c07cf0b"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
