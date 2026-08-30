<%@ page import="java.sql.*" %>
<%@ page import="com.debtanalysis.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%!

    // =========================================================
    // COUNTRY FLAG
    // =========================================================

    public String getFlag(String code) {

        if (code == null) return "🌍";

        switch (code.toUpperCase()) {

            case "IND": return "🇮🇳";
            case "USA": return "🇺🇸";
            case "CHN": return "🇨🇳";
            case "JPN": return "🇯🇵";
            case "DEU": return "🇩🇪";
            case "GBR": return "🇬🇧";
            case "FRA": return "🇫🇷";
            case "CAN": return "🇨🇦";
            case "AUS": return "🇦🇺";
            case "BRA": return "🇧🇷";
            case "RUS": return "🇷🇺";
            case "MEX": return "🇲🇽";
            case "ZAF": return "🇿🇦";
            case "ITA": return "🇮🇹";
            case "ESP": return "🇪🇸";
            case "KOR": return "🇰🇷";
            case "IDN": return "🇮🇩";
            case "SAU": return "🇸🇦";
            case "ARG": return "🇦🇷";
            case "TUR": return "🇹🇷";

            default: return "🌍";
        }
    }


    // =========================================================
    // FORMAT DEBT
    // =========================================================

    public String formatDebt(double value) {

        if (value >= 1000000000000.0) {
            return String.format("$%.2f T", value / 1000000000000.0);
        }

        if (value >= 1000000000.0) {
            return String.format("$%.2f B", value / 1000000000.0);
        }

        if (value >= 1000000.0) {
            return String.format("$%.2f M", value / 1000000.0);
        }

        if (value >= 1000.0) {
            return String.format("$%.2f K", value / 1000.0);
        }

        return String.format("$%.2f", value);
    }


    // =========================================================
    // FORMAT GDP
    // =========================================================

    public String formatGDP(double value) {

        if (value >= 1000000000000.0) {
            return String.format("$%.2f T", value / 1000000000000.0);
        }

        if (value >= 1000000000.0) {
            return String.format("$%.2f B", value / 1000000000.0);
        }

        if (value >= 1000000.0) {
            return String.format("$%.2f M", value / 1000000.0);
        }

        return String.format("$%.2f", value);
    }

%>


<%

    // =========================================================
    // SELECTED COUNTRY
    // =========================================================

    String selectedCountryCode =
            request.getParameter("country");

    if (selectedCountryCode == null ||
            selectedCountryCode.trim().isEmpty()) {

        selectedCountryCode = "IND";
    }


    String selectedCountryName = "India";
    String selectedFlag = "🇮🇳";

    double totalDebt = 0;
    int debtRecords = 0;

    String currency = "--";

    double gdpValue = 0;

    int gdpYear = 0;


    Connection connection = null;


    try {

        connection = DBConnection.getConnection();


        if (connection != null) {


            // =================================================
            // GET COUNTRY NAME
            // =================================================

            String countrySQL =
                    "SELECT country_name, country_code " +
                    "FROM countries " +
                    "WHERE country_code = ?";


            PreparedStatement countryPS =
                    connection.prepareStatement(countrySQL);

            countryPS.setString(1, selectedCountryCode);

            ResultSet countryRS =
                    countryPS.executeQuery();


            if (countryRS.next()) {

                selectedCountryName =
                        countryRS.getString("country_name");

                selectedCountryCode =
                        countryRS.getString("country_code");

                selectedFlag =
                        getFlag(selectedCountryCode);
            }


            countryRS.close();
            countryPS.close();


            // =================================================
            // TOTAL DEBT
            // =================================================

            String debtSQL =
                    "SELECT " +
                    "COALESCE(SUM(d.amount_usd),0) AS total_debt, " +
                    "COUNT(d.debt_id) AS debt_records " +
                    "FROM debt_records d " +
                    "JOIN countries c " +
                    "ON d.country_id = c.country_id " +
                    "WHERE c.country_code = ?";


            PreparedStatement debtPS =
                    connection.prepareStatement(debtSQL);

            debtPS.setString(1, selectedCountryCode);

            ResultSet debtRS =
                    debtPS.executeQuery();


            if (debtRS.next()) {

                totalDebt =
                        debtRS.getDouble("total_debt");

                debtRecords =
                        debtRS.getInt("debt_records");
            }


            debtRS.close();
            debtPS.close();


            // =================================================
            // CURRENCY
            // =================================================

            String currencySQL =
                    "SELECT d.currency, COUNT(*) AS frequency " +
                    "FROM debt_records d " +
                    "JOIN countries c " +
                    "ON d.country_id = c.country_id " +
                    "WHERE c.country_code = ? " +
                    "GROUP BY d.currency " +
                    "ORDER BY frequency DESC " +
                    "LIMIT 1";


            PreparedStatement currencyPS =
                    connection.prepareStatement(currencySQL);

            currencyPS.setString(1, selectedCountryCode);

            ResultSet currencyRS =
                    currencyPS.executeQuery();


            if (currencyRS.next()) {

                currency =
                        currencyRS.getString("currency");
            }


            currencyRS.close();
            currencyPS.close();


            // =================================================
            // GDP
            // =================================================

            String gdpSQL =
                    "SELECT g.gdp_value, g.gdp_year " +
                    "FROM gdp g " +
                    "JOIN countries c " +
                    "ON g.country_id = c.country_id " +
                    "WHERE c.country_code = ? " +
                    "ORDER BY g.gdp_year DESC " +
                    "LIMIT 1";


            PreparedStatement gdpPS =
                    connection.prepareStatement(gdpSQL);

            gdpPS.setString(1, selectedCountryCode);

            ResultSet gdpRS =
                    gdpPS.executeQuery();


            if (gdpRS.next()) {

                gdpValue =
                        gdpRS.getDouble("gdp_value");

                gdpYear =
                        gdpRS.getInt("gdp_year");
            }


            gdpRS.close();
            gdpPS.close();

        }


    } catch (Exception e) {

        e.printStackTrace();

    } finally {

        if (connection != null) {

            try {

                connection.close();

            } catch (SQLException e) {

                e.printStackTrace();
            }
        }
    }

