class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.33"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.33/inference-engine-aarch64-apple-darwin.zip"
      sha256 "2af1fd089d142a12de43d6f97c86f699919d4798326a4b8c62e75d3d3f59e3af"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.33/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "b853c34241bdf90eedace6d993f403c8d07257f48cc60a404ee8afefd19bb7e7"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.33/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "844edbafa8aa83e525d092bfe699f59287144d48431216a80c7db4f8258699b8"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
