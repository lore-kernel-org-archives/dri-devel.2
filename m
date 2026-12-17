Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29944606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=YSogwzPQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A26310EBD3;
	Thu, 17 Dec 2026 16:09:34 +0000 (UTC)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com
 [210.118.77.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E799910F00F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:09:27 +0000 (UTC)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261217160926euoutp025357bd29a003a568fb7ae091c8307856~yFledDTHO0336003360euoutp02C
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:09:26 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261217160926euoutp025357bd29a003a568fb7ae091c8307856~yFledDTHO0336003360euoutp02C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1797523766;
 bh=2bPJbMFAghVN5Z4xeCZQeNXKJ97BcSB6qsKT5WYpTK0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=YSogwzPQe89GL/emegW1pm6kaDO80dGc5DMc2R/Lx7JYjHv+CNzIMWPTUGhi/V+O5
 IERICIPhTovs+903rurTJxKddF7SNYvVxvGVqfEPrdMFhytx19n/fTUYciWaNcJq02
 VT/WroLLBSR/TwQyilbjKJswC+cuVaaMe2lySE0Y=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261217160926eucas1p1646fe091fa497246c627650faf4c1d28~yFleCx0wW2127621276eucas1p1C;
 Thu, 17 Dec 2026 16:09:26 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261217160925eusmtip1a784d07a38f5aa5cb5bb61ffdbe255b6~yFldek4WF2112721127eusmtip1e;
 Thu, 17 Dec 2026 16:09:25 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Inki Dae
 <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, Andrzej
 Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk@kernel.org>, Peter
 Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Maxime Ripard <mripard@kernel.org>
Subject: [PATCH v2 1/2] drm/bridge: samsung-dsim: Unregister the TE
 interrupt before detaching
Date: Thu, 17 Dec 2026 17:09:14 +0100
Message-ID: <20261217160917.2405309-2-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217160917.2405309-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217160926eucas1p1646fe091fa497246c627650faf4c1d28
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217160926eucas1p1646fe091fa497246c627650faf4c1d28
X-EPHeader: CA
X-CMS-RootMailID: 20261217160926eucas1p1646fe091fa497246c627650faf4c1d28
References: <20261217160917.2405309-1-m.szyprowski@samsung.com>
 <CGME20261217160926eucas1p1646fe091fa497246c627650faf4c1d28@eucas1p1.samsung.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

samsung_dsim_host_detach() called the platform detach hook before it
unregistered the TE interrupt. A platform can tear down the DRM objects
used by the TE interrupt handler from that hook, for example by removing
the component that owns them, so the handler could still run on freed
objects.

Unregister the TE interrupt first.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/gpu/drm/bridge/samsung-dsim.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/samsung-dsim.c b/drivers/gpu/drm/bridge/samsung-dsim.c
index 480e568dd2c9..ebb7e8571c50 100644
--- a/drivers/gpu/drm/bridge/samsung-dsim.c
+++ b/drivers/gpu/drm/bridge/samsung-dsim.c
@@ -1989,13 +1989,17 @@ static int samsung_dsim_host_detach(struct mipi_dsi_host *host,
 	struct samsung_dsim *dsi = host_to_dsi(host);
 	const struct samsung_dsim_plat_data *pdata = dsi->plat_data;
 
+	/*
+	 * The TE interrupt handler may use objects owned by the DRM device,
+	 * which can be torn down by the detach hook. Stop it first.
+	 */
+	samsung_dsim_unregister_te_irq(dsi);
+
 	if (pdata->host_ops && pdata->host_ops->detach)
 		pdata->host_ops->detach(dsi, device);
 
 	drm_bridge_clear_and_put(&dsi->bridge.next_bridge);
 
-	samsung_dsim_unregister_te_irq(dsi);
-
 	drm_bridge_remove(&dsi->bridge);
 
 	return 0;
-- 
2.43.0

