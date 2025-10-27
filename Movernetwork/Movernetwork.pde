ArrayList<Mover> movers;

void setup(){
  size(800,800);
  movers = new ArrayList();
  //for (int i=0;i<nom;i++){
    //movers.add(new Mover());
  //}
}

void draw(){
  background(#1FB2B0);
  int i=0;
  while(i<movers.size()){
    Mover m=movers.get(i);
    m.act();
    m.showBody();
    m.showConnections();
    if (m.alive==false){
      movers.remove(i);
    }else{
      i++;
    }
  }
}

void mouseReleased(){
  movers.add(new Mover(mouseX,mouseY));
}
