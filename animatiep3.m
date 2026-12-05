function robot=animatiep3(theta0,theta1,theta2,robot)
for angles = [linspace(robot.theta0,theta0,50); linspace(robot.theta1,theta1,50); linspace(robot.theta2,theta2,50)]
    alpha1 = angles(2);
    alpha2 = angles(3);
    alpha0=angles(1);
    T01=[cos(alpha0) -sin(alpha0) 0 0;
        sin(alpha0) cos(alpha0) 0 0;
        0 0 1 robot.L1;
        0 0 0 1];
    T12=[cos(alpha1) 0 -sin(alpha1) robot.L2*cos(alpha1);
        0 1 0 0;
        sin(alpha1) 0 cos(alpha1) robot.L2*sin(alpha1);
        0 0 0 1];
    T23=[cos(alpha2) 0 -sin(alpha2) robot.L3*cos(alpha2);
        0 1 0 0;
        sin(alpha2) 0 cos(alpha2) robot.L3*sin(alpha2);
        0 0 0 1];
    T02 = T01 * T12;
    T03 = T02 * T23;
    P0=[0;0;0;1];
    P1=T01*P0;
    P2=T02*P0;
    P3=T03*P0;
    
    cla
    hold on
    plot3([P0(1) P1(1)], [P0(2) P1(2)], [P0(3) P1(3)], ...
        'k-', 'LineWidth', 3);

    plot3([P1(1) P2(1)], [P1(2) P2(2)], [P1(3) P2(3)], ...
        'b-', 'LineWidth', 3);

    plot3([P2(1) P3(1)], [P2(2) P3(2)], [P2(3) P3(3)], ...
        'r-', 'LineWidth', 3);

    plot3(P0(1),P0(2),P0(3),'ko','MarkerFaceColor','k');
    plot3(P1(1),P1(2),P1(3),'ko','MarkerFaceColor','b');
    plot3(P2(1),P2(2),P2(3),'ko','MarkerFaceColor','g');
    plot3(P3(1),P3(2),P3(3),'ko','MarkerFaceColor','r');

    grid on
    axis equal
    axis([-6 6 -6 6 0 8])

    xlabel('X')
    ylabel('Y')
    zlabel('Z')

    view(3)
    drawnow
    
end
robot.theta0=theta0;
robot.theta1=theta1;
robot.theta2=theta2;