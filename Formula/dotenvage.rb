class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.72"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.72/dotenvage-aarch64-apple-darwin.zip"
      sha256 "1aa9d6091be72ca59d12d78db7dbc4a448396379493b2b4a46961fea57bd756b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.72/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "294a0b741e8d7fa5348a8bd05b5a931289557123cc3302140f03938e0fb758f2"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.72/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "955839bb3aa01ad86a7c9268b7e31e585dcd4697ffd8bee145c1c5921c5d74b5"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
