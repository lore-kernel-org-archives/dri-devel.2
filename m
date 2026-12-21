Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B159606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApNsA+AZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FAF910F6E2;
	Tue, 22 Dec 2026 08:35:22 +0000 (UTC)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com
 [209.85.208.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B13710E3E9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:51:59 +0000 (UTC)
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6b7ddb99db4so239958a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897118; cv=none;
 d=google.com; s=arc-20260327;
 b=s5XgOlVLlzyHFCXD8KdmIzRHZT9QSexcgHP99he90Vq4lxbxafSOvvIJWcA+ISpcYM
 inPqonzQUHxEptBAxKiNG61uGmr/pmC9DFEMvBAlKxg+DB5+k5NAHVi+3bMphYp+bHi3
 NO6iwO3Ti0MciO9JaW9RqN4//F1KEtQGQFXXjzxRbHuBpORbL5TG8Kfv+k+MfoctuARI
 0iuX+S1NGR+/UHG26PXOlucgCFV/CWhEiq+POBsPlutsWXWVwW42yzr5l3fwnPRnJrX1
 A3HbjUCLeKfVFd8kCwEEzX93c8v2HrDbHo2eDlrv2o+GcufAQSeDz2PR9WHeR+84rrr9
 xDuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=mDSBpwuhR5Yi//0fJGv0iaL6q1U86o16HTsmyHx0l90=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=MX3tc9AjnKfIHuVa2Z0zdQpP9xYm+I3CmbE38Iuq4v8MM27csFNWmcHRTOdSbacHg7
 7fZGdFldOld5LMnsAIf2pltWwR248SA/Xp7WI6AHtL+E4vTaTpbsAdBtA28prM2m/7H/
 JnoPeDrHuqkS60nnVyNEQveMDnPGncMQ/F+UtUrJB5YlJ3CyFASQCot4BvBCjdQ/h8vC
 1JWK25SDUY5EO5bKEt4llZrDrA/zlGNe9sBojWbbVYHBNLnta7RlY2uSFCGxxPVSg+xV
 piDnKEfoKDNSCWNrNxkKaKpRXM7cXIzeGLXSeDZFPzEr/OlP8uVJ4+k+a01FOaQ1FEkQ
 oQtA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897118; x=1798501918; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mDSBpwuhR5Yi//0fJGv0iaL6q1U86o16HTsmyHx0l90=;
 b=ApNsA+AZtUlcpmVt9j3QLnO5tozx6H+1tJyK+WOtZGhruPuCxA0VkKDVfqYQH8V6t/
 9VaE/yO2E7u84DYwnBo4wAkNXNgyjAApZM+BNNHb14pgBX6p8fK/0pbU053F84QQVs8H
 llXh3HeuEitR0a6IGSEAroLnYFiqSRT+Ix7Dl53Ikan5S2axLuGs/vvhMSC6s4QbfNKG
 yxtQ2vI37E/fz/+8fzygLgFvTeWtAAMKbV7Jhb9jNNPBC2FurTTkTFu1rcFCnsSrXi1Y
 UxABwj6jlLMdkmsoxKQPFdeg/f4h4QgaX1EJDxa+BJEl94AG7YLjyNp8f/TCcWrMsgAg
 smag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897118; x=1798501918;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mDSBpwuhR5Yi//0fJGv0iaL6q1U86o16HTsmyHx0l90=;
 b=Mj0kOWOoE616EQ6QLzu9ezoQkXWL5kJqOgnGGFXbIJFk9/sKe4o/TbXN9zMrcF+N3W
 RTms24TCiGQlAq9JTnmRitrzPjHowNlBHkuB7u9oulu5QwGcQ70U5ruHMJ+erjFp/8PW
 1YtW7ntJerYBV5ZhAjReNfljcgCc0FipFS8R0sHvMR1FXHdHFLKilDmcyyLXA73emqE4
 m6+wG1n2XExS6KIVyL5NWwpZOO0Uv8cPpOiv7bkftJGI2b+3etEmYOJbtg21gasQ7wMb
 6cy8SDr3rbHNISLTN/LGaZvaQe9bNTJp5wYbnpfBxRsD3+5Xv2qD3wCUotp03MQwq95P
 BRzw==
X-Gm-Message-State: AB4q+uFkBl0lTJohezBwqOhZif/evPPWFe6duNUknhew1clVyPiTawx7
 JD0jHA2ZfSUtLkDCnh+jzjRkaJeSBHIyuUQWWChlwgBMIF7HGRpAAs1LccZeyE/J2TEu16oD5Ct
 YSXb9lRLU8r75QbzzJhtN8Bhqt8LBGEbzdA==
X-Gm-Gg: AZFdTZe8kp7VMiQWHpXY7kQdaTvZQsQE3vbhzq8D5XG1Op4QiWyYf74CChIU5qlPWoF
 4GMvOfCv1TxQequyEuxW8iGCvQNpKktPUxYoXfE0TLL4DAabo/yJAwfm9tisWZSowcV8ADwGjTz
 jYG1eMz26fd1nzfepPPKyQUoat2XC9BreFdZGJ4W+wgqz2l5S5L9UTu03qvEAVG0kB/mJvh4G31
 rt7PqkJfrcVH7L/lFYTw5tSyvRkD96m1nCtE1QPUj9MY94I1aMz0mbjkv/wzLWQ3fslAZCOx3j9
 lIzAGv+b59bq53e7MyobqnAYIhP9cGy+RU+rANR1gu1q5mP/d5FYLoYZOknXnJG9toINg2pZ1Gc
 fOYskRS+GmzChh102K9RzGs3idqHNaHKfH8/A45CqETCmM0YxAWiA/wt1Q9GM
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6d2fed37720mr104314a12.15.1797897117653; Mon, 21 Dec 2026
 15:51:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:51:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:51:57 -0800
X-Gm-Features: Aa3M54qxE8I_OJIQNAk1igqEh2uczpM-vGf25UFVsYHmFV2Fmpft_VhsG3oUdpE
Message-ID: <CAG_2M5-uHSv08xvEatC2-LTQEuwVEXJbnEvmPOuc3zL098cCeg@mail.gmail.com>
Subject: [RFC PATCH 02/13] drm/nouveau: check VRAM evacuation and suspend
 errors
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

Check and propagate evacuation and runtime suspend failures. Add
instrumentation to identify failures in the suspend path during the
GK107 investigation.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_display.c     |  1 +
 drivers/gpu/drm/nouveau/nouveau_drm.c         | 22 ++++++++++++--
 .../drm/nouveau/nvkm/subdev/instmem/nv04.c    | 30 +++++++++++++++++--
 3 files changed, 49 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c
b/drivers/gpu/drm/nouveau/nouveau_display.c
index d71dcfc..d57a3c0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -773,6 +773,7 @@ nouveau_display_suspend(struct drm_device *dev,
bool runtime)
 			if (IS_ERR(disp->suspend)) {
 				int ret = PTR_ERR(disp->suspend);
 				disp->suspend = NULL;
+				drm_client_dev_resume(dev);
 				return ret;
 			}
 		}
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 2c7077a..faca4fd 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -945,6 +945,8 @@ nouveau_do_suspend(struct nouveau_drm *drm, bool runtime)
 {
 	struct drm_device *dev = drm->dev;
 	struct ttm_resource_manager *man;
+	bool gk107 = drm->client.device.info.chipset == 0xe7;
+	u64 vram_before = 0;
 	int ret;

 	nouveau_svm_suspend(drm);
@@ -955,13 +957,22 @@ nouveau_do_suspend(struct nouveau_drm *drm, bool runtime)
 		NV_DEBUG(drm, "suspending display...\n");
 		ret = nouveau_display_suspend(dev, runtime);
 		if (ret)
-			return ret;
+			goto fail_subsystems;
 	}

 	NV_DEBUG(drm, "evicting buffers...\n");

 	man = ttm_manager_type(&drm->ttm.bdev, TTM_PL_VRAM);
