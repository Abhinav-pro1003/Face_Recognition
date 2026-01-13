[I_train,labels,I_test,labels_test] = readMNIST();

B = zeros(784,10);
C = zeros(10);
for i = 1:length(labels)
    A=I_train{i}; 
    A=A';
    B(:, labels(i) + 1) = B(:, labels(i) + 1) + double(A(:));
    C(labels(i) + 1) = C(labels(i) + 1) + 1;
end
for i = 1:10
    B(:, i) = B(:, i) / C(i);
end
Covariance = zeros(784,784,10);
for i = 1:length(labels)
    A = I_train{i};
    A = A';
    Covariance(:,:,labels(i)+1) = Covariance(:,:,labels(i)+1) + (double(A(:)) - B(:,labels(i)+1)) * (double(A(:)) - B(:,labels(i)+1))';
end
for i = 1:10
    Covariance(:,:,i) = Covariance(:,:,i) / (C(i)-1);
end
clear min
clear max
for i = 1:10
    [eigen_vec, eigen_val] = eig(Covariance(:,:,i));
    Val = diag(eigen_val);
    [Val_sorted, idx] = sort(Val, 'descend');
    Vec_sorted = eigen_vec(:, idx);

    figure;
    plot(Val_sorted, '-', 'LineWidth', 2);
    title(sprintf('Eigenvalues of Digit %d', i-1));
    xlabel('Index');
    ylabel('Eigenvalue');

    V = Vec_sorted(:, 1:5);
    figure;
    for j = 1:5
        img = reshape(V(:, j), 28, 28);
        img = img - min(img(:));
        img = img / max(img(:));
        subplot(1,5,j);
        imagesc(img); colormap gray; axis image off;
        title(sprintf('Eigenvectors of %d', i-1));
    end
end