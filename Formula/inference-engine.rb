class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.106"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.106/inference-engine-aarch64-apple-darwin.zip"
      sha256 "2586e08cc5e79fc4b54ab54ca3645d47d7fbad5dc78e31cb512bf4b83384757b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.106/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "3128f49d8ba0051f2f8c03c6981a838eb5529ddcb3acb92004372d9e6ff1b576"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.106/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "9a54e87ee766d1da148a9c778bf2386137183b55452761819269dc66232af81d"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
