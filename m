Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F050606A684
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zvbu/tcG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71E281138D3;
	Fri, 18 Dec 2026 16:50:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74BFE1138D0;
 Fri, 18 Dec 2026 16:48:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 30246404E5;
 Fri, 18 Dec 2026 16:48:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02F721F000DB;
 Fri, 18 Dec 2026 16:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612501;
 bh=5fPju60xqpKRcn+QP2mht9TfVM1oU/FlMD53bne9iy0=;
 h=From:To:Cc:Subject:Date;
 b=Zvbu/tcGkV0/tQoUiv6X4d4sp5j4qM6dRI+ZY94fU5YyQ56S0ULzJS4z61vbjO/QR
 u2anTdbQLOFR7sjX1/+hMLMmolzuiZyoE1c96ZBIJOSU6iDQPFislRteDvbgdDEMmS
 eth0xNrulxTm+u/LWhJUKVKNlOgJVrNq2wddN65DmnApcxzuX15rJcUh8VEJiEkAUE
 1bfIBXfyY+owX+r81H6EbIb2wmIRYWqx6gQEGCYasZatIxaQq+YYOD9j+Sb2aQCbHp
 9wFh35dQoi6aN4Sf0AUA6hGMFgv6Y0Ko9g7IIK+xx74o8ik5kkRY3Kw7m9v6UtK0XB
 A9THj0t77z9lQ==
From: Sasha Levin <sashal@kernel.org>
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Uma Shankar <uma.shankar@intel.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 John Harrison <John.C.Harrison@Intel.com>, intel-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/i915/guc: Don't unpin contexts under the context_lookup
 lock
Date: Fri, 18 Dec 2026 11:48:18 -0500
Message-ID: <20261218164818.3544517-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
it, as the other context_lookup walks in this file do. Contexts that
are already being destroyed are skipped.

Found with slockdep.

Fixes: 579652698963 ("drm/i915/guc: Debug print LRC state entries only if the context is pinned")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 6234ba4b69b03..481d4fcfb5adc 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -5597,6 +5597,11 @@ void intel_guc_submission_print_context_info(struct intel_guc *guc,
 	xa_for_each(&guc->context_lookup, index, ce) {
 		GEM_BUG_ON(intel_context_is_child(ce));
 
+		if (!kref_get_unless_zero(&ce->ref))
+			continue;
+
+		xa_unlock(&guc->context_lookup);
+
 		guc_log_context(p, ce);
 		guc_log_context_priority(p, ce);
 
@@ -5629,6 +5634,9 @@ void intel_guc_submission_print_context_info(struct intel_guc *guc,
 			for_each_child(ce, child)
 				guc_log_context(p, child);
 		}
+
+		intel_context_put(ce);
+		xa_lock(&guc->context_lookup);
 	}
 	xa_unlock_irqrestore(&guc->context_lookup, flags);
 }
-- 
2.53.0

