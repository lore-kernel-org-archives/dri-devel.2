Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47F9606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QySDuE9r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12AA710F632;
	Tue, 22 Dec 2026 08:35:22 +0000 (UTC)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com
 [209.85.208.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8381E10E421
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:28 +0000 (UTC)
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-6ba12b00c76so218999a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897147; cv=none;
 d=google.com; s=arc-20260327;
 b=mDskWL5uj4cUtNqPArcNUCPJtcUGMQQoOrW2xNzK99GDfoXT2FB5Fz1L414AGgbRtn
 JhRuc74fYY3yh9+fgC1/9tp7EwG+m8PrrV3D4BPUme04/YrN6gscm0Umb66Msv7tH539
 zo/dcXZ8e9rSOP8Qe16sl7mo6sVjw3ZCPs4I9I1fNMhSH3Sdo2tJZXnsNP+8+uZGf7yh
 MXqrcGs9jQaDDuxdqX6EFqiBgqkWiwUiRS+l6kg+CGw4yK4TdiceUBVF2ErcRqm5C27E
 QyO5bV8CBulFEOezCychzH+6jhm+yNN0C5M8+ljF2WwDYKnav5TVaSoEFPDzW5yBnbJY
 tu/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=JM4vasiPCPdpzDIiElO6lNoBtGGBCPDYFOnQpfFgIVM=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=HeC6q45VpatV9Q6g3cKQ5W8Zig1AUBrn2z9/S4kNrDYpKmQbJc9v0nI+V6NuOiNOGx
 zN026QWYOGxYu+ON+qYHVA3wHm4d6VyYJktyFpNIw/Zg7l5azNbzfVqZaZyPFGyzYJoo
 kwgpPJCtV8WCMBILYCDem2U89WtPVCa8Wnk1rotNfLqJKH89B/MODtXdgh3LO9C1iFWA
 oM+2SPicQ+jwCDgfaacagq1LyfdqZvOcG1osa7341aEW3RDfXce8zTm6W6Bl73bUskQ7
 wErW1HW7dARUH5sYl4ugO6f8YmSsuCGnFO50rCodVj0GLYnroNJolKFiSMC995YOCQou
 ej/g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897147; x=1798501947; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JM4vasiPCPdpzDIiElO6lNoBtGGBCPDYFOnQpfFgIVM=;
 b=QySDuE9roI6iEoy6rELGpmjkMkut5THJII2dhdxuz/eHzOBH63vtUNPmwiY9nDjwBz
 n29J4UI+rSSC2VdQ4LfSrX7rnYPKSqQVrbIvV590sFq5kvgLCf6dt7oUvmTNCPchKFjE
 GHs0Tb+VyDWKCK0kk4mF1eYukGqOu+8eH2CL4qol0glSQlP3iBmf9wHMbuYkE6dmRntJ
 OLycOKR2HsTbLxWWi5UdZ3kYTq1HOqZFlmmVpETRF/oXV6FeiUoULTRV0TwzpZe1qRTI
 15Q+XVWovkh3jlF6f4k28rXLGnKBanNg8krw5O720uiLKWZGgHFdNoI1XJbr615KyPyo
 U1Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897147; x=1798501947;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JM4vasiPCPdpzDIiElO6lNoBtGGBCPDYFOnQpfFgIVM=;
 b=FggHNc+qvWAeNDlyLrdco8NXhXuh6IAfDE5I8oB5wzICmYMIQyrSBU7PzGWTl0IrEz
 mpZMtI1uEHMmhhsQ/NfKJOyiXPY7k2lT2AwUbfHvx9dDraRKaT+0v2S0dc7xlfm5HlOr
 82cm58vByQyN6QQ039fGqPNOph/0poTdgIshCksv9LmYny5sHfMtqierv/vpm7mgBpBD
 Q1srVKRhKdpMlfKdQML7NO76jKgS7VVbgJ3Dzq074jmBd99n1OS7+tx6dnZH9PzBoX4t
 iXC+YIUokYb8xxw1w9Vj3EyK/IGT85Mxu2aU+OFMPBz6cxc1qGhf17ZWcIStOALQVPEs
 y0Og==
X-Gm-Message-State: AB4q+uFyOhupKY/H9gdceEILVjaz0qlUPCKQFP1n6ILj5PZ0OkR9LsRH
 wf40nXo2WJC5bTlHmqzEmofZCCgi8D5jYY72AUgBzQhN0ZyIBCdW8jqiJ50FHaEkemFyRWB7Gif
 vzdXXWNJQpfQY+H+rxjbSFcUnlIlc6tcLBQ==
X-Gm-Gg: AZFdTZemNG0Wqhk2E2+RggI38T2my+AueUf4Dn4RuDZKZ+IdUGVSsduK0GtOAka5jDA
 qVP75ApfZljNlExOGd7GQPQq0GA4xsvWqJxQi/coA5hdK7UT9hCcS6EU3t2qOtfVbgMjjOk/JQ7
 rK/E04GxODWI1oZYDckrg4nxafoILN0EkdpXwN0X1I7KjxFn5jVYEa8HiOpwOBxRnxal8Yffqmd
 RPsxd0+VTJyytbmgc/IjY5SXLMAhtSKW1bVPc5F43N5bJd4tJnuOV0W7HNVBApOHQhh8U+Sj6l+
 m9vkcAsS3U9hmV17y6xEFKkansoTGiH1rvCzpWvPtveakpGI+ij2sQilaZyX2bfNv1KeZkQMTU5
 WyLhindC2DlYmYgS6454es8WSa7R3BIPy4VB7Tip8XNonQwoUK823p01K1xE=
X-Received: by 2002:a05:6402:909:b0:6c4:faf0:111c with SMTP id
 4fb4d7f45d1cf-6d2ff9c74demr112574a12.25.1797897146759; Mon, 21 Dec 2026
 15:52:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:25 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:25 -0800
X-Gm-Features: Aa3M54pWdNJVr6kPkL6My-1hGMbffHzCrXxxAMRdU2O7bqwtq7yPdE2vDdBv_6w
Message-ID: <CAG_2M58rMhHZRg3Jf1Bt=cib_N4C6NXZEb1yhJJZpY1O60M6uQ@mail.gmail.com>
Subject: [RFC PATCH 11/13] drm/nouveau/mmu: invalidate all GK107 GPU
 translations after resume
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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

Queue a global page-directory invalidation after VRAM restoration and
pending mapping writes on GK107.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../gpu/drm/nouveau/include/nvkm/subdev/mmu.h |  1 +
 drivers/gpu/drm/nouveau/nouveau_drm.c         | 19 ++++++++++++++++--
 .../drm/nouveau/nvkm/subdev/mmu/vmmgf100.c    | 20 +++++++++++++++++++
 3 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
b/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
index abcb0db..06c4678 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
@@ -157,6 +157,7 @@ int nv44_mmu_new(struct nvkm_device *, enum
nvkm_subdev_type, int inst, struct n
 int nv50_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
 int g84_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
 int mcp77_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
+int gf100_mmu_invalidate_all(struct nvkm_mmu *);
 int gf100_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
 int gk104_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
 int gk20a_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_mmu **);
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 0796648..595e826 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -43,6 +43,8 @@
 #include <core/option.h>
 #include <core/pci.h>
 #include <core/tegra.h>
+#include <subdev/bar.h>
+#include <subdev/mmu.h>

 #include <nvif/driver.h>
 #include <nvif/fifo.h>
@@ -1104,10 +1106,23 @@ nouveau_pmops_resume(struct device *dev)
 	pci_set_master(pdev);

 	ret = nouveau_do_resume(drm, false);
-	if (!ret)
+	if (!ret) {
 		nouveau_bo_suspend_vram_restore(drm);
-	else
+		if (drm->nvkm->chipset == 0xe7) {
+			int invalidate;
+
+			/* Commit the final page-table writes before invalidating stale
translations. */
+			wmb();
+			nvkm_bar_flush(drm->nvkm->bar);
+			invalidate = gf100_mmu_invalidate_all(drm->nvkm->mmu);
+			if (invalidate)
+				NV_ERROR(drm, "GK107 resume MMU invalidate failed: %d\n", invalidate);
+			else
+				NV_INFO(drm, "GK107 resume MMU invalidate queued for all page
directories\n");
+		}
+	} else {
 		nouveau_bo_suspend_vram_discard(drm);
+	}

 	/* Monitors may have been connected / disconnected during suspend */
 	nouveau_display_hpd_resume(drm);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
index 5e857c0..86f3a32 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
@@ -224,6 +224,26 @@ gf100_vmm_invalidate(struct nvkm_vmm *vmm, u32 type)
 	mutex_unlock(&vmm->mmu->mutex);
 }

+int
+gf100_mmu_invalidate_all(struct nvkm_mmu *mmu)
+{
+	struct nvkm_device *device = mmu->subdev.device;
+	s64 taken;
+
+	mutex_lock(&mmu->mutex);
+	taken = nvkm_msec(device, 2000,
+		if (nvkm_rd32(device, 0x100c80) & 0x00ff0000)
+			break;
+	);
+	if (taken >= 0) {
+		/* Invalidate all pages of all page directories, including the hub
and GPCs. */
+		nvkm_wr32(device, 0x100cbc, 0x80000003);
+		taken = nvkm_wait_msec(device, 2000, 0x100c80, 0x00008000, 0x00008000);
+	}
+	mutex_unlock(&mmu->mutex);
+	return taken < 0 ? (int)taken : 0;
+}
+
 void
 gf100_vmm_flush(struct nvkm_vmm *vmm, int depth)
 {
-- 
2.55.0
