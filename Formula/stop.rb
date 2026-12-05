class Stop < Formula
  desc "Top for Slurm: your jobs, their logs, and free CPUs and GPUs per partition"
  homepage "https://github.com/nikhilweee/stop"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/nikhilweee/stop/releases/download/v#{version}/stop-macos-arm64"
      sha256 "6fe1049b63d07eb2184fceec21d4296b486d9558d37458f90b20333d0c15c6c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nikhilweee/stop/releases/download/v#{version}/stop-linux-x86_64"
      sha256 "82777258972725695524275e6f91db35b68320d2708dbb932e82638099d57fa3"
    end

    on_arm do
      url "https://github.com/nikhilweee/stop/releases/download/v#{version}/stop-linux-aarch64"
      sha256 "405b1952ba9297bb80110e572a46136aca655694a7be9b76c5711abb541e4144"
    end
  end

  def install
    bin.install Dir["stop-*"].first => "stop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stop --version")
  end
end
