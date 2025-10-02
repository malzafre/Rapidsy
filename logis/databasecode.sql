CREATE TABLE users
(
    user_id int (11) AUTO_INCREMENT PRIMARY KEY not null,
    user_first varchar(256) not null,
    user_last varchar(256) not null,
    user_email varchar(256) not null,
    user_uid varchar(256) not null,
    user_pwd varchar(256) not null,
);

INSERT INTO users (user_first, user_last, user_email, user_uid, user_pwd) VALUES ('Daniel', 'Nielsen', 'usemmtuts@gmail.com', 'Admin', 'test123');

<?php 
    include_once ('dbh.inc.php');
?>

<!DOCTYPE html>
<html>
<head> 
    <title>

    </title>
</head>
<body>
    <?php>
    $sql = "SELECT * FROM users;";
    $result = mysqli_query($conn, $sql);
    $resultCheck = mysqli_num_rows($result);

    if ($resultCheck > 0)
    {
        while($row = mysqli_fetch_assoc($result))
        {
            echo $row['user_uid'] . "<br>";
        }
    }
    ?>
</body>
</html>