<?php
include 'conexao.php';
$res=$conn->query("SELECT l.*, c.nome_categoria
FROM livros l
LEFT JOIN categorias c ON c.id_categoria=l.id_categoria");
$dados=[];
while($r=$res->fetch_assoc()){ $dados[]=$r; }
header('Content-Type: application/json');
echo json_encode($dados);
?>
