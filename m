Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD85E606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/UWO9wU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 304D410F4E8;
	Mon,  7 Dec 2026 17:03:38 +0000 (UTC)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D04B10F4C8
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:03:29 +0000 (UTC)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1b59dfe466bso4234601c88.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 09:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663009; x=1797267809; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DlQzAsyCzRze0tycBnUUkLeirWTT50eJBWaQqLTAf9I=;
 b=o/UWO9wUWgZRZzy4TyRkCTEMbFT8zN0HnZZQulAJ6O5j2vj3uq4Y6XWBDHqR4gpIdX
 d5uz/Wdv7XxR/lPcdLL8vKGW1ArvIxQ7SG5adSc55JXVUZT8tyfUtIcqmdb0PuMFfEA9
 fxozBR1PrPPF7T31LgmDiT81QnHCXNCNCZu8itDVVw4gmlqOtmEy5t3zxYDnmCLOGq5b
 DThC8viSgFhIlMjBWaTIxakUgSeA63p7CVYs8BfWRaxuGq69FOO0SjmK2YVmN6kdgUvO
 0N7j2AhgIpncG1udczhDqll1altAOoDVPhG1MJ2tDIwN2sk9CRS0Ymjb+1EoynjxlOo4
 UYGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663009; x=1797267809;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DlQzAsyCzRze0tycBnUUkLeirWTT50eJBWaQqLTAf9I=;
 b=CkYz0fQBXLIgU3u7gxnjiaQ9lTNtOGFIcd+GtEzRzvVKHi7RLeymcObJEYKxcV5nCs
 uUg3nvJvXEUf30b/SU+3HNLQwDnFvEY/HGUJHENbvIh/1a5LdTU4AQvGpJcdPY8nERAX
 QbKuRhsN9dpTq6AGNjnPruQqieIy20c0z94mctswZ7+OZouOpKSsB47qlXiIsHND2yQu
 99XQZ57Xt5xnG2Hzpj+trssliF9Un/mHMUy4a+I1+pFi1HKwxn0aXTUpETCDHLJdyxM9
 UYRPHBoHfy6qC5yt3UGOakbxP6farKDBV14vCKCScDPPs7WDKXrBmf11Ew4H81VB+C9J
 7TEw==
X-Forwarded-Encrypted: i=1;
 AL+hErHOdrNZgjxfNBsUhONiqTFnvAGzbRSZd4zC2Xwo+iKJz6aHpu4XTF84Ite4qeQ0Rq89lNUmRAidZDA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+r2rkYSDzyl7ZAdEJqKElqpbo8d27pV/0MesAWotxPcC6srpqY
 pEgnGugo3woTB5wzUaeB158JlvwoahHYNvgHBDl0NLkNP1j/nNysngXZ62ozcSzC
X-Gm-Gg: AZFdTZf45Ebv0aFhnbIk2s0lPOdvH7uU9u/azBwTFVMRN2ereD2drJsVNfuHa9jNHA+
 39/FXk1eYaBKkdcc4rgVbIxc/ZxeKPzs9edzVKwBHBNK6FVOrFW+mZCdcNB1Zu9ZnJVF7ED7b32
 5h4Gq5t9TXqotRsOPdNJPaM/BIE5P/5MRW4T2tSN/lucdzIQ0ygBJA14mcdA0VnoyYPoDX0V9l2
 6JlHiGA3o12pW/bfcuIqHRpDeHaznciOy7/+ljITgNhcQzkPe6ClIWXBdphziOgXZvPrt25VvzQ
 HRo2kvVZmQtz+LSOyJPvedEuCfGgDH81rd1gjxBrYJEc+cUMiLmUNUmWEbWUX3pRtlxvG6a6pOT
 UU+zsYeSugM9DV5NjqEO9dX547XiRqtENG/R39Fuoem/VONuo3Q7dWhaKEpGZHDwZAz2235xcY0
 6JIxmjSYGjGmmzPD53QVmNmnlkFd5c9v9pwr7mGnbyAZdIGvWwNF7E5h+bL3kLQhvCG3zFaNjh9
 CnBd/ZUUzz51r+y1l7Wf+FOlr3gl89mdLzGLAt2yAcEpynpj3nWIRwq1G1M2BaoxGXNTCRONRFf
 //S1M632h0nhdVThNbLedmT2koZZ6YKOfmg78w==
