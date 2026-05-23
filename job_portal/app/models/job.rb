class Job < ApplicationRecord
  JOB_TYPES = %w[full-time part-time remote].freeze
  STATUSES = %w[open closed].freeze

  belongs_to :user
  has_many :applications, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true
  validates :company, presence: true
  validates :location, presence: true
  validates :job_type, inclusion: { in: JOB_TYPES }, allow_blank: true
  validates :status, inclusion: { in: STATUSES }

  before_validation :set_default_status, on: :create

  scope :opened, -> { where(status: "open") }
  scope :search, lambda { |term|
    next all if term.blank?

    value = "%#{sanitize_sql_like(term.strip)}%"
    where("title ILIKE :value OR company ILIKE :value", value: value)
  }
  scope :by_location, lambda { |location|
    next all if location.blank?

    where("location ILIKE ?", "%#{sanitize_sql_like(location.strip)}%")
  }
  scope :by_job_type, ->(job_type) { job_type.present? ? where(job_type: job_type) : all }

  def applicant_count
    applications.count
  end

  private

  def set_default_status
    self.status ||= "open"
  end
end