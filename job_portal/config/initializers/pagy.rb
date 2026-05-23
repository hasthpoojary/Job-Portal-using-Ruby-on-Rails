# Pagy v43+ freezes DEFAULT, so we silence the redefinition warning
ActiveSupport::Deprecation.silence do
  silence_warnings do
    Pagy::DEFAULT = Pagy::DEFAULT.dup.merge(limit: 12).freeze
  end
end