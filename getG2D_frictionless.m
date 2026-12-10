function G = getG2D_frictionless(normals, r)





n_contacts = size(normals,2);

G3D = zeros(6,n_contacts);


for i = 1:n_contacts
    G3D(:,i) = [normals(:,i);cross(r(:,i), normals(:,i))];
end

G = [G3D(1,:); G3D(2,:);G3D(6,:)];

end

