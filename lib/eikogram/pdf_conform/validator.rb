# frozen_string_literal: true

module Eikogram
  module PdfConform
    # Dispatches a document to the profile's rule set and adapts the result
    # to the lens_core diagnostics v1 report.
    module Validator
      # The profile families the lens dispatches. Profiles without
      # +default_level+ take no level.
      PROFILES = {
        pdf_a: { module: :PdfA, default_level: :a2b },
        pdf_x: { module: :PdfX, default_level: :x4 },
        pdf_ua: { module: :PdfUA },
        pdf_vt: { module: :PdfVT, default_level: :vt1 },
        pdf_2_af: { module: :Pdf2AF },
        pades: { module: :Pades, default_level: :"B-B" },
        ltv: { module: :Ltv },
        tagged_pdf: { module: :TaggedPdf },
        structure_elements: { module: :StructureElements },
        pdf_a4_deep: { module: :PdfA4Deep },
        pdf_ua2_deep: { module: :PdfUA2Deep },
        pdf_ua_tagging_deep: { module: :PdfUATaggingDeep },
      }.freeze

      class << self
        def call(input, profile:, level: nil, timestamp: nil)
          spec = PROFILES.fetch(profile) { raise unknown_profile(profile) }
          result = validate_profile(profile, spec, document_for(input), level)
          LensReport.call(result, timestamp: timestamp)
        end

        # The internal validation result (ValidationResult) for one profile.
        def check(input, profile:, level: nil)
          spec = PROFILES.fetch(profile) { raise unknown_profile(profile) }
          validate_profile(profile, spec, document_for(input), level)
        end

        private

        def validate_profile(profile, spec, document, level)
          validator = PdfConform.const_get(spec.fetch(:module))
          return validator.validate(document) if !spec.key?(:default_level) &&
                                                 level.nil?

          unless spec.key?(:default_level)
            raise ArgumentError,
                  "profile #{profile.inspect} takes no level, " \
                  "got #{level.inspect}"
          end

          validator.validate(document,
                             level: level || spec.fetch(:default_level))
        end

        def document_for(input)
          case input
          when Eikogram::Pdf::Document then input
          when Pathname then Eikogram::Pdf.parse(input.binread)
          else Eikogram::Pdf.parse(input.to_s)
          end
        end

        def unknown_profile(profile)
          ArgumentError.new(
            "unknown profile #{profile.inspect}; expected one of " \
            "#{PROFILES.keys.join(', ')}",
          )
        end
      end
    end
  end
end
