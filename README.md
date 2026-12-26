# Ishtiaque Ahmed — Personal Portfolio
![Alt text describing the image](ScreenShot.jpg)


A modern, interactive personal portfolio website showcasing my projects, technical capabilities, skills, and professional profile. The website is designed to help visitors explore my work, connect with me, and share feedback about their experience.

## Live Preview

- **Website:** [MyPortfolio](https://diunayeem.vercel.app/)
- **Developer:** Ishtiaque Ahmed
- **Location:** Dhaka, Bangladesh
- **Email:** info.ishtiaque@gmail.com
- **GitHub:** [nayeem-diu](https://github.com/nayeem-diu)
- **Telegram:** [@ahmed_nayeem](https://t.me/ahmed_nayeem)

## Overview

This portfolio brings together a project showcase, capability overview, technical skills, contact options, and a visitor feedback experience in one responsive website. It uses a dark visual theme with glass-style components, animated elements, and interactive 3D effects.

## Features

### 1. Portfolio Sections
- Home / introduction section
- Featured projects with category filters
- What I Do / core capabilities
- Technical skills and technologies
- Soft skills showcase
- Contact and collaboration section
- Visitor feedback and testimonial area

### 3. Feedback & Rating System
- Star-based visitor rating
- Optional feedback tags
- Visitor name and optional email
- Visitor role selection
- Optional photo upload
- Comment submission with a character limit
- Feedback and testimonial presentation

## Project Structure

The current project can be deployed as a static website. A simple structure could look like this:

```text
portfolio/
├── index.html
├── assets/
│   ├── images/
│   ├── icons/
│   └── documents/
├── README.md
└── LICENSE
```

Keep the actual asset filenames and folders consistent with the paths referenced by your HTML file.

## Getting Started

### Run Locally

1. Clone the repository:

   ```bash
   git clone https://github.com/nayeem-diu/YOUR-REPOSITORY-NAME.git
   ```

2. Open the project folder:

   ```bash
   cd YOUR-REPOSITORY-NAME
   ```

3. Make sure the main HTML file and all referenced assets are in the correct locations.
4. Open `index.html` in a browser, or use a local development server such as the **Live Server** extension in VS Code.

No Node.js build step is required for the current standalone HTML setup.

## Supabase Configuration

The HTML source includes the Supabase JavaScript SDK and a Supabase client configuration for backend-connected features.

To configure your own Supabase project:

1. Create a project in [Supabase](https://supabase.com/).
2. Open **Project Settings → API** and obtain the project URL and publishable key.
3. Configure the URL and publishable key in the Supabase initialization section of the website.
4. Create the required database tables and storage buckets for the features you enable.
5. Configure Row Level Security (RLS), storage policies, and appropriate permissions before deployment.
6. Test feedback submission, testimonial moderation, and CV upload/removal using the intended visitor and admin roles.

**Security notes**
- Never put a Supabase `service_role` key or any other secret key in browser-side HTML or JavaScript.
- A publishable key is intended for client-side use, but it does not replace database security. Enforce access through RLS and storage policies.
- Protect admin operations with proper authentication and server-side authorization. Hiding an admin panel in the browser is not security.
- Do not commit passwords, private tokens, or other secrets to GitHub.

## Deployment

This is a static HTML/CSS/JavaScript website and can be hosted on services such as:

- [Vercel](https://vercel.com/)


For Vercel, import the GitHub repository and configure it as a static site. Set the correct output/root directory and ensure the deployed entry file is named `index.html`.

After deployment, verify that all images, icons, documents, CDN libraries, Supabase features, and navigation links work correctly.

## License

Add a `LICENSE` file to the repository to specify how others may use, modify, and distribute this project. Until a license is added, do not assume that the code is open for reuse.

## Contact

**Ishtiaque Ahmed**  
Computer Science & Engineering Student — Daffodil International University

- Email: info.ishtiaque@gmail.com
- Telegram: [@ahmed_nayeem](https://t.me/ahmed_nayeem)
- GitHub: [nayeem-diu](https://github.com/nayeem-diu)
- profile-card: [ahmednayeem.vercel.app](https://ahmednayeem.vercel.app)
- Visit On: [MyPortfolio](https://diunayeem.vercel.app/)

---

<p align="center">
  Designed and developed by <strong>Ishtiaque Ahmed</strong> · Dhaka, Bangladesh
</p>
