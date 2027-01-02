class Mewgit < Formula
  desc "TUI git client with a commit graph and GitHub integration"
  homepage "https://github.com/yshrsmz/mewgit"
  license any_of: ["MIT", "Apache-2.0"]

  # on_macos / on_linux の中に url と sha256 は置けない（brew audit --strict が断る）
  if OS.mac?
    url "https://github.com/yshrsmz/mewgit/releases/download/v0.1.4/mewgit-v0.1.4-aarch64-apple-darwin.tar.gz"
    sha256 "26ae1ba9af500bd0cf79cb2e5d009f156a015837c3508ba97428f47845d908c2"
  else
    url "https://github.com/yshrsmz/mewgit/releases/download/v0.1.4/mewgit-v0.1.4-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "91cfd327641389d306de0a0f826c2bfd558c9d2850fe3c4777fe1a8b64eb4286"
  end

  depends_on arch: :arm64

  def install
    bin.install "mewgit"
  end

  test do
    assert_equal "mewgit #{version}", shell_output("#{bin}/mewgit --version").strip
  end
end
