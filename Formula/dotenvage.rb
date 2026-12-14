class Dotenvage < Formula
  desc "Dotenv with age encryption: encrypt/decrypt secrets in .env files"
  homepage "https://github.com/dataroadinc/dotenvage"
  version "0.8.52"
  license "CC-BY-SA-4.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/dataroadinc/dotenvage/releases/download/v0.8.52/dotenvage-aarch64-apple-darwin.zip"
      sha256 "37bb90d6c19d167e56d2d5aa2db663d821c5fa3ebeb8450fd1a21334016237b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataroadinc/dotenvage/releases/download/v0.8.52/dotenvage-aarch64-unknown-linux-gnu.zip"
      sha256 "7c1cbec177df13f8e0ea715f9d7f62a5cde509f65de9d170443fd9c4f26ec4a8"
    end
    on_intel do
      url "https://github.com/dataroadinc/dotenvage/releases/download/v0.8.52/dotenvage-x86_64-unknown-linux-gnu.zip"
      sha256 "333fb7a38a9ec0ad9424b7b9efaa3c4d0f83db46fe41b4e6dc093f156cc39a0c"
    end
  end

  def install
    bin.install "dotenvage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenvage --version")
  end
end
