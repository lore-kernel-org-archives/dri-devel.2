Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505D0606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=VaMUYG5M;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=WPPEd0H+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4A1410EA92;
	Tue,  8 Dec 2026 07:14:16 +0000 (UTC)
X-Greylist: delayed 1096 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 07:14:04 UTC
Received: from e234-54.smtp-out.ap-northeast-1.amazonses.com
 (e234-54.smtp-out.ap-northeast-1.amazonses.com [23.251.234.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C068910EA92;
 Tue,  8 Dec 2026 07:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=seaslug.moe; t=1796712946;
 h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=IHEEvhlHI7yZFQRwR7NJ47raEs5ukCyj7lW9d5JJg8I=;
 b=VaMUYG5MGgfBdkxtPTbAjBBmHL78/mLrbCCGJ4t/9YnygvMGEleCgGmYSV1ufwyG
 54NdVGkEz2qjfIOySFXzMmdD2KxcN85WfpzLpMeB5YxPEr0OCJHMzaKOaWl4b5IfgIL
 qMZlxYuoO+5Xt245uGwOELIfT5XHghYCud9OuAmw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796712946;
 h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=IHEEvhlHI7yZFQRwR7NJ47raEs5ukCyj7lW9d5JJg8I=;
 b=WPPEd0H+QVv/VK106BqyjMm+cOBHCtUHxZW+pGheHqFrLEF0WG1DMtJ2h58+qqE9
 ZipCi58xNEF1xlu4aVUNPuubS9zqAkrUZaF1UU0CXf8a/m2FYBgA5yteyuvtYN8sf8v
 kmV2h6zjNfKtdQia61njj4BvhD0P2m944XNBR84Y=
In-Reply-To: <010601a254508f78-fd031936-b165-4b2a-ad35-7163b036d753-000000@ap-northeast-1.amazonses.com>
References: <010601a254508f78-fd031936-b165-4b2a-ad35-7163b036d753-000000@ap-northeast-1.amazonses.com>
From: Jiekai He <i@seaslug.moe>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] drm/msm/dpu: start only the master INTF timing engine
 for C-PHY dual-DSI
Message-ID: <010601a2546fda37-79377757-e4fa-4931-ac42-0ddf83c7dbbc-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 8 Dec 2026 06:55:46 +0000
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DPU starts one INTF timing engine per physical encoder in
dpu_encoder_kickoff(). For a bonded dual-DSI display that gives the
slave INTF a start of its own, although the two INTFs are driven as one
split display: dpu_encoder_helper_split_config() already programs the
split-display registers, and only the master reports vblank - slave
encoders do not enable the vblank IRQ - so the frame is confirmed
through the master. The downstream implementation enables the timing
engine on the master only.

On C-PHY this difference matters. There is no =
forwarded clock lane: each
receiver recovers its clock from its own data =
stream, so the two links
share no receiver-side timebase and the phase =
between them is set by
when each stream starts. Starting both engines =
independently leaves that
phase to chance on every start. On the panel used=
 here the symptom is
one half vertically blurred while still live and the =
other stuck on a
stale frame, consistent with a phase error between the two=
 links.

Enable the timing engine on the master only, and only for a C-PHY =
bonded
dual-DSI display in video mode, the configuration where the problem =
was
observed and the only one that could be tested here: no D-PHY dual-DSI
hardware was available. D-PHY dual-DSI and the single-link case keep
starting both engines as before.

Tested on a Lenovo TB-9707F (SM8250) with=
 a Novatek NT36523 C-PHY bonded
dual-DSI panel in video mode: both halves =
render correctly, the CRTC
reports two 800x2560 mixers and a rising frame =
count, dmesg shows no DPU
errors, and the trace shows a single INTF =
timing-engine enable per
cycle, on the master. The slave half keeps =
rendering although its timing
engine is never enabled. The intermittent =
corruption that motivated this
change did not reproduce during the test =
window.

Fixes: 5ac178381d26 ("drm/msm/dsi: support CPHY mode for 7nm =
pll/phy")
Link: https://github.com/LineageOS/android_kernel_samsung_sm8250/=
blob/lineage-24.0/techpack/display/msm/sde/sde_encoder_phys_vid.=
c#L1179-L1190
Signed-off-by: Jiekai He <i@seaslug.moe>
---
Changes in v4:
- Correct the statement about the slave's commit wait. The wait on the
  flush register has no master check; what is master-only is vblank
  reporting and the kickoff wait.
- Add a Fixes tag for the C-PHY support =
commit, where this configuration
  became possible. The unconditional =
enable_timing() call itself goes
  back to 25fdd5933e4c ("drm/msm: Add =
SDM845 DPU support"); it is not
  tagged because that code was not wrong =
for the hardware it shipped
  with.

Changes in v3:
- Drop what was unnecessary: the INTF_REG_SPLIT_LINK write, the
  split_link_en carrier and the command-mode clearing. That register
  belongs to the DSI split-link topology (one controller driving two
  sublinks, remapped INTF_MUX), not to a two-INTF bonded display, and a
  build without the write renders correctly on the same panel.
- Keep the change scoped to C-PHY bonded dual-DSI instead of applying it
  to every bonded dual-DSI encoder, because no D-PHY dual-DSI hardware is
  available to test. This is a limit of what was verified, not a claim
  that D-PHY does not need it.
- Read the C-PHY mode through a dpu_encoder =
accessor. struct
  dpu_encoder_virt is private to dpu_encoder.c, so =
dereferencing it from
  dpu_encoder_phys_vid.c does not build.
- Report what was measured on this revision instead of what was measured
  with an earlier one.
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c   |=
 11 +++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h   |  4 ++++
 .../drm/msm/disp/dpu1/dpu_encoder_phys_vid.c  | 19 ++++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c       |  1 +
 drivers/gpu/drm/msm/dsi/dsi.c                 |  5 +++++
 drivers/gpu/drm/msm/dsi/dsi.h                 |  1 +
 drivers/gpu/drm/msm/dsi/dsi_host.c            |  7 +++++++
 drivers/gpu/drm/msm/msm_drv.h                 |  5 +++++
 8 files changed, 52 insertions(+), 1 deletion(-)

diff --git =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dp=
u1/dpu_encoder.c
index 1f20695f8..9d78afd00 100644
--- =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/dis=
p/dpu1/dpu_encoder.c
@@ -291,6 +291,17 @@ bool dpu_encoder_is_widebus_enabl=
ed(const struct drm_encoder *drm_enc)
 	return false;
 }
=20
+/**
+ * dpu_encoder_is_cphy - return true if the encoder drives a C-PHY DSI =
link
+ * @drm_enc:    Pointer to previously created drm encoder structure
+ */
+bool dpu_encoder_is_cphy(const struct drm_encoder *drm_enc)
+{
+	const struct dpu_encoder_virt *dpu_enc =3D to_dpu_encoder_virt(drm_enc);
+
+	return dpu_enc->disp_info.is_cphy;
+}
+
 /**
  * =
dpu_encoder_is_dsc_enabled - indicate whether dsc is enabled
  *				for the encoder.
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_enco=
der.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
index 4942097e7..e172dba7c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_e=
ncoder.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
@@ -28,6 +28,7 @@
  * @h_tile_instance:    Controller instance used per =
tile. Number of elements is
  *                      based on =
num_of_h_tiles
  * @is_cmd_mode		Boolean to indicate if the CMD mode is =
requested
+ * @is_cphy:		Whether the DSI link is C-PHY (one timing-engine =
start)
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
@@ -72,6 +74,8 @@ int dpu_encoder_get_vsync_count(str=
uct drm_encoder *drm_enc);
=20
 bool dpu_encoder_is_widebus_enabled(const =
struct drm_encoder *drm_enc);
=20
+bool dpu_encoder_is_cphy(const struct =
drm_encoder *drm_enc);
+
 bool dpu_encoder_is_dsc_enabled(const struct =
drm_encoder *drm_enc);
=20
 int dpu_encoder_get_crc_values_cnt(const struct=
 drm_encoder *drm_enc);
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_enco=
der_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index ba810f26e..e60ccde85 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_e=
ncoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.=
c
@@ -254,6 +254,21 @@ static void programmable_fetch_config(struct =
dpu_encoder_phys *phys_enc,
 	spin_unlock_irqrestore(phys_enc->enc_spinlock=
, lock_flags);
 }
=20
+/*
+ * On C-PHY the two links share a frequency but =
not a phase: each receiver
+ * recovers its clock from its own stream, so =
the phase between the two
+ * links is set by when each stream starts. Only=
 the master may start its
+ * INTF timing engine then; the slave keeps the =
split-display programming
+ * and derives its timing from the master.
+ */
+static bool dpu_encoder_phys_vid_single_start(
+		struct dpu_encoder_phys =
*phys_enc)
+{
+	return phys_enc->split_role !=3D ENC_ROLE_SOLO &&
+	       dpu_encoder_is_cphy(phys_enc->parent) &&
+	       =
phys_enc->intf_mode =3D=3D INTF_MODE_VIDEO;
+}
+
 static void =
dpu_encoder_phys_vid_setup_timing_engine(
 		struct dpu_encoder_phys =
*phys_enc)
 {
@@ -662,7 +677,9 @@ static void dpu_encoder_phys_vid_handle_p=
ost_kickoff(
 		trace_dpu_enc_phys_vid_post_kickoff(DRMID(phys_enc->parent)=
,
 				    phys_enc->hw_intf->idx - INTF_0);
 		spin_lock_irqsave(phys_enc-=
>enc_spinlock, lock_flags);
-		phys_enc->hw_intf->ops.=
enable_timing(phys_enc->hw_intf, 1);
+		if (!dpu_encoder_phys_vid_single_st=
art(phys_enc) ||
+		    dpu_encoder_phys_vid_is_master(phys_enc))
+			phys_enc->hw_intf->ops.enable_timing(phys_enc->hw_intf, 1);
 		spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
 		phys_enc->enable_state =3D DPU_ENC_ENABLED;
 	}
diff --git =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/d=
pu_kms.c
index da3556eb6..f47c0a748 100644
--- a/drivers/gpu/drm/msm/disp/d=
pu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -614,6 +614,7 @@ static int _dpu_kms_initialize_dsi(struct drm_device =
*dev,
 			info.h_tile_instance[info.num_of_h_tiles++] =3D other;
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


