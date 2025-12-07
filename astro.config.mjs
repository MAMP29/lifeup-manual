// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

import tailwindcss from '@tailwindcss/vite';

// https://astro.build/config
export default defineConfig({
  integrations: [
      starlight({
          title: 'Manual de Usuario LifeUp', // Título principal de la documentación
      		customCss: [
      		  // Carga la fuente aquí
      		  '@fontsource/outfit/400.css',
      		  '@fontsource/outfit/600.css',
      		  '@fontsource/outfit/800.css',
      		  // Tu archivo de estilos propios (lo crearemos en el paso 2)
      		  './src/styles/custom.css',
      		],
		
          social: [{ icon: 'github', label: 'GitHub', href: 'https://github.com/withastro/starlight' }],
          locales: {
              root: {
              label: 'Español',
              lang: 'es',
              },
          },
          // La URL de tu página principal (index.mdx en la raíz de content/docs)
          // se maneja automáticamente y no necesita ser incluida aquí.
          
          sidebar: [
          {
              label: 'Manual de Usuario',
              items: [
              { label: '1. Introducción al Sistema', link: '/manual-usuario/01-introduccion/' },
              { label: '2. Requisitos del Sistema', link: '/manual-usuario/02-requisitos/' },
              { label: '3. Guía de Instalación', link: '/manual-usuario/03-instalacion/' },
              { label: '4. Descripción de la Interfaz', link: '/manual-usuario/04-interfaz/' },

              {
                  label: '5. Funciones Principales',
                  collapsed: false,
                  items: [
                  { label: '5.1. Tareas', link: '/manual-usuario/05-caracteristicas/tareas/' },
                  ],
              },

              { label: '6. Solución de Problemas', link: '/manual-usuario/06-solucion/' },
              { label: '7. Mantenimiento y Actualizaciones', link: '/manual-usuario/07-mantenimiento/' },
              { label: '8. Soporte Técnico', link: '/manual-usuario/08-soporte/' },
              ]
          },

          {
              label: 'Anexos',
              autogenerate: { directory: 'manual-usuario/anexos' }
          }
          ],

      }),
	],

  vite: {
    plugins: [tailwindcss()],
  },
});