Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9A1606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQJR2V0K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49EE510E35E;
	Sun,  6 Dec 2026 16:03:05 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2E7B10E9BE
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:02:58 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-386d1859e1cso2467516eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 08:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796572978; x=1797177778; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jrHxII+xmNOg/BToE4jhAAPbmpSiG3OgIpIApfEBI/s=;
 b=UQJR2V0KVi2O9aRNoUQ0mBwjrWARhG6yu7WiZhIXNMXWstJ5FTgUZ9Y5IQquvptKFS
 wgcMQBm4zsgB96b3BTQsePVxrqoBxTqkJ25aFbJET4Yh449Sn0Zg2kYKcrLnpy6RxShK
 j2fvYAhWgr10FtEBc8dDuRSJXH5qG17LEzWstSezF2JJDEkiacHJ5XHCYJqL3mZ4FZPs
 uI2H8pDbYg855SrsDVXBqgrNLP9Y/URpre1rsc67GgKXMh6d4NSJIDoC/a6SoxjYOXTb
 52LeA2MQZZODIv0UUPLVWjcOxub5MRmms8BmAM/hvQq2kcXnqjW5ONgGJg0+VM25P5Y6
 s+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796572978; x=1797177778;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jrHxII+xmNOg/BToE4jhAAPbmpSiG3OgIpIApfEBI/s=;
 b=TUiAUoY40tg63FGR6IkE2Ob1d8CyizIvGdpxQAIvoDjplG3yiY8vyv1wUlwdg3ib8z
 cnI6ucAY+BsPncOK5ELGTjAP/VAsvZu6S1iy9zaCkM/tAJMU9UJaY1mARgs20fpS8ziQ
 9mcWMWNnCRJC0wTNl9GX7q+TdsuMij+d+668xItiAQBa3FjgcE2aZ7JfOLyOogFSbP+L
 +c5O0sWoX51Z09Yu/9uBu+pG1IY0enSMFcKsiqyMfPcgmmUx6i0eZzujAUqPTh+0NnIO
 9ptbxJJpPWi3mL1Ru28Gx9A6Pd4R8pnon3CIPO9zPqN0n7Ya1oP8rMNebKTmn3O3Y/LN
 X3EA==
X-Forwarded-Encrypted: i=1;
 AL+hErEhZP6SFstS7CoH+CW6D0hJ/YqbQyvxsNqLnmRkSbs0I2yo4oq3o+mlTU+HW/m7KTpk5yhYFttdzQ4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG3Vi2WZ1Z5oUHrO2ifr/yX9IGptMiVrfU87wu6GNROJdJ8Q01x
 Ir14CCpvDu4kQIrzus3sdq8a/9U/vY+vVu5wlfaCBeAkZ+NBHWILnBaK
X-Gm-Gg: AZFdTZeP2Pq/JILT3mtJwLFhbGqM4CNKxMOtUwwN8V6UxEdGrxjN26grU6JsiwTuIb3
 SuvMzLtw/xRn5wwcNT09BAfzF5HXKqbGp1H6n8QposJEMm72jQf2aYOVxQSYjXT4dLz3D20m3p+
 8X+Kk9Z3jeUXU3epQy8r7BGPtyD5zT+XmfxqfH7oZhPAZ0RIzu7rCX1H8QiSVuGG/d+yf2q7Lxj
 K/DbCS+ldWLIc8ro+n9dkKQcsxK7cuLEn1Pjt7oGhm2oE32Fo5u74/iZsnVxuhYGV7iYmg/ZZy0
 2Cno6BgsxyRebd9V5Fe8mvdFsFkylyCpREOwthGiaDhJvxAPpWLDn/wQDypsEnYMdG0hGMsmD+L
 yX9gWiMGt71/La6uKoYBiOanbwTtCMW4xjO8/E3vcbtQj23Ctqf7bhAqs+5KxWYZPyQrL0SNYeP
 all3h1lehTlKb3oCyXwykxgo2fog5snNxcxbpM1rwKkttyQTlOHiHvJeJirFxpsEUn6hpuDPVr7
 mOh2aEloawhFGyVKW7gx8nEf+IgIKSGCMVSxj+3vH3vzkW+Hpb12S4FKCnwhtA3IwYzuB66+/u8
 oFF0geoGUiSX70y5C5EdtrAjkzEH1bP9Zv24ZA==
X-Received: by 2002:a05:7300:881c:b0:387:174a:3905 with SMTP id
 5a478bee46e88-38742cf7d3emr11698810eec.9.1796572977745; 
 Sun, 06 Dec 2026 08:02:57 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875207adecsm35775940eec.3.2026.12.06.08.02.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 08:02:57 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v3 2/2] drm/nouveau/dispnv50: read back hardware mode timings
 on probe
Date: Sun,  6 Dec 2026 13:02:45 -0300
Message-ID: <20261206160245.108965-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
 <20261206160245.108965-1-muniquefeitoz4@gmail.com>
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
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 66 +++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..3c4244571401d3 100644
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
@@ -2685,6 +2686,62 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static void
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh)
+{
+	struct drm_display_mode mode = { };
+	struct nvif_head_state hw;
+	u32 hsync_start, hsync_end, vsync_start, vsync_end;
+	u64 clock;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return;
+
+	if (!hw.htotal || !hw.vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
+	    hw.hblanks >= hw.htotal || hw.vblanks >= hw.vtotal ||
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
+	clock = DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
+	if (!clock || clock > INT_MAX)
+		return;
+
+	mode.hdisplay = hw.hblanks - hw.hblanke;
+	mode.hsync_start = hsync_start;
+	mode.hsync_end = hsync_end;
+	mode.htotal = hw.htotal;
+
+	mode.vdisplay = hw.vblanks - hw.vblanke;
+	mode.vsync_start = vsync_start;
+	mode.vsync_end = vsync_end;
+	mode.vtotal = hw.vtotal;
+
+	mode.clock = clock;
+	mode.type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(&mode);
+	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+
+	ret = drm_atomic_set_mode_for_crtc(&armh->state, &mode);
+	if (ret)
+		return;
+
+	armh->state.mode_changed = false;
+	drm_mode_copy(&armh->state.adjusted_mode, &mode);
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2749,9 +2806,12 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 
 	armh->state.encoder_mask = encoder_mask;
 	armh->state.connector_mask = drm_connector_mask(conn);
-	armh->state.active = true;
-	armh->state.enable = true;
-	pm_runtime_get_noresume(dev->dev);
+	if (!armh->state.active) {
+		nv50_head_read_hw_mode(crtc, armh);
+		armh->state.active = true;
+		armh->state.enable = true;
+		pm_runtime_get_noresume(dev->dev);
+	}
 
 	outp->crtc = crtc;
 	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, proto) | BIT(crtc->index);
-- 
2.56.1

