class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/dataroadinc/dotenvage"
  version "0.8.54"
  license "CC-BY-SA-4.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/dataroadinc/dotenvage/releases/download/v0.8.54/dotenvage-aarch64-apple-darwin.zip"
      sha256 "77d4a9445ea8bc02872663e92c5eb50aebd84f586b6c07bde6f631b8c2b0e4ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataroadinc/dotenvage/releases/download/v0.8.54/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "72bc87a5be3a83264f71c08b5c3aaacf6f353cd21029c67ba5912b63b51604fa"
    end
    on_intel do
      url "https://github.com/dataroadinc/dotenvage/releases/download/v0.8.54/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "351ebedc7eb16fa4fd31ebebd67e23c411354e57559667873f677706c5633102"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
