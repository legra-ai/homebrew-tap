class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.120"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.120/inference-engine-aarch64-apple-darwin.zip"
      sha256 "e7da1bd1b291226d65d10c749804338454f53faf1af687074c3c685126e24faa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.120/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "29ea5c92fb4e63287a488f89afcb8eca9a68c7858c460e5f3d050710c2d2e119"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.120/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "b5fcb7dc179777a122c0a43ed7ce2875cd24fab817686ec218f0cc0e6cd73fe7"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
