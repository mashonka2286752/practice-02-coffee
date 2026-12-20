<?php
$host='127.0.0.1'; $db='profi_tyumen_coffee'; $user='root'; $pass=''; $charset='utf8mb4';
$dsn="mysql:host=$host;dbname=$db;charset=$charset";
$pdo=new PDO($dsn,$user,$pass,[
    PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_EMULATE_PREPARES=>false,
]);

if($_SERVER['REQUEST_METHOD']==='POST'){
    $name=trim($_POST['name']??'');
    $phone=trim($_POST['phone']??'');
    $service_id=(int)($_POST['service_id']??0);

    if(empty($name)||empty($phone)||$service_id<=0) die('Заполните все поля.');
    if(!preg_match('/^[\+\d\s\-\(\)]{10,20}$/',$phone)) die('Неверный формат телефона.');

    try{
        $stmt=$pdo->prepare("SELECT id FROM users WHERE phone=:phone LIMIT 1");
        $stmt->execute(['phone'=>$phone]);
        $client=$stmt->fetch();
        if(!$client){
            $pdo->prepare("INSERT INTO users(name,role,phone) VALUES(:n,'client',:p)")
                ->execute(['n'=>$name,'p'=>$phone]);
            $client_id=$pdo->lastInsertId();
        } else $client_id=$client['id'];

        $pdo->prepare("INSERT INTO requests(client_id,service_id,status) VALUES(:c,:s,'new')")
            ->execute(['c'=>$client_id,'s'=>$service_id]);

        echo "<h1>Спасибо, $name!</h1><p>Заявка принята. Мы свяжемся с вами по $phone.</p>";
    }catch(PDOException $e){die("Ошибка: ".$e->getMessage());}
}else{header('Location:/');exit;}
?>