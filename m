Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73BA606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=AELxanFm;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=rtep9/nP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5216310F7AB;
	Tue,  8 Dec 2026 01:47:59 +0000 (UTC)
X-Greylist: delayed 369 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 01:47:48 UTC
Received: from e234-54.smtp-out.ap-northeast-1.amazonses.com
 (e234-54.smtp-out.ap-northeast-1.amazonses.com [23.251.234.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5964810EAF9;
 Tue,  8 Dec 2026 01:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=seaslug.moe; t=1796694097;
 h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=cUMI8Zkeah0ljVnz3FmQQSPZCHjzfwazMWDOH9x4cqk=;
 b=AELxanFmgoZbSJSzrpf7zLpNX2YnGwd/B5x/ip7gnSN55tnGNo/WGcnhsdfzoy1r
 msB5syuNzX7PPa4F/uTFOlfbh0b2epyzKhUXuSnsKy2aVCmzJKlGm7DMTup0ic8EuHf
 m5DDhDAAlrBTNgYL9902dKMLrfHc0Ds03WcA7JSQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796694097;
 h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=cUMI8Zkeah0ljVnz3FmQQSPZCHjzfwazMWDOH9x4cqk=;
 b=rtep9/nPPkjfW0IGoo+eNOeCt72bhhXCXa4ESMiZlXxiUENkA2exZInkWimpULIE
 x8/Gi7cVfnaTehY9TnTf8Zu/TOAj9L4w7LQNO65LfKrjY9+ljHF7VLGVnB0vBJaTdYX
 D8GmKLf76Ta/RGjcTljnSuclXexKg8Qqh8Gle48k=
From: Jiekai He <i@seaslug.moe>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/msm/dpu: share one INTF start event for C-PHY dual-DSI
Message-ID: <010601a253503d82-779f5f0a-ad5d-4ce4-a12d-73995854c72b-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 8 Dec 2026 01:41:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.ZNuWYJTX3AC0+KBOptCLUmfpt7SHI3IHQOkB5LcUBhBP6cY5WSpWElQ2N5/Rm+HvriE3mnDhS+CVg02tsA3KAKkClMNixvejJkY0vVdjLtRJQuD2EBZHHHT1rD84raItQTVO4CxeNwLsHKoTx4hYfcdB/UVTn0LeTis7osgztBXJRrMsmYLNe50eLAKwP82x:1.ap-northeast-1.tL27A1JIpKR2Y51a8BkHZBekDcSR82jwOhKrSwgRw2U=:AmazonSES
X-SES-Outgoing: 2026.12.08-23.251.234.54
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mainline dual-DSI path is built on a D-PHY assumption: the two links
share one clock source and are therefore phase-locked. That holds when
each link has a forwarded clock lane. C-PHY has none, each receiver
recovers its clock from its own data stream, so a shared PLL fixes the
frequency but not the phase. On C-PHY the phase between the two links is
set solely by when each stream starts.

The DPU starts the two INTF timing =
engines independently: each physical
encoder calls enable_timing() from its=
 own post-kickoff, in its own vblank
IRQ. Nothing ties the slave's start to=
 the master's, so on C-PHY every
stream start is an independent phase draw.=
 The resulting misalignment is
constant within a session and re-drawn on =
each start, which is consistent
with the observed behaviour: the two halves=
 carry mismatched content, one
vertically blurred while still live, the =
other stuck on a stale frame.

Collapse the two start events into one: for =
a C-PHY bonded dual-DSI
display in video mode, program the INTF split link
(INTF_REG_SPLIT_LINK =3D 0x3) so the slave INTF derives its timing from the
master, and start only the master's timing engine. Both INTFs then hold
INTF_REG_SPLIT_LINK =3D 0x3 while only the master timing engine is enabled.
Enabling split_link_en also excludes merge_3d/dsc_merge, which are the
other way to combine two streams and do not apply to two separate panel
chips.

The change is gated on the link really being C-PHY =
(msm_dsi_is_cphy(),
reading phy->cphy_mode), on video mode, and on DPU 5.0+=
 where
INTF_REG_SPLIT_LINK exists, so D-PHY dual-DSI and older platforms =
keep
starting both engines exactly as before. Command mode clears
INTF_REG_SPLIT_LINK; the command-mode INTF_CONFIG2 path is wired from DPU
5.0 as well, so the clear also runs on 5.x/6.x and a stale value left by
splash or a previous video session cannot leak into command mode.

INTF_REG_SPLIT_LINK was introduced by Kuogee Hsieh's 2023 DSC timing-
engine series ("[PATCH v1 12/14] drm/msm/disp/dpu1: revise timing engine
programming to work for DSC") but is not set anywhere in mainline, so
on C-PHY dual-DSI the two links keep starting independently. This enables
it for that case.

Verified on a Lenovo TB-9707F (SM8250) with a Novatek =
NT36523 C-PHY
bonded dual-DSI panel. The INTF timing-engine enable trace =
shows a single
enable event (intf=3D1, the master) and the register dump =
confirms the slave
INTF's own timing-engine enable stays clear (0x0 =3D 0) =
across the enable
cycles, while both INTFs report INTF_REG_SPLIT_LINK =3D =
0x3. Leaving the
slave's own timing engine disabled does not disturb its =
output: the panel
shows correct content in both halves. This is the =
expected result only if
the slave INTF derives its timing from the master =
through the split link
(with the slave engine off and no derivation the =
second half would be
blank), so it confirms the split-link path works and =
that removing the
slave's independent start is non-destructive.

The intermittent visual corruption itself was not reproduced during this
verification window; what is verified here is the single start event and
the register state.

Link: https://lists.freedesktop.=
org/archives/dri-devel/2023-January/388812.html
Signed-off-by: Jiekai He =
<i@seaslug.moe>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c   | 33 =
++++++++++++-----
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h   |  2 ++
 .../drm/msm/disp/dpu1/dpu_encoder_phys_vid.c  |  4 ++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c   | 35 ++++++++++++++++---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h   |  4 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_top.h    |  2 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c       |  1 +
 drivers/gpu/drm/msm/dsi/dsi.c                 |  6 ++++
 drivers/gpu/drm/msm/msm_drv.h                 |  5 +++
 9 files changed, 77 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c =
b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 1f20695f8..a48882ff5 =
100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -571,7 +571,7 @@ void =
dpu_encoder_helper_split_config(
 		enum dpu_intf interface)
 {
 	struct dpu_encoder_virt *dpu_enc;
-	struct split_pipe_cfg cfg =3D { 0 };
+	struct split_pipe_cfg *cfg;
 	struct dpu_hw_mdp *hw_mdptop;
 	struct msm_display_info *disp_info;
=20
@@ -584,9 +584,24 @@ void =
dpu_encoder_helper_split_config(
 	hw_mdptop =3D phys_enc->hw_mdptop;
 	disp_info =3D &dpu_enc->disp_info;
=20
+	cfg =3D &phys_enc->hw_intf->cfg;
+	memset(cfg, 0, sizeof(*cfg));
+
 	if (disp_info->intf_type !=3D INTF_DSI)
 		return;
=20
+	/*
+	 * dual-DSI: the two horizontal tiles form one =
hardware split link.
+	 * This is a C-PHY fix: the receiver recovers its =
own clock from the
+	 * data, so the two links need a single start event. =
D-PHY links are
+	 * already phase-locked by the forwarded clock and keep =
starting
+	 * independently. Only C-PHY, and only the 7nm PHY 0x080 (DPU 5.=
0+).
+	 */
+	if (disp_info->num_of_h_tiles =3D=3D 2 && disp_info->is_cphy =
&&
+	    phys_enc->intf_mode =3D=3D INTF_MODE_VIDEO &&
+	    phys_enc->hw_intf->mdss_ver->core_major_ver >=3D 5)
+		cfg->split_link_en =3D true;
+
 	/**
 	 * disable split modes since =
encoder will be operating in as the only
 	 * encoder, either for the =
entire use case in the case of, for example,
@@ -595,23 +610,23 @@ void =
dpu_encoder_helper_split_config(
 	 */
 	if (phys_enc->split_role =3D=3D =
ENC_ROLE_SOLO) {
 		if (hw_mdptop->ops.setup_split_pipe)
-			hw_mdptop->ops.setup_split_pipe(hw_mdptop, &cfg);
+			hw_mdptop->ops.setup_split_pipe(hw_mdptop, cfg);
 		return;
 	}
=20
-	cfg.en =3D true;
-	cfg.mode =3D phys_enc->intf_mode;
-	cfg.intf =3D interface;
+	cfg->en =3D true;
+	cfg->mode =3D =
phys_enc->intf_mode;
+	cfg->intf =3D interface;
=20
-	if (cfg.en && phys_enc->ops.needs_single_flush &&
+	if (cfg->en && phys_enc->ops.needs_single_flush &&
 			phys_enc->ops.needs_single_flush(phys_enc))
-		cfg.split_flush_en =3D =
true;
+		cfg->split_flush_en =3D true;
=20
 	if (phys_enc->split_role =
=3D=3D ENC_ROLE_MASTER) {
-		DPU_DEBUG_ENC(dpu_enc, "enable %d\n", cfg.en);
+		DPU_DEBUG_ENC(dpu_enc, "enable %d\n", cfg->en);
=20
 		if (hw_mdptop->ops.setup_split_pipe)
-			hw_mdptop->ops.=
setup_split_pipe(hw_mdptop, &cfg);
+			hw_mdptop->ops.=
setup_split_pipe(hw_mdptop, cfg);
 	}
 }
=20
diff --git =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h b/drivers/gpu/drm/msm/disp/dp=
u1/dpu_encoder.h
index 4942097e7..aafca9e30 100644
--- =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
+++ b/drivers/gpu/drm/msm/dis=
p/dpu1/dpu_encoder.h
@@ -28,6 +28,7 @@
  * @h_tile_instance:    Controller =
instance used per tile. Number of elements is
  *                      =
based on num_of_h_tiles
  * @is_cmd_mode		Boolean to indicate if the CMD =
mode is requested
+ * @is_cphy:		Whether the DSI link is C-PHY (needs the =
split-link fixup)
  * @vsync_source:	Source of the TE signal for DSI CMD =
devices
  */
 struct msm_display_info {
@@ -35,6 +36,7 @@ struct =
msm_display_info {
 	uint32_t num_of_h_tiles;
 	uint32_t =
h_tile_instance[MAX_H_TILES_PER_DISPLAY];
 	bool is_cmd_mode;
+	bool is_cphy;
 	enum dpu_vsync_source vsync_source;
 };
=20
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c =
b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index ba810f26e..972ac834e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_e=
ncoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.=
c
@@ -662,7 +662,9 @@ static void dpu_encoder_phys_vid_handle_post_kickoff(
 		trace_dpu_enc_phys_vid_post_kickoff(DRMID(phys_enc->parent),
 				    phys_enc->hw_intf->idx - INTF_0);
 		spin_lock_irqsave(phys_enc->e=
nc_spinlock, lock_flags);
-		phys_enc->hw_intf->ops.=
enable_timing(phys_enc->hw_intf, 1);
+		if (!phys_enc->hw_intf->cfg.=
split_link_en ||
+		    dpu_encoder_phys_vid_is_master(phys_enc))
+			phys_enc->hw_intf->ops.enable_timing(phys_enc->hw_intf, 1);
 		spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
 		phys_enc->enable_state =3D DPU_ENC_ENABLED;
 	}
diff --git =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/drm/msm/disp/dp=
u1/dpu_hw_intf.c
index ac82b69ae..0bf0067bd 100644
--- =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
+++ b/drivers/gpu/drm/msm/dis=
p/dpu1/dpu_hw_intf.c
@@ -42,6 +42,7 @@
 #define INTF_DISPLAY_DATA_HCTL     =
     0x064
 #define INTF_ACTIVE_DATA_HCTL           0x068
=20
+#define INTF_REG_SPLIT_LINK		0x080
 #define INTF_DSI_CMD_MODE_TRIGGER_EN  =
  0x084
 #define INTF_PANEL_FORMAT               0x090
=20
@@ -240,6 +241,17 @@ static void dpu_hw_intf_setup_timing_engine(struct =
dpu_hw_intf *intf,
 				(BPC8 << 4) |
 				(0x21 << 8));
=20
+	/*
+	 * INTF-level split link: let the hardware derive the slave INTF's
+	 * timing from the master, so the two links have a single start
+	 * event instead of two independent timing-engine enables.
+	 */
+	/* clear it too, so a stale value from splash/kexec cannot leak */
+	if (intf->mdss_ver->core_major_ver >=3D 5 &&
+	    intf->cap->type =3D=3D=
 INTF_DSI)
+		DPU_REG_WRITE(c, INTF_REG_SPLIT_LINK,
+			      intf->cfg.split_link_en ? 0x3 : 0);
+
 	DPU_REG_WRITE(c, =
INTF_HSYNC_CTL, hsync_ctl);
 	DPU_REG_WRITE(c, INTF_VSYNC_PERIOD_F0, =
vsync_period * hsync_period);
 	DPU_REG_WRITE(c, INTF_VSYNC_PULSE_WIDTH_F0,
@@ -590,8 +602,20 @@ static void dpu_hw_intf_disable_autorefresh(struct =
dpu_hw_intf *intf,
 static void dpu_hw_intf_program_intf_cmd_cfg(struct =
dpu_hw_intf *intf,
 					     struct dpu_hw_intf_cmd_mode_cfg =
*cmd_mode_cfg)
 {
-	u32 intf_cfg2 =3D DPU_REG_READ(&intf->hw, =
INTF_CONFIG2);
+	u32 intf_cfg2;
+
+	/*
+	 * Command mode never uses the =
split link; clear any stale value. The
+	 * command-mode path is wired from=
 DPU 5.0 so this also runs on 5.x/6.x,
+	 * while INTF_CONFIG2 itself is =
still only programmed on 7.0+.
+	 */
+	if (intf->cap->type =3D=3D INTF_DSI)
+		DPU_REG_WRITE(&intf->hw, INTF_REG_SPLIT_LINK, 0);
+
+	if (intf->mdss_ver->core_major_ver < 7)
+		return;
=20
+	intf_cfg2 =3D DPU_REG_READ(&intf->hw, INTF_CONFIG2);
 	if (cmd_mode_cfg->data_compress)
 		intf_cfg2 |=3D =
INTF_CFG2_DCE_DATA_COMPRESS;
=20
@@ -661,11 +685,12 @@ struct dpu_hw_intf =
*dpu_hw_intf_init(struct drm_device *dev,
 		c->ops.disable_autorefresh =3D=
 dpu_hw_intf_disable_autorefresh;
 	}
=20
-	/* Technically, INTF_CONFIG2 is=
 present for DPU 5.0+, but
-	 * we can configure it for DPU 7.0+ since the =
wide bus and DSC flags
-	 * would not be set for DPU < 7.0 anyways
+	/*
+	 * INTF_CONFIG2 is present from DPU 5.0 on. Wire the command-mode path
+	 * from 5.0 so it can also clear INTF_REG_SPLIT_LINK; the wide-bus and
+	 * DSC bits stay clear for DPU < 7.0 as before.
 	 */
-	if (mdss_rev->core_major_ver >=3D 7)
+	if (mdss_rev->core_major_ver >=3D =
5)
 		c->ops.program_intf_cmd_cfg =3D dpu_hw_intf_program_intf_cmd_cfg;
=20
 	return c;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h =
b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h
index badd26305..8a78b8de6 =
100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h
@@ -10,6 +10,7 @@
 #include "dpu_hw_catalog.h"
 #include "dpu_hw_mdss.h"
 #include "dpu_hw_util.h"
+#include "dpu_hw_top.h"
=20
 struct dpu_hw_intf;
 struct dpu_vsync_source_cfg;
@@ -123,6 +124,9 @@ struct dpu_hw_intf {
=20
 	const struct dpu_mdss_version *mdss_ver;
=20
+	/* split-link config, =
populated by dpu_encoder_helper_split_config() */
+	struct split_pipe_cfg =
cfg;
+
 	/* ops */
 	struct dpu_hw_intf_ops ops;
 };
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_top.h =
b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_top.h
index 80279d87c..3a68d8aaa =
100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_top.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_top.h
@@ -34,12 +34,14 @@ struct=
 traffic_shaper_cfg {
  * @intf      : Interface id for main control path
  * @split_flush_en: Allows both the paths to be flushed when master path =
is
  *              flushed
+ * @split_link_en: Derive the slave INTF's =
timing from the master INTF
  */
 struct split_pipe_cfg {
 	bool en;
 	enum dpu_intf_mode mode;
 	enum dpu_intf intf;
 	bool split_flush_en;
+	bool split_link_en;
 };
=20
 /**
diff --git a/drivers/gpu/drm/msm/disp/dp=
u1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index da3556eb6..f47c0a748 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_k=
ms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -614,6 +614,7 @@ =
static int _dpu_kms_initialize_dsi(struct drm_device *dev,
 			info.h_tile_instance[info.num_of_h_tiles++] =3D other;
=20
 		info.is_cmd_mode =3D msm_dsi_is_cmd_mode(priv->kms->dsi[i]);
+		info.is_cphy =3D msm_dsi_is_cphy(priv->kms->dsi[i]);
=20
 		rc =3D dpu_kms_dsi_set_te_source(&info, priv->kms->dsi[i]);
 		if (rc) {
diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
index 3c9f01ed6..7edf5c23a 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.c
+++ b/drivers/gpu/drm/msm/dsi/dsi.c
@@ -4,6 +4,7 @@
  */
=20
 #include "dsi.h"
+#include "phy/dsi_phy.h"
=20
 bool =
msm_dsi_is_cmd_mode(struct msm_dsi *msm_dsi)
 {
@@ -12,6 +13,11 @@ bool =
msm_dsi_is_cmd_mode(struct msm_dsi *msm_dsi)
 	return !(host_flags & =
MIPI_DSI_MODE_VIDEO);
 }
=20
+bool msm_dsi_is_cphy(struct msm_dsi *msm_dsi)
+{
+	return msm_dsi->phy && msm_dsi->phy->cphy_mode;
+}
+
 struct drm_dsc_config *msm_dsi_get_dsc_config(struct msm_dsi *msm_dsi)
 {
 	return msm_dsi_host_get_dsc_config(msm_dsi->host);
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index eb4bbae85..257b73402 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -300,6 +300,7 @@ void =
msm_dsi_snapshot(struct msm_disp_state *disp_state, struct msm_dsi *msm_dsi
 bool msm_dsi_is_cmd_mode(struct msm_dsi *msm_dsi);
 bool msm_dsi_is_bonded_dsi(struct msm_dsi *msm_dsi);
 bool msm_dsi_is_master_dsi(struct msm_dsi *msm_dsi);
+bool msm_dsi_is_cphy(struct msm_dsi *msm_dsi);
 bool =
msm_dsi_wide_bus_enabled(struct msm_dsi *msm_dsi);
 struct drm_dsc_config =
*msm_dsi_get_dsc_config(struct msm_dsi *msm_dsi);
 const char =
*msm_dsi_get_te_source(struct msm_dsi *msm_dsi);
@@ -331,6 +332,10 @@ =
static inline bool msm_dsi_is_master_dsi(struct msm_dsi *msm_dsi)
 {
 	return false;
 }
+static inline bool msm_dsi_is_cphy(struct msm_dsi =
*msm_dsi)
+{
+	return false;
+}
 static inline bool =
msm_dsi_wide_bus_enabled(struct msm_dsi *msm_dsi)
 {
 	return false;
--=20
2.47.3

