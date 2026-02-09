module Api
  module V1
    class ResultsController < ApplicationController
      skip_forgery_protection only: :create

      def create
        result = Result.new(result_params)

        if result.save
          render json: { message: "Result created successfully" }, status: :created
        else
          render json: { errors: result.errors.full_messages }, status: :unprocessable_content
        end
      end

      private

      def result_params
        params.permit(:student_name, :subject, :marks)
      end
    end
  end
end
