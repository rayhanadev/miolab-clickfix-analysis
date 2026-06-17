// public/js/login.js — авторизация и переключение видимости пароля
(() => {
    const passInput = document.getElementById('password');
    const pwToggle  = document.querySelector('.pw-toggle');
    const loginForm = document.getElementById('loginForm');
    const btnSignIn = document.getElementById('btnSignIn');

    // Переключение видимости пароля
    if (passInput && pwToggle) {
        const setState = (show) => {
            passInput.type = show ? 'text' : 'password';
            pwToggle.setAttribute('aria-pressed', String(show));
            pwToggle.setAttribute('aria-label', show ? 'Hide password' : 'Show password');

            // если в кнопке есть две иконки (.icon-eye / .icon-eye-off), покажем нужную
            pwToggle.querySelector('.icon-eye')?.toggleAttribute('hidden', show);
            pwToggle.querySelector('.icon-eye-off')?.toggleAttribute('hidden', !show);
        };

        pwToggle.addEventListener('click', () => {
            const show = passInput.type === 'password';
            setState(show);
        });
    }

    // Обработка формы авторизации
    if (loginForm) {
        loginForm.addEventListener('submit', async (e) => {
            e.preventDefault();
            
            const formData = new FormData(loginForm);
            
            const loginData = {
                login: formData.get('login'),
                password: formData.get('password')
            };

            // Убираем предыдущие ошибки при новой попытке
            document.querySelectorAll('.error').forEach(el => {
                el.textContent = '';
                el.style.visibility = 'hidden';
            });
            
            // Валидация
            if (!loginData.login || !loginData.password) {
                showError('All fields are required');
                return;
            }

            btnSignIn.disabled = true;
            btnSignIn.textContent = 'Signing in...';

            try {
                const response = await fetch('/api/login', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify(loginData)
                });

                const data = await response.json();

                // Сначала проверяем, требуется ли 2FA (даже если статус 200)
                if (data.requires2FA === true && data.sessionToken) {
                    // Требуется 2FA - показываем форму ввода кода
                    show2FAForm(data.sessionToken);
                } else if (response.ok && data.token) {
                    // Успешный вход без 2FA - сохраняем токен и refresh token
                    localStorage.setItem('authToken', data.token);
                    if (data.refreshToken) {
                        localStorage.setItem('refreshToken', data.refreshToken);
                    }
                    localStorage.setItem('userData', JSON.stringify(data.user));
                    
                    // Перенаправляем на dashboard
                    window.location.href = '/dashboard';
                } else {
                    // Проверяем, истекла ли подписка
                    if (data.subscriptionExpired || data.error === 'Subscription expired') {
                        showSubscriptionExpiredPopup();
                    } else {
                        // Показываем ошибку
                        const errorMessage = data.error || 'Authorization error';
                        showError(errorMessage);
                    }
                }
            } catch (error) {
                console.error('Error:', error);
                showError('Connection error. Please try again.');
            } finally {
                btnSignIn.disabled = false;
                btnSignIn.textContent = 'Sign in';
            }
        });
    }

    function showError(message) {
        // Удаляем предыдущие ошибки
        document.querySelectorAll('.error').forEach(el => {
            el.textContent = '';
            el.style.visibility = 'hidden';
        });
        
        // Показываем ошибку в поле пароля
        const passwordError = document.querySelector('#password').closest('.field')?.querySelector('.error');
        if (passwordError) {
            passwordError.textContent = message;
            passwordError.style.visibility = 'visible';
        }
    }
    
    function showSubscriptionExpiredPopup() {
        const modal = document.createElement('div');
        modal.id = 'subscriptionExpiredModal';
        modal.style.cssText = `
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.8);
            z-index: 10000;
            display: flex;
            align-items: center;
            justify-content: center;
        `;
        
        const qtoxId = '76E4B082C6AF1B6BC4EAD8071B74DCC45A9FE57FBFBE93CB63917BB383DEB02443E6C210F944';
        
        modal.innerHTML = `
            <div style="
                background: #1a1d23;
                border-radius: 12px;
                padding: 40px;
                max-width: 700px;
                width: 90%;
                color: #fff;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.5);
            ">
                <h2 style="margin: 0 0 20px 0; color: #ff6b6b; font-size: 28px; text-align: center;">⚠️ Subscription Expired</h2>
                <p style="margin: 0 0 30px 0; color: #e9ecef; line-height: 1.6; font-size: 16px; text-align: center;">
                    Your subscription has expired. Please contact us to renew your subscription.
                </p>
                <div style="
                    background: #2d2d2d;
                    padding: 20px;
                    border-radius: 8px;
                    margin-bottom: 30px;
                    font-family: monospace;
                    font-size: 14px;
                    line-height: 2;
                    color: #51cf66;
                ">
                    <div style="margin-bottom: 15px;">
                        <strong style="font-size: 16px; color: #fff;">qTox:</strong>
                        <div style="word-break: break-all; margin-top: 5px;">${qtoxId}</div>
                    </div>
                    <div style="margin-bottom: 15px;">
                        <strong style="font-size: 16px; color: #fff;">XMPP:</strong>
                        <div style="margin-top: 5px;">MioLab@exploit.im</div>
                    </div>
                    <div>
                        <strong style="font-size: 16px; color: #fff;">Telegram:</strong>
                        <div style="margin-top: 5px;">@MioLab1</div>
                    </div>
                </div>
                <button onclick="this.closest('div[id=subscriptionExpiredModal]').remove()" style="
                    width: 100%;
                    padding: 14px;
                    background: #4dabf7;
                    border: none;
                    border-radius: 6px;
                    color: #fff;
                    font-size: 16px;
                    font-weight: 600;
                    cursor: pointer;
                    transition: background 0.2s;
                " onmouseover="this.style.background='#339af0'" onmouseout="this.style.background='#4dabf7'">
                    Close
                </button>
            </div>
        `;
        
        document.body.appendChild(modal);
    }
    
    function show2FAForm(sessionToken) {
        // Скрываем форму логина
        if (loginForm) {
            loginForm.style.display = 'none';
        }
        
        // Создаем форму для 2FA
        const twoFactorForm = document.createElement('div');
        twoFactorForm.id = 'twoFactorForm';
        twoFactorForm.style.cssText = `
            max-width: 400px;
            margin: 0 auto;
            padding: 40px 20px;
        `;
        
        twoFactorForm.innerHTML = `
            <h2 style="color: #fff; margin-bottom: 20px; text-align: center;">Two-Factor Authentication</h2>
            <p style="color: #9aa0a6; margin-bottom: 30px; text-align: center;">
                Code sent to your Telegram. Enter the 6-digit code (valid for 30 seconds):
            </p>
            <div class="field">
                <input class="input" id="twoFactorCode" type="text" placeholder="000000" maxlength="6" 
                       style="text-align: center; font-size: 24px; letter-spacing: 8px; font-weight: bold;" 
                       autocomplete="off" />
                <div class="error" style="visibility: hidden;"></div>
            </div>
            <div class="actions" style="margin-top: 20px;">
                <button class="btn" id="verify2FABtn" type="button" style="width: 100%;">Verify</button>
            </div>
            <div style="text-align: center; margin-top: 20px;">
                <button id="backToLoginBtn" style="
                    background: none;
                    border: none;
                    color: #4dabf7;
                    cursor: pointer;
                    text-decoration: underline;
                ">← Back to login</button>
            </div>
        `;
        
        // Добавляем форму
        const loginContainer = loginForm?.parentElement || document.body;
        loginContainer.appendChild(twoFactorForm);
        
        // Обработчики
        const codeInput = document.getElementById('twoFactorCode');
        const verifyBtn = document.getElementById('verify2FABtn');
        const backBtn = document.getElementById('backToLoginBtn');
        
        // Фокус на поле кода
        if (codeInput) {
            codeInput.focus();
            
            // Автоматический submit при вводе 6 цифр
            codeInput.addEventListener('input', (e) => {
                e.target.value = e.target.value.replace(/\D/g, '').substring(0, 6);
                if (e.target.value.length === 6) {
                    verify2FACode(sessionToken);
                }
            });
        }
        
        if (verifyBtn) {
            verifyBtn.addEventListener('click', () => verify2FACode(sessionToken));
        }
        
        if (backBtn) {
            backBtn.addEventListener('click', () => {
                twoFactorForm.remove();
                if (loginForm) loginForm.style.display = '';
                if (btnSignIn) {
                    btnSignIn.disabled = false;
                    btnSignIn.textContent = 'Sign in';
                }
            });
        }
        
        async function verify2FACode(sessionToken) {
            const code = codeInput.value.trim();
            
            if (!code || code.length !== 6) {
                showError('Please enter 6-digit code');
                return;
            }
            
            verifyBtn.disabled = true;
            verifyBtn.textContent = 'Verifying...';
            
            try {
                const response = await fetch('/api/verify-2fa', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({
                        sessionToken: sessionToken,
                        code: code
                    })
                });
                
                const data = await response.json();
                
                if (response.ok) {
                    // Успешная авторизация
                    localStorage.setItem('authToken', data.token);
                    if (data.refreshToken) {
                        localStorage.setItem('refreshToken', data.refreshToken);
                    }
                    localStorage.setItem('userData', JSON.stringify(data.user));
                    
                    window.location.href = '/dashboard';
                } else {
                    showError(data.error || 'Invalid code');
                    codeInput.value = '';
                    codeInput.focus();
                }
            } catch (error) {
                console.error('Error:', error);
                showError('Connection error. Please try again.');
            } finally {
                verifyBtn.disabled = false;
                verifyBtn.textContent = 'Verify';
            }
        }
    }
})();
