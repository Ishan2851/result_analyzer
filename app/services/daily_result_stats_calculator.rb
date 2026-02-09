class DailyResultStatsCalculator
  def initialize(date = Date.today)
    @date = date
  end

  def call
    results_for_day.group_by(&:subject).each do |subject, results|
      marks = results.map(&:marks)

      stat = DailyResultStat.find_or_initialize_by(
        date: @date,
        subject: subject
      )

      stat.daily_low = marks.min
      stat.daily_high = marks.max
      stat.result_count = marks.count

      stat.save!
    end
  end

  private

  def results_for_day
    Result.where( created_at: @date.beginning_of_day..@date.end_of_day )
  end
end
