# Solar Cast – Frontend Application

A responsive client application for visualizing and analyzing solar power generation forecasts. **Solar Cast** connects to a machine learning forecasting backend to display multi-hour solar energy output predictions based on meteorological and historical power generation inputs.

## Overview

Accurate solar power forecasting is essential for grid stability, energy management, and microgrid planning. The **Solar Cast Frontend Application** provides an intuitive dashboard where users, researchers, and energy operators can submit weather parameters, explore predicted power generation trajectories, and monitor forecast accuracy.

## Key Features

- **Interactive Forecast Visualization:** Displays multi-hour solar power generation predictions (e.g., next 20-hour output) using clean, responsive time-series charts.
- **Meteorological Parameter Input:** Allows users to input or inspect key weather features (such as irradiance, temperature, humidity, and wind speed) driving model predictions.
- **Backend API Integration:** Communicates seamlessly with the Solar Cast ML inference API to fetch real-time or batch forecast results.
- **Responsive Dashboard UI:** Designed for clear readability across desktop and mobile screens.

## Tech Stack

- **Framework:** [e.g., Next.js / React / Flutter]
- **Language:** [e.g., TypeScript / JavaScript / Dart]
- **Styling & UI:** [e.g., Tailwind CSS / Material UI / Flutter Widgets]
- **Data Visualization:** [e.g., Recharts / Chart.js / FL Chart]
- **HTTP Client:** [e.g., Axios / Fetch / Dio]

## Project Structure

```text
solar_cast_frontend_application/
├── public/                 # Static assets and icons
├── src/                    # Application source code
│   ├── components/         # Reusable UI and chart components
│   ├── pages/ (or app/)    # Application views and routes
│   ├── services/           # API integration and data fetching logic
│   └── types/              # TypeScript interfaces and data models
├── .env.example            # Environment variable template
├── package.json            # Dependencies and scripts
└── README.md               # Project documentation
```

## Getting Started

### Prerequisites

- [e.g., Node.js (v18+) and npm/yarn]
- A running instance of the Solar Cast Backend API

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd solar_cast_frontend_application
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Configure environment variables:**
   Create a `.env` (or `.env.local`) file in the root directory and set your backend API URL:
   ```env
   NEXT_PUBLIC_API_URL=http://localhost:8000
   ```

4. **Run the development server:**
   ```bash
   npm run dev
   ```

## Usage

1. Open the application in your browser (typically `http://localhost:3000`).
2. Enter or select the target site and meteorological input features.
3. Submit the request to generate and visualize the predicted solar power generation curve.

## Author

**Wilfred Kisitu**  
Computer Engineer | Applied AI Researcher  
- **GitHub:** [@wilfredKisitu](https://github.com/wilfredKisitu)
