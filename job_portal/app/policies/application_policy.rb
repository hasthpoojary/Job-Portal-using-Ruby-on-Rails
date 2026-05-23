class ApplicationPolicy < Struct.new(:user, :record)
  def new?
    candidate_or_admin?
  end

  def create?
    candidate_or_admin?
  end

  def index?
    admin? || employer_owns_job?
  end

  def update?
    admin? || employer_owns_job?
  end

  private

  def candidate_or_admin?
    admin? || user&.candidate?
  end

  def employer_owns_job?
    return false unless user&.employer?

    application = record.respond_to?(:job) ? record : record.class.new
    job = application.respond_to?(:job) ? application.job : nil
    job.present? && job.user_id == user.id
  end

  def admin?
    user&.admin?
  end
end