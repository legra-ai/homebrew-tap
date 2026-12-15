class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.39"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.39/inference-engine-aarch64-apple-darwin.zip"
      sha256 "5f07e775b4b57813d8fcfc0b2c9b9d4004f0e4ee4b6db531538a4b67339eb046"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.39/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "082e142b05ecc73e3f616b4b444228331127c982686e523575b3810bff4a91a5"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.39/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "823bfdacf416654e98c6c89f8347785806173cfa2749a27eea1adc973d6c4025"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
