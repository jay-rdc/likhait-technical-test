require 'rails_helper'

RSpec.describe Expense, type: :model do
  describe 'validations' do
    it 'is valid with a date in the past or today' do
      expense = Expense.new(date: Date.today)
      expense.valid?
      expect(expense.errors[:date]).to be_empty

      expense.date = Date.yesterday
      expense.valid?
      expect(expense.errors[:date]).to be_empty
    end

    it 'is invalid with a date in the future' do
      expense = Expense.new(date: Date.tomorrow)
      expense.valid?
      expect(expense.errors[:date]).to include("can't be in the future")
    end
  end
end
