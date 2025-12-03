<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Traffic Violations</title>
    <link rel="stylesheet" href="{{ asset('citizen/style.css') }}">
</head>
<body>

<div class="container glass">
    <h2>Search for Traffic Violations</h2>

    <div class="search-box">
        <input type="text" id="plateInput" placeholder="Enter vehicle plate number">
        <button onclick="searchViolations()">Search</button>
    </div>

    <div id="results"></div>
</div>

<script src="{{ asset('citizen/script.js') }}"></script>
</body>
</html>
