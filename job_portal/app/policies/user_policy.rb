class UserPolicy < Struct.new(:user, :record)
  def show?
    authenticated?
  end

  def admin?
    user&.admin?
  end

  def employer?
    user&.employer?
  end

  def candidate?
    user&.candidate?
  end

  private

  def authenticated?
    user.present?
  end
end