require 'rails_helper'

RSpec.describe "Results API", type: :request do
  describe "POST /api/v1/results" do
    let(:valid_params) do
      {
        student_name: "Aman",
        subject: "Maths",
        marks: 85
      }
    end

    it "creates a result with valid params" do
      expect {
        post "/api/v1/results", params: valid_params
      }.to change(Result, :count).by(1)

      expect(response).to have_http_status(:created)
    end

    it "returns error when params are missing" do
      post "/api/v1/results", params: { student_name: "Aman" }

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
