class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.30.0"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "be22d4e0ba623a42b3679f352a7919afc1711265e942a1eab340bd9531c8ca24"
    MAC_AMD_SHA = "afafc66c54fe083053ed3a39a19ac168c9791df671549a2a7eb6f9e232588898"
    LINUX_ARM_SHA = "fd3f080975b6904ec2dfc247c7582794ea06b899e98a9c5549bb86c4d01fb98f"
    LINUX_AMD_SHA = "e1c3803e103148b45f98b0d492063ffa29ad9bcdf3ec70530e79fb6704ffbbb8"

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
