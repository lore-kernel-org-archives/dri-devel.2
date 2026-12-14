Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AB9606A33E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMGcc8o8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD2BC10F902;
	Mon, 14 Dec 2026 17:33:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B97510E19C;
 Mon, 14 Dec 2026 17:33:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EDDB74185E;
 Mon, 14 Dec 2026 17:33:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797269603;
 b=ojFSV5qJZo8wcHL28Ja1cHClEMLurZLPXzmDrlZq9rglpWQ/mHT2pyH0uJF7mHKwyx6P
 lBO6XjnX4sS6PcZHiliuo1y+4vO1lFfRTdFu3Rxy6Gi8ukBjFMkBcYb6EaChFtHs4/Q+Y
 RcUiqSJ3JZmEm/wzmq05EczpKANdK3yHY9VywKSWHHEdlmSRJt8widQ+cZzL/g5plvZa5
 kAL6cPgnn8AmQcJkKIVubaJsN73ZQBMDnWuXVyeA5QdAesFNGROYwbGSz3ezR66s7OHoR
 h2AsTD5T9nfXJoiCra4OcekDKLKRrNbmBzOq+O2hahM8GOtcuiHiv3V0WjKYVLVS4XA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797269603;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=tubXU5n3mSf0MsXILRt59ICrfqjnAykn9Acd/vQ8I/Q=;
 b=0Xpqwi0+51QojJQdwpuBNInaVmMtZK78jMHAdx96yz/Mw/at2iA50VrTv3gF/UafOz5l
 SHuBzWrxytfbhkso+TN+iuTjoc4I9B99qZChjE2P0lQkUrOZZzY7UDxxz+F+6m6o6h6mx
 IEz7Ehs/4C5NuE9Z8UW5P3/W+hJRwZPWNiv2eh4vehyIKTNDl8y7474cJ7+3iOKw0PtS5
 bBs+U59d5eg8OrpVM8K0RJxqpcD7X8b6Rd/zT21G200ojrK8/drjPBA+tpgmysvPpnKej
 D7idN/Pmy92f+i9oPI1NYCYG8o3pxVX1fJXClUXlMvfyhlgwHbY8dxOA+1PjQSnX3vw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3FE381F01564;
 Mon, 14 Dec 2026 17:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269603;
 bh=tubXU5n3mSf0MsXILRt59ICrfqjnAykn9Acd/vQ8I/Q=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=PMGcc8o8SyQ948DexyhGy3LqpmaAmwTgTfk6HnJV2fKA64yvQPFj7Omxquf16H/zr
 T0+BfMXZZYUkbmDG0LApxHrsiH+sADkpfxoOTy4kuDrQCHJlNOF/RPaFN7zZGNk8rh
 LCWufi9sYxfQiLAwYf/SmMe+FQYtrjMp+EIoR49UxkdfVvntoPG877AlVseXgiAVBd
 BCUrt0MOGNnsFNd4pq2DKp5CqOle3QrhymiHlSBjNXOIjp/4081Ocuudm/LdbaKti6
 vVXpYNNgYcdhcldigc2KuQ5+ToW/RxyM4g+MasnR9gEg7Srwz7OQZFI6LOA617Mtj2
 GDEe0h00Nd/+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C6D0F53C8C;
 Mon, 14 Dec 2026 17:33:22 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 18:33:22 +0100
Subject: [PATCH] drm/msm/mdp5: add GAMMA_LUT support for MDP5 v1.14
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-mdp5-gamma-lut-v1-1-0ab6a13b0a39@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7RhbCyRexbiYtgPU2Eo6QEwId
 7fV5Xv5/+0gnAML3JodMm9BwjsVUKcG3ERpZAy+MOiL7pRWBqOfWxwpRsLXuqAiba/O+Ja7Acp
 pzjyEzy94f/xZVvtkt9RKXVgSRpspuamqrT8bzK7H6uE4vqNA06KSAAAA
X-Change-ID: 20261214-mdp5-gamma-lut-1a2b3c4d5e6f
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269602; l=6889;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=llvQn2M0mEgcHlqbfhtJ/jfyp57vJCY1whYw2R57/Jk=;
 b=s+0KR7RR1as1oxB/QezYCzviKps5nyu8OpUfw0mJeyDYZOLRWYRzAIiWHwXLi1Bd5M7R4mxqY
 4nJJoGbHycvBCpsAFBxYsz7E6EXfrvq2vQPXjILIlfkZv/Wa/E8+vpf
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Content-Transfer-Encoding: 7bit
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
Reply-To: devopenm@proton.me
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Devon Openheim <devopenm@proton.me>

