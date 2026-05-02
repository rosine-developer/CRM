<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Test</title>
    </head>

    <body>
        <h1>Context Path Test</h1>
        <p>Context Path: <%= request.getContextPath() %>
        </p>
        <p>Context Path (EL): ${pageContext.request.contextPath}</p>
    </body>

    </html>