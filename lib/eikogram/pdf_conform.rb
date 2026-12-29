# frozen_string_literal: true

require "eikogram/pdf"
require "eikogram/pdf_conform/version"

module Eikogram
  # The standalone PDF conformance lens: the PDF-based conformance profiles
  # (PDF/A, PDF/X, PDF/UA, PDF/VT, PDF 2.0 AF, PAdES, LTV, Tagged PDF and
  # structure elements) over the typed Eikogram::Pdf model, rendered as
  # lens_core diagnostics v1.
  #
  # The lens is a read-only view over the PDF model: it accepts a parsed
  # +Eikogram::Pdf::Document+ or PDF bytes and runs the profile's rule set
  # against it; it never modifies the document.
  module PdfConform
    # Raised when the lens cannot produce a report (lens_core missing).
    class Error < StandardError; end

    autoload :Rule, "eikogram/pdf_conform/rule"
    autoload :RuleSet, "eikogram/pdf_conform/rule"
    autoload :Violation, "eikogram/pdf_conform/rule"
    autoload :ValidationResult, "eikogram/pdf_conform/rule"
    autoload :PdfA, "eikogram/pdf_conform/pdf_a"
    autoload :PdfA4Deep, "eikogram/pdf_conform/pdf_a4_deep"
    autoload :PdfUA, "eikogram/pdf_conform/pdf_ua"
    autoload :PdfUA2Deep, "eikogram/pdf_conform/pdf_ua2_deep"
    autoload :PdfUATaggingDeep, "eikogram/pdf_conform/pdf_ua_tagging_deep"
    autoload :PdfX, "eikogram/pdf_conform/pdf_x"
    autoload :PdfVT, "eikogram/pdf_conform/pdf_vt"
    autoload :Pdf2AF, "eikogram/pdf_conform/pdf_2_af"
    autoload :Pades, "eikogram/pdf_conform/pades"
    autoload :Ltv, "eikogram/pdf_conform/ltv"
    autoload :TaggedPdf, "eikogram/pdf_conform/tagged_pdf"
    autoload :StructureElements, "eikogram/pdf_conform/structure_elements"
    autoload :VeraPdfBridge, "eikogram/pdf_conform/verapdf_bridge"
    autoload :Validator, "eikogram/pdf_conform/validator"
    autoload :LensReport, "eikogram/pdf_conform/lens_report"
    autoload :LensCitations, "eikogram/pdf_conform/lens_citations"

    class << self
      # Validate a PDF document against a conformance profile and return a
      # +LensCore::Report+.
      #
      # +input+ is an +Eikogram::Pdf::Document+, a Pathname, or PDF bytes.
      # +profile+ names the profile family (+:pdf_a+, +:pdf_x+, +:pdf_ua+,
      # +:pdf_vt+, +:pdf_2_af+, +:pades+, +:ltv+, +:tagged_pdf+,
      # +:structure_elements+, +:pdf_a4_deep+, +:pdf_ua2_deep+,
      # +:pdf_ua_tagging_deep+); +level+ selects the level within a profile
      # family that has levels. +timestamp+ is caller-supplied and never
      # defaulted.
      def validate(input, profile:, level: nil, timestamp: nil)
        Validator.call(input, profile: profile, level: level,
                              timestamp: timestamp)
      end
    end
  end
end
