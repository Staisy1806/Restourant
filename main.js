document.addEventListener('DOMContentLoaded', () => {

    /* ================== MENU ================== */

    const mainButtons = document.querySelectorAll('.menu-section > .menu-categories:first-of-type button');
    const allSubmenus = document.querySelectorAll('.menu-categories.submenu');
    const menuGrid = document.getElementById('menu-grid');

    let menuData = [];

    async function loadMenu() {
        try {
            const res = await fetch('http://localhost:3000/menu');
            menuData = await res.json();

            const activeMainBtn = document.querySelector(
                '.menu-section > .menu-categories:first-of-type button.active'
            ) || mainButtons[0];
            activeMainBtn.classList.add('active');

            showSubmenu(activeMainBtn.dataset.category);

        } catch (err) {
            console.error('Помилка завантаження меню:', err);
        }
    }

    // ---------------- Функція показу категорії ----------------
    function showCategory(category, subcategory = null, subsubcategory = null) {
        menuGrid.innerHTML = '';

        let items = menuData.filter(item => item.category === category);

        if (subcategory) {
            items = items.filter(item => item.subcategory === subcategory);
        }

        if (subsubcategory) {
            items = items.filter(item => item.subsubcategory === subsubcategory);
        }

        items.forEach(item => {
            const div = document.createElement('div');
            div.className = 'menu-item';
            if (item.subcategory === 'wine') div.classList.add('wine-item');
            if (item.subcategory === 'stronger') div.classList.add('stronger-item');

            let weightText = item.weight.toString();
            if (['drinks', 'stronger'].includes(item.category) && !weightText.toLowerCase().includes('мл')) {
                weightText += ' мл';
            } else if (!['drinks', 'stronger'].includes(item.category) && !weightText.toLowerCase().includes('г')) {
                weightText += ' г';
            }

            div.innerHTML = `
            <img src="http://localhost:3000/${item.image_path}" alt="${item.title}">
            <div class="menu-text">
                <h3>${item.title}</h3>
                <p>${item.description}</p>
                <div class="details">
                    <span class="grams">${weightText}</span>
                    <span class="menu-price">${item.price} грн</span>
                </div>
            </div>
        `;
            menuGrid.appendChild(div);
        });
    }

    // ---------------- Функція показу підкатегорій ----------------
    function showSubmenu(category) {
        allSubmenus.forEach(sm => sm.style.display = 'none');

        const allSubSubmenus = document.querySelectorAll('.menu-categories.nested-submenu');
        allSubSubmenus.forEach(sm => sm.style.display = 'none');

        const wineSubmenu = document.getElementById('wine-submenu');
        const hotSubmenu = document.getElementById('hot-submenu');
        const strongerSubmenu = document.querySelector('.menu-categories.submenu[data-parent="stronger"]');
        const alcoholSubmenu = document.getElementById('alcohol-submenu');


        if (wineSubmenu) wineSubmenu.style.display = 'none';
        if (hotSubmenu) hotSubmenu.style.display = 'none';
        if (strongerSubmenu) strongerSubmenu.style.display = 'none';
        if (alcoholSubmenu) alcoholSubmenu.style.display = 'none';


        // -------------------- активне підменю для категорії --------------------
        let activeSubmenu = null;
        allSubmenus.forEach(sm => {
            if (sm.dataset.parent === category) {
                activeSubmenu = sm;
                sm.style.display = 'flex';
            }
        });

        if (!activeSubmenu) {
            showCategory(category);
            return;
        }

        const buttons = activeSubmenu.querySelectorAll('button');
        let activeBtn;

        if (category === 'drinks') {
            activeBtn = Array.from(buttons).find(b => b.dataset.subcategory === 'hot');
            if (!activeBtn) activeBtn = buttons[0];
        } else {
            activeBtn = activeSubmenu.querySelector('button.active') || buttons[0];
        }

        buttons.forEach(b => b.classList.remove('active'));
        activeBtn.classList.add('active');

        // -------------------- показуємо першу subsubcategory --------------------
        let firstSubSub = menuData.find(item => item.subcategory === activeBtn.dataset.subcategory)?.subsubcategory;

        if (category === 'drinks' && activeBtn.dataset.subcategory === 'hot' && hotSubmenu) {
            hotSubmenu.style.display = 'flex';
            const hotButtons = hotSubmenu.querySelectorAll('button');

            const coffeeBtn = Array.from(hotButtons).find(b => b.dataset.subsubcategory === 'coffee');
            if (coffeeBtn) {
                hotButtons.forEach(b => b.classList.remove('active'));
                coffeeBtn.classList.add('active');
                firstSubSub = coffeeBtn.dataset.subsubcategory;
            }

            hotButtons.forEach(nb => {
                nb.onclick = () => {
                    hotButtons.forEach(b => b.classList.remove('active'));
                    nb.classList.add('active');
                    showCategory(category, 'hot', nb.dataset.subsubcategory);
                };
            });
        }

        showCategory(category, activeBtn.dataset.subcategory, firstSubSub);

        // -------------------- обробка кліків головного підменю --------------------
        buttons.forEach(btn => {
            btn.onclick = () => {
                buttons.forEach(b => b.classList.remove('active'));
                btn.classList.add('active');

                if (wineSubmenu) wineSubmenu.style.display = 'none';
                if (hotSubmenu) hotSubmenu.style.display = 'none';
                if (alcoholSubmenu) alcoholSubmenu.style.display = 'none';


                if (btn.dataset.subcategory === 'wine' && wineSubmenu) {
                    wineSubmenu.style.display = 'flex';
                    const nestedButtons = wineSubmenu.querySelectorAll('button');
                    nestedButtons.forEach(b => b.classList.remove('active'));
                    nestedButtons[0].classList.add('active');
                    showCategory(category, 'wine', nestedButtons[0].dataset.subsubcategory);

                    nestedButtons.forEach(nb => {
                        nb.onclick = () => {
                            nestedButtons.forEach(b => b.classList.remove('active'));
                            nb.classList.add('active');
                            showCategory(category, 'wine', nb.dataset.subsubcategory);
                        };
                    });

                } else if (btn.dataset.subcategory === 'hot' && hotSubmenu) {
                    hotSubmenu.style.display = 'flex';
                    const hotButtons = hotSubmenu.querySelectorAll('button');
                } else if (btn.dataset.subcategory === 'alcohol' && alcoholSubmenu) {
                    alcoholSubmenu.style.display = 'flex';
                    const alcoholButtons = alcoholSubmenu.querySelectorAll('button');
                    alcoholButtons.forEach(b => b.classList.remove('active'));
                    alcoholButtons[0].classList.add('active');
                    showCategory(category, 'alcohol', alcoholButtons[0].dataset.subsubcategory);

                    alcoholButtons.forEach(nb => {
                        nb.onclick = () => {
                            alcoholButtons.forEach(b => b.classList.remove('active'));
                            nb.classList.add('active');
                            showCategory(category, 'alcohol', nb.dataset.subsubcategory);
                        };
                    });

                } else {
                    showCategory(category, btn.dataset.subcategory);
                }
            };
        });

        // -------------------- кнопки для вин --------------------
        if (wineSubmenu) {
            const nestedButtons = wineSubmenu.querySelectorAll('button');
            nestedButtons.forEach(btn => {
                btn.onclick = () => {
                    nestedButtons.forEach(b => b.classList.remove('active'));
                    btn.classList.add('active');
                    showCategory(category, 'wine', btn.dataset.subsubcategory);
                };
            });
        }
    }

    // ---------------- Обробка натискання на головні кнопки ----------------
    mainButtons.forEach(btn => {
        btn.addEventListener('click', () => {
            mainButtons.forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            showSubmenu(btn.dataset.category);
        });
    });

    loadMenu();

    /* ================== VALIDATION ================== */
    function isValidEmail(email) {
        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
    }

    function isValidPassword(password, name, login) {
        const hasNumber = /\d/.test(password);
        const lower = password.toLowerCase();

        if (!hasNumber) return false;
        if (lower === name.toLowerCase()) return false;
        if (lower === login.toLowerCase()) return false;

        return true;
    }

    /* ================== MODALS, LOGIN & REGISTER ================== */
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
            loginMessage.style.color = res.ok ? 'green' : 'red';
            loginMessage.textContent = data.message;

            if (res.ok) {
                setTimeout(() => {
                    loginModal.style.display = 'none';
                    window.location.href = data.role === 'admin' ? '/admin' : '/client';
                }, 1000);
            }

        } catch (err) {
            loginMessage.style.color = 'red';
            loginMessage.textContent = 'Помилка сервера!';
        }
    });

    registerButton.addEventListener('click', async () => {
        const name = document.getElementById('register-name').value.trim();
        const email = document.getElementById('register-email').value.trim();
        const login = document.getElementById('register-username').value.trim();
        const password = document.getElementById('register-password').value;

        if (!isValidEmail(email)) {
            registerMessage.style.color = 'red';
            registerMessage.textContent = 'Некоректний email';
            return;
        }

        if (!isValidPassword(password, name, login)) {
            registerMessage.style.color = 'red';
            registerMessage.textContent =
                'Пароль має містити цифри і не збігатися з імʼям або логіном';
            return;
        }

        try {
            const res = await fetch('http://localhost:3000/register', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ name, email, login, password })
            });

            const data = await res.json();
            registerMessage.style.color = res.ok ? 'green' : 'red';
            registerMessage.textContent = data.message;

            if (res.ok) {
                setTimeout(() => {
                    registerModal.style.display = 'none';
                    loginModal.style.display = 'block';
                }, 1000);
            }

        } catch (err) {
            registerMessage.style.color = 'red';
            registerMessage.textContent = 'Помилка сервера!';
        }
    });

});
