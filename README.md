# White-Label Blog Platform

A production-ready, customizable blog platform built with Next.js, Docker, and MySQL. Perfect for quickly spinning up professional client websites with blog functionality.

## 🚀 Features

- **Full-featured blog system** with categories, tags, and SEO optimization
- **Contact form** with email notifications via SendGrid
- **Responsive design** with glass morphism effects and dark theme
- **Docker containerized** for easy deployment
- **MySQL database** with clean schema
- **Google Analytics integration**
- **Fully customizable** via configuration files
- **Production security** with nginx, rate limiting, and fail2ban support

## 📋 Prerequisites

- Node.js 18+ and npm
- Docker and Docker Compose
- Domain name and DNS access
- SendGrid account (for email notifications)
- (Optional) AWS EC2 instance for deployment

## 🎯 Quick Setup for New Client

### 1. Clone and Prepare

```bash
# Clone the white-label template
git clone <your-template-repo> client-name-blog
cd client-name-blog

# Install dependencies
npm install
```

### 2. Configure Brand Identity

Edit `config/branding.config.js`:

```javascript
company: {
  name: "Client Company Name",
  tagline: "Their tagline here",
  description: "What they do...",
}
```

Edit `config/theme.config.js` (if changing colors):

```javascript
colors: {
  primary: {
    500: '#client-brand-color', // Their primary brand color
  }
}
```

Edit `config/content.config.js`:

```javascript
hero: {
  headline: {
    line1: "Client's Value Prop",
    line2: "Key Benefit",
  }
}
```

### 3. Replace Assets

Add client assets to `/public/`:
- `logo.png` - Client logo (180x45px recommended)
- `favicon.png` - Browser icon (32x32 or 64x64px)

### 4. Configure Environment

```bash
# Copy environment template
cp .env.example .env

# Edit .env with client-specific values
nano .env
```

Required variables:
```env
DOMAIN=client-domain.com
DB_PASSWORD=secure_password_here
SENDGRID_API_KEY=your_api_key
SENDER_EMAIL=noreply@client-domain.com
SALES_EMAIL=sales@client-domain.com
NEXT_PUBLIC_GA_ID=G-XXXXXXXXXX  # Optional
```

### 5. Validate Configuration

```bash
# Make script executable
chmod +x scripts/validate-config.js

# Run validation
node scripts/validate-config.js
```

### 6. Database Setup

```bash
# Start MySQL container
docker-compose up -d mysql

# Import schema
docker exec -i mysql-container mysql -u root -pYOUR_PASSWORD blog_db < init.sql

# Verify
docker exec -it mysql-container mysql -u root -pYOUR_PASSWORD blog_db -e "SHOW TABLES;"
```

### 7. Run Development Server

```bash
npm run dev
```

Visit http://localhost:3000 to see the site.

### 8. Deploy to Production

See [DEPLOYMENT.md](./DEPLOYMENT.md) for full production deployment instructions.

## 📁 Project Structure

```
client-blog/
├── config/                    # All customization configs
│   ├── branding.config.js     # Company identity & contact
│   ├── theme.config.js        # Colors, fonts, visual style
│   ├── content.config.js      # Page content & messaging
│   └── README.md              # Config documentation
├── app/                       # Next.js app directory
│   ├── blog/                  # Blog routes
│   ├── api/                   # API endpoints
│   └── ...
├── components/                # React components
│   ├── sections/              # Page sections (Hero, Contact, etc.)
│   ├── blog/                  # Blog-specific components
│   └── ui/                    # Reusable UI components
├── lib/                       # Utilities and helpers
├── public/                    # Static assets
│   ├── logo.png              # Client logo
│   └── favicon.png           # Browser icon
├── scripts/                   # Utility scripts
│   └── validate-config.js    # Config validation
├── init.sql                   # Database schema
├── docker-compose.yml         # Docker configuration
├── .env.example              # Environment template
└── README.md                 # This file
```

## 🎨 Customization Guide

