Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AC0606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ogay8ILU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E3A010E347;
	Mon, 28 Dec 2026 08:25:16 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F052810E476;
 Mon, 28 Dec 2026 06:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Rq
 AvODXUdpntnd4tMCw7xk6wDwYEtZit4Zu07g+XwPk=; b=Ogay8ILUG6QtLPNwh6
 +dJbCvp2c72zeALeQFlzM8Rr9BSmfX9OrTxsrnznYxIOr0rI3gyGhqIx9BX70gXi
 iv8/z5ZwzNSggNpWJwwmC69PTSXlznLQLzSvMiw05SGOVc8kT91FLiSNd6dZZmCI
 c4ALpT7dgLaf2b3KXh9szgd9U=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S8;
 Mon, 28 Dec 2026 14:28:36 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, gregkh@linuxfoundation.org,
 sakari.ailus@linux.intel.com, j@metarealtyinc.ca, i@seaslug.moe,
 arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 6/13] drm/msm/dpu: start only the master INTF timing engine
 for C-PHY dual-DSI
Date: Mon, 28 Dec 2026 14:28:18 +0800
Message-ID: <20261228062827.1604-6-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgAniaCMATJrY0hnOQ--.52210S8
X-Coremail-Antispam: 1Uf129KBjvJXoW3trW8Ww4kAw1xJr4kKw43GFg_yoWDXFWkpF
 WUXF4Fyr48Aa1Sv392yFn8Cry5t3WIqayxGayvkwnxC3Wav34jyFnxZa4j9ryjya97Wr13
 ta1qka4UWF1IyrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkR6wUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BTM0GsyAZQVhwAA36
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiekai He <i@seaslug.moe>

The DPU starts one INTF timing engine per physical encoder in
dpu_encoder_kickoff(). For a bonded dual-DSI display that gives the
slave INTF a start of its own, although the two INTFs are driven as one
split display: dpu_encoder_helper_split_config() already programs the
split-display registers, and only the master reports vblank - slave
encoders do not enable the vblank IRQ - so the frame is confirmed
through the master. The downstream implementation enables the timing
engine on the master only.

On C-PHY this difference matters. There is no forwarded clock lane: each
receiver recovers its clock from its own data stream, so the two links
share no receiver-side timebase and the phase between them is set by
when each stream starts. Starting both engines independently leaves that
phase to chance on every start. On the panel used here the symptom is
one half vertically blurred while still live and the other stuck on a
stale frame, consistent with a phase error between the two links.

Enable the timing engine on the master only, and only for a C-PHY bonded
dual-DSI display in video mode, the configuration where the problem was
observed and the only one that could be tested here: no D-PHY dual-DSI
hardware was available. D-PHY dual-DSI and the single-link case keep
starting both engines as before.

Tested on a Lenovo TB-9707F (SM8250) with a Novatek NT36523 C-PHY bonded
dual-DSI panel in video mode: both halves render correctly, the CRTC
reports two 800x2560 mixers and a rising frame count, dmesg shows no DPU
errors, and the trace shows a single INTF timing-engine enable per
cycle, on the master. The slave half keeps rendering although its timing
engine is never enabled. The intermittent corruption that motivated this
change did not reproduce during the test window.

Fixes: 5ac178381d26 ("drm/msm/dsi: support CPHY mode for 7nm pll/phy")
Link: https://github.com/LineageOS/android_kernel_samsung_sm8250/blob/lineage-24.0/techpack/display/msm/sde/sde_encoder_phys_vid.c#L1179-L1190
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c    | 11 +++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h    |  4 ++++
 .../drm/msm/disp/dpu1/dpu_encoder_phys_vid.c   | 18 +++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c        |  1 +
 drivers/gpu/drm/msm/dsi/dsi.c                  |  5 +++++
 drivers/gpu/drm/msm/dsi/dsi.h                  |  1 +
 drivers/gpu/drm/msm/dsi/dsi_host.c             |  7 +++++++
 drivers/gpu/drm/msm/msm_drv.h                  |  5 +++++
 8 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index a5fa286f1..20b85d010 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -291,6 +291,17 @@ bool dpu_encoder_is_widebus_enabled(const struct drm_encoder *drm_enc)
 	return false;
 }
 
