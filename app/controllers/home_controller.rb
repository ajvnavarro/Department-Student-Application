class HomeController < ApplicationController
  def index
    @department_count = Department.count
    @student_count    = Student.count
    @teacher_count    = Teacher.count
    @subject_count    = Subject.count
    @section_count    = Section.count
    @laboratory_count = Laboratory.count
    @classlist_count  = Classlist.count

    @teachers = Teacher.order(:name).limit(6)
  end
end