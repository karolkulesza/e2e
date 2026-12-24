import http from 'node:http';

http
  .createServer((request, response) => {
    if (request.url.startsWith('/login/')) {
      const user = request.url.slice('/login/'.length);
      response.writeHead(302, { 'Set-Cookie': `user=${user}; Max-Age=86400; Path=/`, Location: '/' }).end();
      return;
    }
    const user = /user=(\w+)/.exec(request.headers.cookie ?? '')?.[1];
    response.setHeader('Content-Type', 'text/html');
    response.end(`<meta name="viewport" content="width=device-width">
<body style="font: 20px system-ui; padding: 80px 20px">
<p>${user ? `signed in as ${user}` : 'signed out'}</p>
<p><a href="/login/ada">Sign in as ada</a></p>
<p><a href="/login/bob">Sign in as bob</a></p>`);
  })
  .listen(4599, '127.0.0.1');
