class TodosController < ApplicationController
  before_action :authorize_request
  before_action :set_todo, only: [:show, :update, :destroy]

  # GET /todos
  # Επιστρέφει όλα τα todos του συνδεδεμένου χρήστη
  def index
    @todos = current_user.todos
    # puts "DEBUG: Found #{@todos.count} todos for user #{current_user.id}" # για debugging
    render json: @todos.to_json(include: :items), status: :ok
  end

  # POST /todos
  # Δημιουργία νέου todo
  def create
    @todo = current_user.todos.create!(todo_params)
    render json: @todo, status: :created
  end

  # GET /todos/:id
  # Εμφάνιση συγκεκριμένου todo με τα items του
  def show
    render json: @todo.to_json(include: :items), status: :ok
  end

  # PUT /todos/:id
  # Ενημέρωση todo (title)
  def update
    @todo.update!(todo_params)
    render json: @todo, status: :ok
  end

  # DELETE /todos/:id
  # Διαγραφή todo - διαγράφονται και τα items αυτόματα (cascade)
  def destroy
    @todo.destroy
    render json: {}, status: :no_content
  end

  private

  def todo_params
    # TODO: προσθήκη επιπλέον πεδίων αν χρειαστεί
    params.permit(:title)
  end

  def set_todo
    @todo = current_user.todos.find(params[:id])
  end
end
