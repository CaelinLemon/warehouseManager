//Warehouse Manager

//Parameters
int  numTrucks = 10;  //the number of shipping trucks
int  numWorkers = 12;  //the number of employees
int  numShelves = 6;  //the number of shelves in the warehouse

float  wage = 20;  //employee wage
float  gasPrice = 1.3;  //price of gas
float  totalWageExpense = 0;
float  totalGasExpense = 0;

float  truckMaxLoad = 1000;  //maximum carrying capacity of the truck

int  packageInRate = 10;  //the number of randomly generated packages added to the warehouse per minute
int  packageOutRate = 9;  //the number of randomly generated packages requested from the warehouse per minute

boolean  isPaused = false;  //if the simulation is paused or not
float  curTime = 0;  //the current time value
float  dT = 0.1;  //delta time
float  simSpeed = 1;  //multiplies delta time

//User Interface variables
float  uiX = 200;  //the x coordinate of the right side/end of the UI

//Sim objects
warehouse Warehouse;
ArrayList<shelf> shelves = new ArrayList();

void  setup()  {
  size(700, 500);
  
  Warehouse = new warehouse(  new PVector(  ((width - uiX) / 4) + uiX,  height/2  ),  180,  260);
  
  println(Warehouse.pos);  
  
}

void  draw()  {
  background(0);
  
  drawSim();
  drawUI();
  
  //totalGasExpense += 101.45;
  //totalWageExpense += 10.23;
  
  if  (!isPaused)  {
    curTime += (dT * simSpeed);
  }
}
