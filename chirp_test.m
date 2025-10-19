clear; close all; clc;

%% Параметры сигнала
fs = 1000;          % Частота дискретизации (Гц)
T = 1;              % Длительность сигнала (сек)
t = 0:1/fs:T-1/fs;  % Вектор времени
N = length(t);      % Количество отсчетов

f0 = 5;             % Начальная частота (Гц)  
f1 = 50;            % Конечная частота (Гц)
A = 1;              % Амплитуда

%% Расчет ЛЧМ-сигнала
% Вычисляем мгновенную частоту для каждого момента времени
instant_freq = zeros(1, N);
b = (f1 - f0)/T;
for i = 1:N
    % Линейное изменение частоты от f0 до f1
    % y = kx + b // k = (f1-f0)/T // b = f0 // x = t(i)
    instant_freq(i) = f0 + b*t(i);
end

% Вычисляем мгновенную фазу (интеграл от частоты)
phase = zeros(1, N);
phase(1) = 0;
for i = 2:N
    % Интегрируем частоту для получения фазы
    phase(i) = phase(i-1) + 2 * pi * instant_freq(i) * (t(i) - t(i-1));
end

% 3. Генерируем ЛЧМ-сигнал
chirp_signal = A * cos(phase);

%% Визуализация результатов
figure('Position', [100, 100, 1000, 800]);

% 1. ЛЧМ-сигнал во временной области
subplot(3,1,1);
plot(t, chirp_signal, 'b', 'LineWidth', 1.2);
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

%% Альтернативный способ (более компактный, без циклов)
% Можно реализовать то же самое без циклов:
instant_freq2 = f0 + (f1 - f0) * t / T;           % Векторизованный расчет частоты
phase2 = 2 * pi * cumsum(instant_freq2) / fs;     % Интегрирование через cumsum
chirp_signal2 = A * cos(phase2);

% Сравнение двух методов (должны быть идентичны)
figure('Position', [200, 200, 800, 400]);
plot(t, chirp_signal - chirp_signal2, 'k');
title('Разница между методами расчета (должна быть ~0)');
xlabel('Время, с');
ylabel('Разница');
grid on;

%% Детальный вид начала и конца сигнала
figure('Position', [300, 300, 1000, 500]);

% Начало сигнала (первые 0.2 секунды)
subplot(1,2,1);
idx_start = find(t <= 0.2, 1, 'last');
plot(t(1:idx_start), chirp_signal(1:idx_start), 'b', 'LineWidth', 2);
hold on;
plot(t(1:idx_start), instant_freq(1:idx_start)/max(instant_freq), 'r--', 'LineWidth', 1);
title('Начало ЛЧМ-сигнала (низкая частота)');
xlabel('Время, с');
ylabel('Амплитуда');
legend('Сигнал', 'Норм. частота', 'Location', 'northeast');
grid on;

% Конец сигнала (последние 0.2 секунды)
subplot(1,2,2);
idx_end = find(t >= 0.8, 1, 'first');
plot(t(idx_end:end), chirp_signal(idx_end:end), 'b', 'LineWidth', 2);
hold on;
plot(t(idx_end:end), instant_freq(idx_end:end)/max(instant_freq), 'r--', 'LineWidth', 1);
title('Конец ЛЧМ-сигнала (высокая частота)');
xlabel('Время, с');
ylabel('Амплитуда');
legend('Сигнал', 'Норм. частота', 'Location', 'northeast');
grid on;

%% Вывод информации
fprintf('Параметры ЛЧМ-сигнала:\n');
fprintf('Длительность: %.1f сек\n', T);
fprintf('Частота дискретизации: %.0f Гц\n', fs);
fprintf('Начальная частота: %.1f Гц\n', f0);
fprintf('Конечная частота: %.1f Гц\n', f1);
fprintf('Скорость изменения частоты: %.1f Гц/сек\n', (f1-f0)/T);
fprintf('Количество отсчетов: %d\n', N);