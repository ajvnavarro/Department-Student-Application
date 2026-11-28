class DepartmentsController < ApplicationController
  add_breadcrumb "Home", :root_path
  add_breadcrumb "Departments", :departments_path
  before_action :set_department, only: %i[ show edit update destroy ]
  
  allow_unauthenticated_access only: %i[index show]

  # GET /departments or /departments.json
  def index
    @pagy, @departments = pagy(:offset, Department.order(:name), limit: 10)
    @q = Department.ransack(params[:q])
    @pagy, @departments = pagy(:offset, @q.result.order(:name), limit: 10)
  end

  def export_pdf
    require "prawn/table"

    rows = [["Name", "Location"]] +
         Department.all.map { |d| [d.name, d.location] }
    
    pdf = Prawn::Document.new
    pdf.text "Departments", size: 20, style: :bold
    pdf.table(rows, header: true)
    send_data pdf.render, filename: "departments.pdf",
              type: "application/pdf", disposition: "inline"
  end

  def export_excel
    package = Axlsx::Package.new
    package.workbook.add_worksheet(name: "Departments") do |sheet|
      sheet.add_row %w[Name Location]
      Department.find_each { |d| sheet.add_row [d.name, d.locaion] 
    }
    end
  send_data package.to_stream.read, filename: "departments.xlsx"
  end

  # GET /departments/1 or /departments/1.json
  def show
    add_breadcrumb @department.name 
  end

  # GET /departments/new
  def new
    @department = Department.new
  end

  # GET /departments/1/edit
  def edit
  end

  # POST /departments or /departments.json
  def create
    @department = Department.new(department_params)

    respond_to do |format|
      if @department.save
        format.html { redirect_to @department, notice: "Department was successfully created." }
        format.json { render :show, status: :created, location: @department }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @department.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /departments/1 or /departments/1.json
  def update
    respond_to do |format|
      if @department.update(department_params)
        format.html { redirect_to @department, notice: "Department was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @department }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @department.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /departments/1 or /departments/1.json
  def destroy
    @department.destroy!

    respond_to do |format|
      format.html { redirect_to departments_path, notice: "Department was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_department
      @department = Department.friendly.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def department_params
      params.expect(department: [ :name, :location ])
    end
end
