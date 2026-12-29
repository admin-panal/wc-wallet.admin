<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>WC WALLET - Admin Panel</title>
  <style>
    :root {
      --gold: #d4a017;
      --gold-bright: #f5cb4c;
      --ink: #111318;
      --muted: #6c7280;
      --card: #ffffff;
      --line: #d4dae3;
      --danger: #c62828;
      --ok: #1b7f4b;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
      color: var(--ink);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      padding: 0;
      background-color: #f4f5f7;
      background-image:
        radial-gradient(circle at 86% 7%, rgba(212,160,23,.55) 0 4.5px, transparent 5px),
        radial-gradient(circle at 90% 7%, rgba(212,160,23,.55) 0 4.5px, transparent 5px),
        radial-gradient(circle at 94% 7%, rgba(212,160,23,.55) 0 4.5px, transparent 5px),
        radial-gradient(circle at 98% 7%, rgba(212,160,23,.55) 0 4.5px, transparent 5px),
        radial-gradient(circle at 86% 10%, rgba(212,160,23,.42) 0 4.5px, transparent 5px),
        radial-gradient(circle at 90% 10%, rgba(212,160,23,.42) 0 4.5px, transparent 5px),
        radial-gradient(circle at 94% 10%, rgba(212,160,23,.42) 0 4.5px, transparent 5px),
        radial-gradient(circle at 98% 10%, rgba(212,160,23,.42) 0 4.5px, transparent 5px),
        radial-gradient(circle at 86% 13%, rgba(212,160,23,.3) 0 4.5px, transparent 5px),
        radial-gradient(circle at 90% 13%, rgba(212,160,23,.3) 0 4.5px, transparent 5px),
        radial-gradient(circle at 94% 13%, rgba(212,160,23,.3) 0 4.5px, transparent 5px),
        radial-gradient(circle at 98% 13%, rgba(212,160,23,.3) 0 4.5px, transparent 5px),
        linear-gradient(155deg, #121419 0%, #121419 25%, transparent 25.3%),
        linear-gradient(28deg, transparent 78%, rgba(212,160,23,.26) 78.3%, rgba(212,160,23,.1) 100%),
        linear-gradient(180deg, #fafbfc 0%, #eef1f5 100%);
      background-repeat: no-repeat;
    }
    .app {
      width: 100%;
      max-width: 440px;
      position: relative;
      padding: 18px 16px 96px;
      overflow: hidden;
    }
    .bg-gold-swoosh {
      position: absolute;
      top: 56px;
      left: -40px;
      width: 310px;
      height: 118px;
      border-radius: 999px;
      border: 6px solid transparent;
      background: linear-gradient(95deg, #b8830d, #f7d560, #c89415) border-box;
      -webkit-mask: linear-gradient(#fff 0 0) padding-box, linear-gradient(#fff 0 0);
      -webkit-mask-composite: xor;
      mask-composite: exclude;
      transform: rotate(-16deg);
      pointer-events: none;
      opacity: .92;
    }
    .bg-gold-wedge {
      position: fixed;
      right: -32px;
      top: 32%;
      width: 120px;
      height: 220px;
      background: linear-gradient(180deg, #f3ca47, #c99212);
      clip-path: polygon(100% 0, 0 48%, 100% 100%);
      opacity: .88;
      pointer-events: none;
      z-index: 0;
    }
    .app > *:not(.bg-gold-swoosh) { position: relative; z-index: 1; }
    .brand { text-align: center; margin: 6px auto 12px; padding-top: 4px; }
    .brand-logo-wrap {
      display: inline-flex;
      flex-direction: column;
      align-items: center;
      padding: 8px 20px 6px;
      border-radius: 22px;
      background: rgba(255, 255, 255, 0.88);
      box-shadow: 0 8px 24px rgba(17, 19, 24, 0.12);
      border: 1.5px solid rgba(212, 160, 23, 0.55);
    }
    .brand-mark {
      font-size: 56px;
      font-weight: 900;
      letter-spacing: -2px;
      line-height: 0.92;
      background: linear-gradient(180deg, #272b35 0%, #090b0f 100%);
      -webkit-background-clip: text;
      color: transparent;
      filter: drop-shadow(0 3px 0 rgba(212, 160, 23, 0.45));
    }
    .brand-sub {
      font-size: 16px;
      font-weight: 900;
      letter-spacing: 3.5px;
      color: #111318;
      margin-top: 4px;
    }
    .panel-title {
      text-align: center;
      font-size: 26px;
      font-weight: 800;
      letter-spacing: -0.3px;
      margin: 12px 0 12px;
      color: #111318;
    }
    .pill-dark {
      background: linear-gradient(180deg, #20232b 0%, #0d0f13 100%);
      color: #ffffff;
      border: 2.5px solid var(--gold);
      border-radius: 999px;
      padding: 12px 20px;
      text-align: center;
      font-weight: 700;
      font-size: 18px;
      margin: 0 auto 18px;
      max-width: 360px;
      box-shadow: 0 6px 18px rgba(17, 19, 24, 0.18);
    }
    .card {
      background: var(--card);
      border: 3px solid var(--gold);
      border-radius: 28px;
      padding: 24px 18px 22px;
      box-shadow: 0 14px 34px rgba(17, 19, 24, 0.12);
    }
    .card-dark { background: linear-gradient(180deg, #17191f, #0d0f13); color: #fff; }
    .view { display: none; }
    .view.active { display: block; }
    .field {
      display: flex;
      align-items: center;
      gap: 10px;
      background: #ffffff;
      color: var(--ink);
      border: 1.8px solid var(--line);
      border-radius: 999px;
      padding: 12px 16px;
      margin-bottom: 14px;
      box-shadow: inset 0 1px 2px rgba(17,19,24,.04);
    }
    .card-dark .field { border: 2px solid var(--gold); }
    .field input {
      border: 0;
      outline: 0;
      background: transparent;
      width: 100%;
      font-size: 16px;
      color: var(--ink);
    }
    .field input::placeholder { color: #8c93a0; }
    .field-divider { width: 1.5px; height: 22px; background: #d5dae2; flex-shrink: 0; }
    .icon-svg { width: 19px; height: 19px; flex-shrink: 0; color: #111318; }
    .prefix { font-weight: 700; font-size: 15px; white-space: nowrap; }
    .eye-btn {
      border: 0;
      background: transparent;
      cursor: pointer;
      padding: 2px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      color: #111318;
    }
    .eye-btn svg { width: 22px; height: 22px; }
    .btn-gold {
      width: 100%;
      border: 2px solid var(--gold);
      border-radius: 999px;
      padding: 14px 20px;
      font-size: 20px;
      font-weight: 800;
      cursor: pointer;
      color: #ffffff;
      background: linear-gradient(180deg, #1f222a 0%, #0d0f13 100%);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      box-shadow: 0 6px 16px rgba(17,19,24,.18);
    }
    .card-dark .btn-gold {
      color: #111318;
      border: 0;
      background: linear-gradient(180deg, var(--gold-bright), var(--gold));
    }
    .btn-outline {
      width: 100%;
      border: 2px solid #111318;
      border-radius: 999px;
      padding: 14px 18px;
      font-size: 18px;
      font-weight: 700;
      background: #ffffff;
      color: #111318;
      cursor: pointer;
      margin-top: 8px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
    }
    .row-between {
      display: flex;
      justify-content: space-between;
      align-items: center;
      font-size: 15px;
      margin: 16px 4px 14px;
      gap: 10px;
    }
    .remember-label {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-weight: 700;
      cursor: pointer;
    }
    .remember-label input[type="checkbox"] {
      width: 20px;
      height: 20px;
      accent-color: #111318;
      cursor: pointer;
    }
    .link-btn {
      border: 0;
      background: transparent;
      color: inherit;
      text-decoration: underline;
      font-weight: 700;
      font-size: 15px;
      cursor: pointer;
      padding: 0;
    }
    .divider-row {
      display: flex;
      align-items: center;
      gap: 12px;
      font-weight: 800;
      font-size: 14px;
      color: #2b303a;
      margin: 14px 0 10px;
    }
    .divider-row::before,
    .divider-row::after {
      content: "";
      flex: 1;
      height: 1.5px;
      background: linear-gradient(90deg, transparent, var(--gold), transparent);
    }
    .register-prompt { text-align: center; font-size: 15px; color: #252932; margin-top: 16px; }
    .register-prompt .link-btn { color: #b47c04; font-weight: 800; }
    .top-bar {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 14px;
      padding-bottom: 10px;
      border-bottom: 1px solid rgba(217,167,38,.35);
    }
    .back-pill {
      border: 2px solid var(--gold);
      background: #14171d;
      color: #fff;
      border-radius: 999px;
      padding: 6px 12px;
      font-weight: 700;
      cursor: pointer;
    }
    .otp-chip {
      border: 0;
      border-radius: 999px;
      padding: 7px 13px;
      font-weight: 800;
      font-size: 13px;
      background: linear-gradient(180deg, var(--gold-bright), var(--gold));
      color: #111318;
      cursor: pointer;
      white-space: nowrap;
    }
    .otp-chip:disabled { opacity: .65; cursor: not-allowed; }
    .msg {
      min-height: 20px;
      font-size: 13px;
      font-weight: 700;
      text-align: center;
      margin-top: 10px;
      color: var(--danger);
    }
    .msg.ok { color: var(--ok); }
    .modal-backdrop {
      position: fixed;
      inset: 0;
      background: rgba(0, 0, 0, 0.62);
      display: none;
      align-items: center;
      justify-content: center;
      padding: 16px;
      z-index: 50;
    }
    .modal-backdrop.open { display: flex; }
    .modal-box {
      width: 100%;
      max-width: 380px;
      background: #fff;
      border: 3px solid var(--gold);
      border-radius: 22px;
      padding: 20px 16px;
      position: relative;
    }
    .close-x {
      position: absolute;
      top: 14px;
      right: 14px;
      width: 32px;
      height: 32px;
      border-radius: 50%;
      border: 0;
      background: #14171d;
      color: #fff;
      font-weight: 800;
      cursor: pointer;
    }
    .session-bar {
      display: none;
      justify-content: space-between;
      align-items: center;
      background: #14171d;
      color: #fff;
      border: 2px solid var(--gold);
      border-radius: 999px;
      padding: 8px 14px;
      font-size: 13px;
      margin-bottom: 12px;
    }
    .session-bar.open { display: flex; }
    .toast {
      position: fixed;
      left: 50%;
      top: 48%;
      transform: translate(-50%, -50%);
      background: rgba(17, 19, 24, 0.94);
      color: #fff;
      padding: 10px 18px;
      border-radius: 12px;
      font-weight: 700;
      font-size: 14px;
      opacity: 0;
      pointer-events: none;
      transition: opacity .2s ease;
      z-index: 90;
    }
    .toast.show { opacity: 1; }
    .footer-badge {
      position: fixed;
      left: 50%;
      bottom: 0;
      transform: translateX(-50%);
      width: 100%;
      max-width: 440px;
      background: linear-gradient(90deg, #b8830d, #f5cb4c 24%, #111318 28%, #111318 72%, #f5cb4c 76%, #b8830d);
      color: var(--gold-bright);
      border-top: 2px solid var(--gold);
      padding: 18px 12px 14px;
      text-align: center;
      font-size: 13px;
      font-weight: 800;
      letter-spacing: 2.5px;
      z-index: 20;
    }
    .footer-lock {
      position: absolute;
      top: -22px;
      left: 50%;
      transform: translateX(-50%);
      width: 44px;
      height: 44px;
      border-radius: 12px;
      background: #111318;
      border: 2.5px solid var(--gold);
      display: flex;
      align-items: center;
      justify-content: center;
      color: var(--gold-bright);
    }
  </style>
</head>
<body>
  <div class="bg-gold-wedge"></div>

  <div class="app">
    <div class="bg-gold-swoosh"></div>

    <div class="brand">
      <div class="brand-logo-wrap">
        <div class="brand-mark">WC</div>
        <div class="brand-sub">WALLET</div>
      </div>
    </div>

    <div id="sessionBar" class="session-bar">
      <span id="sessionText">Logged in</span>
      <button id="logoutBtn" class="link-btn" type="button">Logout</button>
    </div>

    <!-- LOGIN VIEW -->
    <section id="loginView" class="view active">
      <div class="panel-title">Admin Panel</div>
      <div class="pill-dark">Login to Your Account</div>
      <div class="card">
        <form id="loginForm" novalidate>
          <div class="field">
            <svg class="icon-svg" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
              <path d="M12 12a4.5 4.5 0 1 0-4.5-4.5A4.5 4.5 0 0 0 12 12Zm0 2.25c-4.2 0-7.5 2.1-7.5 4.65V21h15v-2.1c0-2.55-3.3-4.65-7.5-4.65Z"/>
            </svg>
            <span class="field-divider"></span>
            <input id="loginPhone" type="tel" inputmode="numeric" placeholder="Phone Number" autocomplete="tel" />
          </div>

          <div class="field">
            <svg class="icon-svg" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
              <path d="M17 10h-1V7a4 4 0 0 0-8 0v3H7a2 2 0 0 0-2 2v8a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-8a2 2 0 0 0-2-2Zm-6.8-3a1.8 1.8 0 0 1 3.6 0v3h-3.6V7Zm2.7 9.4V18a.9.9 0 0 1-1.8 0v-1.6a1.5 1.5 0 1 1 1.8 0Z"/>
            </svg>
            <span class="field-divider"></span>
            <input id="loginPassword" type="password" placeholder="Password" autocomplete="current-password" />
            <button type="button" class="eye-btn" data-toggle="loginPassword" aria-label="Toggle password visibility">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round">
                <path d="M17.94 17.94A10.94 10.94 0 0 1 12 20c-6 0-10-8-10-8a18.45 18.45 0 0 1 5.06-5.94"/>
                <path d="M9.9 4.24A10.94 10.94 0 0 1 12 4c6 0 10 8 10 8a18.5 18.5 0 0 1-2.16 3.19"/>
                <path d="M14.12 14.12a3 3 0 1 1-4.24-4.24"/>
                <line x1="2" y1="2" x2="22" y2="22"/>
              </svg>
            </button>
          </div>

          <div class="field">
            <svg class="icon-svg" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
              <path d="M12 2 4 5.5v6.2c0 5.3 3.4 9.9 8 11.3 4.6-1.4 8-6 8-11.3V5.5L12 2Zm3.6 8.8-4.2 4.2a1 1 0 0 1-1.4 0l-1.6-1.6a1 1 0 0 1 1.4-1.4l.9.9 3.5-3.5a1 1 0 0 1 1.4 1.4Z"/>
            </svg>
            <span class="field-divider"></span>
            <input id="loginPin" type="password" inputmode="numeric" pattern="[0-9]*" maxlength="6" placeholder="6 Digit Pin" />
            <button type="button" class="eye-btn" data-toggle="loginPin" aria-label="Toggle PIN visibility">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round">
                <path d="M17.94 17.94A10.94 10.94 0 0 1 12 20c-6 0-10-8-10-8a18.45 18.45 0 0 1 5.06-5.94"/>
                <path d="M9.9 4.24A10.94 10.94 0 0 1 12 4c6 0 10 8 10 8a18.5 18.5 0 0 1-2.16 3.19"/>
                <path d="M14.12 14.12a3 3 0 1 1-4.24-4.24"/>
                <line x1="2" y1="2" x2="22" y2="22"/>
              </svg>
            </button>
          </div>

          <button type="submit" class="btn-gold">
            <span>→]</span>
            <span>Login</span>
          </button>

          <div class="row-between">
            <label class="remember-label"><input id="rememberMe" type="checkbox" checked /> Remember Me</label>
            <button type="button" id="openResetBtn" class="link-btn">Forgot Password?</button>
          </div>

          <div class="divider-row">OR</div>
          <button type="button" id="openSupportBtn" class="btn-outline">
            <svg class="icon-svg" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
              <path d="M12 3a9 9 0 0 0-9 9v6a2 2 0 0 0 2 2h2v-7H5v-1a7 7 0 0 1 14 0v1h-2v7h2a2 2 0 0 0 2-2v-6a9 9 0 0 0-9-9Z"/>
            </svg>
            <span>Contact Support</span>
          </button>

          <div class="register-prompt">
            Don't have an account?
            <button type="button" id="openRegisterBtn" class="link-btn">Register Now</button>
          </div>
          <div id="loginMsg" class="msg"></div>
        </form>
      </div>
    </section>

    <!-- REGISTER VIEW -->
    <section id="registerView" class="view">
      <div class="card card-dark">
        <div class="top-bar">
          <button type="button" class="back-pill" data-back="loginView">← Back</button>
          <strong style="font-size:18px;">Register Agent</strong>
        </div>
        <form id="registerForm" novalidate>
          <div class="field"><span>👤</span><input id="regName" type="text" placeholder="Full Name" /></div>
          <div class="field"><span>🔒</span><input id="regPassword" type="password" placeholder="Password" /></div>
          <div class="field">
            <span>📞</span><span class="prefix">+91</span>
            <input id="regPhone" type="tel" inputmode="numeric" maxlength="10" placeholder="Phone Number" />
          </div>
          <div class="field"><span>🔒</span><input id="regPin" type="password" inputmode="numeric" pattern="[0-9]*" maxlength="6" placeholder="6 Digit Pin" /></div>
          <div class="field">
            <span>✉</span>
            <input id="regOtp" type="text" inputmode="numeric" maxlength="6" placeholder="OTP Code" />
            <button type="button" id="regOtpBtn" class="otp-chip">Send</button>
          </div>
          <div class="field"><span>🔗</span><input id="regInvite" type="text" placeholder="Invite Code (Optional)" /></div>
          <button type="submit" class="btn-gold">Sign Up</button>
          <div id="regMsg" class="msg"></div>
        </form>
      </div>
    </section>

    <!-- RESET PASSWORD VIEW -->
    <section id="resetView" class="view">
      <div class="card">
        <div class="top-bar">
          <button type="button" class="back-pill" data-back="loginView">← Back</button>
          <strong style="font-size:18px;">Reset Password</strong>
        </div>
        <form id="resetForm" novalidate>
          <div class="field">
            <span>📞</span><span class="prefix">+91</span>
            <input id="resetPhone" type="tel" inputmode="numeric" maxlength="10" placeholder="Phone Number" />
          </div>
          <div class="field"><span>🔒</span><input id="resetPassword" type="password" placeholder="New Password" /></div>
          <div class="field">
            <span>✉</span>
            <input id="resetOtp" type="text" inputmode="numeric" maxlength="6" placeholder="OTP Code" />
            <button type="button" id="resetOtpBtn" class="otp-chip">Send</button>
          </div>
          <button type="submit" class="btn-gold">Update Password</button>
          <div id="resetMsg" class="msg"></div>
        </form>
      </div>
    </section>

    <!-- SUPPORT VIEW -->
    <section id="supportView" class="view">
      <div class="card">
        <div class="top-bar">
          <button type="button" class="back-pill" data-back="loginView">← Back</button>
          <strong style="font-size:18px;">Support &amp; Policy</strong>
        </div>
        <h3 style="margin:6px 0; color:#b37d00;">Admin Support Desk</h3>
        <p style="margin:0 0 14px; line-height:1.5;">
          For agent onboarding, account access, or security verification assistance, please reach out to your authorized desk administrator.
        </p>
        <h3 style="margin:6px 0; color:#b37d00;">Data &amp; Privacy Protection</h3>
        <p style="margin:0; line-height:1.5;">
          Account credentials and verification codes are handled strictly for authentication and account security.
        </p>
      </div>
    </section>

    <div class="footer-badge">
      <div class="footer-lock" aria-hidden="true">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor">
          <path d="M17 10h-1V7a4 4 0 0 0-8 0v3H7a2 2 0 0 0-2 2v8a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-8a2 2 0 0 0-2-2Zm-6.8-3a1.8 1.8 0 0 1 3.6 0v3h-3.6V7Z"/>
        </svg>
      </div>
      SAFE • SECURE • RELIABLE
    </div>
  </div>

  <!-- LOGIN OTP VERIFICATION MODAL -->
  <div id="verifyModal" class="modal-backdrop" aria-hidden="true">
    <div cla
