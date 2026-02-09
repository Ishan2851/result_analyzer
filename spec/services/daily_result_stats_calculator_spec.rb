require "rails_helper"

RSpec.describe DailyResultStatsCalculator do
  let(:date) { Date.today }

  before do
    Result.create!(
      student_name: "A",
      subject: "Maths",
      marks: 90,
      created_at: date.beginning_of_day + 1.hour
    )

    Result.create!(
      student_name: "B",
      subject: "Maths",
      marks: 40,
      created_at: date.beginning_of_day + 2.hours
    )

    Result.create!(
      student_name: "C",
      subject: "Physics",
      marks: 70,
      created_at: date.beginning_of_day + 3.hours
    )

    Result.create!(
      student_name: "D",
      subject: "Maths",
      marks: 100,
      created_at: date.yesterday.beginning_of_day
    )
  end

  it "creates daily result stats per subject" do
    expect {
      DailyResultStatsCalculator.new(date).call
    }.to change(DailyResultStat, :count).by(2)
  end

  it "calculates correct daily stats" do
    DailyResultStatsCalculator.new(date).call

    maths_stat = DailyResultStat.find_by(subject: "Maths", date: date)
    physics_stat = DailyResultStat.find_by(subject: "Physics", date: date)

    expect(maths_stat.daily_low).to eq(40)
    expect(maths_stat.daily_high).to eq(90)
    expect(maths_stat.result_count).to eq(2)

    expect(physics_stat.daily_low).to eq(70)
    expect(physics_stat.daily_high).to eq(70)
    expect(physics_stat.result_count).to eq(1)
  end

  it "does not create duplicate stats when run multiple times" do
    calculator = DailyResultStatsCalculator.new(date)

    calculator.call
    calculator.call

    expect(DailyResultStat.count).to eq(2)
  end
end
