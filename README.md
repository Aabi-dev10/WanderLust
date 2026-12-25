# 🏡 WanderLust

A full-stack **Airbnb-inspired vacation rental platform** built with **Node.js, Express.js, MongoDB, EJS, Passport.js, Cloudinary, and Mapbox**.

Users can explore listings, create and manage their own, leave reviews, book stays with automatic price calculation, and reset forgotten passwords by email.

🚀 Built for learning, practice, and portfolio purposes.

## 🌐 Live Demo

**[Open WanderLust Live](https://wanderlust-1-gyxj.onrender.com)**

> ⏳ The app is hosted on Render's free tier, so the first load can take 30–60 seconds while the server wakes up.

## ✨ Features

### 🏠 Listings
- Browse, search, and filter listings by category
- Create, edit, and delete your own listings
- Image upload with Cloudinary
- Interactive location map with Mapbox

### ⭐ Reviews
- Add reviews with a rating and comment
- Delete your own reviews

### 📅 Bookings
- Choose check-in and check-out dates
- Total price calculated automatically from the nightly price
- Bookings linked to both the user and the listing

### 🔐 Authentication & Security
- Registration and login with Passport.js
- Forgot-password and password-reset flow via Nodemailer (Gmail App Password)
- Sessions stored in MongoDB
- Authentication and authorization middleware (only owners can edit or delete their content)
- Hashed passwords, HTTP-only cookies, and secrets kept in environment variables

### 📱 Experience
- Flash messages for success and error feedback
- Responsive Airbnb-inspired UI

## 🛠️ Tech Stack

| Layer | Technology |
| --- | --- |
| Frontend | HTML5, CSS3, JavaScript, EJS, EJS-Mate, Bootstrap |
| Backend | Node.js, Express.js |
| Database | MongoDB, Mongoose |
| Authentication | Passport.js, Passport Local, Passport Local Mongoose, Express Session, Connect Mongo |
| Services | Cloudinary (images), Mapbox (maps), Nodemailer (emails) |
| Deployment | Docker, Render, Git, GitHub |

## 🏗️ Project Structure

```text
WanderLust/
├── controllers/     # bookings.js, listings.js, reviews.js, user.js
├── models/          # booking.js, listing.js, review.js, user.js
├── routes/          # booking.js, listing.js, review.js, user.js
├── views/           # layouts, listings, users, bookings, pages (EJS)
├── public/          # css, js
├── init/            # data.js (seed data)
├── utils/           # wrapAsync.js
├── app.js           # App entry point
├── middleware.js    # Auth and validation middleware
├── schema.js        # Request validation schemas
├── cloudConfig.js   # Cloudinary configuration
├── expressErrors.js # Custom error class
├── Dockerfile       # Container build instructions
└── package.json
```

The project follows the **MVC pattern**: models define the data, controllers hold the logic, routes map URLs to controllers, and EJS views render the pages.

## 🔄 Application Flow

```text
Sign up / Log in
       │
       ▼
Browse listings ──► Open a listing (details, map, reviews)
       │                    │
       ▼                    ├──► Add / delete review
Create listing              └──► Book stay (dates → total price)
(image → Cloudinary,
 location → Mapbox)
```

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/Aabi-dev10/WanderLust.git
cd WanderLust
```

### 2. Install dependencies

```bash
npm install
```

### 3. Set up environment variables

Create a `.env` file in the root folder:

```env
ATLASDB_URL=your_mongodb_connection_string
SECRET=your_session_secret
CLOUD_NAME=your_cloudinary_cloud_name
CLOUD_API_KEY=your_cloudinary_api_key
CLOUD_API_SECRET=your_cloudinary_api_secret
MAP_TOKEN=your_mapbox_access_token
EMAIL_USER=your_gmail_address
EMAIL_PASS=your_gmail_app_password
```

⚠️ **Never upload your `.env` file to GitHub.**

### 4. (Optional) Seed sample data

```bash
node init/index.js
```

### 5. Start the app

```bash
node app.js
```

Open **http://localhost:8080** in your browser.

### Run with Docker (alternative to steps 2 and 5)

After creating your `.env` file (write values without quotes), run:

```bash
docker build -t wanderlust .
docker run -p 8080:8080 --env-file .env wanderlust
```

Then open **http://localhost:8080**.

## 🗺️ How Maps Work

Each listing stores its location as GeoJSON, which Mapbox uses to place a marker on the listing page:

```js
{
  type: "Point",
  coordinates: [longitude, latitude]
}
```

## 🎯 Project Goals

This project was built to gain practical experience with RESTful routing, MVC architecture, authentication and authorization, CRUD operations, database relationships, image uploading, third-party API integration, session management, email functionality, booking logic, Git and GitHub, and cloud deployment.

## 📚 What I Learned

- Structuring a Node/Express app with MVC and RESTful routes
- Implementing authentication, sessions, and route protection with Passport.js
- Designing MongoDB relationships between users, listings, reviews, and bookings
- Integrating Cloudinary, Mapbox, and Nodemailer
- Building a password-reset flow with email
- Calculating booking prices from date ranges
- Containerizing the app with Docker
- Deploying a full-stack app to Render

## 🔮 Future Improvements

- Rate limiting on login and password-reset routes
- Payment integration for bookings
- Prevent overlapping bookings for the same dates
- Rebuild the frontend in React with a TypeScript REST API

## ⚠️ Disclaimer

This is an educational project inspired by Airbnb. It is not affiliated with, sponsored by, or officially connected to Airbnb. It is intended for educational and portfolio purposes only.

## 👨‍💻 Author

**Areeba Ashfaq** — GitHub: [@Aabi-dev10](https://github.com/Aabi-dev10)

## 🚀 Project Links

- **Live Demo:** https://wanderlust-1-gyxj.onrender.com
- **Source Code:** https://github.com/Aabi-dev10/WanderLust

Built with ❤️ using Node.js, Express, MongoDB, EJS, Passport.js, Cloudinary & Mapbox
