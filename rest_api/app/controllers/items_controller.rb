class ItemsController < ApplicationController
  before_action :authorize_request
  before_action :set_todo
  before_action :set_todo_item, only: [:show, :update, :destroy]

  # GET /todos/:todo_id/items/:id
  # Επιστροφή συγκεκριμένου item
  def show
    render json: @item, status: :ok
  end

  # POST /todos/:todo_id/items
  # Δημιουργία νέου item σε ένα todo
  def create
    @item = @todo.items.create!(item_params)
    render json: @item, status: :created
  end

  # PUT /todos/:todo_id/items/:id
  # Update item - αλλαγή name ή done status
  def update
    @item.update!(item_params)
    render json: @item, status: :ok
  end

  # DELETE /todos/:todo_id/items/:id
  def destroy
    @item.destroy
    render json: {}, status: :no_content
  end

  private

  def item_params
    # Επιτρέπουμε name και done
    params.permit(:name, :done)
  end

  def set_todo
    # Βρίσκουμε το todo που ανήκει στον χρήστη
    @todo = current_user.todos.find(params[:todo_id])
  end

  def set_todo_item
    @item = @todo.items.find(params[:id])
  end
end