X-Received: by 2002:a05:701b:2509:b0:1b5:aa3f:5ed6 with SMTP id
 a92af1059eb24-1b5d70e16d7mr11382939c88.18.1796663008015; 
 Mon, 07 Dec 2026 09:03:28 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d643dbd2sm37688235c88.6.2026.12.07.09.03.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:03:27 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v12 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Mon,  7 Dec 2026 14:03:13 -0300
Message-ID: <20261207170313.11255-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
References: <20261207010725.4103-1-muniquefeitoz4@gmail.com>
 <20261207170313.11255-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When inheriting an active firmware display output in
nv50_display_read_hw_or_state(), reconstruct the CRTC's mode and
adjusted_mode from the head state reported by nvif_head_state(),
install mode_blob via drm_atomic_set_mode_for_crtc(), initialize the
timestamping constants and enable vblank handling. A commit that does
not modeset and runs before the first modeset therefore no longer sees
a zero dotclock.

Fill in the private head atom the way nv50_head_atomic_check() would for
a modeset (raster timings, view, sync polarities when reported by the
head, OR depth and bpc), so that later commits that don't modeset don't
push zeroed state to the hardware. The depth is taken from the head
itself rather than from the connector, whose display_info and DP link
parameters are not valid yet this early in probe. Interlaced rasters
and the fixed VGA clocks are handled, and the readout is validated so
that the timestamping constants and the vertical blanking duration
cannot overflow.

If the readout fails, warn and leave the CRTC inactive instead of
enabling it without a mode blob. Skip the readout when
armh->state.active is already set on cloned firmware heads.

Also program HEAD_SET_HEAD_USAGE_BOUNDS for all active heads at init on
Volta through Ada, as is already done on Blackwell. It was only pushed
as part of a modeset, but with an inherited mode the first commit can
use the cursor or the output LUT without one.

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/corec37d.c |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c     | 271 ++++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c     |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h     |   2 +
 5 files changed, 279 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
index 83eec2f091f02e..80f6f694f9a293 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
@@ -128,10 +128,13 @@ static int
 corec37d_init(struct nv50_core *core)
 {
 	struct nvif_push *push = &core->chan.push;
+	const unsigned long head_mask = core->disp->disp->head_mask;
 	const u32 windows = 8; /*XXX*/
+	const u32 heads = hweight_long(head_mask);
 	int ret, i;
 
-	if ((ret = PUSH_WAIT(push, 2 + windows * 5)))
+	ret = PUSH_WAIT(push, 2 + windows * 5 + heads * 2);
+	if (ret)
 		return ret;
 
 	PUSH_MTHD(push, NVC37D, SET_CONTEXT_DMA_NOTIFIER, core->chan.sync.handle);
@@ -153,6 +156,17 @@ corec37d_init(struct nv50_core *core)
 			  NVDEF(NVC37D, WINDOW_SET_WINDOW_USAGE_BOUNDS, UPSCALING_ALLOWED, FALSE));
 	}
 
+	/* Head usage bounds must be in place before anything that uses the
+	 * cursor or output LUT is pushed, which can happen from a commit that
+	 * doesn't modeset (eg. on a head inherited from firmware).
+	 */
+	for_each_set_bit(i, &head_mask, sizeof(head_mask) * 8) {
+		PUSH_MTHD(push, NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS(i),
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, CURSOR, USAGE_W256_H256) |
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, OUTPUT_LUT, USAGE_1025) |
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, UPSCALING_ALLOWED, TRUE));
+	}
+
 	core->assign_windows = true;
 	return PUSH_KICK(push);
 }
diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec57d.c b/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
index 39be576eadcb79..e56f31af2a62ea 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
@@ -31,10 +31,13 @@ static int
 corec57d_init(struct nv50_core *core)
 {
 	struct nvif_push *push = &core->chan.push;
+	const unsigned long head_mask = core->disp->disp->head_mask;
 	const u32 windows = 8; /*XXX*/
+	const u32 heads = hweight_long(head_mask);
 	int ret, i;
 
-	if ((ret = PUSH_WAIT(push, 2 + windows * 5)))
+	ret = PUSH_WAIT(push, 2 + windows * 5 + heads * 2);
+	if (ret)
 		return ret;
 
 	PUSH_MTHD(push, NVC57D, SET_CONTEXT_DMA_NOTIFIER, core->chan.sync.handle);
@@ -55,6 +58,18 @@ corec57d_init(struct nv50_core *core)
 			  NVDEF(NVC57D, WINDOW_SET_WINDOW_USAGE_BOUNDS, UPSCALING_ALLOWED, FALSE));
 	}
 
