\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{buaabeamer}[2025/11/18]
\LoadClass[utf-8, aspectratio=169, t, CJK]{beamer}
\mode<presentation>
\RequirePackage{ctex}
\RequirePackage{mathtools}
\RequirePackage{expl3}
\RequirePackage{graphicx}
\RequirePackage{multicol}
\RequirePackage{tcolorbox}
\RequirePackage{tikz}

% 自定义命令
\newcommand{\ucite}[1]{\textsuperscript{\cite{#1}}}
\renewcommand{\emph}[1]{\textcolor{red}{\heiti #1}}

% 页面边距设置
\setbeamersize{
    text margin left = 0pt,
    text margin right = 0pt,
}

% 行距设置
\setlength{\parskip}{2ex plus 0.5ex minus 0.2ex}
\linespread{1.2}

% 字体大小设置
\renewcommand{\footnotesize}{\zihao{-6}}
\renewcommand{\small}{\zihao{6}}
\renewcommand{\normalsize}{\zihao{-5}}
\renewcommand{\large}{\zihao{5}}
\renewcommand{\Large}{\zihao{-4}}
\renewcommand{\LARGE}{\zihao{4}}
\renewcommand{\huge}{\zihao{-3}}
\renewcommand{\Huge}{\zihao{2}}

% 封面页设置
\setbeamercolor{title}{fg=white, bg=buaa}
\setbeamerfont{title}{family=\bfseries\sffamily, size=\Huge}
\setbeamercolor{author}{fg=buaa}
\setbeamerfont{author}{family=\bfseries\sffamily, size=\Large}
\setbeamertemplate{title page}{%
    \hfill\inserttitlegraphic\par\vspace{.1\textheight}

    \begin{beamercolorbox}[center, sep=7pt]{title}
        \usebeamerfont{title}\inserttitle
    \end{beamercolorbox}

    \vspace{10pt}

    \begin{beamercolorbox}[center]{author}
        \usebeamerfont{author}\insertauthor
    \end{beamercolorbox}

    \begin{beamercolorbox}[center]{institute}
        \usebeamerfont{institute}\insertinstitute
    \end{beamercolorbox}

    \vspace{10pt}
    \begin{beamercolorbox}[center]{date}
        \usebeamerfont{date}\insertdate
    \end{beamercolorbox}
}
\titlegraphic{\includegraphics[width=.1\textwidth]{asserts/buaa.png}}

% 页眉设置

% 页脚设置
\setbeamercolor{footline}{fg=white, bg=buaa}
\setbeamerfont{footline}{family=\bfseries\sffamily, size=\footnotesize}
\setbeamertemplate{footline}{%
    \begin{beamercolorbox}[center, sep=2pt]{footline}
        \makebox[0.28\textwidth][l]{\insertsection}
        \makebox[0.4\textwidth][c]{\inserttitle}
        \makebox[0.28\textwidth][r]{\insertframenumber/\inserttotalframenumber}
    \end{beamercolorbox}
}

% 环境设置
\setbeamertemplate{blocks}[rounded][shadow=true]
\setbeamertemplate{navigation symbols}{}

% 颜色设置
\definecolor{buaa}{RGB}{0, 91, 172}
%\setbeamercolor{mini frame}{fg=white, bg=buaa}
\setbeamercolor{frametitle}{fg=buaa}
\setbeamercolor{block title}{fg=white, bg=buaa}
\setbeamercolor{enumerate item}{fg=black}
\setbeamercolor{description item}{fg=buaa}
\setbeamercolor{headline}{fg=white, bg=buaa}
\setbeamercolor{section in head/foot}{fg=white, bg=buaa}

% 字体设置
\setbeamerfont{frametitle}{family=\rmfamily\CJKfontspec{华文中宋}, size=\LARGE}
\setbeamerfont{textfont}{family=\rmfamily\CJKfontspec{宋体}[AutoFakeBold], size=\normalsize}
\setbeamerfont{block title}{family=\CJKfontspec{华文中宋}, size=\large}
\setbeamerfont{block body}{family=\CJKfontspec{仿宋}}
\setbeamerfont{description item}{series=\bfseries}
\setbeamerfont{enumerate item}{family=\rmfamily}

% LOGO设置

% 参考文献设置
\setbeamercolor{bibliography entry author}{fg=buaa}
\setbeamercolor{bibliography entry location}{fg=buaa!80}
\setbeamerfont{bibliography entry author}{series=\bfseries}
\setbeamerfont{bibliography entry title}{series=\mdseries}
