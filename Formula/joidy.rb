class Joidy < Formula
  desc "Personal knowledge management with gamification"
  homepage "https://github.com/Axel-DaMage/joidy"
  license "GPL-3.0-only"
  depends_on "docker"
  depends_on "docker-compose"

  on_macos do
    url "https://github.com/Axel-DaMage/joidy/archive/refs/tags/v2.6.1.tar.gz"
    sha256 "a520feea0f256cf38214a14202068705287e5844277dc80413092c052c573185"
  end

  on_linux do
    url "https://github.com/Axel-DaMage/joidy/archive/refs/tags/v2.6.1.tar.gz"
    sha256 "a520feea0f256cf38214a14202068705287e5844277dc80413092c052c573185"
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
