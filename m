Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BB1606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8Ad7/Yi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92B0410F829;
	Tue, 22 Dec 2026 08:35:34 +0000 (UTC)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com
 [209.85.208.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D657310EE28
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:29 +0000 (UTC)
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6d2903075dbso160526a12.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897148; cv=none;
 d=google.com; s=arc-20260327;
 b=Ro5FpLS8gcmt9vckNUFNBSLogx4FmRcKKM1+dBaGx5F1Iz/5GzO1svmngcA16mqqnF
 pcTDRFkQ2yhkSxjaeNW0CWgwfc+IcdIwElxz2uXDU7XHQauRc5zRLiaQoWJZIlylq44X
 bYD+gpZPGiZqnQ8CV3Cg5yVa1HxBk4rv554d876//60C5V0lgL2TQr0fj7Fm7EMxMzfs
 GcOrjhA3P1wgkeCXpOXOntDgMDeU3iMGL6vgH4U9SUWjIMKAtbzk1UWQZijliaPOMCVk
 XRDMJOMh279bA7eavfXar9uXkP5ao7bumOqS61FzkmY/hsltOFrFmVvzVyNqGzhlWlWE
 hNng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=LRFDFH9QHYrFMXz+yC46YSsmdha8B/kDGMhwghCuj8k=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=BMybmLV09Ualai+D0fC4vEIqB6yJrgGQB3tsj9MvHxyz/DVWtfMsXGb7YU23svu7tW
 77iyudxdEQuY2OHBp3D8CJ3PwFefQGKxa+wfqsZ9JvEyv7DsLt2o9aYnKWM4EEc8MSN2
 sclJGfJwf3BUNVP/rVZlzn4wzPUbUnlAJ3JwcCq5/XHytbIpzqcrmucRTsMpbEX70qz+
 uQBD8vc39N1e0H2CqbWzadW4WV3mJeRMk337TNitB3FOsTF/S0co3JOUBJOoe1PPPfI5
 IAvA9VG1z2jWhJoXkcRpA8MXfJWMwByx7ZEp1BXDiz90SkMdzmfNeJof39h5wWTbwcib
 XMcw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897148; x=1798501948; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LRFDFH9QHYrFMXz+yC46YSsmdha8B/kDGMhwghCuj8k=;
 b=p8Ad7/YiHMn9uzlzq4mBPLoYh4Hz7QXu778eivPK4FoVQsIrd8MIwqkB2TdTFuNOZE
 vyN1/uqw5CjVeegbapx+mN8AyKE4QB9u7DL0a4NjKDER/eAWBqN4pFfXEHGCzzqiwjRp
 ayJnKo+ORbdzxo7fqQWEk+Wnyy/yieqF/inSIBoN+hkKNPtwS5upI6kq27WAU8MFYdGk
 IbYufNy9o/NqvVVVNo4yFOUGdx20MAljauBMjiJzUTSfMyKm0GooKYbzCXzxbgr5l8NY
 UEErgd0epe9a4fkWTgICPPyw0ocHljctBuTRAH4JcnIFIo5FX1fp0K5FlKAPYO6VkoIu
 AWGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897148; x=1798501948;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LRFDFH9QHYrFMXz+yC46YSsmdha8B/kDGMhwghCuj8k=;
 b=k/tqY5eg1i/p+adoVmc2oVaCQboY2256NHhehWJkWS6OcUpS4I4hUvd4imC4Au6K9U
 vjc8MGpW/UQfx8gAJvTow+5p7JCtZV7MSczchSaiqHWMfegAR1QevEsiA8AzXeVUAffQ
 1QvEtbBKW1yhp+ca3C4qkpOwLMghBsJsgyxl/BVWluQXnONokvWASTFnNLFsucZ85jww
 OkS8vENUSftBmpscmJCmHDrU9P+c7rRxcIa2fIivtjoxNp3+EY5DS4jJzntLfbGaT+Vw
 KdCGxc6Rehn9P1YNKzH7NDPW2IYLFecXYMevZHgXiZ5YgrR/RUDVbQK44ctds8/aeFyw
 duUw==
X-Gm-Message-State: AB4q+uFf1MuiM853HdhBGiBryZuJGPP6nysAiB94K/BK4Tmk+v1kerIu
 zZdk1tiQ1ajabbqyEU65al7jb2imvzlA4U+IKtBib+EMikHOQDbn2NyUx9E7KeRNikpW8RFM5Lo
 Za1R+OV4svV3cCbB71aqcCTicO0XbEwY=
X-Gm-Gg: AZFdTZe98Gstb/60JqcJFDnRVcJ+1VkXjuaYDL6x1qHNEBwTtjinVc3GXiohIC54YAS
 DuXCp6QLFbNBFM1wvQyAFcyBclbHcrQ4rSmmRgNynmCEzs8bOd0yqyDZBSLC3me+w6ww2w/TC7Q
 j2uETTGSFLdRy4JTGMS1eFx7wURuOBe7ZQbDxdx+orp8+gKKbqHNMXiRB+YGnzbyUUZNwEMBnVL
 dMtW4x6OXLRiA7vfYC/crGRMZxn6ADviVyNaTNptuzSEmnkLck69iUlvALblUBREeWccY9R2Dza
 6fXnOIGUFBmtDcCZavRbKs9Ml5sO9YBoiOly37+G9HADQQW76P6ghsyG1YRNbAM7g/T2DrmAc5q
 zclVTh0DV6LXIRBPvMuXNOoMxtgTuoNjWwgWs/ARKmvLY/KHmBFrDBn/M6vY=
X-Received: by 2002:a05:6402:13d5:b0:6b7:1d67:eeec with SMTP id
 4fb4d7f45d1cf-6d2ff5e4c19mr119027a12.14.1797897148230; Mon, 21 Dec 2026
 15:52:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:27 -0800
X-Gm-Features: Aa3M54omrOYx7_Z66FsTzymb-Wd9byWA3-JCbsmUUwL5orCOtLGyozRshevC2Nw
Message-ID: <CAG_2M59y_0_ivKg+uGkH2co_0f3DFdBqEjAZ07Acrss6=Czysw@mail.gmail.com>
Subject: [RFC PATCH 12/13] drm/nouveau/ltc: arm GK107 L2 invalidation only for
 wake
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the resume-specific invalidation trigger to the actual system
resume path so normal initialization and runtime activity avoid this
extra operation.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_drm.c          |  9 +++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c | 12 ------------
 2 files changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 595e826..f8f9b83 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -44,6 +44,7 @@
 #include <core/pci.h>
 #include <core/tegra.h>
 #include <subdev/bar.h>
+#include <subdev/ltc.h>
 #include <subdev/mmu.h>

 #include <nvif/driver.h>
@@ -1105,7 +1106,15 @@ nouveau_pmops_resume(struct device *dev)
 	}
 	pci_set_master(pdev);