+/**
+ * dpu_encoder_is_cphy - return true if the encoder drives a C-PHY DSI link
+ * @drm_enc:    Pointer to previously created drm encoder structure
+ */
+bool dpu_encoder_is_cphy(const struct drm_encoder *drm_enc)
+{
+	const struct dpu_encoder_virt *dpu_enc = to_dpu_encoder_virt(drm_enc);
+
+	return dpu_enc->disp_info.is_cphy;
+}
+
 /**
  * dpu_encoder_is_dsc_enabled - indicate whether dsc is enabled
  *				for the encoder.
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
index 4942097e7..e172dba7c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
@@ -28,6 +28,7 @@
  * @h_tile_instance:    Controller instance used per tile. Number of elements is
  *                      based on num_of_h_tiles
  * @is_cmd_mode		Boolean to indicate if the CMD mode is requested
+ * @is_cphy:		Whether the DSI link is C-PHY (one timing-engine start)
  * @vsync_source:	Source of the TE signal for DSI CMD devices
  */
 struct msm_display_info {
@@ -35,6 +36,7 @@ struct msm_display_info {
 	uint32_t num_of_h_tiles;
 	uint32_t h_tile_instance[MAX_H_TILES_PER_DISPLAY];
 	bool is_cmd_mode;
+	bool is_cphy;
 	enum dpu_vsync_source vsync_source;
 };
 
@@ -72,6 +74,8 @@ int dpu_encoder_get_vsync_count(struct drm_encoder *drm_enc);
 
 bool dpu_encoder_is_widebus_enabled(const struct drm_encoder *drm_enc);
 
+bool dpu_encoder_is_cphy(const struct drm_encoder *drm_enc);
+
 bool dpu_encoder_is_dsc_enabled(const struct drm_encoder *drm_enc);
 
 int dpu_encoder_get_crc_values_cnt(const struct drm_encoder *drm_enc);
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index fd458a643..9dde45359 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
@@ -254,6 +254,21 @@ static void programmable_fetch_config(struct dpu_encoder_phys *phys_enc,
 	spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
 }
 
+/*
+ * On C-PHY the two links share a frequency but not a phase: each receiver
+ * recovers its clock from its own stream, so the phase between the two
+ * links is set by when each stream starts. Only the master may start its
+ * INTF timing engine then; the slave keeps the split-display programming
+ * and derives its timing from the master.
+ */
+static bool dpu_encoder_phys_vid_single_start(
+		struct dpu_encoder_phys *phys_enc)
+{
+	return phys_enc->split_role != ENC_ROLE_SOLO &&
+	       dpu_encoder_is_cphy(phys_enc->parent) &&
+	       phys_enc->intf_mode == INTF_MODE_VIDEO;
+}
+
 static void dpu_encoder_phys_vid_setup_timing_engine(
 		struct dpu_encoder_phys *phys_enc)
 {
@@ -662,7 +677,8 @@ static void dpu_encoder_phys_vid_handle_post_kickoff(
 		trace_dpu_enc_phys_vid_post_kickoff(DRMID(phys_enc->parent),
 				    phys_enc->hw_intf->idx - INTF_0);
 		spin_lock_irqsave(phys_enc->enc_spinlock, lock_flags);
-		if (dpu_encoder_phys_vid_is_master(phys_enc))
+		if (!dpu_encoder_phys_vid_single_start(phys_enc) ||
+		    dpu_encoder_phys_vid_is_master(phys_enc))
 			phys_enc->hw_intf->ops.enable_timing(phys_enc->hw_intf, 1);
 		spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
 		phys_enc->enable_state = DPU_ENC_ENABLED;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index da3556eb6..f47c0a748 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -614,6 +614,7 @@ static int _dpu_kms_initialize_dsi(struct drm_device *dev,
 			info.h_tile_instance[info.num_of_h_tiles++] = other;
 
 		info.is_cmd_mode = msm_dsi_is_cmd_mode(priv->kms->dsi[i]);
+		info.is_cphy = msm_dsi_is_cphy(priv->kms->dsi[i]);
 
 		rc = dpu_kms_dsi_set_te_source(&info, priv->kms->dsi[i]);
 		if (rc) {
diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
index 3c9f01ed6..4b82f13bb 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.c
+++ b/drivers/gpu/drm/msm/dsi/dsi.c
@@ -12,6 +12,11 @@ bool msm_dsi_is_cmd_mode(struct msm_dsi *msm_dsi)
 	return !(host_flags & MIPI_DSI_MODE_VIDEO);
 }
 
+bool msm_dsi_is_cphy(struct msm_dsi *msm_dsi)
+{
+	return msm_dsi_host_is_cphy(msm_dsi->host);
+}
+
 struct drm_dsc_config *msm_dsi_get_dsc_config(struct msm_dsi *msm_dsi)
 {
 	return msm_dsi_host_get_dsc_config(msm_dsi->host);
diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index d63a7bede..8b895bd22 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -124,6 +124,7 @@ void msm_dsi_host_snapshot(struct msm_disp_state *disp_state, struct mipi_dsi_ho
 void msm_dsi_host_test_pattern_en(struct mipi_dsi_host *host);
 struct drm_dsc_config *msm_dsi_host_get_dsc_config(struct mipi_dsi_host *host);
 bool msm_dsi_host_is_wide_bus_enabled(struct mipi_dsi_host *host);
+bool msm_dsi_host_is_cphy(struct mipi_dsi_host *host);
 
 /* dsi phy */
 struct msm_dsi_phy;
diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index aff0171b8..1a694d5a2 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -808,6 +808,13 @@ static bool msm_dsi_host_version_geq(struct msm_dsi_host *msm_host,
 	       msm_host->cfg_hnd->minor >= minor);
 }
 
+bool msm_dsi_host_is_cphy(struct mipi_dsi_host *host)
+{
+	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
+
+	return msm_host->cphy_mode;
+}
+
 bool msm_dsi_host_is_wide_bus_enabled(struct mipi_dsi_host *host)
 {
 	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index eb4bbae85..257b73402 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -300,6 +300,7 @@ void msm_dsi_snapshot(struct msm_disp_state *disp_state, struct msm_dsi *msm_dsi
 bool msm_dsi_is_cmd_mode(struct msm_dsi *msm_dsi);
 bool msm_dsi_is_bonded_dsi(struct msm_dsi *msm_dsi);
 bool msm_dsi_is_master_dsi(struct msm_dsi *msm_dsi);
+bool msm_dsi_is_cphy(struct msm_dsi *msm_dsi);
 bool msm_dsi_wide_bus_enabled(struct msm_dsi *msm_dsi);
 struct drm_dsc_config *msm_dsi_get_dsc_config(struct msm_dsi *msm_dsi);
 const char *msm_dsi_get_te_source(struct msm_dsi *msm_dsi);
@@ -331,6 +332,10 @@ static inline bool msm_dsi_is_master_dsi(struct msm_dsi *msm_dsi)
 {
 	return false;
 }
+static inline bool msm_dsi_is_cphy(struct msm_dsi *msm_dsi)
+{
+	return false;
+}
 static inline bool msm_dsi_wide_bus_enabled(struct msm_dsi *msm_dsi)
 {
 	return false;
-- 
2.43.0

