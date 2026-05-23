require "stringio"

def seeded_resume
	StringIO.new("%PDF-1.4\n1 0 obj\n<<>>\nendobj\ntrailer\n<<>>\n%%EOF")
end

admin = User.find_or_initialize_by(email: "admin@portal.com") do |user|
	user.name = "Portal Admin"
	user.role = "admin"
	user.password = "password123"
	user.password_confirmation = "password123"
end
admin.save!

employers = [
	{ name: "Acme Tech", email: "employer1@portal.com", company_name: "Acme Tech" },
	{ name: "Northwind Careers", email: "employer2@portal.com", company_name: "Northwind" },
	{ name: "Globex Hiring", email: "employer3@portal.com", company_name: "Globex" }
].map do |attributes|
	user = User.find_or_initialize_by(email: attributes[:email]) do |record|
		record.name = attributes[:name]
		record.role = "employer"
		record.company_name = attributes[:company_name]
		record.password = "password123"
		record.password_confirmation = "password123"
	end
	user.save!
	user
end

candidates = [
	["Ava Stone", "candidate1@portal.com"],
	["Liam Brooks", "candidate2@portal.com"],
	["Maya Patel", "candidate3@portal.com"],
	["Noah Kim", "candidate4@portal.com"],
	["Sophia Chen", "candidate5@portal.com"]
].map do |name, email|
	user = User.find_or_initialize_by(email: email) do |record|
		record.name = name
		record.role = "candidate"
		record.password = "password123"
		record.password_confirmation = "password123"
	end
	user.save!
	user
end

jobs = [
	{ title: "Senior Ruby on Rails Developer", company: "Acme Tech", location: "New York, NY", salary: "$120k - $145k", job_type: "full-time", user: employers[0], description: "Build and maintain core portal features with Ruby on Rails, PostgreSQL, and Bootstrap." },
	{ title: "Frontend Engineer", company: "Acme Tech", location: "Remote", salary: "$105k - $130k", job_type: "remote", user: employers[0], description: "Deliver polished interfaces and improve user experience across the portal." },
	{ title: "Product Designer", company: "Northwind", location: "Chicago, IL", salary: "$95k - $120k", job_type: "full-time", user: employers[1], description: "Craft clear, high-conversion product experiences for job seekers and employers." },
	{ title: "Technical Recruiter", company: "Northwind", location: "Remote", salary: "$75k - $95k", job_type: "part-time", user: employers[1], description: "Source candidates and manage pipeline quality for active roles." },
	{ title: "Platform Engineer", company: "Globex", location: "Austin, TX", salary: "$125k - $155k", job_type: "full-time", user: employers[2], description: "Scale platform services and improve reliability for the hiring workflow." },
	{ title: "Customer Success Manager", company: "Globex", location: "Miami, FL", salary: "$80k - $100k", job_type: "full-time", user: employers[2], description: "Support customer onboarding and retention for SaaS products." },
	{ title: "Data Analyst", company: "Acme Tech", location: "Remote", salary: "$90k - $110k", job_type: "remote", user: employers[0], description: "Analyze candidate funnel metrics and product engagement data." },
	{ title: "QA Engineer", company: "Northwind", location: "Denver, CO", salary: "$85k - $105k", job_type: "full-time", user: employers[1], description: "Automate testing across the portal and maintain release confidence." },
	{ title: "DevOps Engineer", company: "Globex", location: "Seattle, WA", salary: "$130k - $160k", job_type: "full-time", user: employers[2], description: "Own deployment pipelines, infrastructure automation, and monitoring." },
	{ title: "Support Specialist", company: "Acme Tech", location: "Remote", salary: "$60k - $72k", job_type: "part-time", user: employers[0], description: "Help users resolve issues and improve onboarding support workflows." }
].map do |attributes|
	job = Job.find_or_initialize_by(title: attributes[:title], user: attributes[:user]) do |record|
		record.company = attributes[:company]
		record.location = attributes[:location]
		record.salary = attributes[:salary]
		record.job_type = attributes[:job_type]
		record.status = "open"
		record.description = attributes[:description]
	end
	job.save!
	job
end

application_seed_data = [
	[candidates[0], jobs[0], "I would like to bring strong Rails experience and a product mindset to this role.", "pending"],
	[candidates[1], jobs[0], "My background in backend development and APIs fits the responsibilities well.", "reviewed"],
	[candidates[2], jobs[1], "I enjoy crafting polished frontends and have worked extensively with Bootstrap.", "accepted"],
	[candidates[3], jobs[2], "I design user-centered products and collaborate closely with engineering teams.", "pending"],
	[candidates[4], jobs[2], "This role aligns with my product design background and research experience.", "reviewed"],
	[candidates[0], jobs[3], "Recruiting and process improvement are strengths I can bring to your team.", "pending"],
	[candidates[1], jobs[4], "I have experience with cloud platforms and infrastructure automation.", "accepted"],
	[candidates[2], jobs[5], "Supporting customers and ensuring high satisfaction is a good fit for me.", "reviewed"],
	[candidates[3], jobs[6], "I enjoy analyzing funnels, dashboards, and product usage patterns.", "pending"],
	[candidates[4], jobs[7], "I have built test automation and enjoy improving release quality.", "rejected"],
	[candidates[0], jobs[8], "Infrastructure engineering and observability are strong areas for me.", "reviewed"],
	[candidates[1], jobs[9], "I am comfortable supporting users and resolving issues quickly.", "accepted"],
	[candidates[2], jobs[3], "I can contribute to sourcing and candidate experience improvements.", "pending"],
	[candidates[3], jobs[5], "Customer success allows me to combine empathy with process discipline.", "reviewed"],
	[candidates[4], jobs[6], "I have led analytics work that helped teams make better product decisions.", "pending"]
]

application_seed_data.each do |candidate, job, cover_letter, status|
	application = Application.find_or_initialize_by(user: candidate, job: job) do |record|
		record.cover_letter = cover_letter
		record.status = status
	end

	application.cover_letter = cover_letter
	application.status = status
	next if application.resume.attached?

	application.resume.attach(
		io: seeded_resume,
		filename: "resume.pdf",
		content_type: "application/pdf"
	)

	application.save!
end

puts "Seeded portal data: 1 admin, #{employers.size} employers, #{candidates.size} candidates, #{jobs.size} jobs, #{application_seed_data.size} applications."
