class JobPolicy < Struct.new(:user, :record)
  def index?
    true
  end

  def show?
    true
  end

  def new?
    employer_or_admin?
  end

  def create?
    employer_or_admin?
  end

  def edit?
    owner_or_admin?
  end

  def update?
    owner_or_admin?
  end

  def destroy?
    owner_or_admin?
  end

  def applications?
    owner_or_admin?
  end

  private

  def owner_or_admin?
    admin? || owns_job?
  end

  def owns_job?
    user.present? && record.respond_to?(:user_id) && record.user_id == user.id
  end

  def employer_or_admin?
    admin? || user&.employer?
  end

  def admin?
    user&.admin?
  end
end