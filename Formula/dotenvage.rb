class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.66"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.66/dotenvage-aarch64-apple-darwin.zip"
      sha256 "2b036f003a1b41d3bd5a776d75d5aacc925ead9547864642826fdb2bfb87809f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.66/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "eeac3e8eb2cfc9e6011399fa6790934bdbe15edbb1014d9f89751b9ae202e933"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.66/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "e9405ff6438c5471097ec8d64ed5ba7eb9de3c71829bcadec41573635006b6eb"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
