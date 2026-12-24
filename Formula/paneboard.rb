class Paneboard < Formula
  desc "Inbox for the coding agents running in your tmux"
  homepage "https://github.com/C0rWin/paneboard"
  url "https://github.com/C0rWin/paneboard/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "439ed4cabc1330ee2685ff0526968cec48a81725889810f2b955f1b70b900c73"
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
