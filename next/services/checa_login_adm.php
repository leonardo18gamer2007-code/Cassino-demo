<?php
funcao checa_login_adm()
{
    global $painel_adm_acessar;
    if (!isset($_SESSION['token_adm_encrypted']) && !isset($_SESSION["crsf_token_adm"])) {
        header('Location: ' . $painel_adm_acassar . '');
        exit();
    }
}
