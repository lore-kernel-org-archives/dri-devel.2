Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241CE606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMHcMxKm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 784CD10EE5C;
	Sun,  6 Dec 2026 16:41:44 +0000 (UTC)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F31A10EE3D
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:41:38 +0000 (UTC)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso4933433c88.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 08:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796575297; x=1797180097; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A3z4tImTdi0e9XNIlOHcxB9NKYQEDlqKrXPRREhq1w8=;
 b=KMHcMxKmayqgiYXS8F6wbsR0DxrWgNuw8ivnTJzo4hF16LHC/rjYDQWF5+saAMcMBH
 s0r1Z0a+zE1FDAJV43efP6tf6hSfkV3wcYOcs5iDpSCnaPYsnbJDZfyOWjTX7ePryXZ9
 8muGNXf35UIoJJ9w1S/+jOmML/z4jeSUwNSeTkIlJc5zdMJu1L9q18ejGro4kU30YHo6
 QWzYFluTf08Wm+rhRDRl6LUYf+Y4cv4/tMd+WmD4eTDr0UaovuTpmRwB497oSj1Br/NK
 LzojtCcF9JF/MGsgs+SORwh0L+gmN0TvlPd3xTTcbgQ8JkASvbLETqomYrF3vPWFuDrt
 J7Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796575297; x=1797180097;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A3z4tImTdi0e9XNIlOHcxB9NKYQEDlqKrXPRREhq1w8=;
 b=l5E4OQ5cAvKoSoBVnt/saQ1rY9WEmYDKwRsLjt0p3BwFDP7XpG5EROTGmX69NaAACX
 0V/kT0XuACVkg4piCAX42GcvEqklun6kPGchyBXQeUHvfiR0cr+Z2RzRX5Ei2AgRki1J
 ycZ16TC/Qwmwn0BnCb4I3k5TCn5mE1p770LbAqXnyNLrMMLpRqK5u0aKbcok5pReuNOm
 yjTUzSxAHazYI61mN43Zkz9xILdjDxC7tSQH7+FJf6bXxqw3MnV5p1glLA02DZBLNDDH
 7MtedJo4Q9AIAiZovIv+Jg9nmOWJdde6qD1VLFWq3ZgT4kG8BQTCRGhgT/xpcKXSr0X1
 zMLg==
X-Forwarded-Encrypted: i=1;
 AL+hErETnlT4gCopIcXxawcG+g/lVugAAp1rtKQDk/ZDNkYnBJFhz1qP/e8cyEhnftMgXUOayJ/gltUe6Hs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+waLuaIW1sJ/STDzjJpiGWyDS3iRV7M0eISeygoyd2DSE8LqOf
 i/05IchJcJnPvuMKOp/QIKLimYjGAq2dIXL3x4rDyWjGGak+4oL8fNcE
X-Gm-Gg: AZFdTZcVrSIJMfuW3FyhMkPvmzqCBUWU8K1VkCaypkBYReS9pP01U/NqzoVQkbnD/s2
 chb6LK2ANwxyNHYp1Avwm3nMo6B5IrgxJehz4NMoek1hgX9ExM4YRsGGd823tEeoBjA1fc4vyKn
 LYBZ4q4Iocokv43FCP8VbGQzbRpizVj4YW41cy42DBuFLvqfBYwgmc0wYLIrRnLNJN1RONnzaem
 U1kDWtUpy3BMq5mEBKX+KisTvzux6dYzz0/25fk7/ajQVdAt8jJwm9fQfOdDYpyevVkBfnP/E5o
 YCUJECwUw2aLn6DbXtstqRhaQu9uMN2lwqMvXRX3FZQ5VoS03T8ohJJxQxecRJJ2C7b9pzT/F6g
 KubeIryc0w83C0G5Vgq0dPSiWBUpygQsp6utFbUVqjTkA05azz7e0OwBjCvFeyPHp5DJUyMBqzX
 iVMyqlyHGHUwvWvwJqNQ2i7QkJbvYcqjf5tS/tnNLc35gTCFNnITGDwyj0Bfg9KqCJ4xgdApe7N
 Ivo4pF5nir4KoKf7aDXj6sbcOIUS/rp05RIT9BkVnNXkcoDjamxmswP/Mj3IJJKiUs1uSNrxdNn
 AjiHjZEvfLGphIgQR+luVQ8ck3SZc4fucDcTjyRSGdgPkl/QYpp8wJ+mdAY=
