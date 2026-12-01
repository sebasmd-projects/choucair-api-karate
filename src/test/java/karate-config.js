function fn() {
  var env = karate.env || 'dev';
  karate.log('karate.env =', env);

  var config = {
    env: env,
    baseUrl: 'https://restful-booker.herokuapp.com',
    credentials: { username: 'admin', password: 'password123' },
    headers: { 'Accept': 'application/json', 'Content-Type': 'application/json' }
  };

  // Otros entornos: ejemplo de override
  if (env === 'local') {
    config.baseUrl = 'http://localhost:3001';
  }

  // El servicio demo puede ser lento: tiempos de espera y reintentos acotados
  karate.configure('connectTimeout', 15000);
  karate.configure('readTimeout', 30000);
  karate.configure('retry', { count: 3, interval: 2000 });
  karate.configure('headers', config.headers);
  karate.configure('logPrettyRequest', true);
  karate.configure('logPrettyResponse', true);
  return config;
}
