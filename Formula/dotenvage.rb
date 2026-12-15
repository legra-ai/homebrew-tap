class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.58"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.58/dotenvage-aarch64-apple-darwin.zip"
      sha256 "42d02ce1a079f8609b996e09b3af72cdbfbb5d7f42f380e46b7472d715d9acc2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.58/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "9d82fb09260135fa435c234c7b8b0b22338232ae8e39cd0fffa6e1c21953bef3"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.58/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "c83e06048ec755a634c97c28c0b57ff2cab6a018f1a772f3cd024055b91af1c0"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
