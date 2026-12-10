Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA8D606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=cq+Hil7e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A05E1112B45;
	Thu, 10 Dec 2026 14:20:58 +0000 (UTC)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com
 [210.118.77.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5CA2112B2B
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:20:51 +0000 (UTC)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261210142050euoutp01c0f245ae66c242ffc04db31dbf5d925c~v6lpdeutu2667126671euoutp01Q
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:20:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261210142050euoutp01c0f245ae66c242ffc04db31dbf5d925c~v6lpdeutu2667126671euoutp01Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796912450;
 bh=CyZr4YVDEVqTQA7PA2hkcAjHtvFT8bQHq91FPpO3vG8=;
 h=From:To:Cc:Subject:Date:References:From;
 b=cq+Hil7eaBzdEfOKEahRZ8j4ky2crz1lfYFX9yqJc/BfHuxQCceJVxFt3UYxSCcwj
 TXRyk20DG3Wm5Net/RHrRvw7Mi9KpocsgqFD4JINKpEqIPaqlDFxhZgSpl1nEjFvgi
 tZIvN8RP+SVXOo165rPoW4TukOsKX7Cv+kjzbaCM=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261210142049eucas1p2351baaf4a698b663268f40e0c3d40a26~v6lo9LAo40072800728eucas1p2-;
 Thu, 10 Dec 2026 14:20:49 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261210142049eusmtip1b6aedf20a63a0cc7d2693b3f2d563317~v6lohFjPR3059430594eusmtip1U;
 Thu, 10 Dec 2026 14:20:49 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: dri-devel@lists.freedesktop.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: 
Date: Thu, 10 Dec 2026 15:20:38 +0100
Message-ID: <20261210142040.374057-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261210142049eucas1p2351baaf4a698b663268f40e0c3d40a26
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210142049eucas1p2351baaf4a698b663268f40e0c3d40a26
X-EPHeader: CA
X-CMS-RootMailID: 20261210142049eucas1p2351baaf4a698b663268f40e0c3d40a26
References: <CGME20261210142049eucas1p2351baaf4a698b663268f40e0c3d40a26@eucas1p2.samsung.com>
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

Subject: [PATCH] drm/panel: Create connector state in panel_bridge_attach()
 when missing

panel_bridge_attach() only initialized the connector state when the DRM
device was already registered, relying on the driver's initial state
setup (drm_mode_config_reset() or drm_mode_config_create_initial_state())
to do it otherwise. That is not enough if the attach, which is called from
the panel driver's probe, runs after the initial state was created but
before drm_dev_register() has set the registered flag. The connector then
has no state at all.

This race happens rarely on Exynos4412 based Trats2 board. The connector
state stays NULL, which triggers a WARN in
drm_atomic_helper_connector_duplicate_state() from fbcon, and later
makes userspace (i.e. modetest) crash the kernel with a NULL pointer
dereference in drm_atomic_connector_get_property(). Adding a delay
between the initial state creation and drm_dev_register() makes it
reproducible on every boot.

Create the state whenever the connector doesn't have one, and keep
registering the connector only when the device is already registered.
drm_mode_config_create_initial_state() and drm_mode_config_reset() skip
or replace existing state, so they don't conflict with this.

Fixes: 34263c1b1593 ("drm: bridge: panel: Register connector if DRM device is already registered")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/gpu/drm/drm_panel.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index 26d9378563f5..219cb75bb481 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -96,22 +96,26 @@ static int panel_bridge_attach(struct drm_bridge *bridge,
 
 	drm_connector_attach_encoder(connector, encoder);
 
-	if (bridge->dev->registered) {
-		if (connector->funcs->atomic_create_state) {
-			struct drm_connector_state *conn_state;
-
-			conn_state = connector->funcs->atomic_create_state(connector);
-			if (IS_ERR(conn_state)) {
-				drm_connector_cleanup(connector);
-				return PTR_ERR(conn_state);
-			}
+	/*
+	 * The attach can happen after drm_mode_config_create_initial_state()
+	 * ran but before the device is registered, so always make sure the
+	 * connector has a state, not only when the device is registered.
+	 */
+	if (!connector->state && connector->funcs->atomic_create_state) {
+		struct drm_connector_state *conn_state;
 
-			connector->state = conn_state;
+		conn_state = connector->funcs->atomic_create_state(connector);
+		if (IS_ERR(conn_state)) {
+			drm_connector_cleanup(connector);
+			return PTR_ERR(conn_state);
 		}
 
-		drm_connector_register(connector);
+		connector->state = conn_state;
 	}
 
+	if (bridge->dev->registered)
+		drm_connector_register(connector);
+
 	return 0;
 }
 
-- 
2.43.0

