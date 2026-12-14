class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.38"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.38/inference-engine-aarch64-apple-darwin.zip"
      sha256 "a8de2e46d7511301c9f6642b7074f60380a9d3398044d96aca253d1486cb4fed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.38/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "fe2ec5829bae6690c76c60a99a74e5fd581c968fec10e9c05be2086e27cf1d67"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.38/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "562024f20df64b2b583fe8d2154c7f0cb8c05b9596844b8ed010dc766d62b62f"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
