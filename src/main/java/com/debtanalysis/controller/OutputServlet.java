package com.debtanalysis.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/output")
public class OutputServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        String sql = "";

        switch (id) {

            case "1":
                sql = "SELECT c.country_name,SUM(d.amount_usd) total_debt FROM debt_records d JOIN countries c ON d.country_id=c.country_id GROUP BY c.country_name ORDER BY total_debt DESC";
                break;

            case "2":
                sql = "SELECT dt.debt_type_name, " +
                        "SUM(d.amount_usd) AS total_debt " +
                        "FROM debt_records d " +
                        "INNER JOIN debt_types dt " +
                        "ON d.debt_type_id = dt.debt_type_id " +
                        "GROUP BY dt.debt_type_name";
                break;

            case "3":
                sql = "SELECT debt_year,SUM(amount_usd) total_debt FROM debt_records GROUP BY debt_year";
                break;

            case "4":
                sql = "SELECT SUM(amount_usd) total_debt FROM debt_records";
                break;

            case "5":
                sql = "SELECT c.country_name,SUM(amount_usd) total_debt FROM debt_records d JOIN countries c ON c.country_id=d.country_id GROUP BY c.country_name ORDER BY total_debt DESC LIMIT 5";
                break;

            case "6":
                sql = "SELECT debt_year,SUM(amount_usd) total_debt FROM debt_records GROUP BY debt_year ORDER BY total_debt DESC LIMIT 1";
                break;

            case "7":
                sql = "SELECT * FROM debt_records WHERE amount_usd>1000000";
                break;

            case "8":
                sql = "SELECT * FROM exchange_rates WHERE currency IN('USD','INR')";
                break;

            case "9":
                sql = "SELECT * FROM gdp";
                break;

            case "10":
                sql = "SELECT rate_id, currency, rate_to_usd, updated_date " +
                        "FROM exchange_rates " +
                        "ORDER BY updated_date DESC";
                break;

            case "11":
                sql = "SELECT debt_type_id,COUNT(*) total FROM debt_records GROUP BY debt_type_id";
                break;

            case "12":
                sql = "SELECT * FROM debt_records ORDER BY country_id,debt_year";
                break;

            case "13":
                sql = "SELECT country_id,AVG(amount_usd) average_debt FROM debt_records GROUP BY country_id";
                break;

            case "14":
                sql = "SELECT country_id,COUNT(*) total_records FROM debt_records GROUP BY country_id";
                break;

            case "15":
                sql = "SELECT * FROM gdp WHERE gdp_value IS NULL";
                break;

            case "16":
                sql = "SELECT currency,COUNT(*) frequency FROM debt_records GROUP BY currency";
                break;

            case "17":
                sql = "SELECT * FROM debt_records WHERE currency='INR'";
                break;

            case "18":
                sql = "SELECT COUNT(*) total_exchange_rates FROM exchange_rates";
                break;

            case "19":
                sql = "SELECT * FROM debt_records ORDER BY debt_year DESC LIMIT 10";
                break;

            case "20":
                sql = "SELECT * FROM debt_records ORDER BY amount_usd DESC LIMIT 1";
                break;
        }

        request.setAttribute("sql", sql);

        request.getRequestDispatcher("output.jsp").forward(request, response);
    }
}