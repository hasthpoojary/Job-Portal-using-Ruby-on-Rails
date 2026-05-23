module ApplicationHelper
	def flash_class(type)
		case type.to_sym
		when :notice
			"alert alert-success"
		when :alert, :error
			"alert alert-danger"
		else
			"alert alert-info"
		end
	end

	def role_badge_class(role)
		case role.to_s
		when "admin"
			"bg-dark"
		when "employer"
			"bg-primary"
		else
			"bg-success"
		end
	end

	def job_status_badge_class(status)
		status.to_s == "closed" ? "bg-secondary" : "bg-success"
	end

	def application_status_badge_class(status)
		case status.to_s
		when "accepted"
			"bg-success"
		when "rejected"
			"bg-danger"
		when "reviewed"
			"bg-primary"
		else
			"bg-warning text-dark"
		end
	end
end
