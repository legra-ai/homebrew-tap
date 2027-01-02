class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.136"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.136/inference-engine-aarch64-apple-darwin.zip"
      sha256 "d8689d483b9d3e299553f047c504c3dd621057886cdd1fdaf974564a0db8f835"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.136/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "09babb158ab668218419d30dd110fb742f433cb5781e22c57c1593c907e6322d"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.136/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "161cf909ecfc6366d6d23e8716748e228d3177b6aa962159e99ff0608da5c330"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
