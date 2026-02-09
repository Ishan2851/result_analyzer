require "rails_helper"

RSpec.describe MonthlyResultAveragesCalculator do
  let(:calculation_date) { Date.new(2026, 2, 16) } 

  before do
    allow(MonthlyCalculationDateChecker)
      .to receive(:run_today?)
      .with(calculation_date)
      .and_return(true)

    5.times do |i|
      DailyResultStat.create!(
        subject: "Maths",
        date: calculation_date - (i + 1).days,
        daily_low: 40 + i,
        daily_high: 80 + i,
        result_count: 50
      )
    end
  end

  it "creates a monthly result average for the subject" do
    expect {
      MonthlyResultAveragesCalculator.new(calculation_date).call
    }.to change(MonthlyResultAverage, :count).by(1)
  end

  it "calculates correct averages and total result count" do
    MonthlyResultAveragesCalculator.new(calculation_date).call

    record = MonthlyResultAverage.last

    expect(record.subject).to eq("Maths")
    expect(record.total_result_count).to eq(250)
    expect(record.average_daily_low).to be_between(40, 44)
    expect(record.average_daily_high).to be_between(80, 84)
  end

  it "does not run when today is not the calculation day" do
    allow(MonthlyCalculationDateChecker)
      .to receive(:run_today?)
      .and_return(false)

    expect {
      MonthlyResultAveragesCalculator.new(calculation_date).call
    }.not_to change(MonthlyResultAverage, :count)
  end
end
