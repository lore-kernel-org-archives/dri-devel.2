Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C20606A681
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=DpNnx5hG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E01F110E353;
	Thu, 17 Dec 2026 08:54:21 +0000 (UTC)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com
 [210.118.77.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51C7510E353
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:54:15 +0000 (UTC)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261217085413euoutp01c105a91134722d434c94d9e209d1fc45~x-pekk6s70064500645euoutp014
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:54:13 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261217085413euoutp01c105a91134722d434c94d9e209d1fc45~x-pekk6s70064500645euoutp014
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1797497653;
 bh=9QcC54Hdd8n8drG/SVWp46hV1x9g5hxSZMf82XAs7Og=;
 h=From:To:Cc:Subject:Date:References:From;
 b=DpNnx5hGuDgQ5/KNYGNbCfPb9ki4MLWDyo1TGvmhrzZZLTA+exfLiQOmL253GBtIQ
 xr/wz8IpM8mLZYObH+5mVL0yCl+ulxBtaVajToKXRNUZGrdNW5RMYW7T9lEk7ZMA2x
 x0nAbt4PCM34Jz+bNo2D8NP3FEDYuOXJuaIP5res=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af~x-pd7gHIz1141711417eucas1p2T;
 Thu, 17 Dec 2026 08:54:12 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
 eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261217085412eusmtip28a81e00423642dcdf446f601c974d196~x-pdVDMhf0531905319eusmtip2S;
 Thu, 17 Dec 2026 08:54:12 +0000 (GMT)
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
Subject: [PATCH v2] drm/bridge: Create the private object state before
 calling attach
Date: Thu, 17 Dec 2026 09:54:04 +0100
Message-ID: <20261217085405.1680893-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af
X-EPHeader: CA
X-CMS-RootMailID: 20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af
References: <CGME20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af@eucas1p2.samsung.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_bridge_attach() initialized the bridge's private object, and thus
its state, only after the bridge's attach hook returned. An attach hook
might trigger atomic operations, for example by registering a connector
on an already registered DRM device (which sends a hotplug uevent) or by
attaching a downstream bridge, which can therefore run while the bridge
still has no state.

Initialize the private object before linking the bridge into the
encoder's bridge chain and calling the attach hook, so the bridge is
never reachable without a state. If the hook fails, unlink the bridge
from the chain first and only then tear the private object down. While
at it, stop ignoring the return value of drm_atomic_private_obj_init(),
so an allocation failure now fails the attach instead of leaving a
bridge without a state.

Fixes: 751465913f04 ("drm/bridge: Add a drm_bridge_state object")
Fixes: ca8453ce037e ("drm/bridge: Switch private_obj initialization to atomic_create_state")
Suggested-by: Maxime Ripard <mripard@kernel.org>
Link: https://lore.kernel.org/all/axq-LARQE7pal48N@houat/
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
Changelog:

v2:
- Initialize the private object before linking the bridge into the
  encoder's bridge chain, and on attach failure unlink the bridge first
  and only then finalize the private object (as drm_encoder_cleanup()
  does), as pointed out by the Sashiko review
- Added Fixes tags
- Clarified in the commit description that the hotplug event comes from
  connector registration, not from the bridge's HPD
---
 drivers/gpu/drm/drm_bridge.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
index b6cdbc172f68..c56b88663248 100644
--- a/drivers/gpu/drm/drm_bridge.c
+++ b/drivers/gpu/drm/drm_bridge.c
@@ -664,6 +664,16 @@ int drm_bridge_attach(struct drm_encoder *encoder, struct drm_bridge *bridge,
 	bridge->dev = encoder->dev;
 	bridge->encoder = encoder;
 
+	/*
+	 * The bridge must have a state before it becomes reachable through the
+	 * encoder's bridge chain and before its attach hook runs.
+	 */
+	ret = drm_atomic_private_obj_init(bridge->dev, &bridge->base,
+					  bridge->name,
+					  &drm_bridge_priv_state_funcs);
+	if (ret)
+		goto err_reset_bridge;
+
 	mutex_lock(&encoder->bridge_chain_mutex);
 	if (previous)
 		list_add(&bridge->chain_node, &previous->chain_node);
@@ -674,20 +684,20 @@ int drm_bridge_attach(struct drm_encoder *encoder, struct drm_bridge *bridge,
 	if (bridge->funcs->attach) {
 		ret = bridge->funcs->attach(bridge, encoder, flags);
 		if (ret < 0)
-			goto err_reset_bridge;
+			goto err_unlink_bridge;
 	}
 
-	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
-				    &drm_bridge_priv_state_funcs);
-
 	return 0;
 
-err_reset_bridge:
-	bridge->dev = NULL;
-	bridge->encoder = NULL;
+err_unlink_bridge:
+	/* Unlink first so nobody can reach the state we are about to free. */
 	mutex_lock(&encoder->bridge_chain_mutex);
 	list_del(&bridge->chain_node);
 	mutex_unlock(&encoder->bridge_chain_mutex);
+	drm_atomic_private_obj_fini(&bridge->base);
+err_reset_bridge:
+	bridge->dev = NULL;
+	bridge->encoder = NULL;
 
 	if (ret != -EPROBE_DEFER)
 		DRM_ERROR("failed to attach bridge %pOF to encoder %s: %d\n",
-- 
2.43.0

