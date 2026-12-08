class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.27.0"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "70adaa99ec9764767dae5e74b24d4a66c352c5387c1c54756dcd0f8873c30cdf"
    MAC_AMD_SHA = "29cd6bea99e7f9fa4caab260329698cc981de582c763757f654ddd11f4deec46"
    LINUX_ARM_SHA = "f2bac5793e1d7a56f17b2cf44461a3e7c9876d3647ecee471ee73822f03e13f6"
    LINUX_AMD_SHA = "7bc738c8223deea0db485eae542a43e0830eebffbb49d0ee4fae1dca00555784"

    on_macos do
        on_arm do
            @@file_name = "slidesk_mac"
            sha256 MAC_ARM_SHA
        end
        on_intel do
            @@file_name = "slidesk_mac_intel"
            sha256 MAC_AMD_SHA
        end
    end
    on_linux do
        on_arm do
            @@file_name = "slidesk_linux-arm"
            sha256 LINUX_ARM_SHA
        end
        on_intel do
            @@file_name = "slidesk_linux-amd"
            sha256 LINUX_AMD_SHA
        end
    end

    url "#{BASE_URL}/#{@@file_name}.tar.gz"

    def install
        bin.install "#{@@file_name}" => "slidesk"
    end
end
