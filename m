Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF42606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I90Nn0zE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D54A610E1BF;
	Tue, 15 Dec 2026 06:48:40 +0000 (UTC)
Received: from mta1.migadu.com (out-85.mta1.migadu.com [95.215.58.85])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 433E310ED18
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:48:34 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=1ebMSY5zl1WqlfLwrfQp/serFkc68d9+gnbrvuFOL5g=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797317312; v=1; x=1797922112;
 b=I90Nn0zEKOM+r0YcRBCa4cfm64zNx8h/yoJMm9DDP5PKv4rSZYVOYEMXucCkDqG2wqpD5wkV
 m50KDA9iD46LvXT+0gW/ax8BzoX2Trt4WHsKl6YQHCKsfh+HdTkB0NcwkEUB/LQLqNVpt69rFhy
 bLT3EuijAtQeFNnF8/OgcuX4=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 50d24f2c0f027e2e;
 Tue, 15 Dec 2026 06:48:32 +0000
X-Mizu-Trace-ID: 50d24f2c0f027e2e
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 01:48:19 -0500
Subject: [PATCH] drm/drm_crtc: Skip the grace period for CRTCs that never
 created a fence
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-feat-drm-crtc-cleanup-gp-v1-1-8eac50a5c4a5@linux.dev>
X-B4-Tracking: v=1; b=H4sIALLiIGsC/x3MwQqDMAyA4VeRnA3YUN3cq8gOJUYXmF1JdQjiu
 1s8fof/PyCLqWR4VQeY/DXrLxa4ugL+hDgL6lgM1FDnyLU4SVhxtAXZVkb+Sohbwjnhg9izb/2
 Tmh5Knkwm3e/18D7PC++us0FqAAAA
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
created a fence.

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
 drivers/gpu/drm/drm_crtc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_crtc.c b/drivers/gpu/drm/drm_crtc.c
index 5295ec122e0d1..cc3b2b9b3ecd8 100644
--- a/drivers/gpu/drm/drm_crtc.c
+++ b/drivers/gpu/drm/drm_crtc.c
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

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-feat-drm-crtc-cleanup-gp-72c4c4548209

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

