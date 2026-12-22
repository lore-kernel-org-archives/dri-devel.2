Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B27606A33E
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N06u+4Q5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7556110FC7B;
	Tue, 22 Dec 2026 20:21:13 +0000 (UTC)
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com
 [209.85.128.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CC1A10FC67
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:49 +0000 (UTC)
Received: by mail-yw1-f170.google.com with SMTP id
 00721157ae682-8b8fcc245baso11605787b3.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970848; x=1798575648; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jILNGTegPoJ+pQ2Rqd1YwYtY7GjAfOCxLlXwJjxTgQA=;
 b=N06u+4Q5czwmCqbErmgPiD0aTi3UqiS3zrlQNpwVN/dgcTRaUtLSxT8p+cHmL3Lt2e
 IxCSAkoyHh3OxGKBiX3V24vAamSH2ZnE67fLzSxRkYCngIthkARe317+23iUtxYSW6WD
 RWzuVciBvdeiBQjNzfM3r2MEWbgrRBGI9W7BA/G+oQflSIZCSTM417ngkorQoExn/HB1
 +4MKd/Tix5ro/okDUr+pfnlgVmyoErWmo9XE13nxL4k8NrLMD8/wYDwLlUos2CUz+8GK
 yuGcq8JoVbZCs++l1g4wDYllIujRkhJ2RybEMBidEnGlF7ZEV604/AjCfoYW/9dlFxYR
 pitQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970848; x=1798575648;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jILNGTegPoJ+pQ2Rqd1YwYtY7GjAfOCxLlXwJjxTgQA=;
 b=LDonWf5s8Y7RzIp4lNYFBQK4VixnkD7foJPGfTuXg0WJn5aFd/uthnADE0i7VsP2mv
 RKAEg5CBT5DxZBgFYnZzntU325XzrcXeKDmctrVO6Yb0fDFygcEAl9Q6QdFsHalv2IjV
 Zl3Nu+B0bho21u1eNoi6q2Pv1rkqYeScaJA7yJ6EKVo7Og4dT2RpVn6tQFwn1q9ds8TC
 5yE5YDDZPsYb3fbM9BuVkaussIp31qHPt61EaM+pahKqkSy1ei4/kGf7CvcwUDjIGzsF
 nia2kVo7gihShrUwg7s7Svdv/mITOBmQEms87NI2q/TmEE/2+AmPQT75S2mnu0zSYnRf
 rpBA==
X-Gm-Message-State: AB4q+uHbCOO2VYoBU4xNGKwpJXhDYCLtoKuGXZ/8fwQJUtqOaDuOGoGV
 zT05L+lUHbttv89E6sPh6rWfE4l8MCqarbODBgU7y0CJNnMffFpdd/TG
X-Gm-Gg: AZFdTZfjMdUEoVFmd9DJb2nEWU138T161+iqLUpqhJnDluT89j2zpEB3U9+TLtFq2Me
 i0vajqYd4ISUuUYruW8zqxTHCZ5Yoj95soT7KTqpZkk8XxTcIsrbbdSfEBr5wQp1YulHQ9U9Gfn
 8jb03J/cHJgdhplcImfXSEMKEsXx7impl+jCX9x/cUUOE/8iKiPuJz3fISDNtrBPXkRGn8BI7XL
 c0mVLVsgcBtrhnZ87tUsxnfAynq5/JIDYAcBRpXSUtyG7zCnAxymXxZ07Bw9U2ip2wB41/G2x/M
 LZ02/EatkYby2xaMmCR06RtlQcWW46vNRUbLk0mAFoqa7V9X3twioMjddAGxYf9r8o/OAmoS8QB
 A+WKJg3oWW5LK5P2CT42jaWj+W19QR8M/1t+q/nJ6A9mPY/MI6i/lpZLerJ3qquu9yFdjyaLgmY
 jK1klmJ9ENl3nMG3XYsZqTCilwRQzMNO6KWSnSZETNQ11eektDUC8q0+XQBVgpGlsu6GavQQU0g
 9yKj+U/YOca/oSys2MnNspvBlb0mKNcBos3wVb7HbRc1ZAKcLXdr2JWheMmzJeHra7bjMQz9M7h
 vaSyu9xo4Mtc4pGSabwhQI8xuiuyk0dbX0r823fgE63ev38W7tgKvLXNRdiWRnbHtHYu6ShSedZ
 p6T+J2q2/8NSFjXIorpbnh4DGj/bGPntL8muNHpSwzJYdP0NTocFCO5E+pFjVR0A=
X-Received: by 2002:a05:690c:6f85:b0:8b7:ca68:899b with SMTP id
 00721157ae682-8b9192cf745mr13317957b3.56.1797970847941; 
 Tue, 22 Dec 2026 12:20:47 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2d3fdcesm52126317b3.4.2026.12.22.12.20.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:47 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:46 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:43 -0500
Subject: [PATCH 2/6] drm/radeon: reset the GPU when a lockup blocks
 suballocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-reset-v1-2-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5100; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=KHoXvu4u1C4jW6Q0CEACcM4O2/InOACHDL9PusZbyQA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs/iW7x00ZTgukNq3edWLZtroXbeRM1BUiI43/L3o
 rVyW9eLdUxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MAplq1j+E3e77sz9I+DTWZnRVfTxovlxeIqdnLWijmt+CW3uTfu1LvMPzP/tfb1Bf
 t9vqK3ePu9zsX1xd/k1r+13C6ectrzzrOEn12AA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the GPU hangs, the lockup work sets rdev->needs_reset and wakes
the fence queue. A waiter then returns -EDEADLK, and the ioctl that
caught it calls radeon_gpu_reset() after dropping exclusive_lock.

Before the conversion to the drm suballocation helper, radeon_sa_bo_new()
waited with radeon_fence_wait_any(), which returned -EDEADLK this way.
drm_suballoc_new() waits with dma_fence_wait_any_timeout() and
MAX_SCHEDULE_TIMEOUT instead, and that wait never sees needs_reset. A
hang that fills the IB pool therefore leaves every CS ioctl blocked
in radeon_ib_get() while holding exclusive_lock for reading, and the
GPU is never reset:

  radeon 0000:80:00.0: ring 0 stalled for more than 1049480msec
  radeon 0000:80:00.0: GPU lockup (current fence id 0x00000000000198d1 last fence id 0x00000000000198e1 on ring 0)
  INFO: task tex-miple:rcs0:7878 blocked for more than 368 seconds.
   dma_fence_wait_any_timeout+0x254/0x360
   drm_suballoc_insert+0x610/0x880 [drm_suballoc_helper]
   drm_suballoc_new+0xb4/0x7bc [drm_suballoc_helper]
   radeon_sa_bo_new+0x34/0x84 [radeon]
   radeon_ib_get+0x5c/0x10c [radeon]
   radeon_cs_ioctl+0x1ac/0xa20 [radeon]

Wait with drm_suballoc_insert_timeout() in steps of
RADEON_FENCE_JIFFIES_TIMEOUT, the period of the lockup check, and
return -EDEADLK once needs_reset is set, as before.

Fixes: 254986e324ad ("drm/radeon: Use the drm suballocation manager implementation.")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_ib.c        |  2 +-
 drivers/gpu/drm/radeon/radeon_object.h    |  3 ++-
 drivers/gpu/drm/radeon/radeon_sa.c        | 31 ++++++++++++++++++++++++++-----
 drivers/gpu/drm/radeon/radeon_semaphore.c |  2 +-
 4 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_ib.c b/drivers/gpu/drm/radeon/radeon_ib.c
index 1aa41cc3f991..09e4d8451f49 100644
--- a/drivers/gpu/drm/radeon/radeon_ib.c
+++ b/drivers/gpu/drm/radeon/radeon_ib.c
@@ -63,7 +63,7 @@ int radeon_ib_get(struct radeon_device *rdev, int ring,
 {
 	int r;
 
-	r = radeon_sa_bo_new(&rdev->ring_tmp_bo, &ib->sa_bo, size, 256);
+	r = radeon_sa_bo_new(rdev, &rdev->ring_tmp_bo, &ib->sa_bo, size, 256);
 	if (r) {
 		dev_err(rdev->dev, "failed to get a new IB (%d)\n", r);
 		return r;
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index d7bbb52db546..32b32e74b1dd 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -197,7 +197,8 @@ extern int radeon_sa_bo_manager_start(struct radeon_device *rdev,
 				      struct radeon_sa_manager *sa_manager);
 extern int radeon_sa_bo_manager_suspend(struct radeon_device *rdev,
 					struct radeon_sa_manager *sa_manager);
-extern int radeon_sa_bo_new(struct radeon_sa_manager *sa_manager,
+extern int radeon_sa_bo_new(struct radeon_device *rdev,
+			    struct radeon_sa_manager *sa_manager,
 			    struct drm_suballoc **sa_bo,
 			    unsigned int size, unsigned int align);
 extern void radeon_sa_bo_free(struct drm_suballoc **sa_bo,
diff --git a/drivers/gpu/drm/radeon/radeon_sa.c b/drivers/gpu/drm/radeon/radeon_sa.c
index 22dd8b445685..a4e22c3c0c98 100644
--- a/drivers/gpu/drm/radeon/radeon_sa.c
+++ b/drivers/gpu/drm/radeon/radeon_sa.c
@@ -118,16 +118,37 @@ int radeon_sa_bo_manager_suspend(struct radeon_device *rdev,
 	return r;
 }
 
-int radeon_sa_bo_new(struct radeon_sa_manager *sa_manager,
+int radeon_sa_bo_new(struct radeon_device *rdev,
+		     struct radeon_sa_manager *sa_manager,
 		     struct drm_suballoc **sa_bo,
 		     unsigned int size, unsigned int align)
 {
-	struct drm_suballoc *sa = drm_suballoc_new(&sa_manager->base, size,
-						   GFP_KERNEL, false, align);
+	struct drm_suballoc *sa;
+	int r;
 
-	if (IS_ERR(sa)) {
-		*sa_bo = NULL;
+	*sa_bo = NULL;
+
+	sa = drm_suballoc_alloc(GFP_KERNEL);
+	if (IS_ERR(sa))
 		return PTR_ERR(sa);
+
+	/*
+	 * After a GPU lockup the fences of earlier suballocations never
+	 * signal, so wait in steps and give up once the lockup check has
+	 * flagged a reset. The caller then resets the GPU on -EDEADLK.
+	 */
+	do {
+		r = drm_suballoc_insert_timeout(&sa_manager->base, sa, size,
+						false, align,
+						RADEON_FENCE_JIFFIES_TIMEOUT);
+	} while (r == -ETIMEDOUT && !rdev->needs_reset);
+
+	if (r == -ETIMEDOUT)
+		r = -EDEADLK;
+
+	if (r) {
+		drm_suballoc_free(sa, NULL);
+		return r;
 	}
 
 	*sa_bo = sa;
diff --git a/drivers/gpu/drm/radeon/radeon_semaphore.c b/drivers/gpu/drm/radeon/radeon_semaphore.c
index da0a0b28f2b8..743110624d09 100644
--- a/drivers/gpu/drm/radeon/radeon_semaphore.c
+++ b/drivers/gpu/drm/radeon/radeon_semaphore.c
@@ -40,7 +40,7 @@ int radeon_semaphore_create(struct radeon_device *rdev,
 	if (*semaphore == NULL) {
 		return -ENOMEM;
 	}
-	r = radeon_sa_bo_new(&rdev->ring_tmp_bo,
+	r = radeon_sa_bo_new(rdev, &rdev->ring_tmp_bo,
 			     &(*semaphore)->sa_bo, 8, 8);
 	if (r) {
 		kfree(*semaphore);

-- 
2.56.1

