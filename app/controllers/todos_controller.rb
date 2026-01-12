class TodosController < ApplicationController
  before_action :require_login

  def index
    @todos = current_user.todos
    @todo  = Todo.new
  end

  def create
  @todo = current_user.todos.build(todo_params)

  if @todo.save
    redirect_to todos_path, notice: "Todo created successfully"
  else
    @todos = current_user.todos.where.not(id: nil)
    render :index, status: :unprocessable_entity
  end
end

  def toggle
    @todo = current_user.todos.find(params[:id])
    @todo.update(completed: !@todo.completed)
    redirect_to todos_path,notice: "Todo completed successfully"
  end  

  def destroy
    @todo = current_user.todos.find(params[:id])
    @todo.destroy
    redirect_to todos_path,alert: "Todo deleted Successfully"
  end

  private

  def todo_params
    params.require(:todo).permit(:title)
  end
end
