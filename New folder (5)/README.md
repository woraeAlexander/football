# SRC SPORTS ACADEMY - Website Development Guide

## 📖 Quick Start

### File Structure
```
├── index.html                 Homepage
├── assets/
│   ├── css/style.css         Main stylesheet (external CSS only)
│   ├── images/               (for adding images)
│   └── js/script.js          JavaScript functionality
└── pages/
    ├── about.html            About & Mission
    ├── register.html         User Registration
    ├── book-online.html      Booking System
    ├── new-activities.html   New Sports Programs
    ├── events.html           Events & Schedules
    └── blog.html             Blog & News
```

### To Open Locally
1. Open `index.html` in your web browser
2. All pages are fully functional with no server required
3. Responsive design works on all screen sizes

---

## 🎨 CSS CUSTOMIZATION

### Main Colors
Located in `assets/css/style.css` (lines 9-19):
```css
:root {
    --primary-color: #1e3c72;      /* Navy Blue */
    --secondary-color: #2a5298;    /* Bright Blue */
    --accent-color: #ff6b6b;       /* Red/Coral */
    --light-bg: #f8f9fa;           /* Off-white */
    --text-dark: #333333;          /* Dark text */
    --text-light: #666666;         /* Light text */
}
```

### To Change Colors
Edit the color variables in the `:root` section at the top of `style.css`.

### Responsive Breakpoints
- Desktop: 1024px and above
- Tablet: 768px - 1024px
- Mobile: Below 768px
- Small Mobile: Below 480px

---

## ⚙️ JAVASCRIPT FEATURES

### 1. Hamburger Menu Toggle
- Automatically enabled on mobile
- Controlled by `.hamburger` element
- Closes on link click or outside click

### 2. Visitor Counter
- Shows total page visits
- Data stored in browser's localStorage
- Persists across sessions

### 3. CAPTCHA Verification
```javascript
// Generate new CAPTCHA
generateCaptcha();

// Validate user answer
if (!validateCaptcha()) {
    showNotification('CAPTCHA answer is incorrect.', 'error');
}
```

### 4. Form Validation
```javascript
// Validate form
if (!validateForm('form-id')) {
    showNotification('Please fill all required fields.', 'error');
}

// Validate email
if (!validateEmail(email)) {
    showNotification('Invalid email address.', 'error');
}
```

### 5. Search Functionality
- Click search button or press Enter
- Searches all elements with `data-searchable` attribute
- Display results in `#search-results` div

### 6. Notifications
```javascript
// Success notification
showNotification('Action completed!', 'success');

// Error notification
showNotification('Something went wrong.', 'error');

// Warning notification
showNotification('Please be careful.', 'warning');

// Info notification
showNotification('Here is some information.', 'info');
```

### 7. Smooth Scrolling
All anchor links (starting with `#`) have smooth scroll behavior.

### 8. Keyboard Shortcuts
- **Alt + H**: Focus hamburger menu
- **Alt + S**: Focus search bar
- **Tab**: Navigate through interactive elements

---

## 📝 FORM HANDLING

### Registration Form (register.html)
```html
<form id="registration-form">
    <input type="email" required>
    <select id="age-group" required></select>
    <input type="checkbox" name="sports">
    <!-- Form submission triggers validation + CAPTCHA -->
</form>
```

### Booking Form (book-online.html)
```html
<form id="booking-form">
    <input type="date" required>
    <select for sports, times, levels>
    <textarea for special needs>
    <!-- All required fields must be filled -->
</form>
```

**Note**: Forms currently simulate email submission. In production, connect to:
- Backend API
- Email service (SendGrid, Mailgun)
- Payment gateway (Stripe, PayPal)
- Database

---

## 🎯 ADDING CONTENT

### To Add a New Blog Post
Edit `pages/blog.html` and add a new card:
```html
<article class="card">
    <div class="card-header" style="background: linear-gradient(...);">
        <h3>Post Title</h3>
        <small>Posted on Date | By Author</small>
    </div>
    <div class="card-body">
        <p>Your content here...</p>
        <a href="#" style="color: var(--secondary-color);">Read More →</a>
    </div>
</article>
```

### To Add a New Event
Edit `pages/events.html` and add a new event card with similar structure.

### To Add Images
1. Place images in `assets/images/` folder
2. Reference in HTML:
```html
<img src="assets/images/photo.jpg" alt="Description" data-src="assets/images/photo.jpg">
```

---

## ♿ ACCESSIBILITY GUIDELINES

### For Screen Readers
All form inputs must have labels:
```html
<label for="input-id">Label Text</label>
<input id="input-id" aria-describedby="help-text">
<small id="help-text">Helper text</small>
```

### For Keyboard Users
Ensure all interactive elements:
- Are tab-focusable
- Have clear focus indicators
- Can be activated with Enter/Space

### For Reduced Motion
CSS automatically respects user's motion preferences:
```css
@media (prefers-reduced-motion: reduce) {
    * { animation-duration: 0.01ms !important; }
}
```

---

## 🧪 TESTING CHECKLIST

### Responsive Design
- [ ] Test on mobile (320px width)
- [ ] Test on tablet (768px width)
- [ ] Test on desktop (1440px width)
- [ ] Test hamburger menu
- [ ] Verify no horizontal scrolling

