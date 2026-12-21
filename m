Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C72606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nV+EDipW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A06E610F7D5;
	Tue, 22 Dec 2026 08:35:27 +0000 (UTC)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com
 [209.85.208.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D94710E3E9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:32 +0000 (UTC)
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1cbso1049556a12.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897151; cv=none;
 d=google.com; s=arc-20260327;
 b=eB/sa9WqeLEItXM8cNveRr5mUhW2GrD+eRBjeGleADN2KCAOdS8GTbEnVqQxGw4rbZ
 kNrGFE4CXoUPoOelvfNa9/YGC+oe77QPJskiV88yHaKMibM3K1rhRmt3ReeHVRpphKZo
 V1JWFDYEzIJi1XiIjYTTFHcKKBhVzcAjgfFDi0IeEkfUkwrD8d+jDLVqSFulYaOb50k5
 PTuP84PyTynp3G9Kr0yWp4dtaP46CEevjD4ADA+DgpauawzLAVa6NQ0QtRQvGRGfTHim
 hEhczGzfX+yi7ksw/mJ0JgG+F0XxQcF4JZIqDkI4nk0MSXuCC+9Qm+jHj7jV13J5aoeK
 6tfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=qWidOXj6UlqaZKL9pS4hhKH+alpDOex6Kp164Y2MBFs=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=bzC+tkcPmttemtcKb/wtjW+nzG3+APxHW5is55qa7t7rcbf09OyXer1Nz/Lbj09eqc
 S4MO5kQv+mSfTFVOvzua6mDwSTb286WcGI8rxE+lVaI8XjOT1PHH2EvpqWMjklMXLtQP
 Ui+HSEtH3Aq0IbqJUlWtFSYEQxntr4FKmBwRllRZcJ8FHNKHWbuKAx48DDGHWKPQ6oa1
 zmOaaH47CIdlGoqyYQNoxzGJ8Y53RIgjmiY7BqcUmLi2s9b5KKTXMBJ4BKmSTdntwm/d
 B+1d/TRQEUNSkjiYKG1IarBRrWTjRhRY5Za2SsSF5gbYH5WAZ5YZa3SVdm/dlCTIQ1HJ
 K3bA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897151; x=1798501951; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qWidOXj6UlqaZKL9pS4hhKH+alpDOex6Kp164Y2MBFs=;
 b=nV+EDipW9GmKG2ZqD6QuEmi6aubNDOJcUcPa7Bfv3BpYVr6CsWvfyhqy+60VSviVUs
 fWmEIPpbgrpzxGEfMXZ09RarmqQ1mwzRjK+AHSXifiZWUwq7cq1o2rmHC3k8uMiwTXIQ
 0Yd9MOmHJ10v5kmFHlV5bLkHIst7VuCKmBaZZMz5OXwV76MT7PKcxdA1b1uazJxvET2w
 6AXJHf/VfZM7cbif4rYdn52PYxhOCLjmoI1tBvphVkuppsyIpH+3a10OhniCRuk9tbtj
 mgOsTVoWDbc3/ohxBMOni4oUk1zX91oV1tC1t6WOLPNZOnqv+hDSYJd9Ch5SIfD/zra2
 1SzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897151; x=1798501951;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qWidOXj6UlqaZKL9pS4hhKH+alpDOex6Kp164Y2MBFs=;
 b=hJN227UYq2LqNxYyBCYdO6NvQAICjPnR8rd1DKBi6wUWypsqaeNRN9WAnTXBOXo+eJ
 vad+bnj9QorpKm/0TAeHdL1HQUxWqTZuX2lZjXWtec8UqA0CNAuVQJcn3H/kQ80IDLBU
 ERP54kmtIxgpIKsZAFnx5elBlgL5OlUkZuwMbjVuO+KzUtHxO6qorH0Xd3g/HnpXmEpz
 F7OPZxIZYkWaho81dd+8ZEDxBqgKWLH2M0FvxNWXTeChHN3s8EjiqlWTVFOi14LE2yk+
 kM7rCeOFcvrhigv9BJAHNLmcd8JxoGm4QY44Ihy1DghrvcOf3tDo1KPZ5rf3/IbWQIAG
 MY6A==
X-Gm-Message-State: AB4q+uF589vQ/U0xGhMv/coXkknrcWe+R8xNrFLZSIHMAaymAXRYB6F8
 OYCYiCBTZAyAfSmLJKWxDhCxSaae8P5wwNpmhmcxVreDKcGFirGDD6G46hy/mruwPNk+Ey7oZJ9
 wRJVdi0HXGXDjTMvFmhb/Gopy4XHbwmA=
X-Gm-Gg: AZFdTZcFTEQw6BIktW8IXmGk0zGqtPCOGXrAXZXLMh/+e4MLOPClzHpbMqyTP67fXvF
 E8RTK93uVCpqAt2bbOK8ZtiwpuCBMZyNwfTDJ8xDCuawxNgTBHKoBDh0WGv78iPgZyYOaTbbfRL
 zQhE14t6UXJ6C2E1x9eYuBJ+11ZGg5DSdtVHCd0d9U+atU+nKJ6vk91xQTPkdoVeqrWHA4NDXfs
 NCI6AtkDlituhMMwGbSQAT5o5Dm8vuUrbe3g9y4ZQD9sOHROLihvUGh7BBCHAoc3RFyXktX4oAa
 hQJM8Vmek9cktP0u+e1xwhZyFjldKWSvEhrVIz56+aBfd8jMsPF02ReurJTYCqAy3COJeL04je6
 7XigGWPdDJ588wcMFryvM4v/vjdzaZnW35b4ieKTpAtlQVfuruR/z7JiJY9UXRPOK+ERxeR+P3y
 RkvxJj
X-Received: by 2002:a17:906:630c:b0:c59:a638:775b with SMTP id
 a640c23a62f3a-c59e126d839mr90325666b.8.1797897150566; Mon, 21 Dec 2026
 15:52:30 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:29 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:29 -0800
X-Gm-Features: Aa3M54p101f9g4aA_JIn2u61lPWRyCgvHMlFyEd9RJyvH2Ux-VLQmz00aPKSOgA
Message-ID: <CAG_2M58H1gigS19FaVGepLFrMsNRa6y4nHBzCfNgZEB2nNkXGg@mail.gmail.com>
Subject: [RFC PATCH 13/13] drm/nouveau: flush and invalidate GK107 L2 after
 VRAM restoration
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

Drain kernel channels, flush BAR writes and synchronize the L2 cache
after VRAM migration. Flush dirty contents before invalidation and
queue the global translation invalidation. On the tested
MacBookPro10,1, the cumulative series including this change produced
two consecutive clear suspend-to-idle resumes.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../gpu/drm/nouveau/include/nvkm/subdev/ltc.h |  1 +
 drivers/gpu/drm/nouveau/nouveau_drm.c         | 13 +++++-
 .../gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c   | 41 ++++++++++++++-----
 3 files changed, 44 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
b/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
index 370672f..3b6969e 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/ltc.h
@@ -37,6 +37,7 @@ int nvkm_ltc_zbc_stencil_get(struct nvkm_ltc *, int
index, const u32);

 void nvkm_ltc_invalidate(struct nvkm_ltc *);
 void nvkm_ltc_flush(struct nvkm_ltc *);
+void gf100_ltc_resume_sync(struct nvkm_ltc *);

 int gf100_ltc_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_ltc **);
 int gk104_ltc_new(struct nvkm_device *, enum nvkm_subdev_type, int
inst, struct nvkm_ltc **);
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index f8f9b83..2c58019 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -1118,12 +1118,23 @@ nouveau_pmops_resume(struct device *dev)
 	if (!ret) {
 		nouveau_bo_suspend_vram_restore(drm);
 		if (drm->nvkm->chipset == 0xe7) {
-			int invalidate;
+			int idle, invalidate;
+
+			/* Serialize with kernel buffer copies and drain both kernel channels. */
+			mutex_lock(&drm->client.mutex);
+			idle = nouveau_channel_idle(drm->cechan);
+			if (!idle)
+				idle = nouveau_channel_idle(drm->channel);

 			/* Commit the final page-table writes before invalidating stale
translations. */
 			wmb();
 			nvkm_bar_flush(drm->nvkm->bar);
+			if (idle)
+				NV_ERROR(drm, "GK107 resume final L2 synchronization skipped:
channel idle failed: %d\n", idle);
+			else if (drm->nvkm->ltc)
+				gf100_ltc_resume_sync(drm->nvkm->ltc);
 			invalidate = gf100_mmu_invalidate_all(drm->nvkm->mmu);
+			mutex_unlock(&drm->client.mutex);
 			if (invalidate)
 				NV_ERROR(drm, "GK107 resume MMU invalidate failed: %d\n", invalidate);
 			else
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
index c824fb3..5a76c50 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/ltc/gf100.c
@@ -122,14 +122,19 @@ gf100_ltc_intr(struct nvkm_ltc *ltc)
 	}
 }

-void
-gf100_ltc_invalidate(struct nvkm_ltc *ltc)
+static s64
+gf100_ltc_cache_op(struct nvkm_ltc *ltc, u32 reg)
 {
 	struct nvkm_device *device = ltc->subdev.device;
-	s64 taken;

-	nvkm_wr32(device, 0x70004, 0x00000001);
-	taken = nvkm_wait_msec(device, 2000, 0x70004, 0x00000003, 0x00000000);
+	nvkm_wr32(device, reg, 0x00000001);
+	return nvkm_wait_msec(device, 2000, reg, 0x00000003, 0x00000000);
+}
+
+void
+gf100_ltc_invalidate(struct nvkm_ltc *ltc)
+{
+	s64 taken = gf100_ltc_cache_op(ltc, 0x70004);

 	if (ltc->resume_invalidate) {
 		if (taken < 0)
@@ -144,16 +149,32 @@ gf100_ltc_invalidate(struct nvkm_ltc *ltc)
 void
 gf100_ltc_flush(struct nvkm_ltc *ltc)
 {
-	struct nvkm_device *device = ltc->subdev.device;
-	s64 taken;
-
-	nvkm_wr32(device, 0x70010, 0x00000001);
-	taken = nvkm_wait_msec(device, 2000, 0x70010, 0x00000003, 0x00000000);
+	s64 taken = gf100_ltc_cache_op(ltc, 0x70010);

 	if (taken > 0)
 		nvkm_debug(&ltc->subdev, "LTC flush took %lld ns\n", taken);
 }

+void
+gf100_ltc_resume_sync(struct nvkm_ltc *ltc)
+{
+	s64 taken;
+
+	/* Preserve anything written by VRAM restoration before dropping
cache lines. */
+	taken = gf100_ltc_cache_op(ltc, 0x70010);
+	if (taken < 0) {
+		nvkm_error(&ltc->subdev, "GK107 resume final L2 flush failed: %lld;
invalidate skipped\n", taken);
+		return;
+	}
+	nvkm_info(&ltc->subdev, "GK107 resume final L2 flush completed in
%lld ns\n", taken);
+
+	taken = gf100_ltc_cache_op(ltc, 0x70004);
+	if (taken < 0)
+		nvkm_error(&ltc->subdev, "GK107 resume final L2 invalidate failed:
%lld\n", taken);
+	else
+		nvkm_info(&ltc->subdev, "GK107 resume final L2 invalidate completed
in %lld ns\n", taken);
+}
+
 /* TODO: Figure out tag memory details and drop the over-cautious allocation.
  */
 int
-- 
2.55.0