X-Received: by 2002:a05:701b:2509:b0:1ac:91b6:8dfd with SMTP id
 a92af1059eb24-1b5d710622dmr9978597c88.31.1796575297208; 
 Sun, 06 Dec 2026 08:41:37 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6451976sm25245799c88.10.2026.12.06.08.41.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 08:41:36 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v4 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Sun,  6 Dec 2026 13:41:16 -0300
Message-ID: <20261206164116.172555-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
 <20261206164116.172555-1-muniquefeitoz4@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When inheriting an active firmware display output in
nv50_display_read_hw_or_state(), reconstruct the CRTC's mode and
adjusted_mode from the hardware head timings via nvif_head_state(),
install mode_blob via drm_atomic_set_mode_for_crtc(), initialize
timestamping constants, and enable vblank state.

Avoid u16 wraparound and zero-clock gaps during validation, and skip
re-running readout when armh->state.active is already set on cloned
firmware heads.

Tested on NVIDIA GF108 (Fermi, dispnv50).

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 100 +++++++++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h |   1 +
 3 files changed, 99 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..a4a99b1e00fcd7 100644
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
@@ -2685,6 +2686,93 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static int
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh,
+		       struct drm_connector *conn, struct drm_encoder *encoder)
+{
+	struct drm_display_mode mode = { };
+	struct nvif_head_state hw;
+	u32 vtotal, vdisplay;
+	u32 hsync_start, hsync_end, vsync_start, vsync_end;
+	u64 clock, frame_size;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return ret;
+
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
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > vtotal)
+		return -EINVAL;
+
+	clock = DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
+	frame_size = (u64)hw.htotal * vtotal;
+	if (!clock || clock > INT_MAX || frame_size > INT_MAX ||
+	    div_u64(frame_size * 1000000ULL, clock) > INT_MAX)
+		return -EINVAL;
+
+	mode.hdisplay = hw.hblanks - hw.hblanke;
+	mode.hsync_start = hsync_start;
+	mode.hsync_end = hsync_end;
+	mode.htotal = hw.htotal;
+
+	vdisplay = hw.vblanks - hw.vblanke;
+	if (hw.interlaced) {
+		mode.vdisplay = vdisplay * 2;
+		mode.vsync_start = vsync_start * 2;
+		mode.vsync_end = vsync_end * 2;
+		mode.vtotal = vtotal * 2;
+		mode.flags |= DRM_MODE_FLAG_INTERLACE;
+	} else {
+		mode.vdisplay = vdisplay;
+		mode.vsync_start = vsync_start;
+		mode.vsync_end = vsync_end;
+		mode.vtotal = vtotal;
+	}
+
+	mode.clock = clock;
+	mode.type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(&mode);
+	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+
+	ret = drm_atomic_set_mode_for_crtc(&armh->state, &mode);
+	if (ret)
+		return ret;
+
+	drm_mode_copy(&armh->state.adjusted_mode, &mode);
+	nv50_head_atomic_check_mode(nv50_head(crtc), armh);
+	armh->view.iW = mode.hdisplay;
+	armh->view.iH = mode.vdisplay;
+	armh->view.oW = mode.hdisplay;
+	armh->view.oH = mode.vdisplay;
+	armh->or.bpc = conn->display_info.bpc ?: 8;
+	nv50_outp_atomic_fix_depth(encoder, &armh->state);
+	armh->set.mask = 0;
+	armh->state.mode_changed = false;
+
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+	return 0;
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2747,11 +2835,17 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	if (drm_WARN_ON(dev, !found_conn))
 		return;
 
+	if (!armh->state.active) {
+		ret = nv50_head_read_hw_mode(crtc, armh, conn, &outp->base.base);
+		if (ret)
+			return;
+		armh->state.active = true;
+		armh->state.enable = true;
+		pm_runtime_get_noresume(dev->dev);
+	}
+
 	armh->state.encoder_mask = encoder_mask;
 	armh->state.connector_mask = drm_connector_mask(conn);
-	armh->state.active = true;
-	armh->state.enable = true;
-	pm_runtime_get_noresume(dev->dev);
 
 	outp->crtc = crtc;
 	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, proto) | BIT(crtc->index);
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
index 8bd2fcb1eff5eb..b1f6a9338305e3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.h
@@ -26,6 +26,7 @@ void nv50_head_flush_set(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_set_wndw(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_clr(struct nv50_head *head,
 			 struct nv50_head_atom *asyh, bool flush);
+void nv50_head_atomic_check_mode(struct nv50_head *, struct nv50_head_atom *);
 
 struct nv50_head_func {
 	int (*view)(struct nv50_head *, struct nv50_head_atom *);
-- 
2.56.1

