% Simulation time
t_sim=2;
% system parameters
J=0.022;
b=0.5e-3;
ke=1.2;
kt=1.2;
R=2.45;
L=0.035;
%transfer function
num=[kt];
d=[J*L (J*R+b*L) (b*R+ke*kt)];
G=tf(num,d);
%Problem definition
costFunction=@(x,G)ITAE(x,G);
nVar=3;
Varsize=[1 nVar];
%Search space 
lb=5;
hb=20;
%PSO PARAMETERS
Maxitr=20;
N=40;%Population
c=2;
wmax=0.7;
wmin=0.2;
%plot it
figure(1)
tsim=0:0.1:t_sim;
u=ones(size(tsim));
y1=lsim(G,u,tsim);
plot(tsim,y1,'k',LineWidth=2),xlabel('Time[s]'),ylabel('Amplitude');
%Initialisation 
empty_particle.position=[];
empty_particle.velocity=[];
empty_particle.cost=[];
empty_particle.Best.position=[];
empty_particle.Best.cost=[];
particle=repmat(empty_particle,N,1);

for i=1:N
    particle(i).position=unifrnd(lb,hb,Varsize);%Generate Random solution
    particle(i).velocity=zeros(Varsize);% Initial velocity
%Evaluation 
particle(i).cost=costFunction(particle(i).position,G);
%Update the personal Best
particle(i).Best.position=particle(i).position;
particle(i).Best.cost=particle(i).cost;
%Update Global best 
[fg,idx]=min(particle(i).cost);
Globalbest.cost=fg;
Globalbest.position=particle(idx).position;
end
%Best cost Value on each iteration 
Bestcosts=zeros(Maxitr,1);

%Main Loop Of PSO
for itr=1:Maxitr
    %Decreasing the inertia over time 
    w=wmax-((wmax-wmin)*itr/Maxitr);
    for i=1:N
        %Store the Best cost Value 
        Bestcosts(itr)=Globalbest.cost;
        %Display Iteration information
        disp(['iteration' num2str(itr) ': Best Cost=' num2str(Bestcosts(itr))]);
        
        %Update Velocity
        particle(i).velocity= w*particle(i).velocity...
        +c*rand(Varsize).*(particle(i).Best.position-particle(i).position)...
       +c*rand(Varsize).*(Globalbest.position-particle(i).position);
        %Update Position
        particle(i).position=particle(i).position+particle(i).velocity;
        %Evaluation
        particle(i).cost=costFunction(particle(i).position,G);
%Update Personal Best        
if particle(i).cost < particle(i).Best.cost
particle(i).Best.position=particle(i).position;
particle(i).Best.cost=particle(i).cost;
end
%Update Global Best 
if particle(i).Best.cost<Globalbest.cost
    Globalbest.cost=particle(i).Best.cost;
   Globalbest.position= particle(i).Best.position;
end
    end
end
% Result
figure(2);
plot(Bestcosts,'k',LineWidth=2),xlabel('iterations'),ylabel('best Cost');
graphs(particle(i).Best.position,G);
