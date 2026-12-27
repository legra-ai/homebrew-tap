class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.74"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.74/dotenvage-aarch64-apple-darwin.zip"
      sha256 "8ee6a7a0d4a690f65470f95bf2ff476a366c767bbc6d04a8cebe938c5ebe1448"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.74/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "f0e7a4a3ade6a9d31c2ed14d365f29aef1fe371439f9c99611d3295d436c00bd"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.74/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "7aad1b8a2e0d7d20fa522fab90b3114bd8e37e2bf915aec003412c1cf0f6517e"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
