cpe = Department.find_or_create_by!(name: "Computer Engineering") do |d|
  d.location = "Engineering Building"
end
ece = Department.find_or_create_by!(name: "Electronics Engineering") do |d|
  d.location = "Science Building"
end

teachers = [
  ["Ada Lovelace",  "ada@example.com",   "Algorithms",       cpe],
  ["Alan Turing",   "alan@example.com",  "Computation",      cpe],
  ["Grace Hopper",  "grace@example.com", "Programming",      cpe],
  ["Nikola Tesla",  "nikola@example.com","Power Systems",    ece],
  ["Isaac Newton",  "isaac@example.com", "Physics",          ece],
  ["Karla Perez",  "karla@example.com",   "Data Structures", cpe]
].map do |name, email, spec, dept|
  Teacher.find_or_create_by!(name: name) do |t|
    t.email = email
    t.specialization = spec
    t.department = dept
  end
end

subjects = teachers.each_with_index.map do |t, i|
  Subject.find_or_create_by!(name: ["Database Systems", "Digital Logic", "Software Design", "Circuits", "Science", "OOP"][i]) do |s|
    s.teacher = t
  end
end

sections = subjects.map do |s|
  Section.find_or_create_by!(name: "GO31", subject: s) do |sec|
    sec.room = "Room 101"
    sec.timeslot = "MWF 9:00-10:00"
  end
end

40.times do |i|
  student = Student.find_or_create_by!(name: "Student #{i + 1}") do |st|
    st.year_level = (i % 4) + 1
    st.program = "BS Computer Engineering"
    st.department = cpe
  end
  sections.each { |sec| Classlist.find_or_create_by!(student: student, section: sec) }
end