-	ttm_resource_manager_evict_all(&drm->ttm.bdev, man);
+	if (gk107)
+		vram_before = ttm_resource_manager_usage(man);
+	ret = ttm_resource_manager_evict_all(&drm->ttm.bdev, man);
+	if (gk107)
+		NV_INFO(drm, "GK107 suspend VRAM: before=%llu after=%llu eviction=%d\n",
+			vram_before, ttm_resource_manager_usage(man), ret);
+	if (ret) {
+		NV_ERROR(drm, "VRAM eviction failed during suspend: %d\n", ret);
+		goto fail_display;
+	}

 	NV_DEBUG(drm, "waiting for kernel channels to go idle...\n");
 	if (drm->cechan) {
@@ -1000,6 +1011,11 @@ fail_display:
 		NV_DEBUG(drm, "resuming display...\n");
 		nouveau_display_resume(dev, runtime);
 	}
+
+fail_subsystems:
+	nouveau_led_resume(dev);
+	nouveau_dmem_resume(drm);
+	nouveau_svm_resume(drm);
 	return ret;
 }

@@ -1171,6 +1187,8 @@ nouveau_pmops_runtime_suspend(struct device *dev)

 	nouveau_switcheroo_optimus_dsm();
 	ret = nouveau_do_suspend(drm, true);
