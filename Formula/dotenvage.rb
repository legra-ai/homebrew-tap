class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.85"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.85/dotenvage-aarch64-apple-darwin.zip"
      sha256 "49b8103343569a1cb0fc65885b86caebb8a852605b1725a2a0c82e2123910a2a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.85/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "e2463c194777f13f73200e37db041e4043ad7afa600e67b2682f5ddf6645286b"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.85/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "6f8039ca9a11f3f415aa4ffd31f2f8bace5c527e20176b85ad06dfa6d99ce073"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
