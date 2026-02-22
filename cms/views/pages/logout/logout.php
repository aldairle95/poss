<?php 

session_destroy();

echo '<script>
localStorage.clear(); // 🔥 elimina token viejo
window.location = "/";
</script>';
