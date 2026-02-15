class TodosController < ApplicationController
  before_action :authorize_request
  before_action :set_todo, only: [:show, :update, :destroy]

  # GET /todos
  def index
    @todos = current_user.todos
    render json: @todos.to_json(include: :items), status: :ok
  end

  # POST /todos
  def create
    @todo = current_user.todos.create!(todo_params)
    render json: @todo, status: :created
  end

  # GET /todos/:id
  def show
    render json: @todo.to_json(include: :items), status: :ok
  end

  # PUT /todos/:id
  def update
    @todo.update!(todo_params)
    render json: @todo, status: :ok
  end

  # DELETE /todos/:id
  def destroy
    @todo.destroy
    render json: {}, status: :no_content
  end

  private

  def todo_params
    params.permit(:title)
  end

  def set_todo
    @todo = current_user.todos.find(params[:id])
  end
end
