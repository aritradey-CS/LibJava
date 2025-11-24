<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - Online Bookstore</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <header>
            <nav>
                <a href="index.jsp" class="logo">BookStore</a>
                <ul class="nav-links">
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="register.jsp">Register</a></li>
                </ul>
            </nav>
        </header>

        <div class="container">
            <div class="form-container">
                <h2 style="text-align: center; margin-bottom: 1.5rem;">Login</h2>

                <% if (request.getAttribute("error") !=null) { %>
                    <div class="error-message">
                        <%= request.getAttribute("error") %>
                    </div>
                    <% } %>

                        <% if (request.getParameter("registered") !=null) { %>
                            <div class="success-message">
                                Registration successful! Please login.
                            </div>
                            <% } %>

                                <% if (request.getParameter("logout") !=null) { %>
                                    <div class="success-message">
                                        You have been logged out successfully.
                                    </div>
                                    <% } %>

                                        <form action="login" method="post">
                                            <div class="form-group">
                                                <label for="email">Email</label>
                                                <input type="email" id="email" name="email" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="password">Password</label>
                                                <input type="password" id="password" name="password" required>
                                            </div>
                                            <button type="submit" class="btn" style="width: 100%;">Login</button>
                                        </form>
                                        <p style="text-align: center; margin-top: 1rem;">
                                            Don't have an account? <a href="register.jsp">Register here</a>
                                        </p>
            </div>
        </div>
    </body>

    </html>