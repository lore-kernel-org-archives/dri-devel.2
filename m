Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2610C606A33F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F1yjr2zy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27AA110FC25;
	Tue,  8 Dec 2026 15:44:23 +0000 (UTC)
Received: from mail-proxy25229.mail.163.com (mail-proxy25229.mail.163.com
 [103.129.252.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B93110E514
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 09:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/E
 Zxq/HopVJuL27LUYy8jNCRHpZg9km23+R5tAwtCgA=; b=F1yjr2zyx9PwdW+Htp
 ePkzWtDVnU8EE5Ss+QKd44PUkDbXS2deq2KE837itIDkUACnSoPO+CQS90owSOTe
 KmK0qZ3mraRh848WnU4evRB4dp0usABFYDK9bK8yib+oYLPptq8jJbGDEjZvkRSQ
 g0dT632f7jimB2SxZUQ/c9OiU=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD3P5JDxxdrj6fdNQ--.32499S2; 
 Tue, 08 Dec 2026 17:00:52 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/arm: malidp: free sg_table in
 malidp_check_pages_threshold()
Date: Tue,  8 Dec 2026 17:00:48 +0800
Message-ID: <20261208090048.2144311-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3P5JDxxdrj6fdNQ--.32499S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur15AF4xCw45GFyrtw1UKFg_yoW8Wr4rpF
 43GF90vr40qa48tFWUZ3W0v3W3GayfuF4xKrySkanI9a1rAry7Ca4jka43Kas0yrWfGFWS
 vFnrtrnrWrWqyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jBD73UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QSj82sXx0TUjwAA3d
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When dma_obj->sgt is NULL, malidp_check_pages_threshold() obtains a
fresh scatter-gather table via obj->funcs->get_sg_table()
(drm_gem_dma_get_sg_table()), which allocates both the struct sg_table
and its internal scatterlist entries via dma_get_sgtable().

However, malidp_check_pages_threshold() only calls kfree(sgt) on both
its early-return and normal paths, leaking the underlying scatterlist
table whenever this helper obtains a fresh table for a non-imported DMA
GEM buffer.

Call sg_free_table(sgt) before kfree(sgt) on both cleanup paths.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 1f23a56a46b8 ("drm/malidp: Enable MMU prefetch on Mali-DP650")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/arm/malidp_planes.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
index 38db3d192..197ed9b60 100644
--- a/drivers/gpu/drm/arm/malidp_planes.c
+++ b/drivers/gpu/drm/arm/malidp_planes.c
@@ -343,15 +343,19 @@ static bool malidp_check_pages_threshold(struct malidp_plane_state *ms,
 
 		while (sgl) {
 			if (sgl->length < pgsize) {
-				if (!dma_obj->sgt)
+				if (!dma_obj->sgt) {
+					sg_free_table(sgt);
 					kfree(sgt);
+				}
 				return false;
 			}
 
 			sgl = sg_next(sgl);
 		}
-		if (!dma_obj->sgt)
+		if (!dma_obj->sgt) {
+			sg_free_table(sgt);
 			kfree(sgt);
+		}
 	}
 
 	return true;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

