class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/legra-ai/dotenvage"
  version "0.8.55"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.55/dotenvage-aarch64-apple-darwin.zip"
      sha256 "a68635db2f452d0d85d174e2dd5d48d53bbf72043ea18d92828959b745b5da65"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.55/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "34d3f420fdfc0aad1d1f9b56b3471c9f1e28f90aed26eeca421dd69ff4396ce1"
    end
    on_arm do
      url "https://github.com/legra-ai/dotenvage/releases/download/v0.8.55/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "44c89fc608d8d8e84b1e18c14289f2515600a1405c46f4580ea55023ef3694af"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
