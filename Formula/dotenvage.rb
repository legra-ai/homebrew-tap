class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.65"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.65/dotenvage-aarch64-apple-darwin.zip"
      sha256 "887220022b5d76e899b555358162383c75727b2d2a3eaa0b159d99f744c94cbd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.65/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "6f3ee1606c72314c7ffe7d22e00e944ab6586246b6b879ae6cc06587d0b3391f"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.65/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "83e7deef0927d43839568c91f6659050c80519496081a82d8cb54af2b301c149"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