%>


<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>International Debt Analysis</title>


    <style>


        /* =====================================================
           GLOBAL
           ===================================================== */

        * {

            margin: 0;

            padding: 0;

            box-sizing: border-box;
        }


        body {

            font-family:
                "Segoe UI",
                Arial,
                sans-serif;

            background: #f4f6fb;

            color: #222;
        }


        /* =====================================================
           HEADER
           ===================================================== */

        .header {

            background:
                linear-gradient(
                    135deg,
                    #1746c7,
                    #5636c9
                );

            color: white;

            padding: 42px 20px;

            text-align: center;

            box-shadow:
                0 4px 15px
                rgba(0,0,0,0.15);
        }


        .header h1 {

            font-size: 44px;

            font-weight: 700;

            letter-spacing: 1px;
        }


        .header p {

            margin-top: 10px;

            font-size: 18px;

            opacity: 0.92;
        }


        /* =====================================================
           MAIN CONTAINER
           ===================================================== */

        .container {

            width: 92%;

            max-width: 1400px;

            margin: 30px auto;
        }


        .section-title {

            font-size: 26px;

            font-weight: 700;

            margin-bottom: 18px;

            color: #1f2937;
        }


        /* =====================================================
           COUNTRY SLIDER
           ===================================================== */

        .country-wrapper {

            position: relative;

            display: flex;

            align-items: center;
        }


        .country-slider {

            display: flex;

            gap: 18px;

            overflow-x: auto;

            scroll-behavior: smooth;

            padding:
                10px 8px 25px;

            scrollbar-width: none;

            width: 100%;
        }


        .country-slider::-webkit-scrollbar {

            display: none;
        }


        .country-card {

            min-width: 220px;

            background: white;

            border-radius: 15px;

            padding: 22px 15px;

            text-align: center;

            box-shadow:
                0 3px 12px
                rgba(0,0,0,0.08);

            cursor: pointer;

            border: 2px solid transparent;

            transition: 0.3s;

            text-decoration: none;

            color: #222;

            display: block;
        }


        .country-card:hover {

            transform:
                translateY(-5px);

            box-shadow:
                0 7px 20px
                rgba(0,0,0,0.15);
        }


        .country-card.active {

            border:
                2px solid #2563eb;

            background: #eff6ff;
        }


        .flag {

            font-size: 55px;

            margin-bottom: 10px;
        }


        .country-name {

            font-size: 18px;

            font-weight: 600;
        }


        .country-code {

            font-size: 14px;

            color: #777;

            margin-top: 6px;
        }


        /* =====================================================
           SLIDER BUTTONS
           ===================================================== */

        .slide-btn {

            position: absolute;

            z-index: 10;

            width: 46px;

            height: 46px;

            border-radius: 50%;

            border: none;

            background: white;

            box-shadow:
                0 3px 12px
                rgba(0,0,0,0.18);

            font-size: 30px;

            cursor: pointer;

            display: flex;

            justify-content: center;

            align-items: center;
        }


        .slide-btn:hover {

            background: #2563eb;

            color: white;
        }


        .left-btn {

            left: -15px;
        }


        .right-btn {

            right: -15px;
        }


        /* =====================================================
           SELECTED COUNTRY
           ===================================================== */

        .selected-country {

            margin-top: 25px;

            background: white;

            border-radius: 17px;

            padding: 30px;

            box-shadow:
                0 4px 15px
                rgba(0,0,0,0.08);
        }


        .selected-header {

            display: flex;

            align-items: center;

            gap: 20px;
        }


        .selected-flag {

            font-size: 68px;
        }


        .selected-header h2 {

            font-size: 32px;

            color: #1d4ed8;
        }


        .selected-header p {

            color: #777;

            margin-top: 5px;

            font-size: 16px;
        }


        /* =====================================================
           STAT CARDS
           ===================================================== */

        .country-stats {

            display: grid;

            grid-template-columns:
                repeat(4, 1fr);

            gap: 18px;

            margin-top: 28px;
        }


        .stat-card {

            background: #f8fafc;

            padding: 25px;

            border-radius: 13px;

            text-align: center;

            border:
                1px solid #e5e7eb;

            min-height: 125px;

            display: flex;

            flex-direction: column;

            justify-content: center;
        }


        .stat-card h3 {

            color: #555;

            font-size: 16px;

            margin-bottom: 12px;
        }


        .stat-card p {

            font-size: 24px;

            font-weight: 700;

            color: #2563eb;
        }


        .stat-year {

            font-size: 12px;

            color: #888;

            margin-top: 5px;
        }


        /* =====================================================
           ANALYSIS
           ===================================================== */

        .analysis-area {

            margin-top: 30px;
        }


        .analysis-section {

            background: white;

            border-radius: 14px;

            margin-bottom: 18px;

            box-shadow:
                0 3px 12px
                rgba(0,0,0,0.07);

            overflow: hidden;
        }


        .analysis-header {

            padding: 23px 25px;

            display: flex;

            justify-content: space-between;

            align-items: center;

            cursor: pointer;

            transition: 0.3s;
        }


        .analysis-header:hover {

            background: #f8fafc;
        }


        .analysis-header h2 {

            font-size: 21px;
        }


        .arrow {

            font-size: 22px;

            transition: 0.3s;
        }


        .analysis-section.open
        .arrow {

            transform:
                rotate(180deg);
        }


        .analysis-content {

            display: none;

            padding:
                0 25px 25px;
        }


        .analysis-section.open
        .analysis-content {

            display: block;
        }


        /* =====================================================
           ANALYSIS CARDS
           ===================================================== */

        .analysis-grid {

            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 15px;
        }


        .analysis-card {

            display: flex;

            justify-content:
                space-between;

            align-items: center;

            gap: 15px;

            padding: 18px;

            border:
                1px solid #e5e7eb;

            border-radius: 10px;

            background: #fafafa;

            transition: 0.3s;
        }


        .analysis-card:hover {

            background: #eff6ff;

            border-color: #2563eb;

            transform:
                translateY(-2px);
        }


        .analysis-card span {

            font-size: 16px;

            font-weight: 600;
        }


        .analysis-buttons {

            display: flex;

            gap: 8px;

            flex-shrink: 0;
        }


        .btn {

            text-decoration: none;

            padding:
                8px 13px;

            border-radius: 7px;

            font-size: 13px;

            font-weight: 600;
        }


        .query-btn {

            color: #7c3aed;

            border:
                1px solid #7c3aed;
        }


        .query-btn:hover {

            background: #7c3aed;

            color: white;
        }


        .output-btn {

            color: #16a34a;

            border:
                1px solid #16a34a;
        }


        .output-btn:hover {

            background: #16a34a;

            color: white;
        }


        /* =====================================================
           FOOTER
           ===================================================== */

        footer {

            margin-top: 40px;

            background: #111827;

            color: white;

            text-align: center;

            padding: 22px;
        }


        /* =====================================================
           RESPONSIVE
           ===================================================== */

        @media (max-width: 900px) {

            .country-stats {

                grid-template-columns:
                    repeat(2, 1fr);
            }


            .analysis-grid {

                grid-template-columns: 1fr;
            }

        }


        @media (max-width: 600px) {

            .header h1 {

                font-size: 30px;
            }


            .country-stats {

                grid-template-columns: 1fr;
            }


            .selected-header h2 {

                font-size: 24px;
            }


            .analysis-card {

                flex-direction: column;

                align-items:
                    flex-start;
            }

        }

    </style>