+	/* Head usage bounds must be in place before anything that uses the
+	 * cursor or output LUT is pushed, which can happen from a commit that
+	 * doesn't modeset (eg. on a head inherited from firmware).
+	 */
+	for_each_set_bit(i, &head_mask, sizeof(head_mask) * 8) {
+		PUSH_MTHD(push, NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS(i),
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, CURSOR, USAGE_W256_H256) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, OLUT_ALLOWED, TRUE) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, OUTPUT_SCALER_TAPS, TAPS_2) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, UPSCALING_ALLOWED, TRUE));
+	}
+
 	core->assign_windows = true;
 	return PUSH_KICK(push);
 }
diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index 5a8dbd5c73317b..e26ace260ea788 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -38,6 +38,7 @@
 #include <drm/display/drm_scdc_helper.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_uapi.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_eld.h>
 #include <drm/drm_fixed.h>
@@ -2685,45 +2686,199 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
-static inline void
-nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
-			      struct nouveau_encoder *outp)
+static int
+nv50_head_or_depth(u8 depth, u8 *bpc, u8 *or_depth)
 {
-	struct drm_crtc *crtc;
-	struct drm_connector_list_iter conn_iter;
-	struct drm_connector *conn;
-	struct nv50_head_atom *armh;
-	const u32 encoder_mask = drm_encoder_mask(&outp->base.base);
-	bool found_conn = false, found_head = false;
-	struct nvif_outp_inherit_info info;
-	u8 proto;
-	int head_idx;
+	switch (depth) {
+	case 30:
+		*bpc = 10;
+		*or_depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_30_444;
+		return 0;
+	case 24:
+		*bpc = 8;
+		*or_depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_24_444;
+		return 0;
+	case 18:
+		*bpc = 6;
+		*or_depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_18_444;
+		return 0;
+	case 0:
+		*bpc = 8;
+		*or_depth = 0;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh,
+		       const struct nvif_outp_inherit_info *info, bool is_pior,
+		       u32 max_clock)
+{
+	struct drm_display_mode mode = { };
+	struct nvif_head_state hw;
+	u32 vtotal, vdisplay;
+	u32 hsync_start, hsync_end, vsync_start, vsync_end;
+	u64 clock, mode_clock, frame_size, blank_px;
+	u8 bpc, or_depth;
 	int ret;
 
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return ret;
+
+	/* Interlaced rasters are programmed as (2 * field vtotal) + 1 lines,
+	 * with all other vertical values in field units.
+	 */
+	if (hw.interlaced) {
+		if (hw.vtotal <= 1 || !(hw.vtotal & 1))
+			return -EINVAL;
+		vtotal = (hw.vtotal - 1) / 2;
+	} else {
+		vtotal = hw.vtotal;
+	}
+
+	if (!hw.htotal || !vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
+	    hw.hblanks >= hw.htotal || hw.vblanks >= vtotal ||
+	    hw.hblanke + 1 >= hw.htotal || hw.vblanke + 1 >= vtotal)
+		return -EINVAL;
+
+	vdisplay = hw.vblanks - hw.vblanke;
+
+	/* nv50_head_atomic_check_mode() needs at least two lines of vertical
+	 * blanking to compute a non-negative blanking duration.
+	 */
+	if (vtotal < vdisplay + 2)
+		return -EINVAL;
+
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > vtotal)
+		return -EINVAL;
+
+	/* drm_calc_timestamping_constants() uses signed 32-bit arithmetic,
+	 * nv50_head_atomic_check_mode() computes u32 blankus before narrowing
+	 * to u16 m->v.blankus, and GF119+ HERTZ is a 31-bit field.
+	 * PIOR runs the head at 2x the display pixel clock.
+	 */
+	clock = DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
+	mode_clock = is_pior ? DIV_ROUND_CLOSEST_ULL(hw.hz, 2000) : clock;
+	frame_size = (u64)hw.htotal * vtotal;
+	blank_px = (u64)(vtotal - vdisplay - 2) * hw.htotal;
+	if (!clock || !mode_clock || clock > max_clock ||
+	    frame_size > INT_MAX ||
+	    div_u64(frame_size * 1000000ULL, mode_clock) > INT_MAX ||
+	    blank_px > U32_MAX / 1000 ||
+	    div_u64(blank_px * 1000ULL, clock) > U16_MAX)
+		return -EINVAL;
+
+	/* Take the output depth from what the head or OR is actually scanning
+	 * out rather than from the connector, whose display_info and DP link
+	 * parameters are not yet valid this early in probe.
+	 */
+	if (hw.depth_valid && !hw.depth)
+		return -EINVAL;
+	ret = nv50_head_or_depth(hw.depth_valid ? hw.depth : info->depth,
+				 &bpc, &or_depth);
+	if (ret)
+		return ret;
+
+	mode.hdisplay = hw.hblanks - hw.hblanke;
+	mode.hsync_start = hsync_start;
+	mode.hsync_end = hsync_end;
+	mode.htotal = hw.htotal;
+
+	if (hw.interlaced) {
+		mode.vdisplay = vdisplay * 2;
+		mode.vsync_start = vsync_start * 2;
+		mode.vsync_end = vsync_end * 2;
+		mode.vtotal = hw.vtotal;
+		mode.flags |= DRM_MODE_FLAG_INTERLACE;
+	} else {
+		mode.vdisplay = vdisplay;
+		mode.vsync_start = vsync_start;
+		mode.vsync_end = vsync_end;
+		mode.vtotal = vtotal;
+	}
+
+	if (hw.sync_valid) {
+		mode.flags |= hw.nhsync ? DRM_MODE_FLAG_NHSYNC : DRM_MODE_FLAG_PHSYNC;
+		mode.flags |= hw.nvsync ? DRM_MODE_FLAG_NVSYNC : DRM_MODE_FLAG_PVSYNC;
+	} else if (info->sync_valid) {
+		mode.flags |= info->nhsync ? DRM_MODE_FLAG_NHSYNC : DRM_MODE_FLAG_PHSYNC;
+		mode.flags |= info->nvsync ? DRM_MODE_FLAG_NVSYNC : DRM_MODE_FLAG_PVSYNC;
+	}
+	mode.clock = mode_clock;
+	mode.type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(&mode);
+	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+
+	ret = drm_atomic_set_mode_for_crtc(&armh->state, &mode);
+	if (ret)
+		return ret;
+
+	drm_mode_copy(&armh->state.adjusted_mode, &mode);
+	if (is_pior)
+		armh->state.adjusted_mode.clock = clock;
+	nv50_head_atomic_check_mode(nv50_head(crtc), armh);
+
+	armh->view.iW = mode.hdisplay;
+	armh->view.iH = mode.vdisplay;
+	armh->view.oW = mode.hdisplay;
+	armh->view.oH = mode.vdisplay;
+
+	armh->or.bpc = bpc;
+	armh->or.depth = or_depth;
+
+	armh->set.mask = 0;
+	armh->set.view = nv50_head(crtc)->func->view != NULL;
+	armh->set.mode = true;
+	armh->set.or = nv50_head(crtc)->func->or != NULL;
+	armh->state.mode_changed = false;
+	return 0;
+}
+
+static int
+nv50_outp_inherit(struct drm_device *dev, struct nouveau_encoder *outp,
+		  bool peek, struct nvif_outp_inherit_info *info)
+{
 	switch (outp->dcb->type) {
 	case DCB_OUTPUT_TMDS:
-		ret = nvif_outp_inherit_tmds(&outp->outp, false, &info);
-		proto = info.proto;
-		break;
+		return nvif_outp_inherit_tmds(&outp->outp, peek, info);
 	case DCB_OUTPUT_DP:
-		ret = nvif_outp_inherit_dp(&outp->outp, false, &info);
-		proto = info.proto;
-		break;
+		return nvif_outp_inherit_dp(&outp->outp, peek, info);
 	case DCB_OUTPUT_LVDS:
-		ret = nvif_outp_inherit_lvds(&outp->outp, false, &info);
-		proto = info.proto;
-		break;
+		return nvif_outp_inherit_lvds(&outp->outp, peek, info);
 	case DCB_OUTPUT_ANALOG:
-		ret = nvif_outp_inherit_rgb_crt(&outp->outp, false, &info);
-		proto = info.proto;
-		break;
+		return nvif_outp_inherit_rgb_crt(&outp->outp, peek, info);
 	default:
 		drm_dbg_kms(dev, "Readback for %s not implemented yet, skipping\n",
 			    outp->base.base.name);
 		drm_WARN_ON(dev, true);
-		return;
+		return -ENODEV;
 	}
+}
 
