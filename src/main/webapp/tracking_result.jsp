<%@ page language="java" import="com.complaint.model.Complaint" %>
<%
   Complaint c = (Complaint) request.getAttribute("comp");
%>

<h2>Complaint Tracking Details</h2>

<p><b>Tracking ID:</b> <%= c.getTracking_id() %></p>
<p><b>Complaint Text:</b> <%= c.getComplaint_text() %></p>
<p><b>Status:</b> <%= c.getStatus() %></p>

<form action="DownloadPDFServlet" method="get">
    <input type="hidden" name="tid" value="<%= c.getTracking_id() %>">
    <button type="submit">Download PDF Receipt</button>
</form>
