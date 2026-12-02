function model = extra_credit_inductance(parent,data)
%EXTRA_CREDIT_INDUCTANCE Show the finite coil windings and the voltage ramp.
ui=extra_credit_ui(parent,'Coil inductance', ...
    sprintf('Series-aiding windings. One coil %.3f mH, mutual %.3f mH, pair %.3f mH.', ...
      data.singleMH,data.mutualMH,data.seriesMH), ...
    'Finite winding packs in 3D',{'Center field (mT)','Supply voltage (V)'}, ...
    {'Center magnetic field','Current through each coil','Series pair supply voltage'}, ...
    'Use Ramp end and Hold to compare the two states at 100 ms. The dashed voltage line is one isolated coil at the same current.');
p=ui.colors;
left=ui.left;
fieldAxis=ui.right(1);
voltageAxis=ui.right(2);
camera=[-32,21];
ramp=data.ramp;
angles=linspace(0,2*pi,97);
radii=data.radiiMM;
x=[radii*cos(angles),nan(size(radii))].';
y=[radii*sin(angles),nan(size(radii))].';
z=[repmat(data.axialOffsetsMM,1,numel(angles)),nan(size(radii))].';
topZ=z+data.spacingMM/2;
bottomZ=z-data.spacingMM/2;
top=plot3(left,x(:),y(:),topZ(:),'-','Color',p.copper,'LineWidth',.62,'Tag','UpperWinding');
bottom=plot3(left,x(:),y(:),bottomZ(:),'-','Color',p.copper,'LineWidth',.62,'Tag','LowerWinding');
text(left,365,65,310,sprintf('%d turns per coil',numel(radii)), ...
    'Color',p.muted,'FontSize',8);
text(left,365,65,274,sprintf('%d radial layers',data.layers), ...
    'Color',p.muted,'FontSize',8);
fieldArrow=quiver3(left,0,0,0,0,0,80,0,'LineWidth',2.8, ...
    'Color',p.teal,'MaxHeadSize',.32,'Tag','CenterFieldArrow');
axis(left,'equal');
set(left,'XLim',[-475 475],'YLim',[-475 475],'ZLim',[-325 335], ...
    'XTick',[-400 0 400],'YTick',[-400 0 400],'ZTick',[-250 0 250]);
xlabel(left,'x (mm)');
ylabel(left,'y (mm)');
zlabel(left,'z (mm)');
view(left,camera);

plot(fieldAxis,ramp(:,1),ramp(:,3),'-','Color',p.teal,'LineWidth',2);
plot(voltageAxis,ramp(:,1),ramp(:,4),'-','Color',p.ink,'LineWidth',1.9);
plot(voltageAxis,ramp(:,1),ramp(:,5),'--','Color',p.copper,'LineWidth',1.4);
set(fieldAxis,'XLim',[0 125],'YLim',[0 170],'XTick',0:25:125,'YTick',[0 80 160]);
set(voltageAxis,'XLim',[0 125],'YLim',[0 210],'XTick',0:25:125,'YTick',[0,100,200]);
xlabel(voltageAxis,'Time (ms)');
set(fieldAxis,'XTickLabel',[]);
fieldMarker=plot(fieldAxis,0,0,'o','MarkerFaceColor',p.teal, ...
    'MarkerEdgeColor',p.white,'MarkerSize',7,'Tag','FieldSample');
voltageMarker=plot(voltageAxis,0,0,'o','MarkerFaceColor',p.teal, ...
    'MarkerEdgeColor',p.white,'MarkerSize',7,'Tag','VoltageSample');
plot(fieldAxis,[100 100],[0 170],':','Color',p.muted,'HandleVisibility','off');
plot(voltageAxis,[100 100],[0 210],':','Color',p.muted,'HandleVisibility','off');

switchRows=find(ramp(:,1)==100);
rampEnd=switchRows(1);
holdStart=switchRows(2);
[control,caption]=ui.slider('Time',1,size(ramp,1),1,rampEnd,.047,.523,@refresh,'RampSample');
ui.button('Ramp end',.589,.110,@(~,~) jump_to(rampEnd),'RampEnd');
ui.button('Hold',.711,.109,@(~,~) jump_to(holdStart),'HoldStart');
jumpButtons={findobj(parent,'Tag','RampEnd'),findobj(parent,'Tag','HoldStart')};
frames=unique([1:4:rampEnd,rampEnd,holdStart,size(ramp,1)]);
pauses=.043*ones(size(frames));
pauses(frames==rampEnd)=.55;
pauses(frames==holdStart)=.45;
ui.play(control,frames,pauses,@refresh,.835,.117,jumpButtons);
refresh();
model=struct('reset',@() view(left,camera),'flatAxes',ui.right);

    function jump_to(i)
        set(control,'Value',i);
        refresh();
    end

    function refresh(varargin)
        i=round(get(control,'Value'));
        set(control,'Value',i);
        caseNow=ramp(i,:);
        if i<holdStart
            phase='ramp';
        else
            phase='hold';
        end
        set(caption,'String',sprintf('Time   %g ms   |   %s',caseNow(1),phase));
        ui.stats(sprintf('%.2f mT',caseNow(3)),sprintf('%.2f A',caseNow(2)), ...
            sprintf('%.2f V',caseNow(4)));
        set(fieldMarker,'XData',caseNow(1),'YData',caseNow(3));
        set(voltageMarker,'XData',caseNow(1),'YData',caseNow(4));
        strength=caseNow(3)/160;
        set(fieldArrow,'ZData',-63*strength,'WData',126*strength);
        wireColor=(1-.7*strength)*[.70 .65 .60]+.7*strength*p.copper;
        set([top bottom],'Color',wireColor);
    end
end
