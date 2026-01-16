// ===================== ІМПОРТИ =====================
const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const { Pool } = require('pg');
const path = require('path');
const bcrypt = require('bcryptjs');

// ===================== СТВОРЮЄМО APP =====================
const app = express();
app.use(cors());
app.use(bodyParser.json());
app.use(express.static(__dirname));

// ===================== ПІДКЛЮЧЕННЯ ДО БАЗИ =====================
const db = new Pool({
    user: "postgres",
    password: "1234",
    host: "localhost",
    port: 5432,
    database: "restaurant"
});

// ===================== ГОЛОВНІ СТОРІНКИ =====================
app.get("/", (req, res) => {
    res.sendFile(path.join(__dirname, "client.html"));
});

app.get("/admin", (req, res) => {
    res.sendFile(path.join(__dirname, "admin.html"));
});

app.get("/client", (req, res) => {
    res.sendFile(path.join(__dirname, "client.html"));
});

// ===================== МЕНЮ =====================
app.get('/menu', async (req, res) => {
    try {
        const result = await db.query('SELECT * FROM menu ORDER BY id');
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Помилка при отриманні меню" });
    }
});

app.post('/menu', async (req, res) => {
    const { title, description, price } = req.body;

    if (!title || !description || !price)
        return res.status(400).json({ message: "Заповніть всі поля!" });

    try {
        await db.query(
            'INSERT INTO menu (title, description, price, category, image_path) VALUES ($1,$2,$3,$4,$5)',
            [title, description, price, "food", "Images/default.jpg"]
        );
        res.json({ message: "Страву додано" });
    } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Помилка при додаванні" });
    }
});

app.put('/menu/:id', async (req, res) => {
    const { id } = req.params;
    const { description, price } = req.body;

    try {
        await db.query(
            "UPDATE menu SET description=$1, price=$2 WHERE id=$3",
            [description, price, id]
        );
        res.json({ message: "Збережено" });
    } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Помилка при оновленні" });
    }
});

// ===================== РЕЄСТРАЦІЯ =====================
app.post("/register", async (req, res) => {
    const { name, email, login, password } = req.body;

    if (!name || !email || !login || !password)
        return res.status(400).json({ message: "Заповніть всі поля!" });

    try {
        const userCheck = await db.query("SELECT * FROM users WHERE login=$1", [login]);

        if (userCheck.rows.length > 0)
            return res.status(400).json({ message: "Такий логін вже існує!" });

        const hash = await bcrypt.hash(password.trim(), 10);

        await db.query(
            "INSERT INTO users(name, email, login, password, role) VALUES ($1,$2,$3,$4,$5)",
            [name, email, login.trim(), hash, "user"]
        );

        res.json({ message: "Реєстрація успішна!" });

    } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Помилка сервера" });
    }
});

// ===================== ЛОГІН =====================
app.post("/login", async (req, res) => {
    let { login, password } = req.body;

    if (!login || !password) {
        console.log("LOGIN або PASSWORD порожні!");
        return res.status(400).json({ message: "Заповніть логін та пароль!" });
    }

    login = login.trim();
    password = password.trim();

    try {
        const usr = await db.query("SELECT * FROM users WHERE login=$1", [login]);

        if (usr.rows.length === 0) {
            console.log("Користувача не знайдено:", login);
            return res.status(400).json({ message: "Користувача не знайдено" });
        }

        const user = usr.rows[0];

        const hashedPassword = user.password.replace(/\s/g, '');

        console.log("LOGIN:", login);
        console.log("PASSWORD INPUT:", `'${password}'`);
        console.log("PASSWORD DB:", `'${hashedPassword}'`);

        const passOK = await bcrypt.compare(password, hashedPassword);

        if (!passOK) {
            console.log("Пароль невірний:", login);
            return res.status(400).json({ message: "Невірний пароль" });
        }

        console.log("Вхід успішний:", login);
        res.json({ message: "Вхід успішний", role: user.role });

    } catch (err) {
        console.error("Помилка сервера:", err);
        res.status(500).json({ message: "Помилка сервера" });
    }
});

app.post("/booking", async (req, res) => {
    try {
        let { name, email, guests, phone, booking_time } = req.body;

        if (!name || !email || !guests || !booking_time)
            return res.status(400).json({ message: "Заповніть всі обов'язкові поля!" });

        name = name.trim();
        email = email.trim();
        phone = phone ? phone.trim() : "";

        if (name.length < 2) return res.status(400).json({ message: "Ім'я має містити мінімум 2 символи" });
        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) return res.status(400).json({ message: "Некоректний email" });
        if (phone && !/^[0-9+\-\s()]{7,20}$/.test(phone)) return res.status(400).json({ message: "Некоректний номер телефону" });

        const guestsNum = Number(guests);
        if (isNaN(guestsNum) || guestsNum < 1 || guestsNum > 20)
            return res.status(400).json({ message: "Кількість гостей має бути від 1 до 20" });

        const bookingTime = new Date(booking_time);
        if (isNaN(bookingTime)) return res.status(400).json({ message: "Некоректна дата або час" });

        const now = new Date();
        if (bookingTime < now) return res.status(400).json({ message: "Не можна бронювати на минулий час" });

        const hours = bookingTime.getHours();
        const minutes = bookingTime.getMinutes();
        if (hours < 9 || hours > 22 || (hours === 22 && minutes > 0))
            return res.status(400).json({ message: "Бронювання можливе з 09:00 до 22:00" });

        const result = await db.query(
            "INSERT INTO bookings(name,email,guests,phone,booking_time) VALUES ($1,$2,$3,$4,$5) RETURNING *",
            [name, email, guestsNum, phone || null, bookingTime]
        );

        res.json({ message: "Бронювання успішне!", booking: result.rows[0] });

    } catch (err) {
        console.error("DB ERROR:", err);
        res.status(500).json({ message: "Помилка сервера" });
    }
});
// ===================== ЗАПУСК СЕРВЕРА =====================
const PORT = 3000;
app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));
