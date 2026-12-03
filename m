Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B961606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Ry60TeZC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42C181128F4;
	Thu,  3 Dec 2026 14:01:55 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 805B01128CC
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=b+Z8ypWOcuUa4aMAsPH0d+Q3ZwZssBdmTOx89OizDOQ=; t=1796306498; x=2111666498; 
 b=Ry60TeZC6PFkdqN2nZsRKYa9Zs2JZi/EiCaNnvtqQh/XUGvO3yjvqXLIAmPTpPDNLBdk12bmkOe
 bCGukPSQ5t5iwLtlLfm8N2f3N61XhuwxJyJO0b1JgkwP8s6L9cudT5LYifmu7k2Pc4z/mFV8/M90X
 XvGhHhyb6KLpXX3Q1ba3c0Gc8jg7AeO1wgcuLYiCfwEmZR7xEkmyQWGwETFb/Wy0WqD1dv8bvLm6U
 zM5669Z5eg1cigB75HZvrkJeS2ReJCD0oWlno9EjC639XSvdBeaCEizpw8gIRhX7krs/IrYpON3ZC
 eLHNUFv/8Qz7BYpdHYJLCurOV4M6fU0QsgiA==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZ7NQ-00000001fXZ-3koU; Thu, 03 Dec 2026 15:01:36 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Philipp Stanner <phasta@kernel.org>
Subject: [PATCH v2 07/10] drm/sched: Clamp priority againsts all provided
 schedulers
Date: Thu,  3 Dec 2026 14:01:25 +0000
Message-ID: <20261203140128.6813-8-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the priority is only clamped against the first scheduler in the
provided list at drm_sched_entity_init() time. Now that we are ensuring
all schedulers have been initialized lets expand the clamp against all and
by doing so make this check more robust.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>
---
 drivers/gpu/drm/scheduler/sched_entity.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 69bcefdf2c55..ac15247f462a 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -132,6 +132,8 @@ int drm_sched_entity_init(struct drm_sched_entity *entity,
 			  unsigned int num_sched_list,
 			  atomic_t *guilty)
 {
+	unsigned int i;
+
 	if (!entity || !sched_list || !num_sched_list)
 		return -EINVAL;
 
@@ -151,17 +153,20 @@ int drm_sched_entity_init(struct drm_sched_entity *entity,
 	entity->sched_list = num_sched_list > 1 ? sched_list : NULL;
 	RB_CLEAR_NODE(&entity->rb_tree_node);
 
-	if (priority >= sched_list[0]->num_user_rqs) {
+	for (i = 0; i < num_sched_list; i++) {
+		if (priority < sched_list[i]->num_user_rqs)
+			continue;
+
 		/*
 		 * The "priority" of an entity cannot exceed the number of
 		 * run-queues of a scheduler. Protect against num_rqs being 0,
 		 * by converting to signed. Choose the lowest priority
 		 * available.
 		 */
-		dev_err(sched_list[0]->dev, "entity with out-of-bounds priority:%u num_user_rqs:%u\n",
-			priority, sched_list[0]->num_user_rqs);
+		dev_err(sched_list[i]->dev, "entity with out-of-bounds priority:%u num_user_rqs:%u\n",
+			priority, sched_list[i]->num_user_rqs);
 		priority = max_t(s32,
-				 (s32)sched_list[0]->num_user_rqs - 1,
+				 (s32)sched_list[i]->num_user_rqs - 1,
 				 (s32)DRM_SCHED_PRIORITY_KERNEL);
 	}
 
-- 
2.56.0

