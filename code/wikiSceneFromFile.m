%% SceneFromFile

d = displayCreate('LCD-Apple');
scene = sceneFromFile('eagle.jpg','rgb',100,d);
ieAddObject(scene);
sceneWindow;
rgb = sceneGet(scene,'rgb');
imwrite(rgb,fullfile(isetbioRootPath,'isetbio.wiki','images','sceneFromFile-LCDApple.png'));

%%
d = displayCreate('CRT-Dell');
scene = sceneFromFile('eagle.jpg','rgb',100,d);
ieAddObject(scene);
sceneWindow;
rgb = sceneGet(scene,'rgb');
imwrite(rgb,fullfile(isetbioRootPath,'isetbio.wiki','images','sceneFromFile-CRTDell.png'));

imshow(rgb)