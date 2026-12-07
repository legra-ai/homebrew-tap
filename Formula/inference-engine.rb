class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.25"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.25/inference-engine-aarch64-apple-darwin.zip"
      sha256 "43d926cb87968ddb2f9b51f65175ccc8f19703cbc7247794adbad4b280de673e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.25/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "0350ac07b1e4b60e707dd9785e72644bde9c5c72754dcdae8f3e8adffa798c83"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.25/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "0ad1bef11ba8aee3e809e5421e7d482cd76bbe3a692dfad9a24295187af51efc"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