</head>


<body>


<!-- =========================================================
     HEADER
     ========================================================= -->

<header class="header">

    <h1>
        🌍 International Debt Analysis
    </h1>

    <p>
        Global Debt & Economic Intelligence Dashboard
    </p>

</header>


<div class="container">


<!-- =========================================================
     COUNTRIES
     ========================================================= -->

<h2 class="section-title">

    🌎 Countries

</h2>


<div class="country-wrapper">


    <button class="slide-btn left-btn"
            onclick="slideLeft()">

        ‹

    </button>


    <div class="country-slider"
         id="countrySlider">


<%

    Connection countryConnection = null;

    try {

        countryConnection =
                DBConnection.getConnection();


        if (countryConnection != null) {


            String countriesSQL =
                    "SELECT country_name, country_code " +
                    "FROM countries " +
                    "ORDER BY country_id";


            PreparedStatement countriesPS =
                    countryConnection.prepareStatement(
                        countriesSQL
                    );


            ResultSet countriesRS =
                    countriesPS.executeQuery();


            while (countriesRS.next()) {


                String countryName =
                        countriesRS.getString(
                            "country_name"
                        );


                String countryCode =
                        countriesRS.getString(
                            "country_code"
                        );


                String flag =
                        getFlag(countryCode);


                String activeClass =
                        countryCode.equalsIgnoreCase(
                            selectedCountryCode
                        )
                        ? "active"
                        : "";

%>


        <a class="country-card <%= activeClass %>"
           href="?country=<%= countryCode %>">


            <div class="flag">

                <%= flag %>

            </div>


            <div class="country-name">

                <%= countryName %>

            </div>


            <div class="country-code">

                <%= countryCode %>

            </div>


        </a>


<%

            }


            countriesRS.close();

            countriesPS.close();

        }


    } catch (Exception e) {

        e.printStackTrace();

    } finally {

        if (countryConnection != null) {

            try {

                countryConnection.close();

            } catch (SQLException e) {

                e.printStackTrace();

            }

        }

    }

