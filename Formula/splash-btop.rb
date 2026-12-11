class SplashBtop < Formula
  desc "htop-style terminal monitor for the Splash harness"
  homepage "https://github.com/danastott/splash-btop"
  license "Apache-2.0"
  version "0.5.7"

  url "https://github.com/danastott/splash-btop/releases/download/v#{version}/splash-btop-#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "3f7a3864b3d3d4ffbe440548c4d0181ebbe6573e1df5ada322de8c9273d73390"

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
