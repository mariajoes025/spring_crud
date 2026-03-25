<html>
<head>
<style>
body{
background: linear-gradient(135deg, #667eea 0%, #764ba2 25%, #f093fb 50%, #feca57 75%, #48c6ef 100%);
background-attachment: fixed;
min-height: 100vh;
font-family: Arial, sans-serif;
margin: 0;
padding: 20px;
}

h1 {
color: #fff;
text-shadow: 3px 3px 6px rgba(0,0,0,0.3);
font-size: 3em;
margin: 30px 0;
animation: glow 2s ease-in-out infinite alternate;
}

@keyframes glow {
from { text-shadow: 3px 3px 6px rgba(0,0,0,0.3), 0 0 10px #fff; }
to { text-shadow: 3px 3px 6px rgba(0,0,0,0.3), 0 0 20px #fff, 0 0 30px #ff00de; }
}

button {
background: linear-gradient(45deg, #f093fb, #f5576c);
border: none;
border-radius: 25px;
padding: 5px;
margin: 10px;
box-shadow: 0 4px 15px rgba(0,0,0,0.2);
transition: all 0.3s ease;
cursor: pointer;
}

button:hover {
transform: translateY(-5px) scale(1.05);
box-shadow: 0 6px 25px rgba(0,0,0,0.3);
background: linear-gradient(45deg, #4facfe, #00f2fe);
}

button a {
text-decoration: none;
display: block;
padding: 15px 30px;
}

button h2 {
margin: 0;
color: white;
font-size: 1.2em;
text-shadow: 1px 1px 2px rgba(0,0,0,0.2);
}

button:nth-child(2) { background: linear-gradient(45deg, #fa709a, #fee140); }
button:nth-child(4) { background: linear-gradient(45deg, #30cfd0, #330867); }
button:nth-child(6) { background: linear-gradient(45deg, #a8edea, #fed6e3); }
button:nth-child(8) { background: linear-gradient(45deg, #ff9a9e, #fecfef); }
button:nth-child(10) { background: linear-gradient(45deg, #ffecd2, #fcb69f); }

button:nth-child(2):hover { background: linear-gradient(45deg, #fee140, #fa709a); }
button:nth-child(4):hover { background: linear-gradient(45deg, #330867, #30cfd0); }
button:nth-child(6):hover { background: linear-gradient(45deg, #fed6e3, #a8edea); }
button:nth-child(8):hover { background: linear-gradient(45deg, #fecfef, #ff9a9e); }
button:nth-child(10):hover { background: linear-gradient(45deg, #fcb69f, #ffecd2); }

div[align="center"] {
background: rgba(255, 255, 255, 0.1);
backdrop-filter: blur(10px);
border-radius: 30px;
padding: 40px;
margin: 20px auto;
max-width: 600px;
box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
border: 1px solid rgba(255, 255, 255, 0.3);
}
</style>
</head>
<body>  
<div align="center">
<h1><%= "welcome to library!" %></h1>
<button><a href="insert.jsp"><h2><b> Add a new Book</b></h2></a></button><br><br>
<button><a href="fall"><h2><b>View all Books </b></h2></a></button><br><br>
<button><a href="dall"><h2><b>Delete all Books</b></h2></a></button><br><br>
<button><a href="fetchbyid.jsp"><h2><b>Fetch book by ID</b></h2></a></button><br><br>
<button><a href="deletebyid.jsp"><h2><b>Delete book by ID</b></h2></a></button><br><br>
</div>
</body>
</html>
