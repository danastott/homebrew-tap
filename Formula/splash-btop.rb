class SplashBtop < Formula
  desc "htop-style terminal monitor for the Splash harness"
  homepage "https://github.com/danastott/splash-btop"
  license "Apache-2.0"
  version "0.4.2"

  url "https://github.com/danastott/splash-btop/releases/download/v#{version}/splash-btop-#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "7dc64a0ffd3dd10ab21103bfd700d6b252c472113cffc57cdf2540c1580d60a5"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "splash-btop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/splash-btop --version")
  end
end
