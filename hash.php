<?php

$password = "123456"; // tu contraseña
$salt = 'azybxcags23425sdg23sdea'; // debe tener exactamente 22 caracteres

$hash = crypt($password, '$2a$07$' . $salt . '$');

echo $hash;