Enable DRM GAMMA_LUT color management on MDP5 CRTCs backed by a DSPP
on MDSS PP v3 hardware (MDP5 v1.7 and v1.11+, including MSM8937 MDP5
v1.14) using the 1024-entry 10-bit DSPP PGC LUT at dspp.base + 0x17c0
(0x557c0 for DSPP0). Pre-v1.7 mdp5.xml GC_BASE (0x2b0) does not apply
to v1.7/v1.11+ DSPP hardware.

Program the 512 packed 32-bit entries per channel using the Qualcomm
DSPP PGC channel mapping (C0=Green, C1=Blue, C2=Red), trigger LUT swap
and PGC enable, and flush DSPP via CTL_FLUSH. Set legacy gamma_size to
1024 alongside drm_crtc_enable_color_mgmt (drm_crtc_legacy_gamma_set
automatically dispatches through GAMMA_LUT when .gamma_set is NULL) so
compositors reading either the legacy or atomic gamma API see the LUT.
Re-apply gamma_lut and DSPP flush on modeset and DPMS wake when
color_mgmt_changed is false so the LUT survives MDSS power collapse.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c | 122 ++++++++++++++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
index 1e1fff373..f9258e116 100644
--- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
+++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
@@ -9,6 +9,7 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
+#include <drm/drm_color_mgmt.h>
 #include <drm/drm_mode.h>
 #include <drm/drm_crtc.h>
 #include <drm/drm_flip_work.h>
@@ -23,6 +24,19 @@
 #define CURSOR_WIDTH	64
 #define CURSOR_HEIGHT	64
 
+#define MDP5_DSPP_V1_7_GC_OFF		0x17c0
+#define MDP5_DSPP_PGC_ENTRIES		1024
+#define MDP5_DSPP_PGC_TBL_LEN		(MDP5_DSPP_PGC_ENTRIES / 2)
+#define MDP5_DSPP_PGC_EN		BIT(0)
+#define MDP5_DSPP_PGC_C0_DATA_OFF	0x04
+#define MDP5_DSPP_PGC_C0_INDEX_OFF	0x08
+#define MDP5_DSPP_PGC_C1_DATA_OFF	0x0c
+#define MDP5_DSPP_PGC_C1_INDEX_OFF	0x10
+#define MDP5_DSPP_PGC_C2_DATA_OFF	0x14
+#define MDP5_DSPP_PGC_C2_INDEX_OFF	0x18
+#define MDP5_DSPP_PGC_SWAP_OFF		0x1c
+#define MDP5_DSPP_PGC_SWAP_EN		BIT(0)
+
 struct mdp5_crtc {
 	struct drm_crtc base;
 	int id;
@@ -102,6 +116,33 @@ static u32 crtc_flush(struct drm_crtc *crtc, u32 flush_mask)
 	return mdp5_ctl_commit(ctl, pipeline, flush_mask, start);
 }
 
