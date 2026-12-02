\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{apuntes-yolo}[2026/12/01 Clase personalizada basada en CSS Yolo (pdfLaTeX)]

% 1. Clase base: scrbook (KOMA-Script)
\LoadClass[12pt, twoside=false, open=any, chapterprefix=false]{scrbook}

% 2. Codificación e idioma (Estándar para pdfLaTeX)
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[spanish, es-tabla]{babel}

% 3. Paquetes de diseño y color
\RequirePackage{geometry}
\RequirePackage{xcolor}
\RequirePackage{tcolorbox}
\RequirePackage{booktabs}
\RequirePackage{colortbl}
\RequirePackage{array}
\RequirePackage{scrlayer-scrpage}
\RequirePackage{hyperref}
\RequirePackage{etoolbox}


\tcbuselibrary{skins, breakable}

% 4. Configuración de página
\geometry{
  letterpaper,
  top=2.5cm,
  bottom=2.5cm,
  left=2.5cm,
  right=2.5cm
}

% 5. Paleta de colores (Extraída directamente de tu CSS)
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

% 6. Tipografía compatible con pdfLaTeX
% Si algún compañero no tiene estos paquetes, puede comentar estas 2 líneas y usar Helvetica/Courier
\RequirePackage[scaled=0.95]{helvet}
\renewcommand{\familydefault}{\sfdefault}
\RequirePackage{courier}


% Interlineado similar a line-height: 1.7
\linespread{1.25}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0.8em}

% 7. Estilo de Capítulos (Equivalente a h1: Fondo carbón, texto blanco, borde izquierdo ámbar)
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

