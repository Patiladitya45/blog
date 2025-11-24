<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tech Blog - Home</title>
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
                <li><a href="blog?action=list" class="active">Home</a></li>
                <li><a href="#about">About</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
        </div>
    </nav>

    <main class="container">
        <h2>Latest Blog Posts</h2>
        
        <div class="blog-grid">
            <c:forEach var="post" items="${blogPosts}">
                <article class="blog-card">
                    <div class="card-header">
                        <h3>${post.title}</h3>
                        <span class="date">📅 ${post.date}</span>
                    </div>
                    <div class="card-body">
                        <p>${post.content.substring(0, Math.min(150, post.content.length()))}...</p>
                        <div class="card-meta">
                            <span class="author">✍️ ${post.author}</span>
                        </div>
                    </div>
                    <div class="card-footer">
                        <a href="blog?action=view&id=${post.id}" class="btn">Read More →</a>
                    </div>
                </article>
            </c:forEach>
        </div>
    </main>

    <footer>
        <div class="container">
            <p>&copy; 2025 Tech Blog. Built with Maven, Java & JSP</p>
        </div>
    </footer>
</body>
</html>