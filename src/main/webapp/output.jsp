<%@page import="java.sql.*"%>
<%@page import="com.debtanalysis.dao.DashboardDAO"%>

<!DOCTYPE html>
7
<html>

<head>

    <meta charset="UTF-8">

    <title>Query Output</title>

    <link rel="stylesheet" href="css/style.css">

    <style>

        .output-card{

            background:#ffffff;
            border-radius:12px;
            padding:30px;
            box-shadow:0 5px 15px rgba(0,0,0,.08);

        }

        .header{

            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:25px;

        }

        .header h2{

            color:#2563eb;

        }

        .search-box{

            width:300px;
            padding:12px;
            border:1px solid #ccc;
            border-radius:8px;
            outline:none;

        }

        .search-box:focus{

            border-color:#2563eb;

        }

        .checkbox-area{

            background:#f8fafc;
            padding:15px;
            border-radius:8px;
            margin-bottom:20px;

        }

        .checkbox-area label{

            margin-right:18px;
            display:inline-block;
            margin-bottom:10px;
            font-weight:500;

        }

        table{

            width:100%;
            border-collapse:collapse;

        }

        th{

            background:#2563eb;
            color:white;
            padding:14px;

        }

        td{

            padding:12px;
            text-align:center;
            border-bottom:1px solid #ddd;

        }

        tr:nth-child(even){

            background:#f9fafb;

        }

        tr:hover{

            background:#eef4ff;

        }

        .back-btn{

            display:inline-block;
            margin-top:25px;
            padding:12px 24px;
            background:#2563eb;
            color:white;
            text-decoration:none;
            border-radius:8px;

        }

        .back-btn:hover{

            background:#1d4ed8;

        }

    </style>

</head>

<body>

<div class="container">

    <div class="output-card">

        <div class="header">

            <h2>Query Output</h2>

            <input
                    type="text"
                    id="searchInput"
                    class="search-box"
                    placeholder="Search records...">

        </div>

        <%

            String sql=(String)request.getAttribute("sql");

            DashboardDAO dao=new DashboardDAO();

            ResultSet rs=dao.executeQuery(sql);

            if(rs==null){

        %>

        <h3>Query Execution Failed</h3>

        <a href="index.jsp" class="back-btn">
            Back to Dashboard
        </a>
        <%

                return;

            }

            ResultSetMetaData meta=rs.getMetaData();

            int columns=meta.getColumnCount();

        %>

        <div class="checkbox-area">

            <b>Show / Hide Columns</b>

            <br><br>

            <%

                for(int i=1;i<=columns;i++){

            %>

            <label>

                <input
                        type="checkbox"
                        class="columnCheck"
                        data-column="<%=i-1%>"
                        checked>

                <%=meta.getColumnName(i)%>

            </label>

            <%

                }

            %>

        </div>

        <table id="resultTable">

            <thead>

            <tr>

                <%

                    for(int i=1;i<=columns;i++){

                %>

                <th><%=meta.getColumnName(i)%></th>

                <%

                    }

                %>

            </tr>

            </thead>

            <tbody>

            <%

                while(rs.next()){

            %>

            <tr>

                <%

                    for(int i=1;i<=columns;i++){

                %>

                <td><%=rs.getObject(i)%></td>

                <%

                    }

                %>

            </tr>

            <%

                }

            %>

            </tbody>

        </table>

        <a href="index.jsp" class="back-btn">
            Back to Dashboard
        </a>

    </div>

</div>

<script>

    document.addEventListener("DOMContentLoaded",function(){

        const search=document.getElementById("searchInput");

        search.addEventListener("keyup",function(){

            let value=this.value.toLowerCase();

            document.querySelectorAll("#resultTable tbody tr").forEach(function(row){

                row.style.display=row.innerText.toLowerCase().includes(value)?"":"none";

            });

        });

        document.querySelectorAll(".columnCheck").forEach(function(box){

            box.addEventListener("change",function(){

                let col=this.dataset.column;

                document.querySelectorAll("#resultTable tr").forEach(function(row){

                    if(row.children[col]){

                        row.children[col].style.display=box.checked?"":"none";

                    }

                });

            });

        });

    });

</script>

</body>

</html>