% 8. Estilo de Secciones (Equivalente a h2: Fondo beige-claro, texto carbón, borde izquierdo ámbar)
\renewcommand{\sectionformat}{\thesection\enskip}
\renewcommand{\sectionlinesformat}[4]{%
  \Ifstr{#1}{section}{%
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
    % Subsecciones (h3) y menores sin caja de fondo, solo tipografía
    {\sffamily\bfseries\large\color{carbon}#3#4}%
  }%
}

% 9. Encabezados y Pies de Página
\clearpairofpagestyles
\ohead{\small\color{grafito}\headmark}
\ofoot{\small\bfseries\color{ambar}\pagemark}
\setheadsepline{1pt}[\color{beigeArena}]

% 10. Cajas personalizadas (Equivalente a .indicaciones y .markdown-body)
\newtcolorbox{indicaciones}[1][]{
  breakable,
  colback=beigeClaro,
  coltext=bronce,
  boxrule=0pt,
  leftrule=4pt,
  colframe=ambar,
  arc=0pt,
  outer arc=0pt,
  left=12pt,
  right=12pt,
  top=10pt,
  bottom=10pt,
  fonttitle=\bfseries\sffamily,
  coltitle=carbon,
  title=#1
}

\newtcolorbox{cajaImportante}[1][Nota Importante]{
  breakable,
  colback=marfil,
  coltext=grafito,
  boxrule=1.5pt,
  colframe=ambar,
  arc=0pt,
  outer arc=0pt,
  left=12pt,
  right=12pt,
  top=10pt,
  bottom=10pt,
  fonttitle=\bfseries\sffamily,
  coltitle=blanco,
  colbacktitle=carbon,
  title=#1
}

% 11. Estilo para enlaces
\hypersetup{
  colorlinks=true,
  linkcolor=bronce,
  urlcolor=bronce,
  citecolor=ambar
}

% 12. Comando helper para encabezados de tabla estilo CSS
\newcommand{\encabezadoTabla}{\rowcolor{carbon}\color{blanco}\bfseries}

% =========================================================================
% 13. ENTORNOS PARA CÓDIGO (Paleta Yolo Oscura y Clara)
% =========================================================================
\RequirePackage{listings}
\tcbuselibrary{listings, theorems}

% Colores adicionales para sintaxis de código
\definecolor{verdeCodigo}{HTML}{6A9955}
\definecolor{azulCodigo}{HTML}{569CD6}
\definecolor{moradoCodigo}{HTML}{C586C0}

% Configuración base de listings
\lstset{
  basicstyle=\ttfamily\small,
  breaklines=true,
  columns=flexible,
  keepspaces=true,
  showstringspaces=false,
  tabsize=2,
  extendedchars=true,
  literate={á}{{\'a}}1 {é}{{\'e}}1 {í}{{\'i}}1 {ó}{{\'o}}1 {ú}{{\'u}}1
           {Á}{{\'A}}1 {É}{{\'E}}1 {Í}{{\'I}}1 {Ó}{{\'O}}1 {Ú}{{\'U}}1
           {ñ}{{\~n}}1 {Ñ}{{\~N}}1 {¿}{{?`}}1 {¡}{{!`}}1
}

% A) Bloque de Código Oscuro (Estilo terminal / header del CSS)
% Uso: \begin{codigoOscuro}[language=Python]{Título del archivo.py}
% A) Bloque de Código Oscuro
\newtcblisting{codigoOscuro}[2][]{
  breakable,
  listing only,
  colback=carbon,
  coltext=marfil,
  colframe=ambar,
  boxrule=0pt,
  leftrule=4pt,
  arc=0pt,
  outer arc=0pt,
  left=10pt,
  right=10pt,
  top=8pt,
  bottom=8pt,
  colbacktitle=carbonSuave,
  coltitle=ambarClaro,
  fonttitle=\ttfamily\bfseries\small,
  title={\detokenize{#2}},
  listing options={
    keywordstyle=\color{ambarClaro}\bfseries,
    commentstyle=\color{verdeCodigo}\itshape,
    stringstyle=\color{beigeArena},
    numberstyle=\tiny\color{beigeArena},
    numbers=left,
    numbersep=8pt,
    #1
  }
}

% B) Bloque de Código Claro
\newtcblisting{codigoClaro}[2][]{
  breakable,
  listing only,
  colback=marfil,
  coltext=grafito,
  colframe=ambar,
  boxrule=0.8pt,
  leftrule=4pt,
  arc=0pt,
  outer arc=0pt,
  left=10pt,
  right=10pt,
  top=8pt,
  bottom=8pt,
  colbacktitle=beigeClaro,
  coltitle=carbon,
  fonttitle=\ttfamily\bfseries\small,
  title={\detokenize{#2}},
  listing options={
    keywordstyle=\color{bronce}\bfseries,
    commentstyle=\color{verdeCodigo}\itshape,
    stringstyle=\color{carbonSuave},
    numberstyle=\tiny\color{grafito},
    numbers=left,
    numbersep=8pt,
    #1
  }
}



% =========================================================================
% 14. ENTORNOS MATEMÁTICOS (Teoremas, Definiciones, Ejemplos)
% =========================================================================
\RequirePackage{amsmath, amssymb, amsthm}

% A) Teorema (Caja con encabezado Carbón, marco fino Carbón y acento Ámbar)
% Uso: \begin{teorema}{Nombre del Teorema}{etiqueta} ... \end{teorema}
% Se referencia con \ref{th:etiqueta}
\newtcbtheorem[number within=chapter]{teorema}{Teorema}{
  enhanced,
  breakable,
  colback=marfil,
  coltext=grafito,
  colframe=carbon,
  colbacktitle=carbon,
  coltitle=blanco,
  boxrule=0.8pt,
  borderline west={4pt}{0pt}{ambar},
  arc=0pt,
  outer arc=0pt,
  fonttitle=\sffamily\bfseries,
  separator sign={\ \textcolor{ambar}{|}\ }
}{th}

% B) Definición (Caja Beige Claro con acento Ámbar)
% Uso: \begin{definicion}{Concepto}{etiqueta} ... \end{definicion}
\newtcbtheorem[number within=chapter]{definicion}{Definición}{
  breakable,
  colback=beigeClaro,
  coltext=grafito,
  colframe=ambar,
  colbacktitle=beigeArena,
  coltitle=carbon,
  boxrule=0pt,
  leftrule=4pt,
  arc=0pt,
  outer arc=0pt,
  fonttitle=\sffamily\bfseries,
  separator sign={\ \textcolor{bronce}{|}\ }
}{def}

% C) Ejemplo Práctico (Borde izquierdo Bronce, fondo blanco limpio)
% Uso: \begin{ejemplo}{Título del Ejemplo}{etiqueta} ... \end{ejemplo}
\newtcbtheorem[number within=chapter]{ejemplo}{Ejemplo}{
  breakable,
  colback=blanco,
  coltext=grafito,
  colframe=bronce,
  colbacktitle=marfil,
  coltitle=bronce,
  boxrule=0.5pt,
  leftrule=4pt,
  arc=0pt,
  outer arc=0pt,
  fonttitle=\sffamily\bfseries,
  separator sign={\ \textcolor{ambar}{|}\ }
}{ej}

% D) Entorno de Demostración estilizado en español
\renewenvironment{proof}[1][\proofname]{%
  \par\pushQED{\qed}\normalfont%
  \topsep6\p@\@plus6\p@\relax
  \trivlist
  \item[\hskip\labelsep\sffamily\bfseries\color{bronce}#1\@addpunct{.}]\ignorespaces
}{%
  \popQED\endtrivlist\@endpefalse
}

\renewcommand{\qedsymbol}{\textcolor{ambar}{\ensuremath{\blacksquare}}}


% =========================================================================
% 15. LISTAS ESTILIZADAS (enumitem)
% =========================================================================
\RequirePackage{enumitem}

% Viñetas personalizadas con colores de la paleta Yolo
\setlist[itemize,1]{label=\textcolor{ambar}{\small$\blacksquare$}, leftmargin=1.5em, itemsep=0.3em}
\setlist[itemize,2]{label=\textcolor{bronce}{\small$\blacktriangleright$}, leftmargin=1.5em, itemsep=0.2em}
\setlist[itemize,3]{label=\textcolor{grafito}{\textbullet}, leftmargin=1.5em}

% Listas numeradas con números en negrita y color ámbar/bronce
\setlist[enumerate,1]{label=\textcolor{bronce}{\bfseries\arabic*.}, leftmargin=1.8em, itemsep=0.3em}
\setlist[enumerate,2]{label=\textcolor{ambar}{\bfseries\alph*)}, leftmargin=1.8em, itemsep=0.2em}

% =========================================================================
% 16. CAJAS PARA FÓRMULAS CLAVE
% =========================================================================
\tcbuselibrary{theorems}

% Uso: \begin{formulaClave}[Título opcional] ... \end{formulaClave}
\newtcolorbox{formulaClave}[1][Fórmula Clave]{
  breakable,
  colback=marfil,
  coltext=carbon,
  colframe=ambar,
  colbacktitle=beigeClaro,
  coltitle=bronce,
  boxrule=0.8pt,
  leftrule=4pt,
  arc=0pt,
  outer arc=0pt,
  left=12pt,
  right=12pt,
  top=8pt,
  bottom=8pt,
  fonttitle=\sffamily\bfseries\small,
  title={#1}
}

% =========================================================================
% 17. PORTADA PERSONALIZADA ESTILO YOLO
% =========================================================================
% Comandos extra para metadatos académicos
\newcommand{\@institucion}{}
\newcommand{\institucion}[1]{\renewcommand{\@institucion}{#1}}

\newcommand{\@materia}{}
\newcommand{\materia}[1]{\renewcommand{\@materia}{#1}}

\newcommand{\@periodo}{}
\newcommand{\periodo}[1]{\renewcommand{\@periodo}{#1}}

\renewcommand{\maketitle}{%
  \begin{titlepage}
    \thispagestyle{empty}
    % Franja superior oscura con acento ámbar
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
      {\sffamily\small\bfseries\color{ambarClaro}\MakeUppercase{\@institucion}}\par
      \vspace{0.4cm}
      {\sffamily\bfseries\Huge\color{blanco}\@title}\par
      \ifx\@subtitle\@empty\else
        \vspace{0.3cm}
        {\sffamily\Large\color{beigeArena}\@subtitle}\par
      \fi
    \end{tcolorbox}

    \vspace{1.2cm}

    % Bloque de información académica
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
      \ifx\@materia\@empty\else
        {\small\bfseries\color{bronce}MATERIA / PROYECTO}\par
        {\large\bfseries\color{carbon}\@materia}\par\vspace{0.6cm}
      \fi
      {\small\bfseries\color{bronce}AUTOR(ES)}\par
      {\large\color{carbon}\@author}\par\vspace{0.6cm}
      \ifx\@periodo\@empty\else
        {\small\bfseries\color{bronce}PERIODO}\par
        {\normalsize\color{grafito}\@periodo}\par
      \fi
    \end{tcolorbox}

    \vfill

    % Pie de portada
    \noindent\textcolor{beigeArena}{\rule{\textwidth}{1.5pt}}\par
    \vspace{0.2cm}
    {\sffamily\small\color{grafito}Documento compuesto tipográficamente con \textbf{\LaTeX} \hfill \textcolor{bronce}{\bfseries\@date}}
  \end{titlepage}
}
