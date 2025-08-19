require 'rails_helper'

RSpec.describe "Homepage", type: :request do
  describe "POST /" do
    it "creates a new task and renders index" do
      expect(Task.count).to eq(8)  # ตอนนี้มี 8 task อยู่แล้ว

      post "/", params: { task: { title: "New task" } }

      expect(Task.count).to eq(9)
      expect(Task.last.title).to eq("New task")
      expect(response).to have_http_status(:ok)
      expect(response.body).to include('data-testid="add-task-btn"')
      expect(response.body).to include("New task")
    end
  end
end
