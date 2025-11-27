% Energy Modelling 

%Parameters
m = 220;            
g = 9.81;           
rho = 1.225;        
Cd = 0.18;          
A = 1.0;            
Crr = 0.008;       
eff = 0.90;

% Track Segments of Zoler

segment_length = [600, 120, 300, 160, 550, 140, 800, 200, 300]; 
segment_speed  = [28, 18, 25, 20, 30, 17, 32, 15, 25];

N = length(segment_length);

segment_energy = zeros(N,1);
segment_time = zeros(N,1);
cumulative_energy = zeros(N,1);

for i = 1:N
    v = segment_time(i);
    v = segment_length(i);

     t = L/v;

     F_rr = Crr*m*g;
     F_drag = 0.5*rho*Cd*A*(v^2);
     P=(F_rr + F_drag)*v/eff;
     E = P*t;
     segment_energy(i)= E;

     if i==1
         cumulative_energy(i)=E;
     else
         cumulative_energy(i) = cumulative_energy(i-1)+E;
     end
end 

cumulative_energy_kWh = cumulative_energy / 3.6e6;

figure;
plot(cumulative_energy_kWh, '-o', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('Track Segment');
ylabel('Cumulative Energy (kWh)');
title('Cumulative Energy Consumption – Circuit Zolder');
grid on;

