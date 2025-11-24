<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${post.title} - Tech Blog</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <div class="container">
            <h1>🚀 Tech Blog</h1>
            <p class="tagline">Your daily dose of technology insights</p>
        </div>
    </header>

    <nav>
        <div class="container">
            <ul>
                <li><a href="blog?action=list">Home</a></li>
                <li><a href="#about">About</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
        </div>
    </nav>

    <main class="container">
        <article class="post-detail">
            <div class="post-header">
                <h1>${post.title}</h1>
                <div class="post-meta">
                    <span class="author">✍️ ${post.author}</span>
                    <span class="date">📅 ${post.date}</span>
                </div>
            </div>

            <div class="post-content">
                <p>${post.content}</p>
                
                <div class="post-tags">
                    <span class="tag">Maven</span>
                    <span class="tag">Java</span>
                    <span class="tag">Web Development</span>
                </div>
            </div>

            <div class="post-actions">
                <a href="blog?action=list" class="btn btn-secondary">← Back to All Posts</a>
            </div>
        </article>

        <section class="comments">
            <h3>Comments</h3>
            <div class="comment">
                <p><strong>John Doe</strong> - Great article! Very informative.</p>
            </div>
            <div class="comment">
                <p><strong>Jane Smith</strong> - Thanks for sharing this.</p>
            </div>
        </section>
    </main>

    <footer>
        <div class="container">
            <p>&copy; 2025 Tech Blog. Built with Maven, Java & JSP</p>
        </div>
    </footer>
</body>
</html>