%>


    </div>


    <button class="slide-btn right-btn"
            onclick="slideRight()">

        ›

    </button>


</div>


<!-- =========================================================
     SELECTED COUNTRY
     ========================================================= -->

<div class="selected-country">


    <div class="selected-header">


        <div class="selected-flag"
             id="selectedFlag">

            <%= selectedFlag %>

        </div>


        <div>


            <h2 id="selectedCountry">

                <%= selectedCountryName %>

            </h2>


            <p id="selectedCode">

                Country Code:
                <%= selectedCountryCode %>

            </p>


        </div>


    </div>


    <!-- =====================================================
         REAL DATABASE DATA
         ===================================================== -->

    <div class="country-stats">


        <!-- TOTAL DEBT -->

        <div class="stat-card">


            <h3>

                Total Debt

            </h3>


            <p>

                <%= formatDebt(totalDebt) %>

            </p>


        </div>


        <!-- DEBT RECORDS -->

        <div class="stat-card">


            <h3>

                Debt Records

            </h3>


            <p>

                <%= debtRecords %>

            </p>


        </div>


        <!-- CURRENCY -->

        <div class="stat-card">


            <h3>

                Currency

            </h3>


            <p>

                <%= currency %>

            </p>


        </div>


        <!-- GDP -->

        <div class="stat-card">


            <h3>

                GDP

            </h3>


            <p>

                <%= formatGDP(gdpValue) %>

            </p>


            <div class="stat-year">

                <%
                    if (gdpYear > 0) {
                %>

                    Year: <%= gdpYear %>

                <%
                    }
                %>

            </div>


        </div>


    </div>


