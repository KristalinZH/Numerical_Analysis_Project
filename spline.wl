(*

Искаме да построим естествен кубичен сплайн $s_n(f;t)$ за фунцкията $f(t) = e^t$ в интервала $[0,1]$ в равномерна мрежа от възли 
$x_k = \dfrac{k}{n}$ за $k = 0, \ldots, n$. Тогава сплайна трябва да съвпада с кубичен полином $p_k(t)$ във всеки интервал $[x_k,x_{k+1}]$ за 
$k = 0,\ldots,n-1$. Нека $h_k = x_{k+1}-x_{k} = \dfrac{1}{n}$ и $d_k = p_k'(x_k)$ за $k = 0,\ldots,n-1$, и $d_n = p_{n-1}'(x_n)$. Нека разделената разлика между две съседни точки 
означим с $$\delta_k = f[x_k,x_{k+1}] = \dfrac{f(x_{k+1}) - f(x_k)}{h_k} = \dfrac{e^{x_{k+1}} - e^{x_k}}{\dfrac{1}{n}} = n(e^{x_{k+1}} - e^{x_k})$$ 
Сега тъй като за всеки интервал търсим кубичен полином, следователно ни трябват 4 точки за да го определим. Тъй като сплайна съвпада с полинома в интервал 
$[x_k,x_{k+1}]$, то следователно $p_k(x_k) = s_n(f;x_k) = f(x_k)$ и $p_k(x_{k+1}) = s_n(f;x_{k+1}) = f(x_{k+1})$. За да бъде кубичен сплайна, трябва полиномите 
да бъдат непрекъснати и да имат непрекъснати първа и втора прозиводна. Поради това добавяме изискването $p_k'(x_k) = d_k$ и $p_k'(x_{k+1}) = d_{k+1}$ за $k=0,\ldots,n-1$. 
Така $s_n'$ е непрекъсната в интервала $[0,1]$. Оттук по формулата на Нютон за полинома $p_k$ получаваме, че: \begin{align*}
p_k(t) &= f(x_k) + f[x_k,x_k](t-x_k) + f[x_k,x_k,x_{k+1}](t-x_k)^2 \\
       &\hphantom{{}= f(x_k) + f[x_k,x_k](t-x_k)}\; + f[x_k,x_k,x_{k+1},x_{k+1}](t-x_k)^2(t-x_{k+1}) \\
       &= f(x_k) + f'(x_k)(t-x_k) + \dfrac{f[x_k,x_{k+1}] - f'(x_k)}{x_{k+1} - x_k}(t-x_k)^2 \\
       &\hphantom{{}= f(x_k) + f'(x_k)(t-x_k)}\; + \dfrac{f[x_k,x_{k+1},x_{k+1}] - f[x_k,x_k,x_{k+1}]}{x_{k+1} - x_k}(t-x_k)^2(t-x_{k+1}) \\
       &= f(x_k) + d_k(t-x_k) + \dfrac{\delta_k - d_k}{h_k}(t-x_k)^2 \\
       &\hphantom{{}= f(x_k) + d_k(t-x_k)}\; + \dfrac{\dfrac{d_{k+1} - \delta_k}{h_k} - \dfrac{\delta_k - d_k}{h_k}}{h_k}(t-x_k)^2(t-x_{k+1}) \\
       &= f(x_k) + d_k(t-x_k) + \dfrac{\delta_k - d_k}{h_k}(t-x_k)^2  + \dfrac{d_{k+1} - 2\delta_k + d_k}{h_k^2}(t-x_k)^2(t-x_{k+1})
\end{align*}За да бъдат непрекъснати и вторите производни, добавяме и изискването $$p_{k-1}''(x_k) = p_k''(x_k)$$ След двукратно диференциране получаваме, 
че $$p_k''(t) = 2\dfrac{\delta_k - d_k}{h_k} + 4\dfrac{d_{k+1} - 2\delta_k + d_k}{h_k^2}(t-x_k) + 2\dfrac{d_{k+1} - 2\delta_k + d_k}{h_k^2}(t-x_{k+1})$$ 
Следователно получаваме, че: $$2\dfrac{\delta_{k-1} - d_{k-1}}{h_{k-1}} + 4\dfrac{d_{k} - 2\delta_{k-1} + d_{k-1}}{h_{k-1}} = 2\dfrac{\delta_k - d_k}{h_k} - 2\dfrac{d_{k+1} - 2\delta_k + d_k}{h_k},$$ 
т.е $$\dfrac{d_{k-1} - 3\delta_{k-1} + 2d_k}{h_{k-1}} = \dfrac{-2d_k + 3\delta_k - d_{k+1}}{h_k}$$ Оттук след преобразувания получаваме системата: 
$$h_kd_{k-1}+2(h_{k-1} + h_k)d_k + h_{k-1}d_{k+1} = 3(h_{k}\delta_{k-1}+h_{k-1}\delta_k)\text{ за }k = 1, \ldots, n-1$$ Обаче, от избора на точки и дефиницията 
на $h_k$ следва, че $h_0 = h_1=\ldots =h_{n-1}=h =\dfrac{1}{n}$, откъдето следва, че може да съкратим на $h$ уравненията в системата и ще получим системата: 
$$d_{k-1}+4d_k + d_{k+1} = 3(\delta_{k-1}+\delta_k)\text{ за }k = 1, \ldots, n-1$$ Така имаме $n-1$ уравнения за $n+1$ неизвестни, но тъй като търсим естествен 
кубичен сплайн, налагаме граничните условия $s_n''(f;0)=0$ и $s_n''(f;1) = 0$ и от тях следва, че:\begin{align*}
    &2d_0+d_1=3\delta_0\\
    &d_{n-1} + 2d_n = 3\delta_{n-1}
\end{align*} По този начин получаваме система от $n+1$ линейни уравнения с $n+1$ неизвестни $d_0,\ldots,d_n$, която може да се представи в матричен вид $$AD=B,$$ където $$A=
\begin{pmatrix}
2&1&0&\cdots&0\\
1&4&1&\cdots&0\\
0&1&4&\ddots&0\\
\vdots&\vdots&\ddots&\ddots&1\\
0&0&0&1&2
\end{pmatrix},
\quad
D=
\begin{pmatrix}
d_0\\d_1\\d_2\\\vdots\\d_n
\end{pmatrix},
\quad
B=
\begin{pmatrix}
3\delta_0\\
3(\delta_0+\delta_1)\\
3(\delta_1+\delta_2)\\
\vdots\\
3\delta_{n-1}
\end{pmatrix}.$$ Тъй като матрицата $A$ е тридиагонална и строго диагонално доминираща по редове, тъй като за всеки ред диагоналният елемент е по-голям от 
сумата на абсолютните стойности на останалите елементи в реда. Следователно матрицата е обратима и системата има единствено решение.\vspace{0.3cm}

\noindent\textbf{Прав ход:}\vspace{0.3cm}\\
За $i = 0, \ldots, n-1$ изразяваме $d_i$ във вида: $$d_i = \alpha_id_{i+1} + \beta_i$$ От първото уравнение на системата получаваме, че; 
$$\alpha_0 = -\dfrac{1}{2}\text{ и } \beta_0 = \dfrac{3\delta_0}{2}$$ Сега за $k = 1,\ldots,n-1$ след заместване на $d_{k-1}$ от предходното уравнение 
получаваме, че: $$\alpha_k = -\dfrac{1}{\alpha_{k-1}+4} \text{ и } \beta_k = \dfrac{3(\delta_{k-1}+\delta_k)-\beta_{k-1}}{\alpha_{k-1}+4}$$ Като приложим 
равенството за последното уравнение получаваме, че: $$d_n = \beta_n = \dfrac{3\delta_{n-1}-\beta_{n-1}}{\alpha_{n-1}+2}$$ С това правия ход е завършен.\vspace{0.3cm}

\noindent\textbf{Обратен ход:}\vspace{0.3cm}\\
Прилагаме формулата $$d_i = \alpha_id_{i+1} + \beta_i$$ за $i = n-1, \ldots, 0$ с което получаваме решението на системата.

*)



