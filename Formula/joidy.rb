class Joidy < Formula
  desc "Personal knowledge management with gamification"
  homepage "https://github.com/Axel-DaMage/joidy"
  license "GPL-3.0-only"
  depends_on "docker"
  depends_on "docker-compose"

  on_macos do
    url "https://github.com/Axel-DaMage/joidy/archive/refs/tags/v2.4.3.tar.gz"
    sha256 "d97a813cae833b2dbfb5d2d227ce2c640c777277f4e41bcf65eaf3ccc66c5368"
  end

  on_linux do
    url "https://github.com/Axel-DaMage/joidy/archive/refs/tags/v2.4.3.tar.gz"
    sha256 "d97a813cae833b2dbfb5d2d227ce2c640c777277f4e41bcf65eaf3ccc66c5368"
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
