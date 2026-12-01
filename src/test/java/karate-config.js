function fn() {
  var env = karate.env || 'dev';
  karate.log('karate.env =', env);

  // Configuracion por ambiente (dev por defecto). Dev y qa apuntan al mismo
  // servicio publico de demostracion, pero la estructura queda lista para separarlos.
  var envConfig = {
    dev: { baseUrl: 'https://restful-booker.herokuapp.com' },
    qa:  { baseUrl: 'https://restful-booker.herokuapp.com' }
  };
  if (!envConfig[env] && env !== 'local') {
    karate.log('Ambiente desconocido "' + env + '", se usa dev');
  }
  var selected = envConfig[env] || envConfig.dev;

  var config = {
    env: env,
    baseUrl: selected.baseUrl,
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
