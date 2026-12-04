class Joidy < Formula
  desc "Personal knowledge management with gamification"
  homepage "https://github.com/Axel-DaMage/joidy"
  license "GPL-3.0-only"
  depends_on "docker"
  depends_on "docker-compose"

  on_macos do
    url "https://github.com/Axel-DaMage/joidy/archive/refs/tags/v2.1.0.tar.gz"
    sha256 "4540d5b7c3db5e77542e7f6771941c1e7a69a4c73cd8b3b4a4b94139cbcc62db"
  end

  on_linux do
    url "https://github.com/Axel-DaMage/joidy/archive/refs/tags/v2.1.0.tar.gz"
    sha256 "4540d5b7c3db5e77542e7f6771941c1e7a69a4c73cd8b3b4a4b94139cbcc62db"
  end

  def install
    bin.install "bin/joidy"
    prefix.install "docker-compose.yml"
    prefix.install ".env.example"
  end

  def post_install
    cp prefix/".env.example", prefix/".env" unless File.exist?(prefix/".env")
  end

  def caveats
    <<~EOS
      Edit your config: #{prefix}/.env
      Then run:  joidy up
    EOS
  end
end
