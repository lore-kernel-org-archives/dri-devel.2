Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776CF606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlxhOIs7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07E6811253C;
	Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC03310FC2F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:35:26 +0000 (UTC)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-ccca948203aso269524a12.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797330926; x=1797935726; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5NKmlR/3ynMg394UzmgG0s5I1TgUUbcZphoeaTAWnTk=;
 b=KlxhOIs7Q+HJ/pl+4wQ/oB5117N2+/5banPO4EScOLpzWpVlYcFFdvWR/Y4cBCLFwS
 BFA915CKj/1kXI5zwjFUYCcIfsBfK1p7jLEFOx8BX3c2pLbYx7HV/s+BdlYsHPDZ4DxC
 /THuWBZ5KGI6/fv5f2vs6qJu4U9TzDeCE5NXjYXcpIN2IfewfxI2EbkbhYHZfgpEPF0C
 LNG/n/HxYL53ILHB3vgJxjzg5bJ3qIU4fHHm+ul11F+BDagUrCLoHCcuU7JxfJ1NA8Ip
 wTw+zofwfj40Oxya7Qyahuey9q2lIo0pVLA5jGHqi3M4TebCxFfxw8HG78OjwmRTeFJZ
 i+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797330926; x=1797935726;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5NKmlR/3ynMg394UzmgG0s5I1TgUUbcZphoeaTAWnTk=;
 b=ZIMNqO0TjAjVbm1ad7IvLmNFEOG3csa3TpH2aDaEZ9/LbKJLwHk4yWYH6jJ1eFTnML
 YG5LnMBjsk9UFgJCnjgQKhLRQygJQjUnpIHsE8gPD3A4I1elQFC6lZYhEqDnDisOxRiO
 LVEns6mFrrp+QTqlY9SqwHu2bHkI7hIcRvsjYIL/qsxKO6HwNKsGfbptuT7Vi3Iu+vz5
 Ct52h6fSe02FGRJ3GM5NA78/XROHMOcwj/HHhn8fP7o8UR8XRDjOmK90Bpnz3Mt5ihRm
 TQJvYbknxU3SzCzGSTbH+uWcW0LJv9/0yew9DhywWboBvZ3lyo7DY75s0JF+kJmJkVAf
 sBwQ==
X-Gm-Message-State: AB4q+uEzmTGFMbVnJ/JzedIPURCPBFFfkULRrXf2aujFB5qKxQJnNqZu
 9sw8/FqSr+vGZg7FNUHWUNJKuwYzsmwZcJUpMvuUoJvIK+SOvQ/o1kpl
X-Gm-Gg: AZFdTZeAFEu7A9p46a5pmNy6OjPC0LgyCR2Q5yofZKmRAtcbCmzQCCu2pVmU2eUilma
 dL9ceB+41p3WYQeorCxQ8TXq67KHtWUslf4V8toWhm6D/wA/HT5VtqdQsDz/QwlnIkvY1QvDnvC
 FHNLKid6ZSjhNDp8y+c/YxKRGT2nkeQh1s8tjUeN6n9UIPOai785Otz46P8INVvLVLyyJGawjoI
 duiGRFexTuuZnOWBERinAbV6WZNVT3T+nELAS2omy4bLEz+dekFD1bwgriuecRVew3XW0qXxErD
 JWdJsD5VGnsVkPQ05868G23pSKuknOmUCWNa5eZb6WhpUI0ID4Ru8hAaCTsgGwS/H93qcTxEU/O
 cMa/GaJfyZOdFn7PFZhcl0mIx2TTTwjxH4oyufo0d5AcVxWVr9Wdk453qrbL/rwX0LgQOA2kJ7h
 0Y4d4Vl1o1Vlv0MCy3nB1iODKe863TshOPenJYbmeAXlWHIlfbUdMtQsCb67qscPqyyQ2pCjIh/
 kFaM6CpQBRfzMnBhXUs2sv57MOH7caoVEXL9dBmMI8xC+/f8IlJ8kydElOw9+VSvOrJ6TS14h7d
 3K4v6w5e+fr0jTvO6FLMunEFI8Icczo5GxwgHJRNvpQxRo2CjaVyLwY1PBrwzwGA7UYZRi1KWQz
 Z7Jg=
