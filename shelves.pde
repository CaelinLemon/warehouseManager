class  shelf  {
  //fields
  PVector pos;
  ArrayList<String> stored; //package object, String is a place holder
  
  //constructor
  shelf(PVector p)  {
    this.pos = p.copy();
  }
  
  //methods
  void  drawShelf()  {
    noStroke();
    
    fill(255, 0, 0);
    square(pos.x, pos.y, 10);
    
  }
  
}
