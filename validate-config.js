#!/usr/bin/env node

/**
 * CONFIG VALIDATION SCRIPT
 * 
 * Run this script to validate your configuration files before deployment.
 * Usage: node scripts/validate-config.js
 */

const fs = require('fs');
const path = require('path');

// Color output helpers
const colors = {
  reset: '\x1b[0m',
  red: '\x1b[31m',
  green: '\x1b[32m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
};

function log(message, color = 'reset') {
  console.log(`${colors[color]}${message}${colors.reset}`);
}

function validateEmail(email) {
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return emailRegex.test(email);
}

function validateUrl(url) {
  try {
    new URL(url);
    return true;
  } catch {
    return false;
  }
}

function validateHexColor(color) {
  const hexRegex = /^#([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})$/;
  return hexRegex.test(color);
}

function fileExists(filePath) {
  return fs.existsSync(path.join(process.cwd(), filePath));
}

// Main validation
async function validate() {
  log('\n🔍 Validating Configuration Files...\n', 'blue');

  let errors = [];
  let warnings = [];

  try {
    // Load configs
    const branding = require('../config/branding.config.js');
    const theme = require('../config/theme.config.js');
    const content = require('../config/content.config.js');

    // ========================================================================
    // BRANDING VALIDATION
    // ========================================================================
    log('Checking branding.config.js...', 'yellow');

    if (!branding.company.name || branding.company.name === 'YourCompany') {
      errors.push('Company name is not set in branding.config.js');
    }

    if (!branding.company.tagline || branding.company.tagline.includes('Tagline')) {
      warnings.push('Company tagline appears to be placeholder text');
    }

    if (!validateEmail(branding.contact.email)) {
      errors.push(`Invalid contact email: ${branding.contact.email}`);
    }

    if (!validateEmail(branding.contact.salesEmail)) {
      errors.push(`Invalid sales email: ${branding.contact.salesEmail}`);
    }

    if (!validateUrl(branding.url)) {
      errors.push(`Invalid company URL: ${branding.url}`);
    }

    if (!fileExists(branding.assets.logo)) {
      errors.push(`Logo file not found: ${branding.assets.logo}`);
    }

    if (!fileExists(branding.assets.favicon)) {
      errors.push(`Favicon file not found: ${branding.assets.favicon}`);
    }

    // ========================================================================
    // THEME VALIDATION
    // ========================================================================
    log('Checking theme.config.js...', 'yellow');

    if (theme.colors.primary[500]) {
      if (!validateHexColor(theme.colors.primary[500])) {
        errors.push(`Invalid primary color hex: ${theme.colors.primary[500]}`);
      }
    }

    if (theme.colors.secondary[900]) {
      if (!validateHexColor(theme.colors.secondary[900])) {
        errors.push(`Invalid secondary color hex: ${theme.colors.secondary[900]}`);
      }
    }

    // ========================================================================
    // CONTENT VALIDATION
    // ========================================================================
    log('Checking content.config.js...', 'yellow');

    if (!content.hero.headline.line1 || content.hero.headline.line1 === 'Transform Your') {
      warnings.push('Hero headline appears to be placeholder text');
    }

    if (!content.hero.subheadline || content.hero.subheadline.includes('innovative solutions')) {
      warnings.push('Hero subheadline appears to be placeholder text');
    }

    if (content.footer.copyright.includes('YourCompany')) {
      warnings.push('Footer copyright still has placeholder text');
    }

    // ========================================================================
    // ENVIRONMENT FILE VALIDATION
    // ========================================================================
    log('Checking environment files...', 'yellow');

    if (!fileExists('.env') && !fileExists('.env.local')) {
      warnings.push('No .env or .env.local file found. Copy .env.example to get started.');
    }

    // ========================================================================
    // RESULTS
    // ========================================================================
    log('\n' + '='.repeat(60), 'blue');
    log('VALIDATION RESULTS', 'blue');
    log('='.repeat(60) + '\n', 'blue');

    if (errors.length === 0 && warnings.length === 0) {
      log('✅ All validations passed!', 'green');
      log('Your configuration is ready for deployment.\n', 'green');
      process.exit(0);
    }

    if (errors.length > 0) {
      log('❌ ERRORS FOUND:', 'red');
      errors.forEach(err => log(`   • ${err}`, 'red'));
      log('');
    }

    if (warnings.length > 0) {
      log('⚠️  WARNINGS:', 'yellow');
      warnings.forEach(warn => log(`   • ${warn}`, 'yellow'));
      log('');
    }

    if (errors.length > 0) {
      log('Please fix errors before deploying.', 'red');
      process.exit(1);
    } else {
      log('Warnings are non-critical but should be reviewed.', 'yellow');
      process.exit(0);
    }

  } catch (error) {
    log(`\n❌ Fatal Error: ${error.message}`, 'red');
    log('Make sure all config files exist and are valid JavaScript.\n', 'red');
    process.exit(1);
  }
}

// Run validation
validate();
