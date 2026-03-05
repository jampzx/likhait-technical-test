require 'rails_helper'

RSpec.describe Expense, type: :model do
  let(:category) { Category.create!(name: "Food") }

  describe "validations" do
    it "is valid with valid attributes" do
      expense = Expense.new(
        description: "Lunch",
        amount: 100.00,
        category: category,
        date: Date.today
      )
      expect(expense).to be_valid
    end

    it "is invalid without a description" do
      expense = Expense.new(description: nil, amount: 100.00, category: category, date: Date.today)
      expect(expense).not_to be_valid
      expect(expense.errors[:description]).to include("can't be blank")
    end

    it "is invalid without an amount" do
      expense = Expense.new(description: "Lunch", amount: nil, category: category, date: Date.today)
      expect(expense).not_to be_valid
      expect(expense.errors[:amount]).to include("can't be blank")
    end

    it "is invalid with a negative amount" do
      expense = Expense.new(description: "Lunch", amount: -50.00, category: category, date: Date.today)
      expect(expense).not_to be_valid
      expect(expense.errors[:amount]).to include("must be greater than 0")
    end

    it "is invalid with zero amount" do
      expense = Expense.new(description: "Lunch", amount: 0, category: category, date: Date.today)
      expect(expense).not_to be_valid
      expect(expense.errors[:amount]).to include("must be greater than 0")
    end

    it "is invalid without a date" do
      expense = Expense.new(description: "Lunch", amount: 100.00, category: category, date: nil)
      expect(expense).not_to be_valid
      expect(expense.errors[:date]).to include("can't be blank")
    end

    it "is invalid with a future date" do
      expense = Expense.new(description: "Lunch", amount: 100.00, category: category, date: Date.tomorrow)
      expect(expense).not_to be_valid
      expect(expense.errors[:date]).to include("cannot be in the future")
    end

    it "is valid with today's date" do
      expense = Expense.new(description: "Lunch", amount: 100.00, category: category, date: Date.today)
      expect(expense).to be_valid
    end

    it "is valid with a past date" do
      expense = Expense.new(description: "Lunch", amount: 100.00, category: category, date: Date.yesterday)
      expect(expense).to be_valid
    end
  end

  describe "associations" do
    it "belongs to a category" do
      expect(Expense.reflect_on_association(:category).macro).to eq(:belongs_to)
    end
  end
end
