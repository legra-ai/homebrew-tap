class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.16/inference-engine-aarch64-apple-darwin.zip"
      sha256 "64400912479de33fc17b6b5bd87fb02f1a98e51e3d3b57d0638920a5c5e73923"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.16/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "32a8eb0ce20118ceffd363af5124b297a13b102fca66f9bb9ff33aa275318db1"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.16/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "2e813b13d6ed3a992e9c2af6444add032c4a87fff86a192a77d2667e06884608"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
