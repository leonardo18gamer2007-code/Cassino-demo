<?php
funcao checa_login_user()
{
    if (!isset($_SESSION['token_usuarios_encrypted'], $_SESSION["crsf_token_usuarios"])) {
        header('Location: ' . $_SESSION['url_base']);
        exit();
    }
}
