Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E4D606A329
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hP2jVTTA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28B6910E46A;
	Wed,  2 Dec 2026 09:00:55 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93BA810E467
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796202046;
 bh=Qgb1cvpmi4rr4B0UCC5HFLxYnFPjdTmQL2/rq7zQMn8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=hP2jVTTAo+aZfd+WPYIWJnOM8v4Fm67n8Gc6aiyaA+y9J5j70k2EW3GMT2/6zQkwc
 OsoOjsix9QT+EQtv2PU97FlwckWmwpXFUTYCWSyoaGn7lB6hTlFpcPimMM10AOkiEi
 oacoi85bhcjGB2t5XuDvGSr0yOna1n6+WNWGtofCCFV4PlvLqYpHpKLA3gsWNlpALt
 DmkYIPBFmZ+U2qrY0/Sc1jEEpp+kMpBOH7sk/voqPBWxCCnY/E0eB2BjgA1/70SbeY
 cREZDrdLLKO1T04WGaru9xWojo3byEE/ag+YRWDQCxpDmm8L+BwFQl7t41JK5hme56
 9FviFFqJStXFg==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 0AB7A17E05F2;
 Wed, 02 Dec 2026 10:00:46 +0100 (CET)
From: Boris Brezillon <boris.brezillon@collabora.com>
Date: Wed, 02 Dec 2026 10:00:41 +0100
Subject: [PATCH v3 1/2] drm/panthor: Explode container fences to optimize
 pipelining
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-panhtor-dep-skip-v3-1-81c141ee0461@collabora.com>
References: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
In-Reply-To: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
To: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796202044; l=2052;
 i=boris.brezillon@collabora.com; s=20260429; h=from:subject:message-id;
 bh=Qgb1cvpmi4rr4B0UCC5HFLxYnFPjdTmQL2/rq7zQMn8=;
 b=q/8f2GuFOfcGDp3FBCXVxaya9I7LUUOgHPjFJBTl3VKxnFQgmAoeeIchTvfkK779JVZzfUMSE
 PgpMGWBEvV8DUEad76Y5nZa8SKC8cutUsy76ERledybHAj8nEwCi9ld
X-Developer-Key: i=boris.brezillon@collabora.com; a=ed25519;
 pk=eN+ORdOgQY7d5U+0kA8h5bf67XdD8bhKbjD/TCHexSY=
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a job is passed a dependency that's coming from the same queue the
job is targeting, we can get rid of the dependency because of the
implicit serialization provided by the queue. This will allow us
benefit from the pipelining provided by the ring buffer (no extra
MCU <-> CPU round-trip to have the job pushed to the ring buffer).

drm_sched_entity_add_dependency_cb() already has this optimization in
place, all we need to do is explode the chain/array containers with a
dma_fence_unwrap_for_each() when we add job dependencies.

Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Xianzhong Li <xianzhong.li@nxp.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index dc8d0191aef4..79c994aa1b3a 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -7,6 +7,7 @@
 #include <asm/arch_timer.h>
 #endif
 
+#include <linux/dma-fence-unwrap.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/of_platform.h>
@@ -612,8 +613,8 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
 	int ret = 0;
 
 	for (u32 i = 0; i < sync_op_count; i++) {
+		struct dma_fence *fence, *inner_fence;
 		struct panthor_sync_signal *sig_sync;
-		struct dma_fence *fence;
 
 		if (!sync_op_is_wait(&sync_ops[i]))
 			continue;
@@ -637,7 +638,16 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
 				return ret;
 		}
 
-		ret = drm_sched_job_add_dependency(job, fence);
+		/* Explode containers so that drm_sched_job_add_dependency() can
+		 * eliminate fences that are coming from the same queue.
+		 */
+		dma_fence_unwrap_for_each(inner_fence, fence) {
+			ret = drm_sched_job_add_dependency(job, dma_fence_get(inner_fence));
+			if (ret)
+				break;
+		}
+		dma_fence_put(fence);
+
 		if (ret)
 			return ret;
 	}

-- 
2.56.1

