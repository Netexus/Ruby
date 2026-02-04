# db/seeds.rb
require 'faker'

puts "Cleaning database..."
Comment.destroy_all
Post.destroy_all
Category.destroy_all

puts "Creating categories..."
category_names = ["Technology", "Movies & Series", "Gaming", "Lifestyle", "Science"]
categories = category_names.map do |name|
  Category.create!(name: name)
end

puts "Creating posts..."
15.times do
  # Combining hacker phrases and quotes for the body
  body_parts = [
    Faker::Hacker.say_something_smart,
    Faker::Quote.yoda,
    Faker::Quote.famous_last_words,
    Faker::Hacker.say_something_smart
  ]
  
  post = Post.create!(
    title: Faker::Book.unique.title,
    body: body_parts.join(" "),
    author: Faker::Name.name,
    category: categories.sample
  )

  puts "Creating comments for post: #{post.title}..."
  rand(2..5).times do
    Comment.create!(
      author_name: Faker::Name.name,
      content: (Faker::TvShows::StargateSg1.quote rescue Faker::Quote.most_interesting_man_in_the_world),
      post: post
    )
  end
end

puts "Seed finished! Created #{Category.count} categories, #{Post.count} posts, and #{Comment.count} comments."