(*
Wolfram Mathemathica въвеждане от клавиатурата
n = Input["Въведи брой подинтервали n:", 10];
*)

n = 10;

If[! IntegerQ[n] || n < 1,
   Print["Грешка: n трябва да бъде положително цяло число."];
   Abort[];
];

h = 1/n;
x = Table[k/n, {k, 0, n}];


delta = Table[(Exp[x[[k + 1]]] - Exp[x[[k]]])/h,{k, 1, n}];

alpha = ConstantArray[0, n + 1];
beta = ConstantArray[0, n + 1];
d = ConstantArray[0, n + 1];


alpha[[1]] = -1/2;
beta[[1]] = 3 delta[[1]]/2;

Do[
   alpha[[k]] = -1/(alpha[[k - 1]] + 4);
   beta[[k]] = (3 (delta[[k - 1]] + delta[[k]]) - beta[[k - 1]])/(alpha[[k - 1]] + 4);
   ,
   {k, 2, n}
];

d[[n + 1]] = (3 delta[[n]] - beta[[n]])/(alpha[[n]] + 2);


Do[d[[k]] = alpha[[k]] d[[k + 1]] + beta[[k]], {k, n, 1, -1}];

polynomials = Table[
   With[
     {
       xk = x[[k]],
       dk = d[[k]],
       dkp1 = d[[k + 1]],
       deltak = delta[[k]]
     },

     Exp[xk] + dk (z - xk) + (3 deltak - 2 dk - dkp1)/h (z - xk)^2 + (dk + dkp1 - 2 deltak)/h^2 (z - xk)^3
   ],
   {k, 1, n}
];

splineExpression = Piecewise[
   Table[
     {
       polynomials[[k]],
       x[[k]] <= z <= x[[k + 1]]
     },
     {k, 1, n}
   ],
   0
];

spline[t_?NumericQ] := splineExpression /. z -> t;

plotSpline = Plot[
   {Exp[t], spline[t]},
   {t, 0, 1},
   PlotLegends -> {"f(t) = e^t", "s_n(f;t)"},
   PlotStyle -> {Blue, Red},
   PlotRange -> All,
   PlotLabel -> "Функция и естествен кубичен сплайн",
   AxesLabel -> {"t", "y"},
   GridLines -> Automatic,
   PlotPoints -> 100,
   MaxRecursion -> 4,
   ImageSize -> Large
];

plotError = Plot[
   Exp[t] - spline[t],
   {t, 0, 1},
   PlotLabel -> "Грешка f(t) - s_n(f;t)",
   AxesLabel -> {"t", "Грешка"},
   PlotRange -> All,
   GridLines -> Automatic,
   PlotPoints -> 100,
   MaxRecursion -> 4,
   ImageSize -> Large
];

(*
Wolfram Mathemathica принтиране на графиките
Print[plotSpline];
Print[plotError];
*)

outputDirectory = FileNameJoin[{Directory[], "output"}];

If[! DirectoryQ[outputDirectory],
   CreateDirectory[outputDirectory]
];

Export[FileNameJoin[{outputDirectory, "Spline.png"}],plotSpline,"PNG"];

Export[FileNameJoin[{outputDirectory, "Error.png"}],plotError,"PNG"];
