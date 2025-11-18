const { Pool } = require('pg');
const bcrypt = require('bcryptjs');

const db = new Pool({
    user: "postgres",
    password: "1234",
    host: "localhost",
    port: 5432,
    database: "restaurant"
});

async function createAdmin() {
    try {
        const password = 'admin1234';
        const hash = await bcrypt.hash(password, 10); // генеруємо правильний хеш

        // Видаляємо старого admin, якщо є
        await db.query("DELETE FROM users WHERE login=$1", ['admin']);

        // Додаємо нового admin
        await db.query(
            "INSERT INTO users(name, email, login, password, role) VALUES ($1,$2,$3,$4,$5)",
            ['admin', 'admin@example.com', 'admin', hash, 'admin']
        );

        console.log("Admin створено успішно!");
        process.exit(0);
    } catch (err) {
        console.error("Помилка:", err);
        process.exit(1);
    }
}

createAdmin();
