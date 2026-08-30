<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>SQL Query</title>

    <link rel="stylesheet" href="css/style.css">

    <style>

        .query-card{

            background:#ffffff;
            padding:30px;
            border-radius:12px;
            box-shadow:0 4px 12px rgba(0,0,0,.1);

        }

        .query-title{

            text-align:center;
            color:#1d4ed8;
            font-size:30px;
            margin-bottom:25px;

        }

        pre{

            background:#f8fafc;
            padding:20px;
            border-left:5px solid #2563eb;
            border-radius:8px;
            font-size:16px;
            white-space:pre-wrap;
            word-break:break-word;
            line-height:1.8;

        }

        .button-group{

            margin-top:30px;

            display:flex;

            justify-content:center;

            gap:20px;

        }

        .btn{

            text-decoration:none;

            padding:12px 25px;

            border-radius:8px;

            font-weight:bold;

            transition:.3s;

        }

        .output{

            border:2px solid #16a34a;

            color:#16a34a;

        }

        .output:hover{

            background:#16a34a;

            color:white;

        }

        .back{

            border:2px solid #2563eb;

            color:#2563eb;

        }

        .back:hover{

            background:#2563eb;

            color:white;

        }

    </style>

</head>

<body>

<div class="container">

    <div class="query-card">

        <div class="query-title">

            SQL Query

        </div>

        <pre>

            ${sql}

        </pre>

        <div class="button-group">

            <a href="output?id=${param.id}" class="btn output">

                📊 View Output

            </a>

            <a href="index.jsp" class="btn back">
                Back to Dashboard
            </a>

        </div>

    </div>

</div>

</body>

</html>