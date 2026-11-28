class SubjectsController < ApplicationController
  add_breadcrumb "Home", :root_path
  add_breadcrumb "Subjects", :subjects_path

  before_action :set_subject, only: %i[ show edit update destroy ]

  allow_unauthenticated_access only: %i[index show]
  
  # GET /subjects or /subjects.json
  def index
    @pagy, @subjects = pagy(:offset, Subject.order(:name), limit: 10)
    @q = Subject.ransack(params[:q])
    @pagy, @subjects = pagy(:offset, @q.result.order(:name), limit: 10)
  end

  def export_pdf
    require "prawn/table"

    rows = [["Name", "Teacher", "No of Units"]] +
         Subject.all.map { |s| [s.name, s.teacher.name, s.number_of_units] }

    pdf = Prawn::Document.new
    pdf.text "Subjects", size: 20, style: :bold
    pdf.table(rows, header: true)
    send_data pdf.render, filename: "subjects.pdf",
              type: "application/pdf", disposition: "inline"
  end

  def export_excel
    package = Axlsx::Package.new
    package.workbook.add_worksheet(name: "Subjects") do |sheet|
      sheet.add_row %w[Name Teacher No_of_Units]
      Subject.find_each { |s| sheet.add_row [s.name, s.teacher.name, s.number_of_units]
    }
    end
  send_data package.to_stream.read, filename: "subjects.xlsx"
  end

  # GET /subjects/1 or /subjects/1.json
  def show
    add_breadcrumb @subject.name
  end

  # GET /subjects/new
  def new
    @subject = Subject.new
  end

  # GET /subjects/1/edit
  def edit
  end

  # POST /subjects or /subjects.json
  def create
    teacher = Teacher.find_by(id: params[:from_teacher])
    @subject = Subject.new(subject_params)

    respond_to do |format|
      if @subject.save
        format.html { redirect_to teacher || @subject, notice: "Subject was successfully created." }
        format.json { render :show, status: :created, location: @subject }
      else
        format.html do
          if teacher
            redirect_to teacher, alert: @subject.errors.full_messages.to_sentence, status: :see_other
          else
            render :new, status: :unprocessable_content
          end
        end
        format.json { render json: @subject.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /subjects/1 or /subjects/1.json
  def update
    respond_to do |format|
      if @subject.update(subject_params)
        format.html { redirect_to @subject, notice: "Subject was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @subject }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @subject.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /subjects/1 or /subjects/1.json
  def destroy
    teacher = Teacher.find_by(id: params[:from_teacher])
    @subject.destroy!

    respond_to do |format|
      format.html { redirect_to teacher || subjects_path, notice: "Subject was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_subject
      @subject = Subject.friendly.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def subject_params
      params.expect(subject: [ :name, :teacher_id ])
    end
end
