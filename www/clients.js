/*
 * The companies Couvaro Manager can open. To add a client: add one entry here and publish a new
 * app version, or (no app update) put the same list at https://couvaro.com/manager/clients.json.
 *   id     short code people can type
 *   name   the company's full name
 *   match  other names or codes that should find it (any case)
 *   url    where its sign-in page is (must be on a couvaro.com address to stay inside the app)
 *   logo   optional picture shown on its button
 */
window.COUVARO_CLIENTS = [
  {
    id: "opc",
    name: "OPC Warehouse Solutions",
    match: ["opc", "opcws", "opc warehouse", "opc warehouse solutions", "ocean pacific"],
    url: "https://opcws.couvaro.com/login",
    logo: "clients/opc.svg",
  },
];
