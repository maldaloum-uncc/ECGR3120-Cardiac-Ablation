function model = extra_credit_steering(parent,data)
%EXTRA_CREDIT_STEERING Explore the three-pair inverse steering calculation.
ui=extra_credit_ui(parent,'Three-axis steering', ...
    'Six coils steer the tip. Select a sampled location, then change the target tilt or azimuth.', ...
    'Three orthogonal Helmholtz pairs', {'Working volume and directions'}, ...
    {'Pair currents [Ix, Iy, Iz] (A)','Combined current / 400 A limit', ...
     'Available field in any direction'}, ...
    'Tilt from +z. Solid teal shows the target, dashed orange shows the field, and the diamond marks the computed tip.');
p=ui.colors;
left=ui.left;
right=ui.right;
leftView=[-39 22];
rightView=[-42 25];

% Each row maps local radial axes and the local axial coordinate to x,y,z.
orders=[2 3 1;3 1 2;1 2 3];
colors=[p.blue;p.copper;p.teal];
s=linspace(0,2*pi,181).';
axisNames='XYZ';
rings=cell(1,3);
for k=1:3
    radius=data.radiiMM(k);
    for offset=[-radius/2,radius/2]
        xyz=zeros(numel(s),3);
        xyz(:,orders(k,:))=[radius*cos(s),radius*sin(s),repmat(offset,numel(s),1)];
        h=plot3(left,xyz(:,1),xyz(:,2),xyz(:,3),'-','Color',colors(k,:), ...
            'LineWidth',2.6,'Tag',['CoilPair_', axisNames(k)]);
        rings{k}=h;
    end
end
draw_box(left,50,p.teal);
axis(left,'equal');
set(left,'XLim',[-1000,1000],'YLim',[-1000,1000],'ZLim',[-1000,1000], ...
    'XTick',[-800,0,800],'YTick',[-800,0,800],'ZTick',[-800,0,800]);
xlabel(left,'x (mm)');
ylabel(left,'y (mm)');
zlabel(left,'z (mm)');
lg=legend(left,[rings{:}],{'X pair','Y pair','Z pair'},'Location','northwest');
set(lg,'FontSize',8,'Box','off');
view(left,leftView);

locations=data.table(:,1:3);
capacity=data.table(:,4);
scatter3(right,locations(:,1),locations(:,2),locations(:,3),14,capacity,'filled', ...
    'Tag','WorkingVolumeSamples');
colormap(right,[linspace(.34,.00,64).',linspace(.49,.47,64).',linspace(.67,.30,64).']);
caxis(right,[min(capacity),max(capacity)]);
bar=colorbar(right,'eastoutside');
set(bar,'FontSize',8);
draw_box(right,50,p.grid);
selected=plot3(right,0,0,0,'o','LineStyle','none','MarkerFaceColor',p.ink, ...
    'MarkerEdgeColor',p.white,'MarkerSize',8,'Tag','SelectedLocation');
targetLine=plot3(right,[0 0],[0 0],[0 0],'-','Color',p.teal, ...
    'LineWidth',3,'Tag','TargetTipDirection');
fieldLine=plot3(right,[0 0],[0 0],[0 0],'--','Color',p.orange, ...
    'LineWidth',2,'Tag','AppliedFieldDirection');
achieved=plot3(right,0,0,0,'d','LineStyle','none','MarkerSize',7, ...
    'MarkerFaceColor',p.white,'MarkerEdgeColor',p.ink,'LineWidth',1.4, ...
    'Tag','ComputedTipDirection');
axis(right,'equal');
set(right,'XLim',[-86,86],'YLim',[-86,86],'ZLim',[-86,86], ...
    'XTick',[-50,0,50],'YTick',[-50,0,50],'ZTick',[-50,0,50]);
xlabel(right,'x (mm)');
ylabel(right,'y (mm)');
zlabel(right,'z (mm)');
view(right,rightView);

samples=unique(locations(:,1));
choices=arrayfun(@(v)sprintf('%g mm',v),samples,'UniformOutput',false);
pickX=ui.pick('Location x',choices,5,.046,.119,@refresh,'LocationX');
pickY=ui.pick('Location y',choices,5,.181,.119,@refresh,'LocationY');
pickZ=ui.pick('Location z',choices,5,.316,.119,@refresh,'LocationZ');
[polar,polarLabel]=ui.slider('Tilt',0,90,1,data.reportPolarDeg,.463,.222,@refresh,'Polar');
[azimuth,azimuthLabel]=ui.slider('Azimuth',0,359,1,data.reportAzimuthDeg, ...
    .715,.237,@refresh,'Azimuth');
refresh();
model=struct('reset',@reset,'flatAxes',[]);

    function refresh(varargin)
        n=numel(samples);
        index=(get(pickX,'Value')-1)*n*n+(get(pickY,'Value')-1)*n+get(pickZ,'Value');
        inclination=round(get(polar,'Value'));
        yaw=round(get(azimuth,'Value'));
        set(polar,'Value',inclination);
        set(azimuth,'Value',yaw);
        theta=inclination*pi/180;
        direction=[sin(theta)*cosd(yaw);sin(theta)*sind(yaw);cos(theta)];
        tangent=[cos(theta)*cosd(yaw);cos(theta)*sind(yaw);-sin(theta)];
        command=data.biasT*direction+data.torquePerMoment*theta*tangent;
        gain=data.gain(:,:,index);
        current=gain\command;
        field=gain*current;
        tiltField=atan2(hypot(field(1),field(2)),field(3));
        fieldYaw=atan2(field(2),field(1));
        thetaTip=0;
        if tiltField>1e-10
            thetaTip=fzero(@(t)data.torquePerMoment*t-norm(field)*sin(tiltField-t),[0,tiltField]);
        end
        tip=[sin(thetaTip)*cos(fieldYaw);sin(thetaTip)*sin(fieldYaw);cos(thetaTip)];
        at=locations(index,:);
        line_to(targetLine,at,at+34*direction.');
        line_to(fieldLine,at,at+29*field.'/norm(field));
        point_at(selected,at);
        point_at(achieved,at+34*tip.');
        set(selected,'UserData',[at,current.']);
        set(polarLabel,'String',sprintf('Target tilt   %d deg',inclination));
        set(azimuthLabel,'String',sprintf('Azimuth   %d deg',yaw));
        ui.stats(sprintf('%.1f, %.1f, %.1f A',current), ...
            sprintf('%.1f / %.0f A',norm(current),data.budgetA), ...
            sprintf('%.2f mT',capacity(index)));
    end

    function reset()
        view(left,leftView);
        view(right,rightView);
    end
end

function draw_box(ax,h,color)
q=h*[-1 -1 -1;1 -1 -1;1 1 -1;-1 1 -1;-1 -1 1;1 -1 1;1 1 1;-1 1 1];
edges=[1 2;2 3;3 4;4 1;5 6;6 7;7 8;8 5;1 5;2 6;3 7;4 8];
for i=1:size(edges,1)
    segment=q(edges(i,:),:);
    plot3(ax,segment(:,1),segment(:,2),segment(:,3),':','Color',color, ...
        'LineWidth',1,'HandleVisibility','off');
end
end

function line_to(lineHandle,p,q)
    set(lineHandle,'XData',[p(1),q(1)],'YData',[p(2),q(2)],'ZData',[p(3),q(3)]);
end

function point_at(handle,p)
    set(handle,'XData',p(1),'YData',p(2),'ZData',p(3));
end
