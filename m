Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C986606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E5mv7RJW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0366F10E6D7;
	Wed, 16 Dec 2026 06:48:44 +0000 (UTC)
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FAC910E6D7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:48:36 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=hiRM7JioUD8j8ovi8JgyQ3h33R1Mm/PuBbsTBdGbxkQ=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797403715; v=1; x=1798008515;
 b=E5mv7RJWazP2BTzMogxH8XSi0hLSu/blTjpUHvpIRWiWINuimqybX/y5uCo278OQJB3OL5Ej
 JBmEMqQsOO2KCQ6FCn6zQxwj+clfmOkz/2np7YwYJ+rdAnu3/GgH5t9l5S8NtWUEse+hfi/RZwz
 twuCoCj4D0TknWrJxtjWahoM=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 6695bb406c6b010f;
 Wed, 16 Dec 2026 06:48:34 +0000
X-Mizu-Trace-ID: 6695bb406c6b010f
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Wed, 16 Dec 2026 01:48:24 -0500
Subject: [PATCH v2] drm/drm_crtc: Skip the grace period for CRTCs that
 never created a fence
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-feat-drm-crtc-cleanup-gp-v2-1-e80e75b7eb9b@linux.dev>
X-B4-Tracking: v=1; b=H4sIADc0ImsC/42NQQqDMBBFryKz7hQTktZ25T2KizCOOmCjJBos4
 t2beoIu34P//g6Rg3CEZ7FD4CRRJp9BXwqgwfmeUdrMoEt9U1pZ7Ngt2IY3UlgIaWTn1xn7Ge+
 aDBlrKl0+IM/nwJ1sZ/rVZB4kLlP4nE9J/ewf0aRQYcWObOksGWfrUfy6XVtO0BzH8QV5PvOqw
 AAAAA==
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_crtc_cleanup() waits for an RCU grace period so that lockless
readers of the out-fences a CRTC handed out cannot reach the CRTC after
it is freed, since the fence ops dereference it. Such fences only exist
once userspace has requested an out-fence on the CRTC in an atomic
commit.

The wait is unconditional and runs once per CRTC, so tearing down a
device costs one grace period per CRTC even when no fence was ever
created, for instance when unbinding a GPU or removing a vkms device.

Skip the wait when the fence sequence number shows that the CRTC never
created a fence, and make that number 64-bit so that it cannot wrap
back to zero on 32-bit architectures.

Disabling a vkms device created through configfs with N CRTCs and no
out-fences on a 32 vCPU VM, median of the per-boot medians of 10 runs
over 3 boots of each module, range of the per-boot medians in
parentheses:

  CRTCs  before (ms)       after (ms)     change
      1  12.2 (11.4-12.8)  6.1 (5.6-6.2)  -50.3%
      4  36.8 (36.4-37.6)  7.0 (6.7-7.1)  -81.0%
      8  60.8 (60.7-61.5)  7.9 (7.4-8.2)  -87.0%

Fixes: 3be436cbd3d2 ("drm/drm_crtc: ensure dma_fence_ops remain valid during device unbind")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Make fence_seqno 64-bit so that it cannot wrap to zero and skip the
  wait on 32-bit architectures (Sashiko review)
- Update the drm_crtc_cleanup() kerneldoc for the conditional wait
  (Sashiko review)

v1: https://lore.kernel.org/r/20261215-feat-drm-crtc-cleanup-gp-v1-1-8eac50a5c4a5@linux.dev
---
 drivers/gpu/drm/drm_crtc.c | 11 ++++++-----
 include/drm/drm_crtc.h     |  2 +-
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/drm_crtc.c b/drivers/gpu/drm/drm_crtc.c
index 5295ec122e0d1..172b5f783d720 100644
--- a/drivers/gpu/drm/drm_crtc.c
+++ b/drivers/gpu/drm/drm_crtc.c
@@ -490,9 +490,9 @@ EXPORT_SYMBOL(__drmm_crtc_alloc_with_planes);
  * drm_crtc_cleanup - Clean up the core crtc usage
  * @crtc: CRTC to cleanup
  *
- * This function cleans up @crtc and removes it from the DRM mode setting core,
- * after first waiting an RCU grace period to ensure @crtc->dev can safely be
- * dereferenced by our dma_fence_ops.
+ * This function cleans up @crtc and removes it from the DRM mode setting core.
+ * If @crtc ever created a fence, it first waits an RCU grace period to ensure
+ * @crtc->dev can safely be dereferenced by our dma_fence_ops.
  *
  * Note that the function does *not* free the crtc structure itself, this is the
  * responsibility of the caller.
@@ -503,9 +503,10 @@ void drm_crtc_cleanup(struct drm_crtc *crtc)
 
 	/* Ensure our dma_fence_ops remain valid for an RCU grace period after
 	 * the fence is signaled. This is necessary because our dma_fence_ops
-	 * dereference crtc->dev.
+	 * dereference crtc->dev. Skip the wait if no fence was ever created.
 	 */
-	synchronize_rcu();
+	if (crtc->fence_seqno)
+		synchronize_rcu();
 
 	/* Note that the crtc_list is considered to be static; should we
 	 * remove the drm_crtc at runtime we would have to decrement all
diff --git a/include/drm/drm_crtc.h b/include/drm/drm_crtc.h
index 46546006f361c..757f566b8c742 100644
--- a/include/drm/drm_crtc.h
+++ b/include/drm/drm_crtc.h
@@ -1202,7 +1202,7 @@ struct drm_crtc {
 	 * Seqno variable used as monotonic counter for the fences
 	 * created on the CRTC's timeline.
 	 */
-	unsigned long fence_seqno;
+	u64 fence_seqno;
 
 	/**
 	 * @timeline_name:

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-feat-drm-crtc-cleanup-gp-72c4c4548209

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

