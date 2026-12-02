const PAGE_URL = "https://raw.githubusercontent.com/Shift-ky/curso_ingles/main/index.html";

Deno.serve(async (request) => {
  if (request.method !== "GET" && request.method !== "HEAD") {
    return new Response("Method not allowed", { status: 405 });
  }

  const upstream = await fetch(PAGE_URL);
  if (!upstream.ok) {
    return new Response("O app esta temporariamente indisponivel.", { status: 502 });
  }

  const html = await upstream.text();
  return new Response(request.method === "HEAD" ? null : html, {
    headers: {
      "Content-Type": "text/html; charset=utf-8",
      "Cache-Control": "no-store",
      "X-Content-Type-Options": "nosniff"
    }
  });
});

