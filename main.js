document.addEventListener('DOMContentLoaded', () => {
    const buttons = document.querySelectorAll('.menu-categories button');
    const menuGrid = document.getElementById('menu-grid');
    let menuData = [];

    // Завантаження меню
    async function loadMenu() {
        try {
            const res = await fetch('http://localhost:3000/menu');
            menuData = await res.json();
            const activeCategory = document.querySelector('.menu-categories button.active').dataset.category;
            showCategory(activeCategory);
        } catch (err) {
            console.error('Помилка завантаження меню:', err);
        }
    }

    function showCategory(category) {
        menuGrid.innerHTML = '';
        menuData.filter(i => i.category === category)
            .forEach(item => {
                const div = document.createElement('div');
                div.className = 'menu-item';
                div.innerHTML = `
<img src="http://localhost:3000/${item.image_path}" alt="${item.title}">
<div class="menu-text">
    <h3>${item.title}</h3>
    <p>${item.description}</p>
    <div class="menu-price">${item.price} грн</div>
</div>`;
                menuGrid.appendChild(div);
            });
    }

    buttons.forEach(btn => {
        btn.addEventListener('click', () => {
            buttons.forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            showCategory(btn.dataset.category);
        });
    });

    loadMenu();

    // Модальні вікна
    const loginModal = document.getElementById('login-modal');
    const registerModal = document.getElementById('register-modal');
    const showLoginBtn = document.getElementById('show-login');
    const showRegisterBtn = document.getElementById('show-register');
    const backToLoginBtn = document.getElementById('back-to-login');

    const loginButton = document.getElementById('login-button');
    const loginMessage = document.getElementById('login-message');
    const registerButton = document.getElementById('register-button');
    const registerMessage = document.getElementById('register-message');

    showLoginBtn.addEventListener('click', e => {
        e.preventDefault();
        loginModal.style.display = 'block';
    });

    showRegisterBtn.addEventListener('click', e => {
        e.preventDefault();
        loginModal.style.display = 'none';
        registerModal.style.display = 'block';
    });

    backToLoginBtn.addEventListener('click', e => {
        e.preventDefault();
        registerModal.style.display = 'none';
        loginModal.style.display = 'block';
    });

    window.addEventListener('click', e => {
        if (e.target === loginModal) loginModal.style.display = 'none';
        if (e.target === registerModal) registerModal.style.display = 'none';
    });

    // ===================== LOGIN
    loginButton.addEventListener('click', async () => {
        const login = document.getElementById('login-username').value;
        const password = document.getElementById('login-password').value;
        try {
            const res = await fetch('http://localhost:3000/login', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ login, password })
            });
            const data = await res.json();
            if (res.ok) {
                loginMessage.style.color = 'green';
                loginMessage.textContent = data.message;
                setTimeout(() => {
                    loginModal.style.display = 'none';
                    window.location.href = data.role === 'admin' ? '/admin' : '/client';
                }, 1000);
            } else {
                loginMessage.style.color = 'red';
                loginMessage.textContent = data.message;
            }
        } catch (err) {
            loginMessage.style.color = 'red';
            loginMessage.textContent = 'Помилка сервера!';
            console.error(err);
        }
    });

    // ===================== REGISTER
    registerButton.addEventListener('click', async () => {
        const name = document.getElementById('register-name').value;
        const email = document.getElementById('register-email').value;
        const login = document.getElementById('register-username').value;
        const password = document.getElementById('register-password').value;
        try {
            const res = await fetch('http://localhost:3000/register', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ name, email, login, password })
            });
            const data = await res.json();
            if (res.ok) {
                registerMessage.style.color = 'green';
                registerMessage.textContent = data.message;
                setTimeout(() => {
                    registerModal.style.display = 'none';
                    loginModal.style.display = 'block';
                }, 1000);
            } else {
                registerMessage.style.color = 'red';
                registerMessage.textContent = data.message;
            }
        } catch (err) {
            registerMessage.style.color = 'red';
            registerMessage.textContent = 'Помилка сервера!';
            console.error(err);
        }
    });
});
