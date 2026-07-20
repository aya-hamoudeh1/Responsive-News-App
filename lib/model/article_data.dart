class Article {
  final String title;
  final String description;
  final String imageUrl;

  Article({
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  static final List<Article> dummyArticles = [
    Article(
      title: "The Future of AI in Software Development",
      description: "How artificial intelligence is changing the way we write code, test applications, and interact with systems. A deep dive into the tools and trends shaping our future.",
      imageUrl: "https://images.unsplash.com/photo-1617040619263-41c5a9ca7521?w=400",
    ),
    Article(
      title: "Flutter 3.41: What's New in the World of App Dev?",
      description: "A comprehensive look at the latest features, performance improvements, and tooling updates in the newest Flutter framework release.",
      imageUrl: "https://images.unsplash.com/photo-1617040619263-41c5a9ca7521?w=400",
    ),
    Article(
      title: "Why Responsive Design is Crucial for User Experience",
      description: "In a world of countless screen sizes, building interfaces that adapt gracefully is no longer an option—it's a necessity. We explore the core principles and benefits.",
      imageUrl: "https://images.unsplash.com/photo-1617040619263-41c5a9ca7521?w=400",
    ),
    Article(
      title: "Exploring the Cosmos: The Next Mars Mission",
      description: "Everything you need to know about the upcoming plans to explore the Red Planet, from the technology behind the rover to the scientific goals of the mission.",
      imageUrl: "https://images.unsplash.com/photo-1466611653911-95081537e5b7?w=400",
    ),
    Article(
      title: "The Remote Work Revolution: Tips for Productivity",
      description: "How to stay focused, maintain a work-life balance, and achieve your goals while working from the comfort of your home.",
      imageUrl: "https://images.unsplash.com/photo-1466611653911-95081537e5b7?w=400",
    ),
    Article(
      title: "Renewable Energy: Solutions for a Sustainable Future",
      description: "A look at the latest breakthroughs in solar, wind, and geothermal energy technologies that are paving the way for a cleaner planet.",
      imageUrl: "https://images.unsplash.com/photo-1466611653911-95081537e5b7?w=400",
    ),
  ];
}
