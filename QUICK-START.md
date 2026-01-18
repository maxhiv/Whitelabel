# ⚡ QUICK START GUIDE

Get a new client site up and running in 5 minutes.

## 📦 What You Have

You now have a complete white-label blog platform with:
- ✅ Configuration system (no more editing code)
- ✅ Clean database schema
- ✅ Professional design
- ✅ Blog system
- ✅ Contact form with email
- ✅ Docker deployment ready
- ✅ Security configured

## 🚀 5-Minute Setup

### Step 1: Copy Template (30 seconds)
```bash
# From your projects directory
cp -r verischema-white-label client-name-blog
cd client-name-blog
```

### Step 2: Update Branding (2 minutes)
```bash
# Edit these 3 files:
nano config/branding.config.js
# Change: company name, emails, domain

nano config/content.config.js  
# Change: hero headline, subheadline

# Replace these 2 files:
cp ~/client-logo.png public/logo.png
cp ~/client-favicon.png public/favicon.png
```

### Step 3: Environment Setup (1 minute)
```bash
cp .env.example .env
nano .env
# Set: DOMAIN, DB_PASSWORD, SENDGRID_API_KEY, emails
```

### Step 4: Validate & Run (1 minute)
```bash
npm install
node scripts/validate-config.js
npm run dev
```

**Done!** Visit http://localhost:3000

## 🎯 The 3 Files That Matter

For 90% of client customization, you only need to edit these:

### 1. `config/branding.config.js`
```javascript
company: {
  name: "ClientCo",           // ← Change this
  tagline: "Their tagline",    // ← And this
}
contact: {
  email: "contact@client.com", // ← And this
}
domain: "clientdomain.com",    // ← And this
```

### 2. `config/content.config.js`
```javascript
hero: {
  headline: {
    line1: "Client's Value Prop",  // ← Change this
    line2: "Main Benefit",          // ← And this
  }
}
```

### 3. `.env`
```bash
DOMAIN=clientdomain.com              # ← Change this
DB_PASSWORD=secure_password          # ← And this
SENDGRID_API_KEY=SG.xxxxx           # ← And this
SENDER_EMAIL=noreply@client.com     # ← And this
```

That's it! Everything else stays the same.

## 🎨 Optional: Change Colors

Only if client has specific brand colors:

`config/theme.config.js`:
```javascript
colors: {
  primary: {
    500: '#client-brand-color',  // ← Their main color
  }
}
```

## 📝 Add Content

Add blog posts directly to MySQL:
```sql
-- Add author
INSERT INTO tbl_users (first_name, last_name, email, bio)
VALUES ('John', 'Doe', 'john@client.com', 'Marketing Director');

-- Add article
INSERT INTO tbl_articles (title, slug, intro_content, author_id, status)
VALUES ('First Post', 'first-post', 'Introduction...', 1, 'Published');

-- Add sections
INSERT INTO tbl_article_sections (article_id, section_title, section_content, section_order)
VALUES (1, 'Section 1', '<p>Content here...</p>', 1);
```

Or use the API (see API.md for full docs).

## 🚢 Deploy to Production

```bash
# On your EC2 server:
git clone <repo> client-blog
cd client-blog
cp .env.example .env
nano .env  # Set production values

# Start it up
docker-compose up -d

# Check logs
docker-compose logs -f
```

See DEPLOYMENT.md for full production setup.

## 🧪 Before Going Live

```bash
# Validate configs
node scripts/validate-config.js

# Build test
npm run build

# Test locally
npm run dev
# Then check:
# - Homepage loads ✓
# - Blog page loads ✓  
# - Contact form submits ✓
# - Email arrives ✓
```

## 📊 What Gets Customized Automatically?

When you update the config files, these update automatically:
- Page titles and meta tags
- Header logo and navigation
- Hero section content
- Footer copyright and links
- Contact form fields
- Email templates (from/to addresses)
- Google Analytics tracking
- All company references throughout the site

## 🎯 File Locations Quick Reference

```
client-blog/
├── config/
│   ├── branding.config.js  ← Company info
│   ├── theme.config.js     ← Colors (optional)
│   └── content.config.js   ← Page content
├── public/
│   ├── logo.png           ← Client logo
│   └── favicon.png        ← Browser icon
├── .env                   ← Secrets & settings
└── init.sql              ← Database schema
```

## ❓ FAQ

**Q: Do I need to know React/Next.js?**  
A: No! Just edit the 3 config files and you're done.

**Q: Can I use the same template for multiple clients?**  
A: Yes! That's exactly what it's designed for. Each client gets their own copy.

**Q: What if I need to change the design?**  
A: Edit `config/theme.config.js` for colors/fonts. For layout changes, you'll need to edit the React components.

**Q: How do I add blog posts?**  
A: Either directly in MySQL, or via the API routes. See README.md for details.

**Q: Can clients edit their own content?**  
A: You can add a CMS or give them database access. For now, it's designed for you to manage content.

**Q: What about SSL certificates?**  
A: Use Let's Encrypt (free). See DEPLOYMENT.md for setup instructions.

## 🆘 Help

**Something not working?**
1. Run `node scripts/validate-config.js`
2. Check Docker logs: `docker-compose logs`
3. Verify `.env` settings
4. Restart: `docker-compose restart`

**Need the full docs?**
- README.md - Complete documentation
- config/README.md - Config file details
- DEPLOYMENT.md - Production deployment
- SETUP-CHECKLIST.md - Complete checklist

---

**Ready?** Follow the 5-minute setup above and you'll have a client site running in no time! 🚀
