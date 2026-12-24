import http from 'node:http';

http
  .createServer((_, response) => {
    response.setHeader('Set-Cookie', 'sid=1; Max-Age=86400; Path=/');
    response.end('ok');
  })
  .listen(4599, '127.0.0.1');
