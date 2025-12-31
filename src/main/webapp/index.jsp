<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Redirection automatique vers le dashboard
    response.sendRedirect(request.getContextPath() + "/dashboard");
%>