X-Received: by 2002:a05:6a20:10d6:b0:3fb:a69:848c with SMTP id
 adf61e73a8af0-427080e50b4mr1695452637.63.1797330926143; 
 Tue, 15 Dec 2026 02:35:26 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59e2adsm1583286b3a.48.2026.12.15.02.35.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 02:35:25 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] drm/syncobj: skip the points array allocation for binary waits
Date: Tue, 15 Dec 2026 18:34:43 +0800
Message-ID: <20261215103500.7408-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

drm_syncobj_array_wait_timeout() is shared by DRM_IOCTL_SYNCOBJ_WAIT
and DRM_IOCTL_SYNCOBJ_TIMELINE_WAIT.  It allocates a points array on
every call, copied from userspace for timeline waits and zero-filled
for binary waits.  Each element is used to set a wait entry's point and
to look up its fence.

For binary waits the array holds nothing but zeros, so allocate it only
when userspace passes a points array and use point 0 directly otherwise.
dma_fence_chain_find_seqno() returns immediately for point 0, so the
fence lookup is unchanged.  DRM_IOCTL_SYNCOBJ_TIMELINE_WAIT with a NULL
points pointer takes the same path and keeps waiting on point 0.

Binary waits now skip one kvmalloc()/kvfree() pair and a memset of
count * 8 bytes per ioctl, at the cost of a NULL check for each wait
entry.

Compile-tested: gcc (Ubuntu 14.2.0-19ubuntu2) 14.2.0, x86_64 defconfig
with CONFIG_DRM=y.
Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
 drivers/gpu/drm/drm_syncobj.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_syncobj.c b/drivers/gpu/drm/drm_syncobj.c
index 6cc654641183..bac304a38e73 100644
--- a/drivers/gpu/drm/drm_syncobj.c
+++ b/drivers/gpu/drm/drm_syncobj.c
@@ -1053,7 +1053,7 @@ static signed long drm_syncobj_array_wait_timeout(struct drm_syncobj **syncobjs,
 {
 	struct syncobj_wait_entry *entries;
 	struct dma_fence *fence;
-	uint64_t *points;
+	u64 *points = NULL;
 	uint32_t signaled_count, i;
 
 	if (flags & (DRM_SYNCOBJ_WAIT_FLAGS_WAIT_FOR_SUBMIT |
@@ -1062,17 +1062,16 @@ static signed long drm_syncobj_array_wait_timeout(struct drm_syncobj **syncobjs,
 		lockdep_assert_none_held_once();
 	}
 
-	points = kvmalloc_objs(*points, count);
-	if (points == NULL)
-		return -ENOMEM;
-
-	if (!user_points) {
-		memset(points, 0, count * sizeof(uint64_t));
+	if (user_points) {
+		points = kvmalloc_objs(*points, count);
+		if (!points)
+			return -ENOMEM;
 
-	} else if (copy_from_user(points, user_points,
-				  sizeof(uint64_t) * count)) {
-		timeout = -EFAULT;
-		goto err_free_points;
+		if (copy_from_user(points, user_points,
+				   sizeof(uint64_t) * count)) {
+			timeout = -EFAULT;
+			goto err_free_points;
+		}
 	}
 
 	entries = kvzalloc_objs(*entries, count);
@@ -1090,9 +1089,10 @@ static signed long drm_syncobj_array_wait_timeout(struct drm_syncobj **syncobjs,
 		struct dma_fence *fence;
 
 		entries[i].task = current;
-		entries[i].point = points[i];
+		entries[i].point = points ? points[i] : 0;
 		fence = drm_syncobj_fence_get(syncobjs[i]);
-		if (!fence || dma_fence_chain_find_seqno(&fence, points[i])) {
+		if (!fence || dma_fence_chain_find_seqno(&fence,
+							 entries[i].point)) {
 			dma_fence_put(fence);
 			if (flags & (DRM_SYNCOBJ_WAIT_FLAGS_WAIT_FOR_SUBMIT |
 				     DRM_SYNCOBJ_WAIT_FLAGS_WAIT_AVAILABLE)) {
-- 
2.55.0

