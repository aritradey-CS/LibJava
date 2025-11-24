<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.bookstore.model.User" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Online Bookstore</title>
            <link rel="stylesheet" href="css/style.css">
        </head>

        <body>
            <header>
                <nav>
                    <a href="index.jsp" class="logo">BookStore</a>
                    <ul class="nav-links">
                        <li><a href="index.jsp">Home</a></li>
                        <li><a href="books">Browse Books</a></li>
                        <% User user=(User) session.getAttribute("user"); if (user !=null) { %>
                            <li><span>Welcome, <%= user.getEmail() %></span></li>
                            <li><a href="logout">Logout</a></li>
                            <% } else { %>
                                <li><a href="login.jsp">Login</a></li>
                                <li><a href="register.jsp">Register</a></li>
                                <% } %>
                    </ul>
                </nav>
            </header>

            <div class="hero">
                <div class="container">
                    <h1>Welcome to the Online Bookstore</h1>
                    <p>Discover your next favorite book with us.</p>
                    <a href="books" class="btn">Browse Collection</a>
                </div>
            </div>

            <div class="container">
                <h2 style="text-align: center; margin-bottom: 2rem;">Featured Books</h2>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 2rem;">
                    <!-- Placeholder for books, will be dynamic later -->
                    <div
                        style="background: white; padding: 1rem; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
                        <h3>Effective Java</h3>
                        <p>Joshua Bloch</p>
                        <p style="color: var(--accent-color); font-weight: bold;">$45.00</p>
                        <button class="btn" style="width: 100%; margin-top: 1rem;">Add to Cart</button>
                    </div>
                    <div
                        style="background: white; padding: 1rem; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
                        <h3>Clean Code</h3>
                        <p>Robert C. Martin</p>
                        <p style="color: var(--accent-color); font-weight: bold;">$40.00</p>
                        <button class="btn" style="width: 100%; margin-top: 1rem;">Add to Cart</button>
                    </div>
                    <div
                        style="background: white; padding: 1rem; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
                        <h3>Head First Java</h3>
                        <p>Kathy Sierra</p>
                        <p style="color: var(--accent-color); font-weight: bold;">$35.00</p>
                        <button class="btn" style="width: 100%; margin-top: 1rem;">Add to Cart</button>
                    </div>
                </div>
            </div>

            <footer class="footer">
                <div class="container">
                    <p>&copy; 2025 Online Bookstore. All rights reserved.</p>
                </div>
            </footer>
        </body>

        </html>