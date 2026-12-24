class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.54"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.54/inference-engine-aarch64-apple-darwin.zip"
      sha256 "4ca18d88e0c5b8a7c3a49eae84d8fca3b686f5718374e692b070380660463b55"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.54/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "e19ddb41714df246dd58501a3756e459cd59846a3082ee5bae2d764bdc9ced5d"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.54/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "a5f20ad8a01b459fb70fa536eacdb336b3e7aee56977fe089712f22fddc3c874"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
