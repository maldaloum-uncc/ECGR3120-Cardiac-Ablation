function ui = extra_credit_ui(parent,heading,description,leftTitle,rightTitles,statLabels,note)
%EXTRA_CREDIT_UI Shared axes, readouts and controls for the four models.
p.background = [.947 .966 .966];
p.ink = [.077 .18 .24];
p.muted = [.26 .35 .40];
p.teal = [.01 .43 .42];
p.blue = [.12 .37 .61];
p.copper = [.73 .34 .124];
p.orange = [.82 .40 .12];
p.grid = [.80 .86 .87];
p.white = [1 1 1];

model_label([.042,.934,.916,.057],heading,17,p.ink,'bold');
model_label([.044,.870,.915,.048],description,10,p.muted,'normal');
left = styled_axes([.075,.282,.401,.499],leftTitle,'SpatialAxes');
if numel(rightTitles)==1
    right = styled_axes([.578,.285,.330,.492],rightTitles{1},'ComparisonAxes');
else
    right(1) = styled_axes([.576,.594,.350,.198],rightTitles{1},'FieldHistoryAxes');
    right(2) = styled_axes([.576,.277,.350,.205],rightTitles{2},'VoltageHistoryAxes');
end

statPanel = uipanel('Parent',parent,'Units','normalized', ...
    'Position',model_position([.042,.136,.916,.091]),'BorderType','none', ...
    'BackgroundColor',p.white);
values = cell(1,3);
for k=1:3
    x=.022+(k-1)*.329;
    label(statPanel,[x,.585,.315,.34],statLabels{k},9,p.muted,p.white,'normal');
    values{k}=label(statPanel,[x,.105,.315,.47],'',13,p.ink,p.white,'bold');
    set(values{k},'Tag',sprintf('Stat%d',k));
end
model_label([.046,.012,.910,.035],note,9,p.muted,'normal');

ui=struct('left',left,'right',right,'colors',p, ...
    'stats',@set_stats,'pick',@pick,'slider',@slider,'button',@button, ...
    'play',@install_playback);

    function ax=styled_axes(pos,name,tag)
        ax=axes('Parent',parent,'Units','normalized','Position',model_position(pos),'Tag',tag, ...
            'Color',p.white,'FontSize',9,'XColor',p.muted,'YColor',p.muted, ...
            'ZColor',p.muted,'GridColor',p.grid,'GridAlpha',1,'LineWidth',.75);
        grid(ax,'on');
        box(ax,'on');
        hold(ax,'on');
        title(ax,name,'Color',p.ink,'FontWeight','bold','FontSize',11);
    end

    function set_stats(a,b,c)
        set(values{1},'String',a);
        set(values{2},'String',b);
        set(values{3},'String',c);
    end

    function handle=pick(name,choices,value,x,w,cb,tag)
        model_label([x,.088,w,.032],name,9,p.ink,'bold');
        handle=uicontrol(parent,'Style','popupmenu','Units','normalized', ...
            'Position',model_position([x,.048,w,.040]),'String',choices,'Value',value, ...
            'BackgroundColor',p.white,'ForegroundColor',p.ink,'FontSize',10, ...
            'Tag',tag,'Callback',cb);
    end

    function [handle,caption]=slider(name,lo,hi,inc,value,x,w,cb,tag)
        caption=model_label([x,.088,w,.032],name,9,p.ink,'bold');
        step=inc/(hi-lo);
        handle=uicontrol(parent,'Style','slider','Units','normalized', ...
            'Position',model_position([x,.051,w,.030]),'Min',lo,'Max',hi,'Value',value, ...
            'SliderStep',[step,min(5*step,1)],'Tag',tag,'Callback',cb);
    end

    function handle=button(name,x,w,cb,tag)
        handle=uicontrol(parent,'Style','pushbutton','Units','normalized', ...
            'Position',model_position([x,.050,w,.052]),'String',name,'FontSize',10, ...
            'BackgroundColor',p.white,'ForegroundColor',p.ink, ...
            'FontWeight','bold','Callback',cb,'Tag',tag);
    end

    function control=model_label(position,value,sizePt,foreground,weight)
        control=label(parent,model_position(position),value,sizePt,foreground,p.background,weight);
    end

    function install_playback(control,frames,pauses,apply,x,w,disabled)
        playing=false;
        generation=0;
        playButton=button('Play',x,w,@play,'Play');
        set(playButton,'Interruptible','on','BusyAction','queue');

        function play(varargin)
            generation=generation+1;
            token=generation;
            if playing
                finish();
                return
            end
            playing=true;
            set(playButton,'String','Stop');
            set(control,'Enable','off');
            for z=1:numel(disabled)
                set(disabled{z},'Enable','off');
            end
            for j=1:numel(frames)
                if ~ishghandle(playButton) || token~=generation
                    return
                end
                set(control,'Value',frames(j));
                apply();
                drawnow;
                pause(pauses(j));
            end
            if ishghandle(playButton) && token==generation
                finish();
            end
        end

        function finish()
            playing=false;
            set(playButton,'String','Play');
            set(control,'Enable','on');
            for z=1:numel(disabled)
                set(disabled{z},'Enable','on');
            end
        end
    end
end

function position = model_position(position)
% Scale the control and plot coordinates to fit below the model tabs.
position([2 4]) = .838 * position([2 4]);
end

function control = label(parent,position,value,sizePt,foreground,background,weight)
control = uicontrol(parent,'Style','text','Units','normalized', ...
    'Position',position,'String',value,'FontSize',sizePt,'FontWeight',weight, ...
    'ForegroundColor',foreground,'BackgroundColor',background, ...
    'HorizontalAlignment','left');
end
