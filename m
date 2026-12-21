Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B24B606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sN6WcOg9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C4F410F623;
	Tue, 22 Dec 2026 08:35:22 +0000 (UTC)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com
 [209.85.208.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 117BA10EC72
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:25 +0000 (UTC)
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6cf0c1da5adso217076a12.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897143; cv=none;
 d=google.com; s=arc-20260327;
 b=Jnk9/1NUCe7bbIn2obVrttFGCpt9tH8r9CIueRnuE6ufULZGrLEe2wAAihPAi5r7VE
 dQO1BzPG12bI5Ao35WaFDexa39ztRL80hYm7gkD8EKW/WqLBjcyXRSGWVlQku3uZFg+l
 OuzkHOB+L2QvEI2HJKm6w1y+6b6toeTROojNM29dxIQ7Pv15//dg47xLePhZ/i+coLkH
 LiFPkRB0/WKaUr8QYr/WTAME/EMQ5H5bDYnWZM8W4WvHwDqZYwjsBJW6jNRuuN0Ftt1o
 ZC/zlvkcWAD09szlKzqP8SIuJPFLKR42UKHLDh961Gk7Tvod0f/mgRR6wKhSX0fo/MCi
 2Dhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=dDo5Qfmno9osWcFgVF1jh44QWBYZk6S31wgJoNiSW3Y=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=Z087NVjSuUYczl0pkq9P0oSip9DmMK2GDTIiu2nqYkmIB5y7EzhTowA7Zp/ECCJiBH
 z4B9a7mFkbLHCUb/CL4S6ebZ55B7OWJ9TB3cBnRKzrgiG73JPfsbwe82un/XzckugZur
 vWX9+P1cR55BxGdP0qVNL0er5K4iQA0plwYv3WxvECxLVvIqePgxdkqyoiiOrEgRYLlj
 7G44qanTwJl0NlEN4k+/X/noVblM/wN/BdOFDzyW29L/hWOcF0NcoIuCiVNA/0XQnWCc
 JWpR0ZlU27vudDZUeziybCHIyIMgEHVKUdxN3w14cmSctyDpyA8I73Beim8tl4vnQDEs
 35NQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897143; x=1798501943; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dDo5Qfmno9osWcFgVF1jh44QWBYZk6S31wgJoNiSW3Y=;
 b=sN6WcOg9/jeYfJnCWrGlu0ydtQFkcdXWHPcgrtPl/HAz9gDVIaV2y8CAvTIUKDpeUN
 fMo7VMJ+lh3jul6vTJssRBsKy1q6d8qF4P7q1VT7ycTItTRTQKdsR8sYtg++xqG3lE3W
 JQioT83yAUL/pq+jqJ+thvJIbU2OFiCl8PaOSu3aTnF6cKF2at0UTRi2tI4m7F2buAF7
 XgGYWhK5mhiP7h7+kcgFvsVraGYNcK9yW2CxXcU3mKU+u3fhr2UiWn7w7CyCI2qLTSIf
 qMJ61SNz1HCC+LPiwFtsp7yZj4mQAe9RIy3UK22CpCzo9zBXlY0D6O0MEPwKAHC3M6GI
 Xo3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897143; x=1798501943;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dDo5Qfmno9osWcFgVF1jh44QWBYZk6S31wgJoNiSW3Y=;
 b=liaawKJlJfUY+7/Rz7z93TzWUOxv4R/UWQRKFn/jcgFdxUqWd+GADbDecwwPT6Gw11
 FMCjIeQ4Xk8xRrwd1j25vinXTwOFxLBsxqTauLGZnZGuUBmkSj9m8TVk/jbw8LyN+gMA
 rG/5j+i+th/fjmig9ryMcqjtrs73yTeRoHgwe8lJqHsV+K0xF9+J1zZ+YuguhYg3uoG/
 D8DcAiEfWjbuPVvKnCXwMY9Z3Sv52z2M5vswkKf2OicmE8rxX+snS4oqBEp+DZza1zDB
 Dnoo49Rv3mEtFjDWLE3bwI6THkIXhFbi8HGVktQS86/zeL44rhhQKdWuKjQ18cBcUavw
 5stw==
X-Gm-Message-State: AB4q+uFaTsi6UQ0ZE8ipuc5FVEL1mrheUkM4QeR4F8vR7k10PrxdtcVb
 Rrz3V2K6JybAWxlLSGWI/S68dWTJVaYH7JUh5J9u9sowtL1k1G+pr3YJjoa2PFYiJTy2CY2ATV5
 tcvZvsE9TSyEXaF2e9kJEcMLSHDTrM+A=
X-Gm-Gg: AZFdTZeyhmBCjElS6zEu7CwDnTTOFufCst/4hZ22HfO8NU69hZQ3V11K5WgjlOw7rDP
 r7esoGIiwbPNWRFSNSObGm3AMVZHlQOw0IVxf24a5DHIqYjbvpMVzGI7LwhSNggzDTLL4B6k3gh
 Lz9+UXjeuI6NQazM8sQVM7MTQ6wEQzRGz5cnOH8udoJEEXQTb+5W38qIqVLypb3lVHIcxGl7TNp
 kF3bRx+p3+4GYVOaFNn8EVAUA3hvfBlakFeDnx3G4cudgUXIDR0hwOv01G7Kga37JIqDtGOvnDM
 rwkUlNEZerJbB8TIyLsBbJ16HKUhicud22/si9pZDtHY06J0nhrkBaevrjHvO5H5Lw43eJxh3at
 hAWlhZaBc+gaFIiN+xYYRDxvqWLAL6h8BZgupY0yd2k+f2o9r5KzHBpWuKb0/LcTzj56upf0mt0
 K8HauR
X-Received: by 2002:a05:6402:274a:b0:6c4:4db9:131f with SMTP id
 4fb4d7f45d1cf-6d2ff7d3f81mr115481a12.16.1797897143425; Mon, 21 Dec 2026
 15:52:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:22 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:22 -0800
X-Gm-Features: Aa3M54ruGGMmWnNmEMLJ9a8RSOHzW2S1nagwRqdR7UsOT7L-HfHwcVu9BBNOtKE
Message-ID: <CAG_2M5_B3vEh2q7zkWFmp6hvoSTT54Ocvh+ssGRZyEdMtJOA9Q@mail.gmail.com>
Subject: [RFC PATCH 09/13] drm/nouveau/bo: handle unavailable VRAM restore
 buffers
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

Handle unavailable buffers during the residency restoration pass.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c
b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 1bef7bb..96ebcef 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -911,10 +911,12 @@ nouveau_bo_suspend_restore_one(struct nouveau_bo *nvbo)
 	int ret;

 	dma_resv_assert_held(bo->base.resv);
-	if (bo->resource && bo->resource->mem_type == TTM_PL_VRAM)
+	if (!bo->resource)
+		return -ENODATA;
+	if (bo->resource->mem_type == TTM_PL_VRAM)
 		return 0;
 	if (bo->pin_count)
-		return -EBUSY;
+		return -EINVAL;

 	/* Preserve the old VRAM range and flags, but do not evict other
 	 * buffers if space is unavailable. The GART fallback is still valid.
-- 
2.55.0
