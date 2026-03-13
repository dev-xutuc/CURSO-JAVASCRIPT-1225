// Base de datos simulada de retos (puedes ampliarla)
const ALL_CHALLENGES = [
  {
    id: 1,
    title: "Dos Sumas",
    description: "Dado un array de enteros y un objetivo, devuelve los índices de los dos números que suman el objetivo.",
    difficulty: "easy",
    platform: "LeetCode",
    url: "https://leetcode.com/problems/two-sum/"
  },
  {
    id: 2,
    title: "Invertir una cadena",
    description: "Escribe una función que invierta una cadena dada.",
    difficulty: "easy",
    platform: "HackerRank",
    url: "https://www.hackerrank.com/challenges/30-operators/problem"
  },
  {
    id: 3,
    title: "Multiplica",
    description: "Crea una función que multiplique dos números y devuelva el resultado.",
    difficulty: "easy",
    platform: "CodeWars",
    url: "https://www.codewars.com/kata/50654ddff44f800200000007"
  },
  {
    id: 4,
    title: "Hola, mundo",
    description: "Escribe un programa que imprima 'Hello, World!' en la consola.",
    difficulty: "easy",
    platform: "Exercism",
    url: "https://exercism.org/tracks/python/exercises/hello-world"
  },
  {
    id: 5,
    title: "Suma de dos números",
    description: "Dado dos enteros, devuelve su suma.",
    difficulty: "easy",
    platform: "GeeksforGeeks",
    url: "https://www.geeksforgeeks.org/sum-two-numbers-without-operator/"
  },
  {
    id: 6,
    title: "Palíndromo",
    description: "Determina si una cadena es un palíndromo.",
    difficulty: "easy",
    platform: "LeetCode",
    url: "https://leetcode.com/problems/palindrome-number/"
  },
  {
    id: 7,
    title: "Contar vocales",
    description: "Cuenta cuántas vocales hay en una cadena dada.",
    difficulty: "easy",
    platform: "CodeWars",
    url: "https://www.codewars.com/kata/54ff3102c1bad923760001f3"
  },
  {
    id: 8,
    title: "Factorial",
    description: "Calcula el factorial de un número entero no negativo.",
    difficulty: "easy",
    platform: "HackerRank",
    url: "https://www.hackerrank.com/challenges/30-recursion/problem"
  },
  {
    id: 9,
    title: "Fibonacci",
    description: "Genera los primeros N números de la secuencia de Fibonacci.",
    difficulty: "easy",
    platform: "Exercism",
    url: "https://exercism.org/tracks/python/exercises/fibonacci-numbers"
  },
  {
    id: 10,
    title: "Número par o impar",
    description: "Determina si un número es par o impar.",
    difficulty: "easy",
    platform: "GeeksforGeeks",
    url: "https://www.geeksforgeeks.org/program-to-check-even-or-odd-numbers/"
  }
  // Puedes agregar más retos aquí...
];

// Función para obtener la fecha actual en zona horaria de Guatemala (UTC-6)
function getCurrentDateGuatemala() {
  const now = new Date();
  const utc = now.getTime() + now.getTimezoneOffset() * 60000;
  const guatemala = new Date(utc + (-6 * 3600000)); // UTC-6
  return guatemala.toDateString(); // Ej: "Sat Dec 13 2025"
}

// Función para obtener 5 retos únicos del día
function getDailyChallenges() {
  const today = getCurrentDateGuatemala();
  const stored = localStorage.getItem("dailyChallenges");
  const storedData = stored ? JSON.parse(stored) : null;

  // Si ya hay retos para hoy, devuélvelos
  if (storedData && storedData.date === today) {
    const challenges = storedData.challengeIds.map(id => 
      ALL_CHALLENGES.find(c => c.id === id)
    ).filter(Boolean);
    return challenges;
  }

  // Si no, selecciona 5 nuevos sin repetir los ya usados en toda la historia
  const usedIds = new Set();
  if (storedData) {
    storedData.challengeIds.forEach(id => usedIds.add(id));
  }

  const available = ALL_CHALLENGES.filter(c => !usedIds.has(c.id));
  if (available.length < 5) {
    // Si no hay suficientes, reinicia (o usa los existentes)
    usedIds.clear();
  }

  const shuffled = [...available].sort(() => 0.5 - Math.random());
  const selected = shuffled.slice(0, 5);
  const selectedIds = selected.map(c => c.id);

  // Guardar en localStorage
  localStorage.setItem("dailyChallenges", JSON.stringify({
    date: today,
    challengeIds: selectedIds
  }));

  return selected;
}

// Renderizar los retos
function renderChallenges() {
  const container = document.getElementById("challenges-container");
  const challenges = getDailyChallenges();

  if (challenges.length === 0) {
    container.innerHTML = "<p>No hay retos disponibles hoy. ¡Vuelve mañana!</p>";
    return;
  }

  container.innerHTML = challenges.map(ch => `
    <div class="challenge-card">
      <h2>${ch.title}</h2>
      <p>${ch.description}</p>
      <span class="difficulty ${ch.difficulty}">${ch.difficulty === 'easy' ? 'Fácil' : ch.difficulty}</span>
      <span class="platform">${ch.platform}</span>
      <br>
      <a href="${ch.url}" target="_blank">Ver reto original</a>
    </div>
  `).join('');
}

// Iniciar
document.addEventListener("DOMContentLoaded", renderChallenges);