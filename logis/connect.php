<?php
   

    //declare of variables with name of input fields
    $toAdd = $_POST['toAdd'];
    $fromAdd = $_POST['fromAdd'];
    $item = $_POST['item-name'];
    $note = $_POST['note'];

    //Proccess of transfering data to phpMyAdmin
    $conn = new mysqli('localhost', 'root', '', 'rapid');
    if($conn->connect_error)
    {
        die('Submitting Failed : '.$conn->connect_error);
    }
    else
    {
        $stmt = $conn->prepare("insert into datab(toAdd, fromAdd, item, note)
        values(?, ?, ?, ?)");
        $stmt->bind_param("ssss",$toAdd, $fromAdd, $item, $note);
        $stmt->execute();
        echo 'Bruh';
        $stmt->close();
        $conn->close();
    }
/*
    function authenticated() {
        // make sure user is authentic
    }
     
    if(isset($_POST['Proceed'])) 
    {
        if(authenticated())
            redirect('http://example.com/admin/dashboard');
    }
*/
?>
