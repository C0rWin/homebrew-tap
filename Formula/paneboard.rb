class Paneboard < Formula
  desc "Inbox for the coding agents running in your tmux"
  homepage "https://github.com/C0rWin/paneboard"
  url "https://github.com/C0rWin/paneboard/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "3fac49e640f643c6ba2e0472d875eb4b10feab4b352e95d04c28d6a8a1f614e3"
  license "MIT"
  head "https://github.com/C0rWin/paneboard.git", branch: "main"

  depends_on "go" => :build
  depends_on "tmux"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  def caveats
    <<~EOS
      Add to ~/.tmux.conf:
        bind -n M-a display-popup -E -w 95% -h 90% paneboard ui
        set -ag status-right ' #(paneboard status)'
      Or with TPM: set -g @plugin 'c0rwin/paneboard'
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/paneboard version").strip
    assert_match "display-popup", shell_output("#{bin}/paneboard install-tmux")
  end
end
