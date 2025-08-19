class TasksController < ApplicationController
  def create
    @task = Task.new(task_params)
    @task.completed = false
    @task.deleted   = false
    respond_to do |format|
    if @task.save
      format.html { render :index }  # ไม่ redirect ไปไหน จะอยู่หน้าปัจจุบัน
    else
      format.html { render :index, alert: "Save failed" }
    end
    end
  end

  private
    def task_params
      params.require(:task).permit(:title)
    end
end
