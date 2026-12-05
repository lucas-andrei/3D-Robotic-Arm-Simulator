function RobotGUI()

robot.L1 = 1;
robot.L2 = 2;
robot.L3 = 2;
robot.theta0=0;
robot.theta1=0;
robot.theta2=0;
robot.theta0Min = -pi;
robot.theta0Max = pi;

robot.theta1Min = -pi/4;
robot.theta1Max = pi/2;

robot.theta2Min = -3*pi/4;
robot.theta2Max = 3*pi/4;
fig = uifigure('Name','Robot 3R','Position',[100 100 300 220]);

uilabel(fig,'Text','X:','Position',[20 170 20 22]);
xField = uieditfield(fig,'numeric','Position',[50 170 100 22],'Value',1);

uilabel(fig,'Text','Y:','Position',[20 130 20 22]);
yField = uieditfield(fig,'numeric','Position',[50 130 100 22],'Value',2);

uilabel(fig,'Text','Z:','Position',[20 90 20 22]);
zField = uieditfield(fig,'numeric','Position',[50 90 100 22],'Value',3);

uibutton(fig,...
    'Text','Mergi',...
    'Position',[50 30 100 30],...
    'ButtonPushedFcn',@mergi);

    function mergi(~,~)

        x = xField.Value;
        y = yField.Value;
        z = zField.Value;

        rho = hypot(x,y);
        theta0 = atan2(y,x);
        z2 = z - robot.L1;

        [theta1,theta2] = ikP3(rho,z2,robot.theta1,robot.theta2,robot);

        robot=animatiep3(theta0,theta1,theta2,robot);

    end
end