function  output=graphs(x,G)
% Simulation time
t_sim=2;
kp=x(1);ki=x(2);kd=x(3);
%Simulation output
    Gc=pid(kp,ki,kd);
    Gcf=feedback(Gc*G,1);
    tsim=0:0.1:t_sim;
    u=ones(size(tsim));
    y=lsim(Gcf,u,tsim);
    %Plot Output 
    figure(3)
plot(tsim,y,'k',LineWidth=2),xlabel('time[s]'),ylabel('Amplitude');