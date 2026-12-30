class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.80"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.80/dotenvage-aarch64-apple-darwin.zip"
      sha256 "14126bd7d14fe0a64486d577390c02b476e8a04d824ee397dadf44ad6aa65773"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.80/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "2a59d77b162faac118a7d0e4222780fb93a1390e009a1145042f937ce8e2e9e0"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.80/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "2a328205a33df4d5cce9adfd839e87cc3c73ffd37a09a5686e2c0cf3307ce4b6"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
