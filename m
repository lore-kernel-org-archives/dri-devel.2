Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B29606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2jYfJzF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 703F310F6CE;
	Tue,  1 Dec 2026 09:36:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8101F10F6CE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:36:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 975EC62138;
 Tue,  1 Dec 2026 09:36:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F231F00898;
 Tue,  1 Dec 2026 09:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796117770;
 bh=X0ukY915MCR1qiMt43ltf2NlCtT+z6EM5X3HRuvWQk0=;
 h=From:To:Cc:Subject:Date;
 b=W2jYfJzF6glvEeCW55SdbDt8DG07eNuiEwum21nuyrHFqkQCSqluwfi7aHSnRco8h
 bzjzfbqY8zLhsrKJNDy0gL7fM4wtBGZ6S+Ofa59ixexKmuBjuyQSjUKvT+9yFOuZ3s
 ngyMkZTPilLPvWr2LZYZBgzlo/xjigxAs5IWDLIFrJ0prUUqVEGOQep7tR4LVsGcq7
 Qp2RrC3DkFnZI0yBqM9lJyCs5PsLdsI7ls2HhfHYMYiDx3P8PBTAvlMGerLCtdh3V/
 5DvYLyYFqefJuFsKqwOe8z4jkqYQEabhF28FB07p2XzSToUQkjXjb0PlV1+gb+AL41
 oVPV8TUTZrOEA==
From: Philipp Stanner <phasta@kernel.org>
To: Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org
Subject: [PATCH v2] drm/sched: Document reclaim restrictions for
 ops->prepare_job()
Date: Tue,  1 Dec 2026 10:35:52 +0100
Message-ID: <20261201093551.731091-2-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_sched_backend_ops->prepare_job() gets called from
drm_sched_entity_pop_job(). Thus, it's in the fence critical path where
a memory reclaim might wait for the job / fence to complete.

Sleeping in general seems to be (currently) allowed in prepare_job(),
but a sleeping allocation risks deadlock.

Document the allocation pitfals for prepare_job().

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
Changes in v2:
  - Be more precise about the fence critical section. (Danilo)
---
 include/drm/gpu_scheduler.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index 3b0978fa8cf0..30f7b2107c73 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -447,6 +447,11 @@ struct drm_sched_backend_ops {
 	 *
 	 * Can be NULL if no additional preparation to the dependencies are
 	 * necessary. Skipped when jobs are killed instead of run.
+	 *
+	 * This gets called after the job's dma_fence may have been published,
+	 * thus, it must be considered a dma_fence signaling critical section.
+	 * You must not perform sleeping allocations in your implementation,
+	 * otherwise deadlocks can occur.
 	 */
 	struct dma_fence *(*prepare_job)(struct drm_sched_job *sched_job,
 					 struct drm_sched_entity *s_entity);
-- 
2.56.0

