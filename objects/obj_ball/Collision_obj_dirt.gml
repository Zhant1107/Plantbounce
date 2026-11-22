if(bounces >= 2){
    if(other.state == 0){
        other.state =1;
        other.image_blend = c_maroon;
    }
        else if(other.state == 1){
            other.state = 2;
            other.image_blend = c_lime;
        } 
    }
instance_destroy();