+static inline void
+nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
+			      struct nouveau_encoder *outp)
+{
+	struct drm_crtc *crtc;
+	struct drm_connector_list_iter conn_iter;
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh;
+	struct nvif_outp_inherit_info info = { };
+	const u32 encoder_mask = drm_encoder_mask(&outp->base.base);
+	bool found_conn = false, found_head = false;
+	int head_idx;
+	int ret;
+
+	ret = nv50_outp_inherit(dev, outp, true, &info);
 	if (ret < 0)
 		return;
 
@@ -2740,6 +2895,19 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	if (drm_WARN_ON(dev, !found_head))
 		return;
 
+	/* Nouveau exposes self-only possible_clones, so skip inheriting a
+	 * second firmware-cloned output onto an already-active CRTC.
+	 */
+	if (armh->state.active)
+		return;
+
+	/* On bare-metal NVKM, Supervisor 1/2/3 cannot preserve firmware DP
+	 * link training or LVDS dual-link/8bpc state before atomic_enable().
+	 */
+	if (!info.gsp && (outp->dcb->type == DCB_OUTPUT_DP ||
+			  outp->dcb->type == DCB_OUTPUT_LVDS))
+		return;
+
 	/* Figure out which connector is being used by this encoder */
 	drm_connector_list_iter_begin(dev, &conn_iter);
 	nouveau_for_each_non_mst_connector_iter(conn, &conn_iter) {
@@ -2752,14 +2920,65 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	if (drm_WARN_ON(dev, !found_conn))
 		return;
 
+	ret = nv50_head_read_hw_mode(crtc, armh, &info,
+				     outp->outp.info.type == NVIF_OUTP_PIOR,
+				     disp->disp->object.oclass >= GB202_DISP ?
+				     INT_MAX : INT_MAX / 1000);
+	if (ret) {
+		drm_warn(dev, "Failed to read back hw mode for %s: %d\n",
+			 crtc->name, ret);
+		return;
+	}
+
+	ret = nv50_outp_inherit(dev, outp, false, &info);
+	if (ret < 0) {
+		WARN_ON(drm_atomic_set_mode_for_crtc(&armh->state, NULL));
+		armh->set.mask = 0;
+		return;
+	}
+
 	armh->state.encoder_mask = encoder_mask;
 	armh->state.connector_mask = drm_connector_mask(conn);
 	armh->state.active = true;
 	armh->state.enable = true;
 	pm_runtime_get_noresume(dev->dev);
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
 
 	outp->crtc = crtc;
-	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, proto) | BIT(crtc->index);
+	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, info.proto) | BIT(crtc->index);
+
+	/* Seed the core channel assembly state with the inherited head and OR
+	 * configuration so the first non-modeset atomic commit (e.g. fbcon or
+	 * plymouthd) does not flush reset/zeroed raster timings to hardware.
+	 */
+	mutex_lock(&disp->mutex);
+	nv50_head_flush_set(nv50_head(crtc), armh);
+	armh->set.mask = 0;
+	switch (outp->outp.info.type) {
+	case NVIF_OUTP_SOR:
+		if (disp->core->func->sor)
+			disp->core->func->sor->ctrl(disp->core, outp->outp.or.id,
+						    outp->ctrl, armh);
+		if (nv50_head(crtc)->func->display_id)
+			nv50_head(crtc)->func->display_id(nv50_head(crtc),
+							  BIT(outp->outp.id));
+		break;
+	case NVIF_OUTP_DAC:
+		if (disp->core->func->dac)
+			disp->core->func->dac->ctrl(disp->core, outp->outp.or.id,
+						    outp->ctrl, armh);
+		break;
+	case NVIF_OUTP_PIOR:
+		if (disp->core->func->pior)
+			disp->core->func->pior->ctrl(disp->core, outp->outp.or.id,
+						     outp->ctrl, armh);
+		break;
+	default:
+		break;
+	}
+	PUSH_KICK(&disp->core->chan.push);
+	mutex_unlock(&disp->mutex);
 
 	drm_connector_get(conn);
 	conn->state->crtc = crtc;
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0cbfe7..265cd3784442a1 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -279,7 +279,7 @@ nv50_head_atomic_check_lut(struct nv50_head *head,
 	return 0;
 }
 
-static void
+void
 nv50_head_atomic_check_mode(struct nv50_head *head, struct nv50_head_atom *asyh)
 {
 	struct drm_display_mode *mode = &asyh->state.adjusted_mode;
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.h b/drivers/gpu/drm/nouveau/dispnv50/head.h
index 8bd2fcb1eff5eb..dcee8931db2b81 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.h
@@ -26,6 +26,8 @@ void nv50_head_flush_set(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_set_wndw(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_clr(struct nv50_head *head,
 			 struct nv50_head_atom *asyh, bool flush);
+void nv50_head_atomic_check_mode(struct nv50_head *head,
+				 struct nv50_head_atom *asyh);
 
 struct nv50_head_func {
 	int (*view)(struct nv50_head *, struct nv50_head_atom *);
-- 
2.56.1

