require "spec"
require "../src/ara5301"

describe Ara5301 do
  it "identifies itself in three languages" do
    Ara5301.summary("en").should contain("ARA 5301")
    Ara5301.summary("pt").should contain("ARA 5301")
    Ara5301.summary("es").should contain("ARA 5301")
  end

  it "has ideas in EN, PT and ES" do
    Ara5301::IDEAS.size.should eq(4)
    Ara5301::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5301.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5301::Task.new("a", true), Ara5301::Task.new("b")]
    Ara5301.tasks_done(tasks).should eq(1)
    guests = [Ara5301::Guest.new("Ana", 1, true), Ara5301::Guest.new("Bob", 2)]
    Ara5301.confirmed_count(guests).should eq(1)
    Ara5301.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5301.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5301::Moment.new("20:00", "toast"), Ara5301::Moment.new("19:00", "arrival")]
    Ara5301.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5301.search_ideas("", "en").size.should eq(4)
    Ara5301.privacy_note("en").should contain("device")
    Ara5301.privacy_note("pt").should contain("aparelho")
    Ara5301.privacy_note("es").should contain("dispositivo")
  end
end
