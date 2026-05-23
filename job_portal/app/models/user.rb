class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable, :trackable

  enum :role, {
    admin: "admin",
    employer: "employer",
    candidate: "candidate"
  }

  has_many :jobs, dependent: :destroy
  has_many :applications, dependent: :destroy

  validates :name, presence: true
  validates :role, presence: true, inclusion: { in: roles.keys }
  validates :company_name, presence: true, if: :employer?

  before_validation :set_default_role, on: :create

  private

  def set_default_role
    self.role ||= "candidate"
  end
end