class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.114"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.114/inference-engine-aarch64-apple-darwin.zip"
      sha256 "1bfeeac40e02675a94a1eeaf750dd2b03ead7bc8969f09d3b4e79d43283ddc19"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.114/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "aff823919bd0a29102036af062ac72e64ffc67b4bcc1ea7b343de96d5dae083b"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.114/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "95fcb2866a2e68c0c555ed26e5d64d400013bd7fbb55b94dfe6d99c72406c035"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