</div>


<!-- =========================================================
     ANALYSIS SECTIONS
     ========================================================= -->

<div class="analysis-area">


<!-- =========================================================
     DEBT ANALYSIS
     ========================================================= -->

<div class="analysis-section open">


    <div class="analysis-header"
         onclick="toggleSection(this)">


        <h2>

            📊 Debt Analysis

        </h2>


        <span class="arrow">

            ▼

        </span>


    </div>


    <div class="analysis-content">


        <div class="analysis-grid">


            <div class="analysis-card">

                <span>
                    Total Debt by Country
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=1"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=1"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Total Debt by Debt Type
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=2"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=2"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Total Debt by Year
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=3"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=3"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Total Debt in USD
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=4"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=4"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Top 5 Countries by Total Debt (USD)
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=5"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=5"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Year with Highest Debt
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=6"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=6"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Debt Records Above $1M USD
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=7"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=7"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


        </div>

    </div>

</div>


<!-- =========================================================
     CURRENCY
     ========================================================= -->

<div class="analysis-section">


    <div class="analysis-header"
         onclick="toggleSection(this)">


        <h2>

            💱 Currency & Exchange Rate

        </h2>


        <span class="arrow">

            ▼

        </span>


    </div>


    <div class="analysis-content">


        <div class="analysis-grid">


            <div class="analysis-card">

                <span>
                    Exchange Rate Comparison for USD vs INR
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=8"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=8"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Exchange Rate Trend (Recent)
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=10"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=10"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Currency Usage Frequency
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=16"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=16"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Countries Using INR Debt
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=17"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=17"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Total Number of Exchange Rate Records
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=18"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=18"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


        </div>

    </div>

</div>


<!-- =========================================================
     GDP
     ========================================================= -->

<div class="analysis-section">


    <div class="analysis-header"
         onclick="toggleSection(this)">


        <h2>

            📈 GDP & Economic Analysis

        </h2>


        <span class="arrow">

            ▼

        </span>


    </div>


    <div class="analysis-content">


        <div class="analysis-grid">


            <div class="analysis-card">

                <span>
                    GDP to Debt Ratio by Country (2021)
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=9"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=9"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Countries with Missing GDP (2021)
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=15"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=15"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Average Debt by Country
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=13"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=13"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


        </div>

    </div>

</div>


<!-- =========================================================
     SUMMARY
     ========================================================= -->

<div class="analysis-section">


    <div class="analysis-header"
         onclick="toggleSection(this)">


        <h2>

            🕒 Recent & Summary Analysis

        </h2>


        <span class="arrow">

            ▼

        </span>


    </div>


    <div class="analysis-content">


        <div class="analysis-grid">


            <div class="analysis-card">

                <span>
                    Recent Debt Entries
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=19"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=19"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Highest Single Debt Record
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=20"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=20"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Count of Debt Records per Country
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=14"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=14"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Frequent Debt Types
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=11"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=11"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


            <div class="analysis-card">

                <span>
                    Countries with Consistent Debt Increase
                </span>

                <div class="analysis-buttons">

                    <a href="query?id=12"
                       class="btn query-btn">

                        Query

                    </a>

                    <a href="output?id=12"
                       class="btn output-btn">

                        Output

                    </a>

                </div>

            </div>


        </div>

    </div>

</div>


</div>


</div>


<!-- =========================================================
     FOOTER
     ========================================================= -->

<footer>

    International Debt Analysis Dashboard © 2026

</footer>


<!-- =========================================================
     JAVASCRIPT
     ========================================================= -->

<script>


    // =========================================================
    // SLIDE LEFT
    // =========================================================

    function slideLeft() {

        document
            .getElementById("countrySlider")
            .scrollBy({

                left: -700,

                behavior: "smooth"

            });

    }


    // =========================================================
    // SLIDE RIGHT
    // =========================================================

    function slideRight() {

        document
            .getElementById("countrySlider")
            .scrollBy({

                left: 700,

                behavior: "smooth"

            });

    }


    // =========================================================
    // OPEN / CLOSE ANALYSIS SECTIONS
    // =========================================================

    function toggleSection(header) {

        const section =
            header.parentElement;

        section.classList.toggle("open");

    }


</script>


</body>

</html>