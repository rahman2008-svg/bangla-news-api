// ---------- imports ----------
import express from "express";
import axios from "axios";
import cors from "cors";
import dotenv from "dotenv";

// ---------- config ----------
dotenv.config(); // .env ফাইল লোড করবে

const app = express();
app.use(cors());
app.use(express.json());

// ---------- test route ----------
app.get("/", (req, res) => {
  res.json({
    status: "OK",
    message: "Bangla News API is running"
  });
});

// ---------- news route ----------
app.get("/news", async (req, res) => {
  try {
    const response = await axios.get(
      `https://gnews.io/api/v4/top-headlines?lang=bn&country=bd&token=${process.env.GNEWS_API_KEY}`
    );

    res.json(response.data);
  } catch (error) {
    console.error("Error fetching news:", error.message);
    res.status(500).json({
      error: "Failed to fetch Bangla news"
    });
  }
});

// ---------- server ----------
const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log("Server running on port " + PORT);
});
