# 🎯 CLIENT SETUP CHECKLIST

Use this checklist when setting up a new client site.

## ☑️ Pre-Deployment Checklist

### 1. Configuration Files
- [ ] Update `config/branding.config.js` with client info
  - [ ] Company name, tagline, description
  - [ ] Contact email addresses
  - [ ] Domain name and URL
  - [ ] Social media links (if applicable)
  - [ ] Google Analytics ID
  
- [ ] Update `config/theme.config.js` (if custom colors needed)
  - [ ] Primary brand color
  - [ ] Secondary colors (optional)
  - [ ] Fonts (if different from default)

- [ ] Update `config/content.config.js`
  - [ ] Hero section headline and subheadline
  - [ ] Value propositions
  - [ ] Problem/solution messaging
  - [ ] Contact form configuration
  - [ ] Footer links and text

### 2. Assets
- [ ] Replace `/public/logo.png` with client logo
- [ ] Replace `/public/favicon.png` with client favicon
- [ ] Add any additional images to `/public/`

### 3. Environment Variables
- [ ] Copy `.env.example` to `.env`
- [ ] Set `DOMAIN` to client domain
- [ ] Set `DB_PASSWORD` to secure password
- [ ] Set `SENDGRID_API_KEY` with valid key
- [ ] Set `SENDER_EMAIL` and `SALES_EMAIL`
- [ ] Set `NEXT_PUBLIC_GA_ID` (optional)

### 4. Database
- [ ] Update `init.sql` with client author info (line 29)
- [ ] Import schema: `docker exec -i mysql-container mysql -u root -p blog_db < init.sql`
- [ ] Verify tables exist: `docker exec -it mysql-container mysql -u root -p blog_db -e "SHOW TABLES;"`

### 5. Validation
- [ ] Run `node scripts/validate-config.js`
- [ ] Fix any errors
- [ ] Review warnings
- [ ] Test dev server: `npm run dev`
- [ ] Check all pages render correctly
- [ ] Test contact form submission

## ☑️ Deployment Checklist

### 1. Build & Test
- [ ] Build production: `npm run build`
- [ ] Check for build errors
- [ ] Test production build locally

### 2. Server Setup (AWS EC2)
- [ ] Launch EC2 instance (Ubuntu 24.04)
- [ ] Configure security groups (ports 22, 80, 443)
- [ ] Install Docker and Docker Compose
- [ ] Configure UFW firewall
- [ ] Set up fail2ban
- [ ] Configure nginx with rate limiting

### 3. DNS & SSL
- [ ] Point domain A record to EC2 IP
- [ ] Wait for DNS propagation
- [ ] Generate SSL certificate (Let's Encrypt)
- [ ] Configure nginx SSL

### 4. Deploy Application
- [ ] Copy files to server via rsync/scp
- [ ] Set up `.env` on server
- [ ] Build and start containers: `docker-compose up -d`
- [ ] Check logs: `docker-compose logs -f`
- [ ] Verify site loads at domain

### 5. Post-Deployment
- [ ] Test all pages and functionality
- [ ] Submit contact form test
- [ ] Verify email delivery
- [ ] Check Google Analytics tracking
- [ ] Test on mobile devices
- [ ] Run Lighthouse audit
- [ ] Set up monitoring/alerts

## ☑️ Content Population

### Blog Content
- [ ] Add client author to `tbl_users`
- [ ] Create first blog post
- [ ] Add article sections
- [ ] Upload images (if any)
- [ ] Publish article
- [ ] Verify article displays on blog page

### Marketing Content
- [ ] Update marketing blocks in database
- [ ] Configure CTAs
- [ ] Add any special promotional content

## 🚨 Common Issues

**Config not updating?**
- Restart dev server
- Clear `.next` cache: `rm -rf .next`

**Database connection failed?**
- Check `.env` DB credentials
- Verify MySQL container is running
- Check `docker-compose.yml` settings match

**Email not sending?**
- Verify SendGrid API key
- Check sender email is verified in SendGrid
- Review SendGrid activity logs

**Styles not applying?**
- Rebuild Tailwind: `npm run build`
- Check `theme.config.js` colors are valid hex
- Verify Tailwind config imports theme properly

## 📋 Client Handoff

Before handing off to client:
- [ ] Provide admin credentials
- [ ] Document how to add blog posts
- [ ] Provide contact form notification email
- [ ] Share Google Analytics access
- [ ] Document any custom features
- [ ] Provide maintenance instructions
- [ ] Set up backup procedures

## 🔄 Ongoing Maintenance

**Monthly:**
- [ ] Review server logs for errors
- [ ] Check disk space usage
- [ ] Review fail2ban banned IPs
- [ ] Update npm dependencies: `npm update`
- [ ] Test contact form functionality

**Quarterly:**
- [ ] Update Docker images: `docker-compose pull`
- [ ] Review and renew SSL certificates
- [ ] Audit security settings
- [ ] Performance optimization check

**As Needed:**
- [ ] Add new blog content
- [ ] Update company information
- [ ] Adjust styling/branding
- [ ] Add new features

---

**Time Estimate:** 2-4 hours for complete setup and deployment per client

**Tools Needed:**
- Terminal/SSH client
- Text editor
- FTP/SFTP client (optional, for file transfers)
- Browser for testing
- SendGrid account
- AWS account (or hosting provider)
