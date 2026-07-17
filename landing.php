<?php $base_url = ''; ?>
<?php include 'includes/header.php'; ?>

<!-- ===== Hero ===== -->
<section class="hero">
  <div class="container hero-inner">
    <div class="hero-content">
      <span class="hero-badge">Autometric System</span>
      <h1>Quick Monkee<br><span>Oil Changers</span><br>Management System</h1>
      <p>A centralized platform for managing job orders, parts inventory, appointments, and your entire shop team — all in one place.</p>
      <div class="hero-actions">
        <a href="index.php" class="btn btn-primary">Login to Portal</a>
        <a href="#roles" class="btn btn-outline">View Portals</a>
      </div>
    </div>
    <div class="hero-visual">
      <div class="hero-card">
        <h3>📋 Today's Job Orders</h3>
        <ul class="status-list">
          <li>JO-0042 — Oil Change <span class="badge badge-green">Done</span></li>
          <li>JO-0043 — Brake Repair <span class="badge badge-orange">In Progress</span></li>
          <li>JO-0044 — Tire Rotation <span class="badge badge-blue">Pending</span></li>
          <li>JO-0045 — Engine Check <span class="badge badge-orange">In Progress</span></li>
          <li>JO-0046 — Full Service <span class="badge badge-blue">Pending</span></li>
        </ul>
      </div>
    </div>
  </div>
</section>

<!-- ===== About ===== -->
<section id="about">
  <div class="container">
    <div class="section-head">
      <p class="section-label">Why Autometric</p>
      <h2 class="section-title">Everything your shop needs</h2>
      <p class="section-sub">Streamline operations from front desk to garage floor with tools built for every member of your team.</p>
    </div>
    <div class="about-grid">
      <div class="about-card">
        <div class="about-icon">🔧</div>
        <h3>Job Order Tracking</h3>
        <p>Create, assign, and monitor job orders in real time from intake to completion.</p>
      </div>
      <div class="about-card">
        <div class="about-icon">📦</div>
        <h3>Parts Inventory</h3>
        <p>Track stock levels, issue parts to jobs, and get low-stock alerts before you run out.</p>
      </div>
      <div class="about-card">
        <div class="about-icon">📅</div>
        <h3>Appointments</h3>
        <p>Schedule and manage customer appointments with ease from the receptionist portal.</p>
      </div>
      <div class="about-card">
        <div class="about-icon">🤝</div>
        <h3>Supplier Coordination</h3>
        <p>Send purchase orders to suppliers and track fulfillment status automatically.</p>
      </div>
      <div class="about-card">
        <div class="about-icon">📊</div>
        <h3>Reports & Insights</h3>
        <p>Owners get financial reports covering revenue, labor, and parts costs by date range.</p>
      </div>
      <div class="about-card">
        <div class="about-icon">🔒</div>
        <h3>Role-Based Access</h3>
        <p>Each staff member sees only what's relevant to their role — nothing more, nothing less.</p>
      </div>
    </div>
  </div>
</section>

<!-- ===== Portals ===== -->
<section id="roles">
  <div class="container">
    <div class="section-head">
      <p class="section-label">User Portals</p>
      <h2 class="section-title">A portal for every role</h2>
      <p class="section-sub">Each team member logs in to a dedicated portal tailored to their responsibilities.</p>
    </div>
    <div class="roles-grid">
      <div class="role-card">
        <div class="role-icon">👑</div>
        <h3>Owner</h3>
        <p>Full system access — user management, financial reports, and audit logs.</p>
      </div>
      <div class="role-card">
        <div class="role-icon">🗂️</div>
        <h3>Manager</h3>
        <p>Oversee all job orders, approve completed work, and assign mechanics.</p>
      </div>
      <div class="role-card">
        <div class="role-icon">🖥️</div>
        <h3>Receptionist</h3>
        <p>Handle customer intake, create job orders, and manage appointments.</p>
      </div>
      <div class="role-card">
        <div class="role-icon">🔩</div>
        <h3>Mechanic</h3>
        <p>View assigned jobs, update repair progress, and log labor notes.</p>
      </div>
      <div class="role-card">
        <div class="role-icon">📦</div>
        <h3>Partsman</h3>
        <p>Manage inventory, issue parts to jobs, and generate purchase orders.</p>
      </div>
      <div class="role-card">
        <div class="role-icon">🚚</div>
        <h3>Supplier</h3>
        <p>Review incoming purchase orders and confirm or decline fulfillment.</p>
      </div>
    </div>
  </div>
</section>

<!-- ===== CTA ===== -->
<section class="cta-section">
  <div class="container">
    <h2>Ready to streamline your shop?</h2>
    <p>Log in to your portal and get to work.</p>
    <a href="index.php" class="btn btn-white">Get Started</a>
  </div>
</section>

<!-- ===== Contact ===== -->
<section id="contact">
  <div class="container">
    <div class="section-head">
      <p class="section-label">Contact</p>
      <h2 class="section-title">Get in touch</h2>
      <p class="section-sub">Questions about the system? Reach out to the admin team.</p>
    </div>
    <div class="contact-grid">
      <div class="contact-info">
        <p>For system access, account issues, or general inquiries, contact the Quick Monkee admin team below.</p>
        <div class="contact-detail"><span>📍</span><span>Quick Monkee Oil Changers, Philippines</span></div>
        <div class="contact-detail"><span>📞</span><span>+63 XXX XXX XXXX</span></div>
        <div class="contact-detail"><span>📧</span><span>admin@quickmonkee.com</span></div>
      </div>
      <form class="contact-form" onsubmit="return false;">
        <input type="text" placeholder="Your Name" required />
        <input type="email" placeholder="Email Address" required />
        <textarea placeholder="Your message..."></textarea>
        <button type="submit" class="btn btn-primary">Send Message</button>
      </form>
    </div>
  </div>
</section>

<?php include 'includes/footer.php'; ?>
