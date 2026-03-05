require 'rails_helper'

RSpec.describe Category, type: :model do
  describe "validations" do
    it "is valid with a valid name" do
      category = Category.new(name: "Food")
      expect(category).to be_valid
    end

    it "is invalid without a name" do
      category = Category.new(name: nil)
      expect(category).not_to be_valid
      expect(category.errors[:name]).to include("can't be blank")
    end

    it "is invalid with an empty name" do
      category = Category.new(name: "")
      expect(category).not_to be_valid
      expect(category.errors[:name]).to include("can't be blank")
    end

    it "is invalid with a name shorter than 2 characters" do
      category = Category.new(name: "A")
      expect(category).not_to be_valid
      expect(category.errors[:name]).to include("is too short (minimum is 2 characters)")
    end

    it "is invalid with a name longer than 50 characters" do
      category = Category.new(name: "A" * 51)
      expect(category).not_to be_valid
      expect(category.errors[:name]).to include("is too long (maximum is 50 characters)")
    end

    it "is invalid with a duplicate name" do
      Category.create!(name: "Food")
      duplicate = Category.new(name: "Food")
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:name]).to include("has already been taken")
    end

    it "is invalid with a duplicate name (case insensitive)" do
      Category.create!(name: "Food")
      duplicate = Category.new(name: "food")
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:name]).to include("has already been taken")
    end
  end

  describe "scopes" do
    let!(:zebra) { Category.create!(name: "Zebra") }
    let!(:apple) { Category.create!(name: "Apple") }
    let!(:mango) { Category.create!(name: "Mango") }

    describe ".ordered_by_name" do
      it "returns categories in alphabetical order" do
        categories = Category.ordered_by_name
        expect(categories.pluck(:name)).to eq(["Apple", "Mango", "Zebra"])
      end
    end
  end

  describe "associations" do
    it "has many expenses" do
      expect(Category.reflect_on_association(:expenses).macro).to eq(:has_many)
    end

    it "destroys associated expenses when deleted" do
      category = Category.create!(name: "Food")
      Expense.create!(description: "Lunch", amount: 100, category: category, date: Date.today)

      expect { category.destroy }.to change(Expense, :count).by(-1)
    end
  end
end
