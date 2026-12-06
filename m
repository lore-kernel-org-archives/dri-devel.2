Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290C3606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDNR7EVR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 702E310E8CF;
	Sun,  6 Dec 2026 08:32:06 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81B2B10E8C5
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:31:59 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-3869f03af6aso2866753eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796545919; x=1797150719; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aADMYOo+KGHRU0GFjR4bkeK6/VG+tDxbLGlQFctDY8Y=;
 b=kDNR7EVRU/WyGwiAK0G/IJk2O76QXnW70N1bZXX7S5YBHcOyRBqmHRVWUmlK+fdwG5
 7FYNVuE0rYrGcl1GYwEpw8Y+os4RqtfPrJXgpqljbMdvMMp9JF6S2TLjBVOhYBTLWlyG
 vUpobr9yxh6gHG5hzKfcWFNF3SNN9ENktsiN5ney8I/vCVguXe5ZUM496TRr7QIz61Az
 Ujjv8vo/4847GYLUQVw6W0iG9TNf6N54u7B9e1tgYyzu5nqvVL9cs7V1GpVc1eHy0Z6T
 nKpkcySc1hBu/RQq34g7k6IVv4JXJh1SYGtmDGNRgh1wWGtnBRO6gfQqO/m1k/y95/MP
 d02A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796545919; x=1797150719;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aADMYOo+KGHRU0GFjR4bkeK6/VG+tDxbLGlQFctDY8Y=;
 b=K7rpCbXT68R0hafrbKTvF0cBCoHNGZBMc0JKJDeVhnaVPMPAEsVQEcHTDqXLTGKJGK
 gKia6CSDntN1cxZIuCgF3P/F/Nqd6AcUD/5qSC97Es/q0Ryye/Y+QOpx2aFY1I98Kljf
 E34m10LwhM6zYmw7Ol4nyGXQUGKEdjDNKm0zaT5gUKEwv81G3s61WZF4lkjPbJwwJdBE
 sHoEDplG25l4amMmqKVPDY31N/PYNxSPYsd+CTwLjuu9xHINrOrqQTUKSfiqTAa0uC7c
 1vS+vdv7sA4frnDDBVFDmUseJepfRHDGcr6O4DSGBppnTL5OqyMU8FP+k1mE6xv9nxHC
 pteQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHPCAK8CVjbf22jotPeMSlIr+WQk6iAhL0MqyR7UzIJaCy1+Samsi1VrP2BSPz+pDK86V7WDhsAAE4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFu9qswfVr1AorvQJly9APfPbz6Q0ByIHon1sZdVvxnHy+FwRND
 RcEW5PJFSWr23/Qki4cjMl5PkYpgyofiVrHmKCU4Q8oFHF5DpdcJoFn1
X-Gm-Gg: AZFdTZf6kanYKhhPRxk+bZhQ4l3n39nQmdIbyCxUS9FfifsZDcSJlMd3Eu7eEyb+7w8
 5PM12xD/av+iQztVd8FSaFdFR6D2vhh2+4aCA82JDWBQGThDysZjUhlGp543nlRyQRcPc+/YNtT
 FkjS5D83cnCvw2X3+k/XTFIrVTzqPPI4UVuXhI0JlB5j8kYpQAwzz3Dp1NkWtVsulbh3c71dtE/
 kkEEdvLfO9Y4Kl5wnDxnoN4rPHsgeimudLyyf/gXT7Azqk30zY0HOc60V6/Kn8Qydk6mPM3LSiO
 mdx+JH5kKXirdm9TgxZwDZ/7QsIsUhGDCf/z2YMPJKr/b8cxDBJ8wlWBQf5wugdNKKuPN3Sihkw
 hNxm0eu87OAhEmfm9QCGrjrnx6qFtqmPZ17YHu0IU/QJ058RLcFrNncwEn3ybrRbXLRM1Js1bDz
 0EwWKrHEtbdr9y3LR7LpV0pwWocrHhCZpykI5wra6RkgMGRtDqxKbnPNYGvHJ6Ky23Qhns4vDub
 eq7D9JufEDhdWiuZQEeE5OcnHteZu/uJY/qhVj3RwTkASW/EHZwJhfIBKTt5oKZxReCPU7+jUTe
 PNbbuiZvGtFTxmuBYWPWQTGlrcu9XAGNKKWjxA==
X-Received: by 2002:a05:7300:d516:b0:385:2ea8:aac7 with SMTP id
 5a478bee46e88-38742dd6f90mr14928980eec.23.1796545918659; 
 Sun, 06 Dec 2026 00:31:58 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:31:58 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v2 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Sun,  6 Dec 2026 05:31:34 -0300
Message-ID: <20261206083134.6503-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-1-muniquefeitoz4@gmail.com>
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
initialize timestamping constants, and enable vblank state.

This prevents non-modeset atomic commits (such as
drm_mode_gamma_set_ioctl() from plymouthd) before the first modeset
from seeing adjusted_mode.crtc_clock == 0 and triggering dotclock = 0
errors, drm_vblank.c warnings, and vblank refcount mismatches.

Tested on NVIDIA GF108 (Fermi, dispnv50).

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..671a77166abdd5 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -2685,6 +2685,50 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static void
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh)
+{
+	struct drm_display_mode *mode = &armh->state.mode;
+	struct nvif_head_state hw;
+	u16 hsync_start, hsync_end, vsync_start, vsync_end;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return;
+
+	if (!hw.htotal || !hw.vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
+	    hw.hblanke + 1 >= hw.htotal || hw.vblanke + 1 >= hw.vtotal)
+		return;
+
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = hw.vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > hw.vtotal)
+		return;
+
+	mode->hdisplay = hw.hblanks - hw.hblanke;
+	mode->hsync_start = hsync_start;
+	mode->hsync_end = hsync_end;
+	mode->htotal = hw.htotal;
+
+	mode->vdisplay = hw.vblanks - hw.vblanke;
+	mode->vsync_start = vsync_start;
+	mode->vsync_end = vsync_end;
+	mode->vtotal = hw.vtotal;
+
+	mode->clock = DIV_ROUND_CLOSEST(hw.hz, 1000);
+	mode->type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(mode);
+	drm_mode_set_crtcinfo(mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+	drm_mode_copy(&armh->state.adjusted_mode, mode);
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2751,6 +2795,7 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	armh->state.connector_mask = drm_connector_mask(conn);
 	armh->state.active = true;
 	armh->state.enable = true;
+	nv50_head_read_hw_mode(crtc, armh);
 	pm_runtime_get_noresume(dev->dev);
 
 	outp->crtc = crtc;
-- 
2.56.1

