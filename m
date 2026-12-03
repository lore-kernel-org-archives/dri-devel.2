Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AD0606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Aue5UxGg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 338C2890B2;
	Thu,  3 Dec 2026 14:01:47 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 766331128CF;
 Thu,  3 Dec 2026 14:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=4e1MlKAyYsrLW1xaL51ZTmERc17Btp84/T0SvQteozs=;
 t=1796306496; x=2111666496; b=Aue5UxGgOq5SnF4zQaEUcdQxq/zs6xXmNnn37WCWSeAHDRA
 w/MpSOXHysPFtHgqflMoe/BnOr4CfJXpeCiKSDRvFo3N826Nfg4c6gAoLdZUrNozk8tMnjhy3HjRi
 W1/VxbS+trgBYGAIrmlCKNeWI9dMH0BhvECe4LBoevH/VbUlgQEr5rwLjqLK+QTB+ztNZqG1u2/Qr
 ANS5wOFULsQykSC36ioL7sfQ1psqqaA2DcA09DMC1FCyeh/s1LJE4VnlfQJWJ1ZlQB8zSclxpvSW7
 Wm7rvG5F0TMIIq/U8nCufUTfl7GpTsVrliULU6MeKi+c6+Ap+VEPDvHNyY/oFyNw==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZ7NO-00000001fX1-3U3M; Thu, 03 Dec 2026 15:01:34 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org
Subject: [PATCH v2 04/10] drm/msm: Check drm_sched_entity_init() return value
Date: Thu,  3 Dec 2026 14:01:22 +0000
Message-ID: <20261203140128.6813-5-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Start checking drm_sched_entity_init() return value in preparation of
making that API a bit stricter.

No functional change intended as the failure path should never trigger in
this driver given drm_sched_init() happens before and it's failure is
always fatal.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: freedreno@lists.freedesktop.org
---
Compile tested only.
---
 drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index 8d550d281704..16852cf0c081 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
 
 		queue->entity = &queue->_vm_bind_entity[0];
 
-		drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
-				      &sched, 1, NULL);
+		ret = drm_sched_entity_init(queue->entity,
+					    DRM_SCHED_PRIORITY_KERNEL,
+					    &sched, 1, NULL);
+		if (ret) {
+			kfree(queue);
+			return ret;
+		}
 	} else {
 		queue->ring_nr = ring_nr;
 
-- 
2.56.0

