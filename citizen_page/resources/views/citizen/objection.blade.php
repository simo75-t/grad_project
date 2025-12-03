<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Submit Objection</title>
    <link rel="stylesheet" href="{{ asset('citizen/style.css') }}">
</head>
<body>

<div class="container glass">

    <h2>Violation Details</h2>

    <!-- Violation Info -->
    <div id="violationDetails" class="result-card">
        <!-- Will be filled by JS -->
    </div>

    <h2 style="margin-top: 25px;">Submit an Objection</h2>

    <form id="objectionForm" enctype="multipart/form-data">
        <input type="hidden" id="violationId">

        <label>Reason for objection:</label>
        <textarea id="reason" required placeholder="Describe why you are objecting"></textarea>

        <label>Upload evidence (images/videos):</label>
        <input type="file" id="media" multiple>

        <button type="submit">Send Objection</button>
    </form>

    <div id="responseMessage"></div>

</div>

<script src="{{ asset('citizen/script.js') }}"></script>
</body>
</html>
