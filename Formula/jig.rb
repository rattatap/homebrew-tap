# rebuild this w/ latest standards w/ `brew create --go https://github.com/voxpupuli/jig`
# once jig finally gets 75 stars, submit to https://github.com/homebrew/homebrew-core

class Jig < Formula
  desc "A tool for building and publishing Puppet modules"
  homepage "https://github.com/voxpupuli/jig"
  url "https://github.com/voxpupuli/jig/archive/refs/tags/v2.5.1.tar.gz"
  sha256 "0c88b52b20bfdb1fe5180fe140ec31bfa79c31bf2057c4430aae8beda865f5df"
  license "GPL-3.0"

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: "-X github.com/voxpupuli/jig/v2/commands.version=#{version}")
    generate_completions_from_executable(bin/"jig", shell_parameter_format: :cobra)
  end

  test do
    system bin/"jig", "new", "module", "mock-module", "-u", "testbot", "-a", "Test Bot", "-i"
    assert_match '"name": "testbot-mock-module"', File.read("mock-module/metadata.json")
    assert_match version.to_s, shell_output("#{bin}/jig --version")
  end
end
