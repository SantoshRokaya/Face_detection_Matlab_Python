function call_im() % 9/03
  %
  % Variable pt defines the path to the image set
  %
  n = 32; % image size
  m = 32;
  npic = 50; % nof pictures per subject
  pt='Tr0'; % set the path to the image set
  files = dir(pt);
  files([1,2]) = [];
  np = length(files);
  noc = np/npic; % 30 persons
  target1 = repmat(1:noc,npic,1);
  target = reshape(target1,1,[]); % labels of 30 persons
  data = zeros(n*m, np);
  for i = 1:np
    fn=[pt '/' files(i).name];
    I = imread(fn);
    I = imresize(I, [n, m]);
    Id = double(I);
    Id = reshape(Id,[],1);
    data(:,i) = Id;
  end
  save im data target noc
return