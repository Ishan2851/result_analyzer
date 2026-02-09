class MonthlyCalculationDateChecker
  def self.run_today?(date = Date.today)
    third_wednesday = third_wednesday_of_month(date)
    monday_of_that_week = third_wednesday.beginning_of_week(:monday)

    date == monday_of_that_week
  end

  def self.third_wednesday_of_month(date)
    first_day = date.beginning_of_month

    wednesdays = (first_day..first_day.end_of_month).select do |d|
      d.wednesday?
    end

    wednesdays[2]
  end
end
