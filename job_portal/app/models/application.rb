class Application < ApplicationRecord
  STATUSES = %w[pending reviewed accepted rejected].freeze

  belongs_to :user
  belongs_to :job
  has_one_attached :resume

  validates :cover_letter, presence: true
  validates :status, inclusion: { in: STATUSES }
  validates :user_id, uniqueness: { scope: :job_id, message: "has already applied to this job" }
  validates :resume, presence: true

  validate :resume_format_and_size

  before_validation :set_default_status, on: :create

  scope :recent, -> { order(created_at: :desc) }

  def resume_name
    return unless resume.attached?

    resume.filename.to_s
  end

  private

  def set_default_status
    self.status ||= "pending"
  end

  def resume_format_and_size
    return unless resume.attached?

    acceptable_types = ["application/pdf", "application/msword", "application/vnd.openxmlformats-officedocument.wordprocessingml.document"]
    unless acceptable_types.include?(resume.blob.content_type) || resume.filename.extension&.downcase.in?(%w[pdf doc docx])
      errors.add(:resume, "must be a PDF, DOC, or DOCX file")
    end

    if resume.blob.byte_size > 5.megabytes
      errors.add(:resume, "must be smaller than 5 MB")
    end
  end
end