### Branding
All brand identity is in `config/branding.config.js`:
- Company name, tagline, description
- Contact information
- Social media links
- SEO metadata

### Visual Style
All visual styling is in `config/theme.config.js`:
- Colors (primary, secondary, accent)
- Typography (fonts, sizes)
- Effects (shadows, blur, borders)

### Content
All page content is in `config/content.config.js`:
- Hero section text
- Problem/solution messaging
- Process steps
- Contact form fields

See [config/README.md](./config/README.md) for detailed configuration docs.

## 📝 Adding Blog Content

### Via API (Recommended for programmatic access)

```javascript
// Create article
POST /api/blog/articles
{
  "title": "Article Title",
  "slug": "article-slug",
  "intro_content": "Introduction...",
  "author_id": 1,
  "status": "Published"
}

// Add sections
POST /api/blog/sections
{
  "article_id": 1,
  "section_title": "Section Title",
  "section_content": "<p>HTML content...</p>",
  "section_order": 1
}
```

### Via Database (Direct MySQL access)

```sql
-- Insert article
INSERT INTO tbl_articles (title, slug, intro_content, author_id, status)
VALUES ('Article Title', 'article-slug', 'Intro...', 1, 'Published');

-- Insert sections
INSERT INTO tbl_article_sections (article_id, section_title, section_content, section_order)
VALUES (1, 'Section Title', '<p>Content...</p>', 1);
```

## 🔒 Security Features

- **nginx rate limiting** - Prevents abuse
- **fail2ban integration** - Blocks suspicious IPs
- **UFW firewall** - Restricts port access
- **Input validation** - Sanitizes user inputs
- **CORS protection** - Limits cross-origin requests
- **Honeypot fields** - Catches spam bots

See [SECURITY.md](./SECURITY.md) for security configuration details.

## 🚢 Deployment

### Local Development
```bash
npm run dev
```

### Docker Development
```bash
docker-compose -f docker-compose.local.yml up
```

### Production Deployment
```bash
# Build and start
docker-compose up -d

# View logs
docker-compose logs -f

# Stop
docker-compose down
```

See [DEPLOYMENT.md](./DEPLOYMENT.md) for complete AWS EC2 deployment guide.

## 🧪 Validation & Testing

```bash
# Validate configs
node scripts/validate-config.js

# Build production bundle (test for errors)
npm run build

# Lint code
npm run lint
```

## 📊 Analytics

Google Analytics is integrated via `config/branding.config.js`:

```javascript
analytics: {
  googleAnalyticsId: "G-XXXXXXXXXX",
}
```

Set `NEXT_PUBLIC_GA_ID` in `.env` to enable tracking.

## 🛠️ Tech Stack

- **Frontend**: Next.js 15, React 19, Tailwind CSS
- **Backend**: Next.js API Routes, MySQL 8
- **Email**: SendGrid
- **Deployment**: Docker, nginx, AWS EC2
- **Security**: UFW, fail2ban, nginx rate limiting

## 📚 Documentation

- [Configuration Guide](./config/README.md)
- [Deployment Guide](./DEPLOYMENT.md)
- [Security Setup](./SECURITY.md)
- [API Documentation](./API.md)

## 🐛 Troubleshooting

### Config changes not showing
```bash
# Restart dev server
npm run dev

# Clear Next.js cache
rm -rf .next
npm run build
```

### Database connection errors
```bash
# Check MySQL is running
docker-compose ps

# Check credentials in .env match docker-compose.yml
```

### Email not sending
- Verify SendGrid API key in `.env`
- Check email addresses in `config/branding.config.js`
- Review SendGrid sender verification

### Styles not updating
```bash
# Rebuild Tailwind
npm run build

# Check theme.config.js matches component usage
```

## 📞 Support

For issues or questions about this white-label template:
1. Check documentation in `/docs`
2. Review config examples
3. Run validation script
4. Check Docker logs

## 📄 License

Proprietary - For internal client deployments only.

---

**Ready to deploy?** Follow the [Deployment Guide](./DEPLOYMENT.md) for step-by-step AWS EC2 setup.
