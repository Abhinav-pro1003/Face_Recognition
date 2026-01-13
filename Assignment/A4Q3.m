m1 = [1; 1];
C1 = [9, 0; 0, 4];
sample_size = 100;


A1 = chol(C1)';


Z1 = randn(2, sample_size);
X1 = m1 + A1*Z1;
min_val = inf;
max_val = -1;

for i = 1:sample_size
    v = X1(:,i) - m1;             
    if norm(v) == 0
        continue
    end
    v = v / norm(v);                 
    proj = v' * (X1 - m1);        
    emp_var = mean(proj.^2);         
    if emp_var > max_val
        max_val = emp_var;
        max_dir = v;
    end
    if emp_var < min_val
        min_val = emp_var;
        min_dir = v;
    end
end

figure;
scatter(X1(1,:), X1(2,:), 50, 'filled');
xlabel('X_1'); ylabel('X_2');
title('Samples from 2D Gaussian N(mu1, C1)');
grid on;
axis equal;

fprintf('Part-a\n')
fprintf('Max variance direction: [%.4f %.4f], var = %.4f\n', max_dir(1), max_dir(2), max_val);
fprintf('Min variance direction: [%.4f %.4f], var = %.4f\n', min_dir(1), min_dir(2), min_val);


m2 = [1; 2];
C2 = [9, 1; 1, 4];


A2 = chol(C2)';


Z2 = randn(2, sample_size);
X2 = m2 + A2*Z2;

min_val = inf;
max_val = -1;
for i = 1:sample_size
    v = X2(:,i) - m2;            
    if norm(v) == 0
        continue
    end
    v = v / norm(v);                 
    proj = v' * (X2 - m2);        
    emp_var = mean(proj.^2);        
    if emp_var > max_val
        max_val = emp_var;
        max_dir = v;
    end
    if emp_var < min_val
        min_val = emp_var;
        min_dir = v;
    end
end

figure;
scatter(X2(1,:), X2(2,:), 50, 'filled');
xlabel('X_1'); ylabel('X_2');
title('Samples from 2D Gaussian N(mu2, C2)');
grid on;
axis equal;

fprintf('Part-b\n')
fprintf('Max variance direction: [%.4f %.4f], var = %.4f\n', max_dir(1), max_dir(2), max_val);
fprintf('Min variance direction: [%.4f %.4f], var = %.4f\n', min_dir(1), min_dir(2), min_val);