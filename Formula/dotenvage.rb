class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.76"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.76/dotenvage-aarch64-apple-darwin.zip"
      sha256 "0085c5db0a6eb8f90a4b1240edfbdb8c185b9ae103ce6b9149ccad2e446e3b43"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.76/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "ae0d1560e6cbdeba49965b1615311d0ec158503ffc490a15ea7883c61c51e8f6"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.76/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "af2528547f6640f8fd5fba49e859fccbb5194aaccbf5f0fd86376018d8b47e91"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
