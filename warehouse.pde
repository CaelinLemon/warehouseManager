class  warehouse{
  //fields
  PVector pos;  //position, centre
  float w, h;  //width and height of the warehouse
  
  //constructor
  warehouse(PVector p, float wi, float he)  {
    this.pos = p.copy();
    this.w = wi;
    this.h = he;
    
  }
  
  //methods
  void  drawWarehouse()  {
    noStroke();
    
    fill(255, 0, 0);
    rectMode(CENTER);
    rect(pos.x, pos.y, w, h);
    
  }
  
  
  
}