### Functionality
- [ ] Test search bar
- [ ] Test all forms
- [ ] Verify CAPTCHA
- [ ] Test visitor counter
- [ ] Check all links work
- [ ] Test newsletter subscribe

### Accessibility
- [ ] Test with keyboard only (Tab, Enter, Arrow keys)
- [ ] Test with screen reader
- [ ] Verify color contrast
- [ ] Test mobile touch interactions
- [ ] Test zoom to 200%

### Browser Compatibility
- [ ] Chrome
- [ ] Firefox
- [ ] Safari
- [ ] Edge
- [ ] Mobile browsers

---

## 🔍 DEBUGGING TIPS

### Check Browser Console
Press F12 to open developer tools and check for JavaScript errors.

### Test Form Validation
Forms won't submit if:
- Required fields are empty
- Email format is invalid
- CAPTCHA answer is wrong
- Terms aren't accepted (where applicable)

### Visitor Counter Not Working
- Clear browser cache
- Check if localStorage is enabled
- Look for errors in console

### Search Not Finding Content
- Ensure elements have `data-searchable` attribute
- Check that text content is correct
- Try different keywords

---

## 🚀 PERFORMANCE TIPS

### Optimize Images
```html
<!-- Use appropriate image sizes -->
<img src="image.jpg" alt="Description" width="400" height="300">

<!-- Lazy loading support -->
<img data-src="image.jpg" alt="Description">
```

### Minimize CSS
The CSS file is already well-organized. For production:
- Use CSS minification tools
- Remove unused styles
- Use CSS compression

### JavaScript Optimization
- All JavaScript is vanilla (no framework overhead)
- Event listeners are attached efficiently
- No blocking operations

---

## 📞 COMMON ISSUES & SOLUTIONS

### Issue: Mobile menu not closing
**Solution**: Check if JavaScript file is loaded correctly. Verify in console.

### Issue: CAPTCHA showing wrong answer
**Solution**: Refresh page. CAPTCHA generates new problems on each load.

### Issue: Forms not validating
**Solution**: Ensure all `required` attributes are presente. Check JavaScript in console for errors.

### Issue: Visitor counter not updating
**Solution**: Clear browser cache. Enable JavaScript and localStorage.

### Issue: Responsive design not working
**Solution**: Add viewport meta tag:
```html
<meta name="viewport" content="width=device-width, initial-scale=1.0">
```

---

## 📚 RESOURCES

### CSS Framework Features
- Flexbox layouts
- CSS Grid
- CSS Variables (custom properties)
- Media queries
- Smooth transitions
- Gradient backgrounds
- Box shadows

### JavaScript Capabilities
- DOM manipulation
- Event listeners
- LocalStorage API
- Regular expressions
- Array methods
- Object destructuring

### W3C Standards
- HTML5 semantic elements
- WCAG 2.1 accessibility guidelines
- Responsive design principles
- Progressive enhancement

---

## 🎓 LEARNING RESOURCES

### HTML
- [MDN HTML Reference](https://developer.mozilla.org/en-US/docs/Web/HTML)
- [HTML5 Semantic Elements](https://developer.mozilla.org/en-US/docs/Glossary/Semantics)

### CSS
- [MDN CSS Reference](https://developer.mozilla.org/en-US/docs/Web/CSS)
- [CSS Grid Guide](https://css-tricks.com/snippets/css/complete-guide-grid/)
- [CSS Flexbox](https://css-tricks.com/snippets/css/a-guide-to-flexbox/)

### JavaScript
- [MDN JavaScript Guide](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide)
- [DOM API](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model)

### Accessibility
- [WCAG 2.1 Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)
- [ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)

### Responsive Design
- [Media Queries](https://developer.mozilla.org/en-US/docs/Web/CSS/Media_Queries)
- [Mobile First Approach](https://www.thoughtworks.com/insights/blog/responsive-design-mobile-first)

---

## 📝 PROJECT NOTES

This project includes:
- ✅ 7 HTML pages (HTML5 semantic)
- ✅ 1 CSS file (600+ lines, external only)
- ✅ 1 JavaScript file (400+ lines, vanilla)
- ✅ Fully responsive design
- ✅ Accessibility features (WCAG 2.1)
- ✅ Form validation & CAPTCHA
- ✅ Search functionality
- ✅ Visitor counter
- ✅ Social media integration

---

## 🤝 CONTRIBUTION GUIDELINES

When adding new content:
1. Maintain consistency with existing design
2. Use semantic HTML5
3. Keep CSS external
4. Add ARIA labels for accessibility
5. Test on mobile and desktop
6. Update hyperlinks appropriately
7. Follow naming conventions

---

## 📄 LICENSE & USAGE

This website template:
- Can be freely modified
- Can be deployed publicly
- Can be commercialized
- Attribution appreciated but not required

---

## ✅ VERIFICATION CHECKLIST

Before deploying use this checklist:
- [ ] All links work correctly
- [ ] Forms validate properly
- [ ] Search functionality works
- [ ] Mobile design is responsive
- [ ] JavaScript console has no errors
- [ ] All images display correctly
- [ ] Footer appears on all pages
- [ ] Navigation works on all devices
- [ ] Forms can be submitted (simulated)
- [ ] Accessibility features work

---

**Last Updated:** April 2024  
**Version:** 1.0.0  
**Status:** Production Ready ✅
