class SectionsController < ApplicationController
  add_breadcrumb "Home", :root_path
  add_breadcrumb "Sections", :sections_path

  before_action :set_section, only: %i[ show edit update destroy ]

  allow_unauthenticated_access only: %i[index show]
  
  def students
    @section = Section.find(params[:id])
    @students = @section.students
  end
  
  # GET /sections or /sections.json
  def index
    @pagy, @sections = pagy(:offset, Section.order(:name), limit: 10)
    @q = Section.ransack(params[:q])
    @pagy, @sections = pagy(:offset, @q.result.order(:name), limit: 10)
  end

  def export_pdf
  require "prawn/table"

  rows = [["Name", "Room", "Teacher", "Timeslot"]] +
         Section.all.map { |s| [s.name, s.room, s.subject.teacher.name, s.timeslot] }
    
  pdf = Prawn::Document.new
  pdf.text "Sections", size: 20, style: :bold
  pdf.table(rows, header: true)
  send_data pdf.render, filename: "sections.pdf",
            type: "application/pdf", disposition: "inline"
  end

  def export_excel
    package = Axlsx::Package.new
    package.workbook.add_worksheet(name: "Sections") do |sheet|
      sheet.add_row %w[Name Room Teacher Timeslot]
      Section.find_each { |s| sheet.add_row [s.name, s.room, s.subject.teacher.name, s.timeslot] 
    }
    end
  send_data package.to_stream.read, filename: "sections.xlsx"
  end

  # GET /sections/1 or /sections/1.json
  def show
    add_breadcrumb @section.name 
  end

  # GET /sections/new
  def new
    @section = Section.new
  end

  # GET /sections/1/edit
  def edit
  end

  # POST /sections or /sections.json
  def create
    @section = Section.new(section_params)

    respond_to do |format|
      if @section.save
        format.html { redirect_to @section, notice: "Section was successfully created." }
        format.json { render :show, status: :created, location: @section }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @section.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /sections/1 or /sections/1.json
  def update
    respond_to do |format|
      if @section.update(section_params)
        format.html { redirect_to @section, notice: "Section was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @section }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @section.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /sections/1 or /sections/1.json
  def destroy
    @section.destroy!

    respond_to do |format|
      format.html { redirect_to sections_path, notice: "Section was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_section
      @section = Section.friendly.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def section_params
      params.expect(section: [ :name, :room, :timeslot, :subject_id ])
    end
end
