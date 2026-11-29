.class Lcn/workbuddy/r1client/PlayerBridge$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$radio:Z

.field final synthetic val$snap2:Ljava/util/List;

.field final synthetic val$ts0:J

.field final synthetic val$want:I


# direct methods
.method constructor <init>(JILjava/util/List;Z)V
    .registers 6

    iput-wide p1, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$ts0:J

    iput p3, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$want:I

    iput-object p4, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$snap2:Ljava/util/List;

    iput-boolean p5, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$radio:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-wide/16 v0, 0x708

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    nop

    :goto_7
    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->busSongTs:J
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$1300()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$ts0:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_96

    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->curIdx:I
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$1400()I

    move-result v0

    iget v1, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$want:I

    if-ne v0, v1, :cond_1b

    goto/16 :goto_96

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "play_at: subType=15 \u672a\u751f\u6548 (cur="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->curIdx:I
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$1400()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " want="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$want:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") -> \u9000\u56de rotate \u91cd\u63a8"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$snap2:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$snap2:Ljava/util/List;

    iget v2, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$want:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_59
    iget-object v3, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$snap2:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_73

    iget v3, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$want:I

    if-eq v2, v3, :cond_70

    iget-object v3, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$snap2:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_70
    add-int/lit8 v2, v2, 0x1

    goto :goto_59

    :cond_73
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "play_at_rotate#"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$want:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Lcn/workbuddy/r1client/PlayerBridge$6;->val$radio:Z

    const/4 v4, 0x1

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->pushPlaylist(Ljava/lang/String;Ljava/util/List;ZII)I
    invoke-static {v2, v0, v3, v1, v4}, Lcn/workbuddy/r1client/PlayerBridge;->access$1500(Ljava/lang/String;Ljava/util/List;ZII)I

    move-result v0

    if-lez v0, :cond_96

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->startDelay(I)J
    invoke-static {v0}, Lcn/workbuddy/r1client/PlayerBridge;->access$1600(I)J

    move-result-wide v0

    const/4 v2, 0x2

    const-string v3, "play_at_rotate"

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->kickPlay(Ljava/lang/String;JI)V
    invoke-static {v3, v0, v1, v2}, Lcn/workbuddy/r1client/PlayerBridge;->access$1700(Ljava/lang/String;JI)V

    :cond_96
    :goto_96
    return-void
.end method
