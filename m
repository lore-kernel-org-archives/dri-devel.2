Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86E9606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=fbzrbAQJ;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=IWcW/QPB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E7DA10F092;
	Tue,  8 Dec 2026 03:36:37 +0000 (UTC)
X-Greylist: delayed 367 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 03:36:25 UTC
Received: from e234-55.smtp-out.ap-northeast-1.amazonses.com
 (e234-55.smtp-out.ap-northeast-1.amazonses.com [23.251.234.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C44E10E50A;
 Tue,  8 Dec 2026 03:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=seaslug.moe; t=1796700616;
 h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=x5BPq/zoyHAp2nSmpvj3uGrA2NH00a1LSKaooPH0iZ0=;
 b=fbzrbAQJSNaa/Svm0TRcB49in3pUVyv/MmT03ccI6SYSNnGqGaBvsiTjYGSimExN
 fdWX0+d+3Q5T/dAGc61QnPkmxgwr8JeZ+vnUlSd73G7jTZu8CtoHRxrmfCRF8hpZwmr
 zWRVYJy0wtudMp3oSw3ufyYab/ZKJE2Gr9PAB3ek=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796700616;
 h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=x5BPq/zoyHAp2nSmpvj3uGrA2NH00a1LSKaooPH0iZ0=;
 b=IWcW/QPBAyuoxChhcrai14JEZ11PlbihH08lPpJ6PsWRWefNS5FSjt9JkA4zjY3p
 P43yzQfq2VWufd4Hb5cdghqw6nBq9iMfoKebVWetvypAgI49wuHj5UTfzgDWkHBZuuj
 Bx83/UYfF/rsp/0cm7ygAchAKW6/gxHs2bmb5fAE=
In-Reply-To: <010601a253503d82-779f5f0a-ad5d-4ce4-a12d-73995854c72b-000000@ap-northeast-1.amazonses.com>
References: <010601a253503d82-779f5f0a-ad5d-4ce4-a12d-73995854c72b-000000@ap-northeast-1.amazonses.com>
From: Jiekai He <i@seaslug.moe>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/msm/dpu: share one INTF start event for C-PHY dual-DSI
Message-ID: <010601a253b3b57c-f55727b2-0937-438c-be4f-fe6ee602b16b-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 8 Dec 2026 03:30:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.ZNuWYJTX3AC0+KBOptCLUmfpt7SHI3IHQOkB5LcUBhBP6cY5WSpWElQ2N5/Rm+HvriE3mnDhS+CVg02tsA3KAKkClMNixvejJkY0vVdjLtRJQuD2EBZHHHT1rD84raItQTVO4CxeNwLsHKoTx4hYfcdB/UVTn0LeTis7osgztBXJRrMsmYLNe50eLAKwP82x:1.ap-northeast-1.tL27A1JIpKR2Y51a8BkHZBekDcSR82jwOhKrSwgRw2U=:AmazonSES
X-SES-Outgoing: 2026.12.08-23.251.234.55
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

For a bonded dual-DSI link both PHYs are driven from one clock source
(dsi_manager.c selects the master and slave PHY usecases for exactly
that), which keeps the two links in step only while each of them has a
forwarded clock lane. C-PHY has none: each receiver recovers its clock
from its own data stream, so a shared PLL fixes the frequency but not the
phase, and the phase between the two links is set solely by when each
stream starts.

The DPU starts the two INTF timing engines independently:
dpu_encoder_kickoff() calls handle_post_kickoff() for every physical
encoder, and each video encoder enables its own INTF timing engine there.
Nothing ties the slave's start to the master's, so on C-PHY every stream
start is an independent phase draw. Such an error is redrawn on every
stream start and then holds for the session, which is consistent with what
is seen: the two halves carry mismatched content, one vertically blurred
while still live, the other stuck on a stale frame.

Collapse the two start events into one: for a C-PHY bonded dual-DSI
display in video mode, program INTF_REG_SPLIT_LINK to 0x3 (the split-link
value the 2023 series uses) so the slave INTF derives its timing from the
master, and start only the master's timing engine. Both INTFs then hold
INTF_REG_SPLIT_LINK =3D 0x3 while only the master timing engine is enabled.

The change is gated on the link really being C-PHY (msm_dsi_is_cphy(),
reading the host's cphy_mode), on video mode, and on DPU 5.0+ where
INTF_REG_SPLIT_LINK exists, so D-PHY dual-DSI and older platforms keep
starting both engines exactly as before. Command mode clears
INTF_REG_SPLIT_LINK; the command-mode INTF_CONFIG2 path is wired from DPU
5.0 as well, so the clear also runs on 5.x/6.x and a stale value left by
splash or a previous video session cannot leak into command mode.

The split-link write comes from the 2023 DSC timing-engine series
("[PATCH v1 12/14] drm/msm/disp/dpu1: revise timing engine programming to
work for DSC"), which programmed the register from setup_timing_engine()
but was never merged; mainline has neither the definition nor the write.
This enables it for the C-PHY dual-DSI case.

Verified on a Lenovo TB-9707F=
 (SM8250) with a Novatek NT36523 C-PHY
bonded dual-DSI panel. The INTF =
timing-engine enable trace shows a single
enable event (intf=3D1, the =
master) and the register dump confirms the slave
INTF's own timing-engine =
enable stays clear (0x0 =3D 0) across the enable
cycles, while both INTFs =
report INTF_REG_SPLIT_LINK =3D 0x3. Leaving the
slave's own timing engine =
disabled does not disturb its output: the panel
shows correct content in =
both halves, which is what the split link is
for - with the slave engine =
off, the second half has no timing source of
its own.

The intermittent visual corruption itself was not reproduced during this
verification window; what is verified here is the single start event and
the register state.

Link: https://lists.freedesktop.=
org/archives/dri-devel/2023-January/388812.html
Signed-off-by: Jiekai He =
<i@seaslug.moe>
---
Changes in v2:
- Pass split_link_en in struct =
dpu_hw_intf_timing_params instead of
  embedding struct split_pipe_cfg in =
struct dpu_hw_intf.
- Fix the commit message: post-kickoff runs from the =
kickoff loop, not
  from a vblank IRQ; the change does not touch merge_3d =
or DSC merge; the
  split-link write exists only in the unmerged 2023 =
series.
- Read cphy_mode through a host accessor instead of including
  phy/dsi_phy.h.
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h   |  2 ++
 .../drm/msm/disp/dpu1/dpu_encoder_phys_vid.c  | 23 +++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c   | 35 ++++++++++++++++---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h   |  1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c       |  1 +
 drivers/gpu/drm/msm/dsi/dsi.c                 |  5 +++
 drivers/gpu/drm/msm/dsi/dsi.h                 |  1 +
 drivers/gpu/drm/msm/dsi/dsi_host.c            |  7 ++++
 drivers/gpu/drm/msm/msm_drv.h                 |  5 +++
 9 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h =
b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
index 4942097e7..aafca9e30 =
100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
@@ -28,6 +28,7 @@
  * @h_tile_instance:    Controller instance used per tile. Number of =
elements is
  *                      based on num_of_h_tiles
  * @is_cmd_mode		Boolean to indicate if the CMD mode is requested
+ * @is_cphy:		Whether the DSI link is C-PHY (needs the split-link fixup)
  * @vsync_source:	Source of the TE signal for DSI CMD devices
  */
 struct msm_display_info {
@@ -35,6 +36,7 @@ struct msm_display_info {
 	uint32_t num_of_h_tiles;
 	uint32_t h_tile_instance[MAX_H_TILES_PER_DISPL=
AY];
 	bool is_cmd_mode;
+	bool is_cphy;
 	enum dpu_vsync_source =
vsync_source;
 };
=20
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encode=
r_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index ba810f26e..a6e13fc00 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_e=
ncoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.=
c
@@ -254,6 +254,23 @@ static void programmable_fetch_config(struct =
dpu_encoder_phys *phys_enc,
 	spin_unlock_irqrestore(phys_enc->enc_spinlock=
, lock_flags);
 }
=20
+static bool dpu_encoder_phys_vid_uses_split_link(
+		struct dpu_encoder_phys *phys_enc)
+{
+	struct dpu_encoder_virt *dpu_enc=
 =3D to_dpu_encoder_virt(phys_enc->parent);
+
+	/*
+	 * C-PHY has no =
forwarded clock, so the two links only share a start
+	 * event if the hardware derives the slave's timing from the master.
+	 * Only bonded dual-DSI in video mode can use that, and only from
+	 * DPU 5.0 where the INTF split-link register exists.
+	 */
+	return dpu_enc->disp_info.num_of_h_tiles =3D=3D 2 &&
+	       dpu_enc->disp_info.is_cphy &&
+	       phys_enc->intf_mode =3D=3D =
INTF_MODE_VIDEO &&
+	       phys_enc->dpu_kms->catalog->mdss_ver->core_majo=
r_ver >=3D 5;
+}
+
 static void dpu_encoder_phys_vid_setup_timing_engine(
 		struct dpu_encoder_phys *phys_enc)
 {
@@ -297,6 +314,8 @@ static void =
dpu_encoder_phys_vid_setup_timing_engine(
 	}
=20
 	=
drm_mode_to_intf_timing_params(phys_enc, &mode, &timing_params);
+	timing_params.split_link_en =3D
+		dpu_encoder_phys_vid_uses_split_link(p=
hys_enc);
=20
 	fmt =3D mdp_get_format(&phys_enc->dpu_kms->base, fmt_fourcc=
, 0);
 	DPU_DEBUG_VIDENC(phys_enc, "fmt_fourcc 0x%X\n", fmt_fourcc);
@@ -662,7 +681,9 @@ static void dpu_encoder_phys_vid_handle_post_kickoff(
 		trace_dpu_enc_phys_vid_post_kickoff(DRMID(phys_enc->parent),
 				    phys_enc->hw_intf->idx - INTF_0);
 		spin_lock_irqsave(phys_enc->e=
nc_spinlock, lock_flags);
-		phys_enc->hw_intf->ops.=
enable_timing(phys_enc->hw_intf, 1);
+		if (!dpu_encoder_phys_vid_uses_spli=
t_link(phys_enc) ||
+		    dpu_encoder_phys_vid_is_master(phys_enc))
+			phys_enc->hw_intf->ops.enable_timing(phys_enc->hw_intf, 1);
 		spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
 		phys_enc->enable_state =3D DPU_ENC_ENABLED;
 	}
diff --git =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/drm/msm/disp/dp=
u1/dpu_hw_intf.c
index ac82b69ae..582c185e9 100644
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
+	 * event instead of two independent timing-engine enables. Clear
+	 * it otherwise so a stale value from splash cannot leak.
+	 */
+	if (intf->mdss_ver->core_major_ver >=3D 5 &&
+	    intf->cap->type =3D=3D=
 INTF_DSI)
+		DPU_REG_WRITE(c, INTF_REG_SPLIT_LINK,
+			      p->split_link_en ? 0x3 : 0);
+
 	DPU_REG_WRITE(c, INTF_HSYNC_CTL,=
 hsync_ctl);
 	DPU_REG_WRITE(c, INTF_VSYNC_PERIOD_F0, vsync_period * =
hsync_period);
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
index badd26305..9f8572f51 =
100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.h
@@ -35,6 +35,7 @@ struct =
dpu_hw_intf_timing_params {
=20
 	bool wide_bus_en;
 	bool compression_en;
+	bool split_link_en;
 	u32 dce_bytes_per_line;
 };
=20
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c =
b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index da3556eb6..f47c0a748 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/dis=
p/dpu1/dpu_kms.c
@@ -614,6 +614,7 @@ static int _dpu_kms_initialize_dsi(str=
uct drm_device *dev,
 			info.h_tile_instance[info.num_of_h_tiles++] =3D =
other;
=20
 		info.is_cmd_mode =3D msm_dsi_is_cmd_mode(priv->kms->dsi[i]);
+		info.is_cphy =3D msm_dsi_is_cphy(priv->kms->dsi[i]);
=20
 		rc =3D dpu_kms_dsi_set_te_source(&info, priv->kms->dsi[i]);
 		if (rc) {
diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
index 3c9f01ed6..4b82f13bb 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.c
+++ b/drivers/gpu/drm/msm/dsi/dsi.c
@@ -12,6 +12,11 @@ bool =
msm_dsi_is_cmd_mode(struct msm_dsi *msm_dsi)
 	return !(host_flags & =
MIPI_DSI_MODE_VIDEO);
 }
=20
+bool msm_dsi_is_cphy(struct msm_dsi *msm_dsi)
+{
+	return msm_dsi_host_is_cphy(msm_dsi->host);
+}
+
 struct drm_dsc_config *msm_dsi_get_dsc_config(struct msm_dsi *msm_dsi)
 {
 	return msm_dsi_host_get_dsc_config(msm_dsi->host);
diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 93c028a12..ce993faf1 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -123,6 +123,7 @@ void =
msm_dsi_host_snapshot(struct msm_disp_state *disp_state, struct mipi_dsi_ho
 void msm_dsi_host_test_pattern_en(struct mipi_dsi_host *host);
 struct drm_dsc_config *msm_dsi_host_get_dsc_config(struct mipi_dsi_host =
*host);
 bool msm_dsi_host_is_wide_bus_enabled(struct mipi_dsi_host *host);
+bool msm_dsi_host_is_cphy(struct mipi_dsi_host *host);
=20
 /* dsi phy */
 struct msm_dsi_phy;
diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c =
b/drivers/gpu/drm/msm/dsi/dsi_host.c
index b292dfd26..c4f2937a8 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_=
host.c
@@ -808,6 +808,13 @@ static bool msm_dsi_host_version_geq(struct =
msm_dsi_host *msm_host,
 	       msm_host->cfg_hnd->minor >=3D minor);
 }
=20
+bool msm_dsi_host_is_cphy(struct mipi_dsi_host *host)
+{
+	struct msm_dsi_host *msm_host =3D to_msm_dsi_host(host);
+
+	return msm_host->cphy_mode;
+}
+
 bool msm_dsi_host_is_wide_bus_enabled(s=
truct mipi_dsi_host *host)
 {
 	struct msm_dsi_host *msm_host =3D =
to_msm_dsi_host(host);
diff --git a/drivers/gpu/drm/msm/msm_drv.h =
b/drivers/gpu/drm/msm/msm_drv.h
index eb4bbae85..257b73402 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -300,6 +300,7 @@ void msm_dsi_snapshot(struct msm_disp_state *disp_state=
, struct msm_dsi *msm_dsi
 bool msm_dsi_is_cmd_mode(struct msm_dsi =
*msm_dsi);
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


