Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C21606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cj9BXP8c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0205A10E611;
	Sat, 19 Dec 2026 11:43:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9745810E52C;
 Sat, 19 Dec 2026 11:43:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D27140954;
 Sat, 19 Dec 2026 11:43:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F1481F000D9;
 Sat, 19 Dec 2026 11:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797680623;
 bh=9KcJnnO2hqMF4Eb2CpbN3bql4C+b/WFhd7L6JrKqaHM=;
 h=From:To:Cc:Subject:Date;
 b=Cj9BXP8cMa95bMJbocDkLZTLvTKiJkxxuGqCQuwl2sdWl/hTJdzCUMdJot5YcQ6qP
 YEZ5RbIVxax+QLEDiIPB7DtyJFmtcnds2h8Rg5ohQArvGuKO/09x5qiXN+9Z2yVbd9
 ora7BQoZrsJ7KduXesCVYf4iKzwiXSBRdD644m7ZhdJf+VDq8SvPT2HD0uf6PrcUdl
 t274NvyLoljhx2L3AGflx1XPIUvwHHKaA8vhggAG10uENPRcI/v0QDvjpiOcWHrYdA
 U2Gsb276yfKZCWfyvLsM0bVxkDI/6N3QL4EvtzvVvb7GWXSTlI6v4T+o1zjVZmVv/q
 v3Ogq+Oc8Q6Iw==
From: Sasha Levin <sashal@kernel.org>
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Uma Shankar <uma.shankar@intel.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 John Harrison <John.C.Harrison@Intel.com>, intel-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v2] drm/i915/guc: Don't unpin contexts under the
 context_lookup lock
Date: Sat, 19 Dec 2026 06:43:41 -0500
Message-ID: <20261219114341.1551243-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_guc_submission_print_context_info() holds the context_lookup
xa_lock for the whole walk, and guc_log_context() pins and unpins each
active context. If the other pins are dropped in between, that unpin
can end up in unpin_guc_id(), which takes submission_state.lock.
release_guc_id() and guc_context_destroy() take the same two locks in
the opposite order, so reading guc_registered_contexts can deadlock
against context teardown.

Take a reference on each context and drop the xa_lock while printing
it, as the other locked context_lookup walks in this file do, but with
interrupts restored since the unpin can reach pm_runtime_get_sync().
Contexts that are already being destroyed hold no pin, so they are
still printed under the lock.

Found with slockdep.

Fixes: 579652698963 ("drm/i915/guc: Debug print LRC state entries only if the context is pinned")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes since v1:
- Restore interrupts while the xa_lock is dropped, since the unpin can
  reach pm_runtime_get_sync() through do_sched_disable().
- Print contexts that are already being destroyed under the lock
  instead of skipping them.
- Compile-tested only; no hardware with GuC submission here.

v1: https://lore.kernel.org/all/20261218164818.3544517-1-sashal@kernel.org/

 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 6234ba4b69b03..2344091f813db 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -5595,8 +5595,14 @@ void intel_guc_submission_print_context_info(struct intel_guc *guc,
 
 	xa_lock_irqsave(&guc->context_lookup, flags);
 	xa_for_each(&guc->context_lookup, index, ce) {
+		bool do_put;
+
 		GEM_BUG_ON(intel_context_is_child(ce));
 
+		do_put = kref_get_unless_zero(&ce->ref);
+		if (do_put)
+			xa_unlock_irqrestore(&guc->context_lookup, flags);
+
 		guc_log_context(p, ce);
 		guc_log_context_priority(p, ce);
 
@@ -5629,6 +5635,11 @@ void intel_guc_submission_print_context_info(struct intel_guc *guc,
 			for_each_child(ce, child)
 				guc_log_context(p, child);
 		}
+
+		if (do_put) {
+			intel_context_put(ce);
+			xa_lock_irqsave(&guc->context_lookup, flags);
+		}
 	}
 	xa_unlock_irqrestore(&guc->context_lookup, flags);
 }
-- 
2.53.0

