// Activa jQuery UI sortable en los elementos hijos del contenedor
$(document).ready(function(){
// Agregar clase manejadora al iniciar
function enableSortable(){
if($.ui && $.fn.sortable){
$('#cards-area').sortable({
items: '.metric-card',
placeholder: 'metric-card-placeholder',
stop: function(event, ui){
saveOrder();
}
});
}
}


enableSortable();





function restoreOrder(){
var raw = localStorage.getItem('dashboard_cards_order');
if(!raw) return;
var order = JSON.parse(raw);
for(var i=0;i<order.length;i++){
var el = $('#' + order[i]);
if(el.length) $('#cards-area').append(el);
}
}


restoreOrder();


// Comunicación simple: notificaciones desde R
Shiny.addCustomMessageHandler('notify', function(message){
// Aquí podrías integrar una librería de toasts o simplemente alert
console.log('NOTIFY', message);
});


});