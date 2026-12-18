class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.62"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.62/dotenvage-aarch64-apple-darwin.zip"
      sha256 "d11702e503efbb2e5b527a5f7cee2f3d6c73dc4303895ddf107c64c8549cda3e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.62/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "78bd99f0afad4c675e38024a6c9f9eb04bda125f3cdeeb0c0474940f2db7048c"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.62/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "2b032c3befc8cc95229948233a4011d1b718d2285f7a95f9eab520f79779b54b"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