+	if (ret)
+		return ret;
 	pci_save_state(pdev);
 	pci_disable_device(pdev);
 	pci_ignore_hotplug(pdev);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
index c6859a7..27444bf 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
@@ -159,30 +159,49 @@ void
 nv04_instmem_resume(struct nvkm_instmem *imem)
 {
 	struct nvkm_instobj *iobj;
+	unsigned int restored = 0;
+	u64 bytes = 0;

 	list_for_each_entry(iobj, &imem->boot, head) {
-		if (iobj->suspend)
+		if (iobj->suspend) {
+			bytes += nvkm_memory_size(&iobj->memory);
+			restored++;
 			nvkm_instobj_load(iobj);
+		}
 	}

 	nvkm_bar_bar2_init(imem->subdev.device);

 	list_for_each_entry(iobj, &imem->list, head) {
-		if (iobj->suspend)
+		if (iobj->suspend) {
+			bytes += nvkm_memory_size(&iobj->memory);
+			restored++;
 			nvkm_instobj_load(iobj);
+		}
 	}
+
+	if (imem->subdev.device->chipset == 0xe7)
+		nvkm_info(&imem->subdev, "GK107 resume: restored %u instance
objects (%llu bytes)\n",
+			  restored, bytes);
 }

 int
 nv04_instmem_suspend(struct nvkm_instmem *imem)
 {
 	struct nvkm_instobj *iobj;
+	unsigned int saved = 0, skipped = 0;
+	u64 bytes = 0, skipped_bytes = 0;

 	list_for_each_entry(iobj, &imem->list, head) {
 		if (iobj->preserve) {
 			int ret = nvkm_instobj_save(iobj);
 			if (ret)
 				return ret;
+			bytes += nvkm_memory_size(&iobj->memory);
+			saved++;
+		} else {
+			skipped_bytes += nvkm_memory_size(&iobj->memory);
+			skipped++;
 		}
 	}

@@ -192,8 +211,15 @@ nv04_instmem_suspend(struct nvkm_instmem *imem)
 		int ret = nvkm_instobj_save(iobj);
 		if (ret)
 			return ret;
+		bytes += nvkm_memory_size(&iobj->memory);
+		saved++;
 	}

+	if (imem->subdev.device->chipset == 0xe7)
+		nvkm_info(&imem->subdev,
+			  "GK107 suspend: saved %u instance objects (%llu bytes), skipped
%u (%llu bytes)\n",
+			  saved, bytes, skipped, skipped_bytes);
+
 	return 0;
 }

-- 
2.55.0
