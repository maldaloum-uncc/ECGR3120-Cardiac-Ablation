function model = extra_credit_cooling(parent,data)
%EXTRA_CREDIT_COOLING Display the revolved model temperature and time history.
ui=extra_credit_ui(parent,'Electrode cooling', ...
    'Explore the original tissue temperature calculation with a 22 °C or 37 °C electrode tip.', ...
    'Temperature slice and 50 °C surface',{'Peak muscle temperature'}, ...
    {'Peak muscle temperature','Muscle at or above 50 °C','Time in selected case'}, ...
    'The orange surface is the revolved 50 °C isotherm. The volume readout is the original tissue-cell sum.');
p=ui.colors;
left=ui.left;
right=ui.right;
camera=[-38,23];
history=data.history;
colors=[p.blue;p.copper];
r=data.rMM(:).';
xMirror=[-r(end:-1:1),0,r];
[xSlice,zSlice]=meshgrid(xMirror,data.zMM);
temperature=surf(left,xSlice,zeros(size(xSlice)),zSlice,NaN(size(xSlice)), ...
    'EdgeColor','none','FaceColor','interp','Tag','TemperatureSlice');
[ux,uy,uz]=sphere(35);
radius=data.electrodeRadiusMM;
center=data.electrodeCenterMM;
surf(left,radius*ux,radius*uy,center+radius*uz,'EdgeColor','none', ...
    'FaceColor',[.79 .80 .82],'FaceLighting','gouraud','Tag','Electrode');
light('Parent',left,'Position',[2,-3,5],'Style','infinite');
isotherm=patch('Parent',left,'Faces',[1 2 3],'Vertices',[0 0 0;1 0 0;0 1 0], ...
    'FaceColor',p.orange,'EdgeColor','none','FaceAlpha',.32, ...
    'FaceLighting','gouraud','Tag','TemperatureIsosurface','Visible','off');
axis(left,'equal');
set(left,'XLim',[-8,8],'YLim',[-8,8],'ZLim',[-8,4], ...
    'XTick',[-8,0,8],'YTick',[-8,0,8],'ZTick',[-8,-4,0,4]);
xlabel(left,'x (mm)');
ylabel(left,'y (mm)');
zlabel(left,'z (mm)');
view(left,camera);
colormap(left,interp1([0,.30,.61,.82,1], ...
    [.14 .26 .46;.08 .57 .65;.67 .82 .52;.96 .69 .29;.81 .24 .11],linspace(0,1,96)));
caxis(left,[37,62]);
bar=colorbar(left,'eastoutside');
set(bar,'FontSize',8);

coolLine=plot(right,history(:,1),history(:,2),'-','Color',colors(1,:), ...
    'LineWidth',2.1,'Tag','CooledHistory');
warmLine=plot(right,history(:,1),history(:,3),'--','Color',colors(2,:), ...
    'LineWidth',2.1,'Tag','WarmHistory');
plot(right,[0 10],[50 50],':','Color',p.muted,'HandleVisibility','off');
selected=plot(right,0,0,'o','MarkerFaceColor',p.blue,'MarkerEdgeColor',p.white, ...
    'MarkerSize',8,'Tag','PeakTemperatureSample');
set(right,'XLim',[0 10],'YLim',[36 64],'XTick',0:2.5:10,'YTick',[37,45,50,55,62]);
xlabel(right,'Time (s)');
ylabel(right,'Temperature (°C)');
lg=legend(right,[coolLine,warmLine],{'22 °C tip','37 °C tip'},'Location','southeast');
set(lg,'FontSize',8,'Box','off');

condition=ui.pick('Fixed tip temperature',{'22 °C (cooled)','37 °C (baseline)'},1, ...
    .046,.204,@refresh,'TipTemperature');
[control,caption]=ui.slider('Time',1,size(history,1),1,size(history,1), ...
    .284,.526,@refresh,'ThermalSample');
frames=1:size(history,1);
ui.play(control,frames,.064*ones(size(frames)),@refresh,.842,.110,{condition});
refresh();
model=struct('reset',@() view(left,camera),'flatAxes',right);

    function refresh(varargin)
        frame=round(get(control,'Value'));
        set(control,'Value',frame);
        tip=get(condition,'Value');
        slice=data.temperature(:,:,tip,frame);
        fullSlice=[slice(:,end:-1:1),slice(:,1),slice];
        set(temperature,'CData',fullSlice);
        faces=data.faces{tip,frame};
        if isempty(faces)
            set(isotherm,'Visible','off');
        else
            set(isotherm,'Faces',[1 2 3],'Vertices',data.vertices{tip,frame}, ...
                'Faces',faces,'Visible','on');
        end
        row=history(frame,:);
        set(selected,'XData',row(1),'YData',row(1+tip),'MarkerFaceColor',colors(tip,:));
        set(caption,'String',sprintf('Time   %.2f s',row(1)));
        ui.stats(sprintf('%.2f °C',row(1+tip)), ...
            sprintf('%.2f mm³',row(3+tip)),sprintf('%.2f s',row(1)));
    end
end
