class Link < ApplicationRecord
  belongs_to :user

  validates :original_url, presence: true, format: URI::regexp(%w[http https])
  validates :short_code, uniqueness: true
  before_validation :generate_short_code, on: :create
  before_create :initialize_clicks

  def generate_short_code
    self.short_code = SecureRandom.alphanumeric(8) if short_code.blank?
  end

  private

  def initialize_clicks
    self.clicks_count ||= 0
  end
end
