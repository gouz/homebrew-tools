class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.26.4"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "19d7eb45d444e656204e40f9292c49ca5acb86a23247c95228208c0ac315481a"
    MAC_AMD_SHA = "6d13cd352e0cc3345578a977deb1ea0c35a7ce1b44e8d5ac34c2581ba5b6b722"
    LINUX_ARM_SHA = "a1270a8aa284d36e46c8dacffb0d1e22d782db513ffbcf30b67d4e91bcb199e1"
    LINUX_AMD_SHA = "2e8758a8dd193b188560a26be9a5cac3b46e0f2c27e1ad9d0ce0b79019030070"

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
