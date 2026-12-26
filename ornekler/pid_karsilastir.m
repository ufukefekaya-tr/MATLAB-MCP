% Birim basamak yanıtı. Yalnızca sayısal benzetim, donanım bağlantısı yok.
% Model: y'' + 2 y' + y = u. Durumlar: konum, hız, hatanın integrali.
% Türev ölçümden alınır. Basamak girişine türev uygulanmaz.
t = (0:0.01:12)';
ayarlar = [3 0 0; 3 2 1];  % Satırlar P ve PID, sütunlar Kp, Ki, Kd
adlar = {'P', 'PID'};
y = zeros(numel(t), 2);
secenek = odeset('RelTol', 1e-9, 'AbsTol', 1e-11);
for k = 1:2
    Kp = ayarlar(k, 1);
    Ki = ayarlar(k, 2);
    Kd = ayarlar(k, 3);
    dinamik = @(~, x) [x(2);
        Kp*(1-x(1)) + Ki*x(3) - Kd*x(2) - 2*x(2) - x(1);
        1-x(1)];
    [~, durum] = ode45(dinamik, t, zeros(3, 1), secenek);
    y(:, k) = durum(:, 1);
    [tepe, i] = max(y(:, k));
    fprintf('%s | y(12 s) = %.6f | tepe = %.6f | t = %.2f s | asim = %.2f %%\n', ...
        adlar{k}, y(end, k), tepe, t(i), 100*max(0, tepe-1));
end

% Sabit örnek için kapalı biçimli çözümlerle tüm örnekleri denetle.
% Modeli veya katsayıları değiştirirseniz referanslar da değişir.
pRef = 0.75*(1-exp(-t).*(cos(sqrt(3)*t)+sin(sqrt(3)*t)/sqrt(3)));
pidRef = 1+exp(-t).*(1-2*cos(t)-sin(t));
assert(max(abs(y(:, 1)-pRef)) < 1e-6, 'P modelinin yanitini kontrol edin.');
assert(max(abs(y(:, 2)-pidRef)) < 1e-6, 'PID modelinin yanitini kontrol edin.');
