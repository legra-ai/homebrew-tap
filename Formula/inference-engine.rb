class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.41"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.41/inference-engine-aarch64-apple-darwin.zip"
      sha256 "9b73807c236a19b78f49113508885b83eafc1384c42d7fd454e08da93303396e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.41/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "c7146db097794884abeadd7a2a6a4179903ca903823d41b35cc772290c52c3f1"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.41/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "18259d97cef621ceaf6838fb117c31fd20d38b4b475c3a45791a11f8d186cc52"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
