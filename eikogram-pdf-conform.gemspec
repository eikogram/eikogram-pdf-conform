# frozen_string_literal: true

require_relative "lib/eikogram/pdf_conform/version"

all_files_in_git = Dir.chdir(File.expand_path(__dir__)) do
  `git ls-files -z`.split("\x0")
end

Gem::Specification.new do |spec|
  spec.name = "eikogram-pdf-conform"
  spec.version = Eikogram::PdfConform::VERSION
  spec.authors = ["Ribose Inc."]
  spec.email = ["open.source@ribose.com"]

  spec.summary = "PDF conformance lens: PDF/A, PDF/X, PDF/UA, PAdES profiles."
  spec.description = <<~HEREDOC
    Eikogram::PdfConform is the standalone conformance lens for PDF. It
    validates a document against the PDF conformance profiles (PDF/A, PDF/X,
    PDF/UA, PDF/VT, PDF 2.0 AF, PAdES, LTV, Tagged PDF and structure
    elements) over the typed Eikogram::Pdf model, and renders the findings
    as lens_core diagnostics v1.
  HEREDOC
  spec.homepage = "https://github.com/eikogram/eikogram-pdf-conform"
  spec.license = "BSD-3-Clause"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.adoc"
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = all_files_in_git
    .reject { |f| f.match(%r{\A(?:test|features|bin|\.)/}) }

  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "eikogram-pdf", "~> 0.8"
  spec.add_dependency "lens_core", "~> 0.1"
end
