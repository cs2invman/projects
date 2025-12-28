/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./templates/**/*.html.twig",
    "./assets/**/*.js",
  ],
  theme: {
    extend: {
      colors: {
        'scout-red': '#DC2626',
        'scout-gray': '#F5F5F5',
      },
    },
  },
  plugins: [],
}
