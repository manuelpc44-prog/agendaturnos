// Formulario de demostración: no se envía información a ningún servidor.
document.getElementById("form-solicitud").addEventListener("submit", function (evento) {
  evento.preventDefault();
  var especialidad = document.getElementById("especialidad").value;
  document.getElementById("mensaje-formulario").textContent =
    "Solicitud de demostración registrada solo en pantalla para " + especialidad +
    ". No se envió ni se almacenó ningún dato.";
});