+	/* Arm invalidation only after the device has actually returned to D0. */
+	if (drm->nvkm->chipset == 0xe7 && drm->nvkm->ltc)
+		drm->nvkm->ltc->resume_invalidate = true;
 	ret = nouveau_do_resume(drm, false);
+	if (drm->nvkm->chipset == 0xe7 && drm->nvkm->ltc) {
+		if (!ret && drm->nvkm->ltc->resume_invalidate)
+			NV_WARN(drm, "GK107 resume L2 invalidate was not executed\n");
+		drm->nvkm->ltc->resume_invalidate = false;
+	}
 	if (!ret) {
 		nouveau_bo_suspend_vram_restore(drm);
 		if (drm->nvkm->chipset == 0xe7) {
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
index 74d6014..edac464 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/base.c
@@ -116,17 +116,6 @@ nvkm_ltc_init(struct nvkm_subdev *subdev)
 	return 0;
 }

-static int
-nvkm_ltc_fini(struct nvkm_subdev *subdev, enum nvkm_suspend_state suspend)
-{
-	struct nvkm_ltc *ltc = nvkm_ltc(subdev);
-
-	if (subdev->device->chipset == 0xe7 && suspend == NVKM_SUSPEND &&
-	    subdev->use.enabled)
-		ltc->resume_invalidate = true;
-	return 0;
-}
-
 static void *
 nvkm_ltc_dtor(struct nvkm_subdev *subdev)
 {
@@ -141,7 +130,6 @@ nvkm_ltc = {
 	.dtor = nvkm_ltc_dtor,
 	.oneinit = nvkm_ltc_oneinit,
 	.init = nvkm_ltc_init,
-	.fini = nvkm_ltc_fini,
 	.intr = nvkm_ltc_intr,
 };

-- 
2.55.0
