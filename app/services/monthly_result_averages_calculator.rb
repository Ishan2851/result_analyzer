class MonthlyResultAveragesCalculator
  def initialize(date = Date.today)
    @date = date
  end

  def call
    return unless MonthlyCalculationDateChecker.run_today?(@date)

    subjects.each do |subject|
      calculate_for_subject(subject)
    end
  end

  private

  def subjects
    DailyResultStat.distinct.pluck(:subject)
  end

  def calculate_for_subject(subject)
    stats = DailyResultStat
              .where(subject: subject)
              .where("date < ?", @date)
              .order(date: :desc)

    selected_stats = []
    total_count = 0

    stats.each do |stat|
      selected_stats << stat
      total_count += stat.result_count

      break if selected_stats.size >= 5 && total_count >= 200
    end

    return if selected_stats.empty?

    MonthlyResultAverage.create!(
      subject: subject,
      calculation_date: @date,
      average_daily_high: average_of(selected_stats, :daily_high),
      average_daily_low: average_of(selected_stats, :daily_low),
      total_result_count: total_count
    )
  end

  def average_of(stats, field)
    stats.sum { |s| s.public_send(field) } / stats.size.to_f
  end
end
