Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587C6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=KT6fvWGr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D23C10ED1D;
	Thu, 10 Dec 2026 16:07:05 +0000 (UTC)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com
 [210.118.77.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3380010ED1D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:06:59 +0000 (UTC)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261210160657euoutp02a691ecff08c3802d7e10b655cc4316e4~v8CToheSv0631206312euoutp02G
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:06:57 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261210160657euoutp02a691ecff08c3802d7e10b655cc4316e4~v8CToheSv0631206312euoutp02G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796918817;
 bh=IBZRKWyBZeXCzU9PHqLb7HGNq/zu77lTBivZ3wuikdM=;
 h=From:To:Cc:Subject:Date:References:From;
 b=KT6fvWGr0nGlafQ7vZqIY+BT1zm87qLz9zcizHVPSl4TyO4a1bcmc5TzdXa6WD0M4
 l7qnXnxvHghdV4Z0XvWlWjsPLvb07JmQ6qmMeGpsVmT7e3TtqNKPb1/OxDLokZm8Bd
 oMSUx9I87stZCiZw1PD52WHRibFO4QMbTu9W94T0=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7~v8CSuYENt2563225632eucas1p2s;
 Thu, 10 Dec 2026 16:06:56 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261210160656eusmtip18afbc98c42596d237f1d548279b45719~v8CSHsyuD0297302973eusmtip1x;
 Thu, 10 Dec 2026 16:06:55 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: dri-devel@lists.freedesktop.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Luca
 Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH] drm/bridge: Create the private object state before calling
 attach
Date: Thu, 10 Dec 2026 17:06:45 +0100
Message-ID: <20261210160647.410525-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7
X-EPHeader: CA
X-CMS-RootMailID: 20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7
References: <CGME20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7@eucas1p2.samsung.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_bridge_attach() initialized the bridge's private object, and thus
its state, only after the bridge's attach hook returned. An attach hook
that triggers atomic operations, for example by sending a hotplug event
or by attaching a downstream bridge that does, can therefore run while
the bridge still has no state.

Initialize the private object before calling the attach hook and tear it
down if the hook fails. While at it, stop ignoring the return value of
drm_atomic_private_obj_init(), so an allocation failure now fails the
attach instead of leaving a bridge without a state.

Suggested-by: Maxime Ripard <mripard@kernel.org>
Link: https://lore.kernel.org/all/axq-LARQE7pal48N@houat/
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/gpu/drm/drm_bridge.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
index b6cdbc172f68..32e1b4d28f89 100644
--- a/drivers/gpu/drm/drm_bridge.c
+++ b/drivers/gpu/drm/drm_bridge.c
@@ -671,17 +671,23 @@ int drm_bridge_attach(struct drm_encoder *encoder, struct drm_bridge *bridge,
 		list_add(&bridge->chain_node, &encoder->bridge_chain);
 	mutex_unlock(&encoder->bridge_chain_mutex);
 
+	/* The bridge must have a state before its attach hook runs. */
+	ret = drm_atomic_private_obj_init(bridge->dev, &bridge->base,
+					  bridge->name,
+					  &drm_bridge_priv_state_funcs);
+	if (ret)
+		goto err_reset_bridge;
+
 	if (bridge->funcs->attach) {
 		ret = bridge->funcs->attach(bridge, encoder, flags);
 		if (ret < 0)
-			goto err_reset_bridge;
+			goto err_fini_private_obj;
 	}
 
-	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
-				    &drm_bridge_priv_state_funcs);
-
 	return 0;
 
+err_fini_private_obj:
+	drm_atomic_private_obj_fini(&bridge->base);
 err_reset_bridge:
 	bridge->dev = NULL;
 	bridge->encoder = NULL;
-- 
2.43.0

