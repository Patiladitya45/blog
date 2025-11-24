package com.blog.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/blog")
public class BlogServlet extends HttpServlet {
    
    private List<BlogPost> blogPosts;

    @Override
    public void init() throws ServletException {
        // Initialize with sample blog posts
        blogPosts = new ArrayList<>();
        blogPosts.add(new BlogPost(1, "Introduction to Maven", 
            "Maven is a powerful build automation tool used primarily for Java projects. " +
            "It simplifies the build process and manages dependencies efficiently.", 
            "Admin", "2025-01-15"));
        blogPosts.add(new BlogPost(2, "Building Web Applications", 
            "Learn how to build modern web applications using Java, HTML, CSS, and Maven. " +
            "This guide covers project structure, dependencies, and deployment.", 
            "Developer", "2025-01-20"));
        blogPosts.add(new BlogPost(3, "DevOps Best Practices", 
            "Implementing CI/CD pipelines with Jenkins and Maven for automated builds and deployments. " +
            "Increase productivity and reduce deployment errors.", 
            "DevOps Engineer", "2025-01-22"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null || action.equals("list")) {
            // Display all blog posts
            request.setAttribute("blogPosts", blogPosts);
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        } else if (action.equals("view")) {
            // View single blog post
            int id = Integer.parseInt(request.getParameter("id"));
            BlogPost post = getBlogPostById(id);
            request.setAttribute("post", post);
            request.getRequestDispatcher("/post.jsp").forward(request, response);
        }
    }

    private BlogPost getBlogPostById(int id) {
        for (BlogPost post : blogPosts) {
            if (post.getId() == id) {
                return post;
            }
        }
        return null;
    }

    // Inner class for BlogPost
    public static class BlogPost {
        private int id;
        private String title;
        private String content;
        private String author;
        private String date;

        public BlogPost(int id, String title, String content, String author, String date) {
            this.id = id;
            this.title = title;
            this.content = content;
            this.author = author;
            this.date = date;
        }

        public int getId() { return id; }
        public String getTitle() { return title; }
        public String getContent() { return content; }
        public String getAuthor() { return author; }
        public String getDate() { return date; }
    }
}