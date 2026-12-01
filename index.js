const express = require("express");
const cors = require("cors");
require("dotenv").config();

const app = express();
const conexion = require("./conexion");


app.use(cors());
app.use(express.json());


app.use("/api", require("./api/planes"));

app.use("/api", require("./api/auth"));
app.use("/api", require("./api/usuarios"));
app.use("/api", require("./api/servidores"));
app.use("/api", require("./api/ubicaciones"));


app.get("/", (req, res) => {
  res.send("Servidor backend funcionando 🚀");
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`🔥 Servidor corriendo en puerto ${PORT}`);
});


