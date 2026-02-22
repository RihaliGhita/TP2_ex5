<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
  <title>Liste des Noms</title>
</head>
<body>
  <h2>Ajouter un nom</h2>

<form method="post">
    Nom :
    <input type="text" name="nom" required>
    <input type="submit" value="Ajouter">
</form>

<hr>

<%
    // Récupérer la liste depuis la session
    ArrayList<String> liste = (ArrayList<String>) session.getAttribute("listeNoms");

    // Si la liste n'existe pas, on la crée
    if (liste == null) {
        liste = new ArrayList<>();
        session.setAttribute("listeNoms", liste);
    }

    // Récupérer le nouveau nom
    String nom = request.getParameter("nom");

    // Si un nom est soumis, on l'ajoute
    if (nom != null && !nom.trim().isEmpty()) {
        liste.add(nom);
    }
%>

<h3> Liste des noms :</h3>

<ul>
    <c:forEach var="n" items="${sessionScope.listeNoms}">
        <li><c:out value="${n}" /></li>
    </c:forEach>
</ul>


</body>
</html>