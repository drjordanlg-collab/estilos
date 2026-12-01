% =========================================================================
% Clase: biblia-yolo.cls
% Autor: [Tu Nombre] (Inspirado en Yolotzin)
% Colaboración técnica en estructura LaTeX: Asistente de IA (Google)
% Descripción: Clase editorial para apuntes y estudios bíblicos (pdfLaTeX)
% =========================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{biblia-yolo}[2026/12/01 Clase para apuntes biblicos basada en paleta Yolo]

% 1. Clase base: scrbook
\LoadClass[11pt, twoside=false, open=any, chapterprefix=false]{scrbook}

% 2. Codificación e idiomas (Español + soporte para términos en griego bíblico)
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[greek, spanish, es-tabla]{babel}

% 3. Paquetes de diseño, color y referencias bíblicas
\RequirePackage{geometry}
\RequirePackage{xcolor}
\RequirePackage{tcolorbox}
\RequirePackage{booktabs}
\RequirePackage{colortbl}
\RequirePackage{array}
\RequirePackage{scrlayer-scrpage}
\RequirePackage{hyperref}
\RequirePackage{etoolbox}
\RequirePackage{enumitem}
\RequirePackage{lettrine} % Letras capitulares elegantes al inicio de estudios

% Librería bíblica (formateo estándar de libros y versículos)
\RequirePackage{bibleref}

\tcbuselibrary{skins, breakable}

% 4. Configuración de página
\geometry{
  letterpaper,
  top=2.5cm,
  bottom=2.5cm,
  left=2.5cm,
  right=2.5cm
}

% 5. Paleta de colores Yolotzin
\definecolor{carbon}{HTML}{16161A}
\definecolor{carbonSuave}{HTML}{24242B}
\definecolor{marfil}{HTML}{FAF8F5}
\definecolor{blanco}{HTML}{FFFFFF}
\definecolor{beigeClaro}{HTML}{F3ECE0}
\definecolor{beigeArena}{HTML}{E6D5B8}
\definecolor{ambar}{HTML}{D4882A}
\definecolor{ambarClaro}{HTML}{E8A84E}
\definecolor{bronce}{HTML}{9E5B13}
\definecolor{grafito}{HTML}{2B2B2E}
\definecolor{bordeSuave}{HTML}{DED4C3}

\color{grafito}

% 6. Tipografía editorial (Palatino para lectura profunda + Sans para títulos)
\RequirePackage{mathpazo}
\RequirePackage[scaled=0.92]{helvet}
\linespread{1.25}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0.8em}

