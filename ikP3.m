function [theta1, theta2] = ikP3(x, y, theta1_curent, theta2_curent, robot)
r=sqrt(x^2+y^2);
if r>robot.L2+robot.L3||r<abs(robot.L2-robot.L3)
    error("Punct inaccesibil");
end

phi=acos((robot.L2^2+robot.L3^2-r^2)/(2*robot.L2*robot.L3));
theta2=pi-phi;
phi=atan2(y,x);
alpha = acos((robot.L2^2+r^2-robot.L3^2)/(2*robot.L2*r));
theta1_sol1 = phi - alpha;
theta2_sol1 = theta2;

theta1_sol2 = phi + alpha;
theta2_sol2 = -theta2;

valid1 = theta1_sol1 >= robot.theta1Min && ...
         theta1_sol1 <= robot.theta1Max && ...
         theta2_sol1 >= robot.theta2Min && ...
         theta2_sol1 <= robot.theta2Max;

valid2 = theta1_sol2 >= robot.theta1Min && ...
         theta1_sol2 <= robot.theta1Max && ...
         theta2_sol2 >= robot.theta2Min && ...
         theta2_sol2 <= robot.theta2Max;

if valid1 && valid2

    cost1 = abs(theta1_sol1 - theta1_curent) + ...
            abs(theta2_sol1 - theta2_curent);

    cost2 = abs(theta1_sol2 - theta1_curent) + ...
            abs(theta2_sol2 - theta2_curent);

    if cost1 <= cost2
        theta1 = theta1_sol1;
        theta2 = theta2_sol1;
    else
        theta1 = theta1_sol2;
        theta2 = theta2_sol2;
    end

elseif valid1

    theta1 = theta1_sol1;
    theta2 = theta2_sol1;

elseif valid2

    theta1 = theta1_sol2;
    theta2 = theta2_sol2;

else

    error("Configuratie imposibila din cauza limitelor articulatiilor.");

end
