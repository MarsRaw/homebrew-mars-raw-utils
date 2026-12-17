# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class Marsrawutils < Formula
    desc "Utilities for working with publicly available raw MSL, Mars2020, and InSight images"
    homepage "https://github.com/kmgill/mars-raw-utils"
    url "https://github.com/MarsRaw/mars-raw-utils/releases/download/v0.10.0/mars-raw-utils_homebrew_v0.10.0.tar.gz"
    sha256 "f5e4551aafefce5c8ee00b4d0afd416a97e55530c5eccb987cbe0e47060b2dad"
    version "0.10.0"

    depends_on "rust" => :build

    resource "marsdata" do
      url "https://github.com/MarsRaw/mars-raw-utils/archive/refs/tags/v0.10.0.tar.gz"
      sha256 "f5e4551aafefce5c8ee00b4d0afd416a97e55530c5eccb987cbe0e47060b2dad"
    end

    def install
      (prefix/"data").install resource("marsdata")
      ENV["MARSDATAROOT"] = "#{prefix}/data"
      system "cargo", "install", "--locked", "--root", prefix, "--path", "."
    end
  end
