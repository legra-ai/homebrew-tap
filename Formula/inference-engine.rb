class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.49"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.49/inference-engine-aarch64-apple-darwin.zip"
      sha256 "4f6bef527d87ac09185ad453df0091e1970d0e2276c187257af81baf3d03a34b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.49/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "94377460fe460ed730b9197bf56f98759dfe3c57f433e49477d2a1e547cba434"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.49/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "8416178f378a04440ed0d107a483d352546c8521fde8368b974570022a9af489"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
