clear; close all; clc;

%% Параметры сигнала
fs = 10000;
T = 1; 
t = 0:1/fs:T-1/fs; 
N = length(t);

f0 = 5;
f1 = 50;
A = 1;

%% Расчет ЛЧМ-сигнала
% Вычисляем мгновенную частоту для каждого момента времени
b = (f1 - f0)/T;
instant_freq = zeros(1, N);
for i = 1:N
    % Линейное изменение частоты от f0 до f1
    % y = kx + a // k = (f1-f0)/T // a = f0 // x = t(i)
    instant_freq(i) = f0 + b*t(i);
end

% Вычисляем мгновенную фазу (интеграл от частоты)
% phase = zeros(1, N);
%phase(1) = 0;
phase_0 = 0;
phase = 2 * pi * (f0 * t + (b/2) * t.^2) + phase_0;

% 3. Генерируем ЛЧМ-сигнал
chirp_signal = A * sin(phase);

%% Визуализация результатов
%figure('Position', [100, 100, 1000, 800]);

% 1. ЛЧМ-сигнал во временной области
subplot(3,1,1);
plot(t, chirp_signal, 'b', 'LineWidth', 1);
title('ЛЧМ-сигнал во временной области');
xlabel('Время, с');
ylabel('Амплитуда');
grid on;
xlim([0 T]);

% 2. Мгновенная частота
subplot(3,1,2);
plot(t, instant_freq, 'r', 'LineWidth', 1.5);
title('Мгновенная частота ЛЧМ-сигнала');
xlabel('Время, с');
ylabel('Частота, Гц');
grid on;
xlim([0 T]);

% 3. Фаза сигнала
subplot(3,1,3);
plot(t, phase, 'g', 'LineWidth', 1.2);
title('Фаза ЛЧМ-сигнала');
xlabel('Время, с');
ylabel('Фаза, радианы');
grid on;
xlim([0 T]);