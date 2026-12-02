function fig = ECGR3120_3D()
%ECGR3120_3D Show the ECGR 3120 steering study as a rotatable 3D model.
% Keep the .m and .csv files together. Run ECGR3120_3D in MATLAB.
% The viewer reuses the validated project cases and draws illustrative
% geometry. The stored tissue volumes come from the axisymmetric solver.

folder = fileparts(mfilename('fullpath'));
data = dlmread(fullfile(folder,'ECGR3120_3D_results.csv'),',',1,0);
fields = [40,80,160];
commands = 15:75;
nAngles = numel(commands);
fieldColumn = reshape(repmat(fields,nAngles,1),[],1);
commandColumn = repmat(commands(:),numel(fields),1);

if ~isequal(size(data),[numel(fieldColumn),5]) || ...
        ~isequal(data(:,1:2),[fieldColumn,commandColumn]) || ...
        any(~isfinite(data(:))) || any(data(:,3)<0 | data(:,3)>data(:,2)) || ...
        any(data(:,4)<0 | data(:,4)>4) || any(data(:,5)<0)
    error('ECGR3120_3D:InvalidResults', ...
        'Keep the original ECGR3120_3D_results.csv beside this file.');
end

bg = [0.95,0.97,0.97];
ink = [0.08,0.17,0.23];
muted = [0.27,0.37,0.41];
teal = [0.03,0.36,0.35];
white = [1,1,1];

screen = get(0,'ScreenSize');
w = min(1250, max(720, screen(3)-100));
h = min(810, max(600, screen(4)-120));
fig = figure('Name','ECGR 3120 | 3D magnetic catheter model', ...
    'NumberTitle','off','Color',bg,'MenuBar','none','ToolBar','figure', ...
    'Position',[50,55,w,h],'Tag','ECGR3120_3D');

label(fig,[.039,.929,.92,.053],'3D magnetic catheter model',22,ink,bg,'bold');
label(fig,[.042,.889,.92,.037], ...
    'ECGR 3120  |  Drag either view to rotate. Use the controls to compare the original simulation cases.', ...
    10,muted,bg,'normal');

systemAxes = axes('Parent',fig,'Units','normalized','Position',[.060,.326,.411,.498], ...
    'Tag','CoilAxes');
tipAxes = axes('Parent',fig,'Units','normalized','Position',[.553,.326,.405,.498], ...
    'Tag','CatheterAxes');
geometry = ECGR3120_3D_geometry(systemAxes,tipAxes);

stats = uipanel('Parent',fig,'Units','normalized','Position',[.042,.179,.916,.099], ...
    'BorderType','none','BackgroundColor',white);
label(stats,[.027,.54,.27,.33],'Reached tip angle',10,muted,white,'normal');
tipValue = label(stats,[.027,.085,.27,.46],'',17,ink,white,'bold');
label(stats,[.324,.54,.23,.33],'Seating depth',10,muted,white,'normal');
depthValue = label(stats,[.324,.085,.24,.46],'',17,ink,white,'bold');
label(stats,[.597,.54,.385,.33],'Muscle volume above power threshold',10,muted,white,'normal');
volumeValue = label(stats,[.597,.085,.37,.46],'',17,teal,white,'bold');
set(tipValue,'Tag','ReachedAngle');
set(depthValue,'Tag','SeatingDepth');
set(volumeValue,'Tag','ProxyVolume');

label(fig,[.047,.117,.160,.036],'Magnetic field',10,ink,bg,'bold');
fieldMenu = uicontrol(fig,'Style','popupmenu','Units','normalized', ...
    'Position',[.047,.073,.147,.043],'String',{'40 mT','80 mT','160 mT'}, ...
    'Value',3,'BackgroundColor',white,'FontSize',10,'Tag','FieldMenu', ...
    'Callback',@refresh);
commandLabel = label(fig,[.220,.117,.434,.036],'',10,ink,bg,'bold');
angleSlider = uicontrol(fig,'Style','slider','Units','normalized', ...
    'Position',[.220,.080,.442,.029],'Min',commands(1),'Max',commands(end), ...
    'Value',75,'SliderStep',[1,5]/(nAngles-1),'Tag','CommandSlider', ...
    'Callback',@refresh);
playButton = uicontrol(fig,'Style','pushbutton','Units','normalized', ...
    'Position',[.697,.075,.122,.048],'String','Play sweep','FontSize',10, ...
    'ForegroundColor',ink,'FontWeight','bold','Tag','PlaySweep', ...
    'Interruptible','on','BusyAction','queue','Callback',@playSweep);
uicontrol(fig,'Style','pushbutton','Units','normalized', ...
    'Position',[.835,.075,.122,.048],'String','Reset view','FontSize',10, ...
    'ForegroundColor',ink,'Tag','ResetView','Callback',@resetView);
label(fig,[.046,.022,.915,.030], ...
    'The shaft is schematic. Tissue values come from the original axisymmetric model at 25 V.', ...
    9,muted,bg,'normal');

playing = false;
sweepID = 0;
coilCamera = get(systemAxes,'View');
tipCamera = get(tipAxes,'View');
refresh();
rotate3d(fig,'on');

    function refresh(varargin)
        commanded = round(get(angleSlider,'Value'));
        set(angleSlider,'Value',commanded);
        fieldIndex = get(fieldMenu,'Value');
        index = (fieldIndex-1)*nAngles + commanded-commands(1)+1;
        result = data(index,:);
        geometry.update(commanded,result(3),result(4),result(1));
        set(commandLabel,'String',sprintf('Commanded angle   %d deg',commanded));
        set(tipValue,'String',sprintf('%.2f deg',result(3)));
        set(depthValue,'String',sprintf('%.3f mm',result(4)));
        set(volumeValue,'String',sprintf('%.2f mm³',result(5)));
    end

    function playSweep(varargin)
        sweepID = sweepID+1;
        token = sweepID;
        if playing
            finishSweep();
            return
        end
        playing = true;
        set(playButton,'String','Stop sweep');
        set([fieldMenu,angleSlider],'Enable','off');
        for commanded = commands
            if ~ishghandle(fig) || token~=sweepID
                return
            end
            set(angleSlider,'Value',commanded);
            refresh();
            drawnow;
            pause(.068);
        end
        if ishghandle(fig) && token==sweepID
            finishSweep();
        end
    end

    function finishSweep()
        playing = false;
        set(playButton,'String','Play sweep');
        set([fieldMenu,angleSlider],'Enable','on');
    end

    function resetView(varargin)
        view(systemAxes,coilCamera);
        view(tipAxes,tipCamera);
    end
end

function control = label(parent,position,value,sizePt,foreground,background,weight)
control = uicontrol(parent,'Style','text','Units','normalized', ...
    'Position',position,'String',value,'FontSize',sizePt, ...
    'FontWeight',weight,'ForegroundColor',foreground, ...
    'BackgroundColor',background,'HorizontalAlignment','left');
end
