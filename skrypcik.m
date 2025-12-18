%% Parametry obiektu (oś Y)
Ky = 0.320490;
Ty = 0.0412;
Ts = 0.01;

%% Zadane parametry regulatora
omega0 = [1, 5, 50];      % częstotliwości własne
xi = [0.5, 1, 5];       % współczynniki tłumienia

%% Przygotowanie siatki wszystkich kombinacji
[Omega, Xi] = meshgrid(omega0, xi);

%% Spłaszczamy do wektorów
Omega_flat = Omega(:);
Xi_flat = Xi(:);

%% Obliczenie nastaw PD
kP = (Omega_flat.^2 * Ty) / Ky;
TD = (2 * Omega_flat .* Xi_flat * Ty - 1) ./ (Omega_flat.^2 * Ty);

%% Zaokrąglenie do 3 miejsc po przecinku
kP = round(kP, 3);
TD = round(TD, 3);

%% Filtr wygładzający F1(s) = 1/(TD s + 1)
F1_Tf = TD;  % czas filtra = TD
F1_Tf = round(F1_Tf, 3);

%% Tworzymy tabelę wyników
T = table(Omega_flat, Xi_flat, kP, TD, F1_Tf, ...
    'VariableNames', {'omega0','xi','kP','TD','F1_Tf'});

%% Wyświetlenie tabeli
disp(T)

%% DO SIMULINKA WARTOSCI w konsoli => i = {1,...,9}