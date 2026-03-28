function J= ITAE(x,G)
% Simulation time
t_sim=2;
kp=x(1);ki=x(2);kd=x(3);
%ref 
rs=1;
%Simulation model
    Gc=pid(kp,ki,kd);
    Gcf=feedback(Gc*G,1);
    tsim=0:0.1:t_sim;
    u=ones(size(tsim));
    y=lsim(Gcf,u,tsim);
    %Objective function 
    %ITAE
    J=0
    for m1=1:length(tsim)
    e=rs-y(m1);
    J = sum(tsim(m1).*abs(e));
    end
end
    