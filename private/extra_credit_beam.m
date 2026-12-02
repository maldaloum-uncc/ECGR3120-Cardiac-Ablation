function model = extra_credit_beam(parent,data)
%EXTRA_CREDIT_BEAM Show the distributed tapered-beam shape and tip path.
ui=extra_credit_ui(parent,'Flexible shaft', ...
    'Change the command and magnetic field to bend the 60 mm shaft and trace its free-tip path.', ...
    'Tapered cantilever in 3D',{'Paths of the free tip'}, ...
    {'Lateral tip position','Axial tip position','Actual tip angle'}, ...
    'Calculated centerline in the x–z plane. Shaft thickness is illustrative. The tip bending stiffness is half the base value.');
p=ui.colors;
left=ui.left;
right=ui.right;
camera=[-33 19];
lines=[p.blue;p.copper;p.teal];

[x,y]=meshgrid([-4,4],[-4,4]);
surf(left,x,y,zeros(2),'FaceColor',[.77 .83 .85],'EdgeColor',p.muted, ...
    'Tag','ShaftClamp');
shaft=surf(left,nan(2),nan(2),nan(2),'EdgeColor','none','FaceColor',p.teal, ...
    'FaceLighting','gouraud','Tag','BeamSurface');
light('Parent',left,'Position',[2,-3,3],'Style','infinite');
spine=plot3(left,nan,nan,nan,'-','Color',p.teal,'LineWidth',2,'Tag','BeamCenterline');
tip=plot3(left,nan,nan,nan,'o','MarkerSize',8,'MarkerFaceColor',p.orange, ...
    'MarkerEdgeColor',p.white,'LineWidth',1.1,'Tag','BeamTip');
text(left,-1,0,-5,'Fixed base','Color',p.muted,'FontSize',8);
thetaRay=plot3(left,nan,nan,nan,':','Color',p.orange,'LineWidth',1.2,'Tag','TipTangent');
axis(left,'equal');
set(left,'XLim',[-10,36],'YLim',[-12,12],'ZLim',[-7,69], ...
    'XTick',[0,15,30],'YTick',[-10,0,10],'ZTick',[0,20,40,60]);
xlabel(left,'x (mm)');
ylabel(left,'y (mm)');
zlabel(left,'z (mm)');
view(left,camera);

allCases=data.table;
fields=unique(allCases(:,1));
commands=unique(allCases(:,2));
paths=cell(1,numel(fields));
for k=1:numel(fields)
    rows=allCases(:,1)==fields(k);
    paths{k}=plot(right,allCases(rows,4),allCases(rows,5),'-','Color',lines(k,:), ...
        'LineWidth',2.0);
end
selected=plot(right,nan,nan,'o','MarkerSize',8,'MarkerFaceColor',p.orange, ...
    'MarkerEdgeColor',p.white,'Tag','TipPathMarker');
set(right,'XLim',[-1,27],'YLim',[50,61], ...
    'XTick',0:5:25,'YTick',50:2:60);
xlabel(right,'Lateral x (mm)');
ylabel(right,'Axial z (mm)');
lg=legend(right,[paths{:}],{'40 mT','80 mT','160 mT'},'Location','southwest');
set(lg,'FontSize',8,'Box','off');

fieldMenu=ui.pick('Magnetic field',{'40 mT','80 mT','160 mT'},3,.046,.161,@refresh,'BeamField');
[control,caption]=ui.slider('Commanded angle',0,90,3,75,.240,.580,@refresh,'BeamCommand');
ui.play(control,commands,.055*ones(size(commands)),@refresh,.844,.109,{fieldMenu});

arc=data.arcMM;
compliance=cumtrapz(arc/1000,1./data.rigidity);
circle=linspace(0,2*pi,20);
radius=.65;
refresh();
model=struct('reset',@() view(left,camera),'flatAxes',right);

    function refresh(varargin)
        command=3*round(get(control,'Value')/3);
        set(control,'Value',command);
        field=get(fieldMenu,'Value');
        index=(field-1)*numel(commands)+command/3+1;
        choice=allCases(index,:);
        theta=choice(6)*compliance;
        xline=cumtrapz(arc,sin(theta));
        zline=cumtrapz(arc,cos(theta));
        xr=bsxfun(@plus,xline,radius*cos(theta)*cos(circle));
        yr=repmat(radius*sin(circle),numel(theta),1);
        zr=bsxfun(@plus,zline,-radius*sin(theta)*cos(circle));
        set(shaft,'XData',xr,'YData',yr,'ZData',zr);
        set(spine,'XData',xline,'YData',zeros(size(arc)),'ZData',zline);
        set(tip,'XData',xline(end),'YData',0,'ZData',zline(end));
        set(thetaRay,'XData',xline(end)+[0,7*sin(theta(end))], ...
            'YData',[0,0],'ZData',zline(end)+[0,7*cos(theta(end))]);
        set(selected,'XData',choice(4),'YData',choice(5),'MarkerFaceColor',lines(field,:));
        set(caption,'String',sprintf('Commanded angle   %d deg',command));
        ui.stats(sprintf('%.2f mm',choice(4)),sprintf('%.2f mm',choice(5)), ...
            sprintf('%.2f deg',choice(3)));
    end
end
