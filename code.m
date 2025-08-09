%what you should do: 
%1. copy this code and paste in your matlab livescript editor, not the submission folder yet
%2. go through the code and change the necessary parameters in order to personalize it 
%3. Run the code to make sure 25 plots surface of two displacements against time
%4. Refer to Dr. Nzebuka's instruction on the 508 whatsapp group for further instructions regarding the submission
%CLEAR THESE COMMENTS BEFOR SUBMITTING





close all  % to close all existing figure windows before plotting

t = linspace(0, 200, 2000); % Define timespan. You can change from 2000 to any other number of points
m_c_k = [2,3,4,5,6; 70,80,90,100,110; 12,13,14,15,16]; % change these to your taste. Each column: [m; c; k]
F = [100, 200, 300, 400, 500]; % Force vector. Change to your taste as well

casenum = 1; % Figure counter

for i = 1:5  % Loop over forces
    for j = 1:size(m_c_k, 2)  % Loop over parameter sets
        m = m_c_k(1, j);
        c = m_c_k(2, j);
        k = m_c_k(3, j);

        % State-space matrices. Change if your state space model is
        % different from this, please.
        A = [0, 1, 0, 0;
            -(2*k)/m, -(2*c)/m, k/m, c/m;
             0, 0, 0, 1;
             k/(2*m), c/(2*m), -(1.5*k)/m, -(1.5*c)/m];
        B = [0; 0; 0; 1/(2*m)];
        C = [1, 0, 0, 0;
             0, 0, 1, 0];
        D = [0; 0];


        % Step input force
        u = F(i) * ones(size(t)); %to turn F into a matrix with the same dimensions as t

        % Simulate system
        sys = ss(A, B, C, D);
        [Y] = lsim(sys, u, t);

        % Create a new figure for each run
        figure(casenum)  
        plot(t, Y(:,1), 'r', 'LineWidth', 1.5)  %you can change the alphabet 'r' to produce a different colour
        hold on                                 %change the thickness of the graph line by changing the number '1.5'
        plot(t, Y(:,2), 'b', 'LineWidth', 1.5)  %you can change both for this as well
        %you can change whatever will be the label of x and y axes and the legends by changing the words in '' in the next three lines
        %try it out for yourself and see the differences
        xlabel('Time (s)') 
        ylabel('Displacement (m)')
        legend('x_1', 'x_2')
        grid on %optional
        %please put your name and reg number here
        title("NAME AND REG NUMBER", sprintf('Plot: %d, F = %d N, m = %d, c = %d, k = %d', ...
            casenum, F(i), m, c, k))

        % Move to next figure
        casenum = casenum + 1;
    end
end
