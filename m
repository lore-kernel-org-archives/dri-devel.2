Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372E8606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=fgNMlcPT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D89A10E148;
	Thu,  3 Dec 2026 14:38:17 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C12DF10E148;
 Thu,  3 Dec 2026 14:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=9GFqhxXtKvFY0spupMM7VSFaBKG2LkZ/yFd5HRG+K4k=;
 t=1796308691; x=2111668691; b=fgNMlcPTSel636xsnk/sgqy2rrF9krg7WD5Db4XvOZqGdQE
 HOQRn7WdxHQwX1E70LqR/JS2YjabzvZvG17TOI8GXedYq2K+t/v0ITVcvyH1xkjGd2LLWT61MPX3A
 riCSlm/q+b8xnH1W/7L5G3dVDYE7kLAi0iS6oIiRZAslxpAVMd92q6LSobyJTLXOTVbkDtZm79wyV
 HkOAKLMEkE4LHQ3NjZaG2/Jkl+QbikNUMxfwKYKLCmxWGtM1IxajsQ3IjZGwekgZ6cIMb8S3olt6n
 knMNmcT6/S+suW3l5+B6raEID4t9wcMWP+cc50UCvP79lAifrkwHaY6mCH4zv+kA==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZ7wn-00000001gYs-2zBr; Thu, 03 Dec 2026 15:38:09 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH] drm/msm: Check drm_sched_entity_init() return value
Date: Thu,  3 Dec 2026 14:38:07 +0000
Message-ID: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check drm_sched_entity_init() return value since ever since commit
fd177135f0e6 ("drm/sched: Account entity GPU time")
drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
the input parameters.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: freedreno@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v7.2+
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