% 7. Estilo de Capítulos (Libros / Series de estudio)
\renewcommand{\chapterformat}{\thechapter\enskip}
\renewcommand{\chapterlinesformat}[3]{%
  \begin{tcolorbox}[
    colback=carbon,
    coltext=blanco,
    boxrule=0pt,
    leftrule=5pt,
    colframe=ambar,
    arc=0pt,
    outer arc=0pt,
    left=12pt,
    right=12pt,
    top=10pt,
    bottom=10pt,
    width=\textwidth
  ]
    {\sffamily\bfseries\LARGE #2#3}
  \end{tcolorbox}%
}

% 8. Estilo de Secciones (Perícopas / Temas)
\renewcommand{\sectionformat}{\thesection\enskip}
\renewcommand{\sectionlinesformat}[4]{%
  \ifdefstring{#1}{section}{%
    \begin{tcolorbox}[
      colback=beigeClaro,
      coltext=carbon,
      boxrule=0pt,
      leftrule=4pt,
      colframe=ambar,
      arc=0pt,
      outer arc=0pt,
      left=10pt,
      right=10pt,
      top=7pt,
      bottom=7pt,
      width=\textwidth
    ]
      {\sffamily\bfseries\Large #3#4}
    \end{tcolorbox}%
  }{%
    {\sffamily\bfseries\large\color{bronce}#3#4}%
  }%
}

% 9. Encabezados y Pies de Página
\clearpairofpagestyles
\ohead{\small\color{grafito}\headmark}
\ofoot{\small\bfseries\color{ambar}\pagemark}
\setheadsepline{1pt}[\color{beigeArena}]

% 10. Enlaces
\hypersetup{
  colorlinks=true,
  linkcolor=bronce,
  urlcolor=bronce,
  citecolor=ambar
}

% 11. Tablas comparativas (ej. Evangelios sinópticos o cronologías)
\newcommand{\encabezadoTabla}{\rowcolor{carbon}\color{blanco}\sffamily\bfseries}

% 12. Listas estilizadas
\setlist[itemize,1]{label=\textcolor{ambar}{\small$\blacksquare$}, leftmargin=1.5em, itemsep=0.3em}
\setlist[itemize,2]{label=\textcolor{bronce}{\small$\blacktriangleright$}, leftmargin=1.5em, itemsep=0.2em}
\setlist[enumerate,1]{label=\textcolor{bronce}{\bfseries\arabic*.}, leftmargin=1.8em, itemsep=0.3em}

% =========================================================================
% 13. ENTORNOS PARA ESTUDIO BÍBLICO
% =========================================================================

% A) Pasaje Bíblico (Caja tipo pergamino con cita alineada a la derecha)
% Uso: \begin{pasaje}{Juan 1:1-5 (RVR1960)} ... \end{pasaje}
\newtcolorbox{pasaje}[1]{
  breakable,
  colback=beigeClaro,
  coltext=carbon,
  boxrule=0pt,
  leftrule=4pt,
  colframe=ambar,
  arc=0pt,
  outer arc=0pt,
  left=14pt,
  right=14pt,
  top=10pt,
  bottom=10pt,
  fontupper=\itshape,
  after upper={\par\vspace{0.4em}\hfill{\normalfont\sffamily\bfseries\small\color{bronce}— #1}}
}

% B) Nota Exegética / Contexto Histórico-Cultural
% Uso: \begin{exegesis}[Título opcional] ... \end{exegesis}
\newtcolorbox{exegesis}[1][Contexto y Exégesis]{
  breakable,
  colback=marfil,
  coltext=grafito,
  boxrule=0.6pt,
  leftrule=4pt,
  colframe=bronce,
  colbacktitle=beigeArena,
  coltitle=carbon,
  arc=0pt,
  outer arc=0pt,
  left=12pt,
  right=12pt,
  top=8pt,
  bottom=8pt,
  fonttitle=\sffamily\bfseries\small,
  title={#1}
}

% C) Aplicación Práctica / Enseñanza Clave
% Uso: \begin{aplicacion}[Título opcional] ... \end{aplicacion}
\newtcolorbox{aplicacion}[1][Aplicación Práctica]{
  breakable,
  colback=marfil,
  coltext=grafito,
  boxrule=1pt,
  colframe=carbon,
  colbacktitle=carbon,
  coltitle=blanco,
  arc=0pt,
  outer arc=0pt,
  left=12pt,
  right=12pt,
  top=8pt,
  bottom=8pt,
  fonttitle=\sffamily\bfseries\small,
  title={#1}
}

% D) Comandos rápidos para citas y términos originales
\newcommand{\citaB}[1]{\textcolor{bronce}{\textbf{(#1)}}}
\newcommand{\griego}[1]{\foreignlanguage{greek}{#1}}
\newcommand{\capitular}[2]{\lettrine[lines=2, lhang=0.1, loversize=0.1]{\textcolor{ambar}{#1}}{#2}}

% =========================================================================
% 14. PORTADA DE ESTUDIO BÍBLICO
% =========================================================================
\newcommand{\@serie}{}
\newcommand{\serie}[1]{\renewcommand{\@serie}{#1}}

\newcommand{\@pasajeBase}{}
\newcommand{\pasajeBase}[1]{\renewcommand{\@pasajeBase}{#1}}

\renewcommand{\maketitle}{%
  \begin{titlepage}
    \thispagestyle{empty}
    \begin{tcolorbox}[
      colback=carbon,
      coltext=blanco,
      boxrule=0pt,
      bottomrule=6pt,
      colframe=ambar,
      arc=0pt,
      outer arc=0pt,
      left=20pt,
      right=20pt,
      top=25pt,
      bottom=25pt,
      width=\textwidth
    ]
      \ifx\@serie\@empty\else
        {\sffamily\small\bfseries\color{ambarClaro}\MakeUppercase{\@serie}}\par
        \vspace{0.4cm}
      \fi
      {\sffamily\bfseries\Huge\color{blanco}\@title}\par
      \ifx\@subtitle\@empty\else
        \vspace{0.3cm}
        {\sffamily\Large\color{beigeArena}\@subtitle}\par
      \fi
    \end{tcolorbox}

    \vspace{1.2cm}

    \begin{tcolorbox}[
      colback=beigeClaro,
      coltext=grafito,
      boxrule=0pt,
      leftrule=4pt,
      colframe=bronce,
      arc=0pt,
      outer arc=0pt,
      left=15pt,
      right=15pt,
      top=15pt,
      bottom=15pt,
      width=\textwidth
    ]
      \sffamily
      \ifx\@pasajeBase\@empty\else
        {\small\bfseries\color{bronce}PASAJE BASE}\par
        {\large\bfseries\color{carbon}\@pasajeBase}\par\vspace{0.6cm}
      \fi
      {\small\bfseries\color{bronce}AUTOR / PREDICADOR}\par
      {\large\color{carbon}\@author}\par
    \end{tcolorbox}

    \vfill

    \noindent\textcolor{beigeArena}{\rule{\textwidth}{1.5pt}}\par
    \vspace{0.2cm}
    {\sffamily\small\color{grafito}Apuntes de Estudio Bíblico \hfill \textcolor{bronce}{\bfseries\@date}}
  \end{titlepage}
}

% =========================================================================
% 15. ÍNDICE Y TABLA DE REFERENCIAS CRUZADAS BÍBLICAS
% =========================================================================
\RequirePackage{imakeidx}
\makeindex[name=biblia, title=Índice de Referencias Bíblicas, columns=2]

% Comando que imprime la cita en el texto Y la registra en el índice bíblico
% Uso: \refBiblia{Génesis}{1:1}  -> Imprime (Génesis 1:1) y la indexa
\newcommand{\refBiblia}[2]{%
  \textcolor{bronce}{\textbf{(#1 #2)}}%
  \index[biblia]{#1!#2}%
}

% Comando para imprimir el Índice de Referencias al final del documento
\newcommand{\imprimirIndiceBiblico}{%
  \printindex[biblia]%
}

% Entorno visual para Tablas de Pasajes Paralelos / Referencias Cruzadas
% Uso: \begin{tablaReferencias}{Título de la comparativa}
%        Pasaje A & Pasaje B & Tema en común \\
%      \end{tablaReferencias}
\newenvironment{tablaReferencias}[1]{%
  \begin{tcolorbox}[
    breakable,
    colback=marfil,
    coltext=grafito,
    colframe=ambar,
    colbacktitle=carbon,
    coltitle=blanco,
    boxrule=0.8pt,
    leftrule=4pt,
    arc=0pt,
    outer arc=0pt,
    left=8pt,
    right=8pt,
    top=8pt,
    bottom=8pt,
    fonttitle=\sffamily\bfseries\small,
    title={Referencias Cruzadas: #1}
  ]
  \centering
  \small
  \begin{tabular}{@{} p{0.26\textwidth} p{0.26\textwidth} p{0.40\textwidth} @{}}
    \toprule
    \rowcolor{beigeClaro}\sffamily\bfseries\color{carbon} Pasaje Base &
    \sffamily\bfseries\color{carbon} Pasaje Paralelo &
    \sffamily\bfseries\color{carbon} Conexión Teológica \\
    \midrule
}{%
    \bottomrule
  \end{tabular}
  \end{tcolorbox}
}