+static bool mdp5_dspp_has_pgc_v1_7(int rev)
+{
+	/*
+	 * MDSS PP v3 (PGC at dspp.base + 0x17c0) was introduced in MDP5 v1.7
+	 * (msm8996) and used on v1.11+ (msm8976/8952/8937/8917/8953).
+	 * Revisions v1.8 (msm8939) and v1.9 (msm8994) still use pre-v1.7 layout.
+	 */
+	return rev == 7 || rev >= 11;
+}
+
+static bool mdp5_crtc_needs_gamma_update(const struct drm_crtc_state *cstate)
+{
+	return cstate->color_mgmt_changed ||
+	       drm_atomic_crtc_needs_modeset(cstate);
+}
+
+static u32 mdp_ctl_flush_mask_dspp(int dspp)
+{
+	switch (dspp) {
+	case 0: return MDP5_CTL_FLUSH_DSPP0;
+	case 1: return MDP5_CTL_FLUSH_DSPP1;
+	case 2: return MDP5_CTL_FLUSH_DSPP2;
+	case 3: return MDP5_CTL_FLUSH_DSPP3;
+	default: return 0;
+	}
+}
+
 /*
  * flush updates, to make sure hw is updated to new scanout fb,
  * so that we can safely queue unref to current fb (ie. next
@@ -131,6 +172,10 @@ static u32 crtc_flush_all(struct drm_crtc *crtc)
 	if (r_mixer)
 		flush_mask |= mdp_ctl_flush_mask_lm(r_mixer->lm);
 
+	if (mdp5_crtc_needs_gamma_update(crtc->state) && mixer->dspp >= 0 &&
+	    mdp5_dspp_has_pgc_v1_7(mdp5_cfg_get_hw_rev(get_kms(crtc)->cfg)))
+		flush_mask |= mdp_ctl_flush_mask_dspp(mixer->dspp);
+
 	return crtc_flush(crtc, flush_mask);
 }
 
@@ -792,6 +837,67 @@ static void mdp5_crtc_atomic_begin(struct drm_crtc *crtc,
 	DBG("%s: begin", crtc->name);
 }
 
+static void mdp5_crtc_setup_gamma(struct drm_crtc *crtc)
+{
+	struct mdp5_crtc_state *mdp5_cstate = to_mdp5_crtc_state(crtc->state);
+	struct mdp5_hw_mixer *mixer = mdp5_cstate->pipeline.mixer;
+	struct mdp5_kms *mdp5_kms = get_kms(crtc);
+	const struct mdp5_cfg_hw *hw_cfg = mdp5_cfg_get_hw_config(mdp5_kms->cfg);
+	struct drm_color_lut *lut;
+	u32 gc_base;
+	int i;
+
+	if (!crtc->state->active || !mdp5_crtc_needs_gamma_update(crtc->state))
+		return;
+
+	if (!mixer || mixer->dspp < 0 || mixer->dspp >= hw_cfg->dspp.count)
+		return;
+
+	if (!mdp5_dspp_has_pgc_v1_7(mdp5_cfg_get_hw_rev(mdp5_kms->cfg)))
+		return;
+
+	gc_base = hw_cfg->dspp.base[mixer->dspp] + MDP5_DSPP_V1_7_GC_OFF;
+
+	if (!crtc->state->gamma_lut) {
+		mdp5_write(mdp5_kms, gc_base, 0);
+		return;
+	}
+
+	if (crtc->state->gamma_lut->length <
+	    MDP5_DSPP_PGC_ENTRIES * sizeof(*lut))
+		return;
+
+	lut = (struct drm_color_lut *)crtc->state->gamma_lut->data;
+
+	/* Qualcomm DSPP PGC maps C0=Green, C1=Blue, C2=Red */
+	mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C0_INDEX_OFF, 0);
+	mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C1_INDEX_OFF, 0);
+	mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C2_INDEX_OFF, 0);
+
+	for (i = 0; i < MDP5_DSPP_PGC_TBL_LEN; i++) {
+		u32 even, odd;
+
+		even = (lut[i * 2].green >> 6) & 0x3ff;
+		odd = (lut[i * 2 + 1].green >> 6) & 0x3ff;
+		mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C0_DATA_OFF,
+			   even | (odd << 16));
+
+		even = (lut[i * 2].blue >> 6) & 0x3ff;
+		odd = (lut[i * 2 + 1].blue >> 6) & 0x3ff;
+		mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C1_DATA_OFF,
+			   even | (odd << 16));
+
+		even = (lut[i * 2].red >> 6) & 0x3ff;
+		odd = (lut[i * 2 + 1].red >> 6) & 0x3ff;
+		mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C2_DATA_OFF,
+			   even | (odd << 16));
+	}
+
+	mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_SWAP_OFF,
+		   MDP5_DSPP_PGC_SWAP_EN);
+	mdp5_write(mdp5_kms, gc_base, MDP5_DSPP_PGC_EN);
+}
+
 static void mdp5_crtc_atomic_flush(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
 {
@@ -819,6 +925,7 @@ static void mdp5_crtc_atomic_flush(struct drm_crtc *crtc,
 		return;
 
 	blend_setup(crtc);
+	mdp5_crtc_setup_gamma(crtc);
 
 	/* PP_DONE irq is only used by command mode for now.
 	 * It is better to request pending before FLUSH and START trigger
@@ -1355,5 +1462,20 @@ struct drm_crtc *mdp5_crtc_init(struct drm_device *dev,
 
 	drm_crtc_helper_add(crtc, &mdp5_crtc_helper_funcs);
 
+	{
+		struct mdp5_kms *mdp5_kms = get_kms(crtc);
+		const struct mdp5_cfg_hw *hw_cfg =
+			mdp5_cfg_get_hw_config(mdp5_kms->cfg);
+
+		if (mdp5_dspp_has_pgc_v1_7(mdp5_cfg_get_hw_rev(mdp5_kms->cfg)) &&
+		    hw_cfg->dspp.count > 0 &&
+		    id < hw_cfg->lm.count &&
+		    hw_cfg->lm.instances[id].dspp >= 0) {
+			drm_mode_crtc_set_gamma_size(crtc, MDP5_DSPP_PGC_ENTRIES);
+			drm_crtc_enable_color_mgmt(crtc, 0, false,
+						   MDP5_DSPP_PGC_ENTRIES);
+		}
+	}
+
 	return crtc;
 }

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261214-mdp5-gamma-lut-1a2b3c4d5e6f

Best regards,
--  
Devon Openheim <devopenm@proton.me>


