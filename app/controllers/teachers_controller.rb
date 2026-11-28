class TeachersController < ApplicationController
  add_breadcrumb "Home", :root_path
  add_breadcrumb "Teachers", :teachers_path
  before_action :set_teacher, only: %i[ show edit update destroy ]

  allow_unauthenticated_access only: %i[index show]
  
  # GET /teachers or /teachers.json
  def index
    @pagy, @teachers = pagy(:offset, Teacher.order(:name), limit: 10)
    @q = Teacher.ransack(params[:q])
    @pagy, @teachers = pagy(:offset, @q.result.order(:name), limit: 10)
  end

  def export_pdf
    require "prawn/table"

    rows = [["Name", "Email", "Specialization"]] +
         Teacher.all.map { |t| [t.name, t.email, t.specialization] }

    pdf = Prawn::Document.new
    pdf.text "Teachers", size: 20, style: :bold
    pdf.table(rows, header: true)
    send_data pdf.render, filename: "teachers.pdf",
              type: "application/pdf", disposition: "inline"
  end

  def export_excel
      package = Axlsx::Package.new
      package.workbook.add_worksheet(name: "teachers") do |sheet|
        sheet.add_row %w[Name Email Specialization]
        Teacher.find_each { |t| sheet.add_row [t.name, t.email, t.specialization]
      }
      end
    send_data package.to_stream.read, filename: "teachers.xlsx"
    end

  # GET /teachers/1 or /teachers/1.json
  def show
    add_breadcrumb @teacher.name
  end

  # GET /teachers/new
  def new
    @teacher = Teacher.new
  end

  # GET /teachers/1/edit
  def edit
  end

  # POST /teachers or /teachers.json
  def create
    @teacher = Teacher.new(teacher_params)

    respond_to do |format|
      if @teacher.save
        format.html { redirect_to @teacher, notice: "Teacher was successfully created." }
        format.json { render :show, status: :created, location: @teacher }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @teacher.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /teachers/1 or /teachers/1.json
  def update
    respond_to do |format|
      if @teacher.update(teacher_params)
        format.html { redirect_to @teacher, notice: "Teacher was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @teacher }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @teacher.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /teachers/1 or /teachers/1.json
  def destroy
    @teacher.destroy!

    respond_to do |format|
      format.html { redirect_to teachers_path, notice: "Teacher was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_teacher
      @teacher = Teacher.friendly.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def teacher_params
      params.expect(teacher: [ :name, :email, :specialization, :department_id ])
    end
end
