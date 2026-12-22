package gosh.checkpoint;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.screens.DeathScreen;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.client.event.ScreenEvent;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.common.Mod;
import static gosh.checkpoint.Checkpoint.*;

@Mod.EventBusSubscriber(modid="gosh_checkpoint",value=Dist.CLIENT)
public final class FailureScreen extends Screen {
    private final Ticket ticket;
    private int age;
    private Action confirm;
    private final Option[] options = new Option[3];

    private FailureScreen(Ticket ticket) {
        super(Component.m_237113_("任务失败"));
        this.ticket = ticket;
    }

    @SubscribeEvent
    public static void open(ScreenEvent.Opening event) {
        if (!(event.getNewScreen() instanceof DeathScreen)) return;
        var game = Minecraft.m_91087_();
        var t = current;
        if (t != null && t.server()==game.m_91092_() && game.f_91074_!=null
            && t.player().equals(game.f_91074_.m_20148_()) && t.choice().get()==null)
            event.setNewScreen(new FailureScreen(t));
    }

    @Override public boolean m_6913_() { return false; } // no Escape bypass
    @Override public boolean m_7043_() { return false; } // let respawn packets run
    @SubscribeEvent
    public static void hideHud(net.minecraftforge.client.event.RenderGuiEvent.Pre event) {
        if (Minecraft.m_91087_().f_91080_ instanceof FailureScreen) event.setCanceled(true);
    }

    @Override public void m_86600_() { // Screen.tick
        if (++age==16) for (Option option:options) option.f_93623_=true;
    }

    private static String name(int id) {
        return switch(id) {
            case 10 -> "加油站"; case 15 -> "北院车库"; case 20 -> "逃生出口";
            case 30 -> "货仓外围"; case 40 -> "货仓内部"; case 50 -> "撤离谷";
            default -> "未知地点";
        };
    }

    private void choose(int index) {
        if (age<16 || f_96541_.f_91074_==null) return;
        Action action = Action.values()[index];
        if (confirm!=null && action!=confirm) { confirm=null; labels(); return; }
        if (action!=Action.RETRY && confirm==null) { confirm=action; labels(); return; }
        if (!ticket.choice().compareAndSet(null,action)) return;
        f_96541_.f_91074_.m_7583_(); // vanilla respawn request
        f_96541_.m_91152_(null);
    }

    private void labels() {
        String[] text={"重试检查点","重新开始任务","返回安全屋"};
        if (confirm!=null) {
            text[0]="取消";
            text[confirm.ordinal()]="确认"+text[confirm.ordinal()];
        }
        for (int i=0;i<3;i++) {
            options[i].f_93624_=confirm==null || i==0 || confirm.ordinal()==i;
            options[i].m_93666_(Component.m_237113_(text[i]));
        }
    }

    @Override protected void m_7856_() {
        int top=f_96544_/2-77;
        for(int i=0;i<3;i++) {
            options[i]=m_142416_(new Option(i, f_96543_/2-92, top+76+27*i));
            options[i].f_93623_=age>=16;
        }
        labels();
    }

    private final class Option extends Button {
        final int left,top,index;
        Option(int i,int x,int y) {
            super(x,y,184,23,Component.m_237113_(""), b->FailureScreen.this.choose(i),f_252438_);
            left=x;top=y;index=i;
        }
        @Override protected void m_87963_(GuiGraphics g,int mx,int my,float partial) {
            boolean focus=f_93623_ && m_198029_();
            boolean primary=confirm==null ? index==0 : index==confirm.ordinal();
            g.m_280509_(left,top,left+184,top+23,focus?0xffbd4434:primary?0xe5872923:0xd51b1a1d);
            g.m_280509_(left,top,left+2,top+23,focus?0xffffddbc:primary?0xffff765d:0xff776562);
            g.m_280653_(FailureScreen.this.f_96547_,m_6035_(),left+92,top+7,f_93623_?0xfff7ede3:0xffa79890);
        }
    }

    @Override public void m_88315_(GuiGraphics g,int x,int y,float partial) {
        int mid=f_96543_/2,top=f_96544_/2-77;
        g.m_280024_(0,0,f_96543_,f_96544_,0xb51d0607,0xe909090d);
        g.m_280137_(f_96547_,"M I S S I O N   F A I L E D",mid,top,0xffff9079);
        var pose=g.m_280168_();
        pose.m_85836_();
        pose.m_252880_(mid,top+17,0);
        pose.m_85841_(2,2,1);
        g.m_280137_(f_96547_,"任务失败",0,0,0xffffefe2);
        pose.m_85849_();
        g.m_280509_(mid-12,top+43,mid+12,top+45,0xffec5b44);
        String detail="CP-"+ticket.checkpoint()+"  /  "+name(ticket.checkpoint());
        if(confirm!=null) detail=confirm==Action.RESTART?"放弃当前进度，从加油站重新开始？":"放弃当前进度，返回 204 室？";
        g.m_280137_(f_96547_,detail,mid,top+55,0xffe8d9c9);
        super.m_88315_(g,x,y,partial);
    }
}
