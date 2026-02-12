<!-- Description:
This XSLT file transforms the hotel_comparisons.xml data into a styled HTML table for easy viewing. It dynamically formats the hotel scores using color coding based on value thresholds.

Key Features:

Root Template: Matches the root of the XML (/) and generates a complete HTML page.

Table Generation:

Iterates over each <hotel> element using <xsl:for-each>.

Columns: Hotel Name, Star Rating, Total Reviews, Overall Score.

Uses <xsl:choose> to assign background colors for scores:

Negative: Score < 7.5 → Red (.negative)

Neutral: 7.5 ≤ Score < 8.0 → Orange (.neutral)

Positive: Score ≥ 8.0 → Green (.positive)

Styling:

Internal CSS styles the table, headers, even/odd rows, and score alignment.

Responsive font sizes and table formatting for readability.

Metadata & Footer:

Includes assignment info, academic integrity link, and data source citation with date.

Purpose:
Converts raw XML hotel data into a readable, styled HTML table for reporting, comparison, or presentation purposes.

Technologies Used:

XSLT 1.0

HTML5

CSS3 -->

<?xml version="1.0" encoding="utf-8"?>

<!-- Root element of the XSLT stylesheet -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <!-- Template to match the root node of the XML document -->
  <xsl:template match="/">

    <!-- Start of the HTML structure -->
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <title>DPIT128: Assignment 3 (Task 4 XSLT)</title>

        <!-- Inline CSS for styling the table and page -->
        <style>
          /* BEGIN: Template CSS (DO NOT ALTER/REMOVE) ----------- */

          body {
          background-color: #ededed; /* Light grey background for the page */
          text-align: center; /* Center-align all text on the page */
          }

          table {
          margin-left: auto; /* Center the table horizontally */
          margin-right: auto;
          }

          /* END: Template CSS (DO NOT ALTER/REMOVE) ------------- */

          /* INSERT INTERNAL CSS HERE */

          table {
          border-collapse: collapse; /* Combine adjacent borders */
          }
          td, th {
          border: 1px solid #808080; /* Add borders to table cells */
          padding: 10px; /* Add padding inside cells */
          font-size: 20px; /* Set font size for table cells */
          }
          th {
          background-color: #b9b9b9; /* Grey background for header cells */
          }
          tr:nth-child(even) {
          background-color: #e0e0e0; /* Light grey background for even rows */
          }
          .alignment {
          text-align: center; /* Center-align text in numerical columns */
          }
          .negative {
          background-color: #ff9999;
          }
          .neutral {
          background-color: #ffdb99;
          }
          .positive {
          background-color: #99cc99;
          }
        </style>
      </head>
      <body>
        <!-- Page heading and metadata -->
        <h1>DPIT128: Assignment 3</h1>
        <h3>Date Due: 06/12/2024</h3>
        <hr />
        <p style="font-weight: bold;"> I have viewed the College&apos;s policy regarding Academic
    Integrity as provided at the following URL:<br />
          <a
            href="https://www.uowcollege.edu.au/site-assets/uow-college-australia/documents/policies-and-procedures/16-02-2023-Academic-Integrity-and-Student-Conduct-Policy.pdf"
            target="_blank">
    https://www.uowcollege.edu.au/site-assets/uow-college-australia/documents/policies-and-procedures/16-02-2023-Academic-Integrity-and-Student-Conduct-Policy.pdf
          </a>
        </p>
        <hr />
        <h2>Task 4 XSLT</h2>

        <!-- BEGIN: Task 4 Solution -->

        <!-- Table for hotel comparison -->
        <h2>Hotel Comparison Table</h2>

        <table style="border:1px solid #808080; border-collapse: collapse;">
          <caption style="font-size:20px; padding-bottom: 10px;">Search Location: Wollongong</caption>
          <thead>
            <tr>
              <th>Hotel Name</th>
              <th>Star Rating</th>
              <th>Total Reviews</th>
              <th>Overall Score</th>
            </tr>
          </thead>
          <tbody>
            <!-- Loop through each hotel in the XML -->
            <xsl:for-each select="comparisons/hotel">
              <tr>
                <!-- Hotel name -->
                <td>
                  <xsl:value-of select="name" />
                </td>
                <!-- Star rating -->
                <td class="alignment">
                  <xsl:value-of select="stars" />
                </td>
                <!-- Total reviews -->
                <td class="alignment">
                  <xsl:value-of select="reviews" />
                </td>
                <!-- Overall score with dynamic class based on value -->
                <xsl:choose>
                  <!-- Case: Score is less than 7.5 -->
                  <xsl:when test="score &lt; 7.5">
                    <td class="alignment negative">
                      <xsl:value-of select="score" />
                    </td>
                  </xsl:when>
                  <!-- Case: Score is between 7.5 and 8.0 -->
                  <xsl:when test="score &gt;= 7.5 and score &lt; 8.0">
                    <td class="alignment neutral">
                      <xsl:value-of select="score" />
                    </td>
                  </xsl:when>
                  <!-- Case: Score is 8.0 or higher -->
                  <xsl:otherwise>
                    <td class="alignment positive">
                      <xsl:value-of select="score" />
                    </td>
                  </xsl:otherwise>
                </xsl:choose>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>
        <!-- Footer information -->
        <h3>This information was obtained from <a href="https://www.hotelscombined.com.au"
            target="_blank"> Hotels Combined</a> on 20/10/2024.</h3>

        <!-- END: Task 4 Solution -->

        <p>&#169; Ihab AL-NASHEEI</p>
      </body>
    </html>

  </xsl:template>

</xsl:stylesheet>