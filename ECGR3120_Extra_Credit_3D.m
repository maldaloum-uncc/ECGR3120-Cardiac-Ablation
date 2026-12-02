function fig = ECGR3120_Extra_Credit_3D(model)
%ECGR3120_EXTRA_CREDIT_3D Explore the four ECGR 3120 extensions in MATLAB.
%   ECGR3120_Extra_Credit_3D opens the main viewer.
%   ECGR3120_Extra_Credit_3D('steering'), ('beam'), ('inductance'), or
%   ('cooling') opens a specific view. Keep the MAT file and private folder
%   next to this file. The viewer uses the course project's model data.

models = {'steering','beam','inductance','cooling'};
names = {'Three-axis steering','Flexible shaft','Coil inductance','Electrode cooling'};
renderers = {@extra_credit_steering,@extra_credit_beam, ...
             @extra_credit_inductance,@extra_credit_cooling};
if nargin < 1
    initial = 1;
else
    initial = find(strcmpi(model,models),1);
    if isempty(initial)
        error('ECGR3120:UnknownModel','Choose steering, beam, inductance, or cooling.');
    end
end
folder = fileparts(mfilename('fullpath'));
input = load(fullfile(folder,'ECGR3120_Extra_Credit_Data.mat'),'data');
data = input.data;
modelData = {data.navigation,data.beam,data.inductance,data.cooling};

bg = [.947 .966 .966];
navy = [.077 .18 .24];
teal = [.036 .34 .34];
gray = [.88 .925 .93];
screen = get(0,'ScreenSize');
width = min(1350,max(880,screen(3)-100));
height = min(840,max(665,screen(4)-135));
fig = figure('Name','ECGR 3120 | Extra-credit 3D models', ...
    'NumberTitle','off','Color',bg,'MenuBar','none','ToolBar','figure', ...
    'Position',[45,50,width,height],'Tag','ExtraCredit3D');
if isprop(fig,'Theme')
    set(fig,'Theme','light');
end

uicontrol(fig,'Style','text','Units','normalized','Position',[.042,.932,.73,.045], ...
    'String','ECGR 3120   |   Extra-credit 3D models','HorizontalAlignment','left', ...
    'BackgroundColor',bg,'ForegroundColor',navy,'FontSize',17,'FontWeight','bold');
reset = uicontrol(fig,'Style','pushbutton','Units','normalized', ...
    'Position',[.837,.933,.121,.044],'String','Reset view', ...
    'BackgroundColor',gray,'ForegroundColor',navy,'FontSize',10,'Tag','ResetView');
tabs = cell(1,4);
for k = 1:4
    tabs{k} = uicontrol(fig,'Style','pushbutton','Units','normalized', ...
        'Position',[.042+(k-1)*.231,.861,.222,.052], ...
        'String',names{k},'BackgroundColor',gray,'ForegroundColor',navy, ...
        'FontSize',10,'FontWeight','bold','Tag',['Tab_',models{k}], ...
        'Callback',@(~,~) open_model(k));
end
modelChildren = [];
active = 0;
open_model(initial);

    function open_model(k)
        if k==active
            return
        end
        rotate3d(fig,'off');
        for index = 1:numel(modelChildren)
            if ishghandle(modelChildren(index))
                delete(modelChildren(index));
            end
        end
        % The plots and model controls share the figure. MATLAB draws a
        % panel above a sibling axes, so there is no full-size body panel.
        existing = allchild(fig);
        viewModel = renderers{k}(fig,modelData{k});
        modelChildren = allchild(fig);
        for index = 1:numel(existing)
            modelChildren(modelChildren == existing(index)) = [];
        end
        if active
            set(tabs{active},'BackgroundColor',gray,'ForegroundColor',navy);
        end
        set(tabs{k},'BackgroundColor',teal,'ForegroundColor',[1 1 1]);
        active = k;
        set(reset,'Callback',@(~,~) viewModel.reset());
        if ~exist('OCTAVE_VERSION','builtin') && ~isempty(viewModel.flatAxes)
            mode = rotate3d(fig);
            setAllowAxesRotate(mode,viewModel.flatAxes,false);
        end
        rotate3d(fig,'on');
    end
end
