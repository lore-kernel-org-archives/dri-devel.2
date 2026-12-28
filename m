Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA85606A686
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:25:34 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82A9A10F4EA;
	Tue, 29 Dec 2026 10:25:28 +0000 (UTC)
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BEDC10E5A4;
 Mon, 28 Dec 2026 13:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=benjamin.gaillard.name; s=2017-08-15; t=1798464391;
 bh=0DRU8rVewY45YDaT26a8zvZoVv6MmAUyUtnDIkHzAj0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=QctU4vciaw/BupszfiKr9pto3gYA1z21Vq03oC/Rnc8h5YTJIaXD2knJUnAXqBizp
 /Mh22JoxF1Vf7VN5XC4NB3/SFACRMedstLCiUY2Gbp6BGuIeLRo0zi+140Oxyf9969
 hy3C9tcTeYj3233VOXXh+xpuVFPN1AGMVbP6XvGg+s3aYqYJ5AJw/f5bvpA6rx4g0i
 vat+rvQ7JtGyqWA3+HQLhwjS/qhhWxvG18KmhKIToPNPkHoWAjt9vfSq29zwgprjpI
 hQrHKE6a4XNBelA9sQZ0x3SHyMsMe/UiHbMxhdVNkrbWf49CV4QJacLWfnDHtV7G64
 XVITBU5uOzefQ==
Received: by avoton.xop.fr (Postfix) id AA0B18D84C;
 Mon, 28 Dec 2026 14:26:31 +0100 (CET)
From: Benjamin Gaillard <git@benjamin.gaillard.name>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Cc: dparravicini@gmail.com, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org,
 Benjamin Gaillard <git@benjamin.gaillard.name>
Subject: [PATCH v2 2/2] drm/nouveau: probe the DP output first on DisplayPort
 connectors
Date: Mon, 28 Dec 2026 14:25:42 +0100
Message-ID: <20261228132542.13871-3-git@benjamin.gaillard.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228132542.13871-1-git@benjamin.gaillard.name>
References: <20261228132542.13871-1-git@benjamin.gaillard.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniele Parravicini <dparravicini@gmail.com>

nouveau_connector_ddc_detect() walks the encoders attached to a connector
in list order. Dual-mode DisplayPort connectors have both a TMDS and a DP
output, which share the same HPD line, and the TMDS one can come first.

Since commit a69eeb37f90d ("drm/nouveau/disp: add output detect method"),
an asserted HPD is enough for the TMDS output to be selected. A native
DisplayPort sink is then taken for a DVI/HDMI one, its EDID can't be read
over DDC, and the connector is reported as disconnected.

Only the DP output can tell whether the sink really speaks DisplayPort, so
ask it first, and fall back to the other outputs if there's no response
over AUX, eg. with a passive DVI or HDMI adapter.

Fixes: a69eeb37f90d ("drm/nouveau/disp: add output detect method")
Cc: stable@vger.kernel.org
Link: https://lore.freedesktop.org/CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com/
Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
[Benjamin Gaillard: probe the DP output only once, drop the connector type
 checks, reword comment and commit message]
Signed-off-by: Benjamin Gaillard <git@benjamin.gaillard.name>
---
 drivers/gpu/drm/nouveau/nouveau_connector.c | 22 ++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index ebaa29f..b85238b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -418,6 +418,19 @@ nouveau_connector_ddc_detect(struct drm_connector *connector)
 	int ret;
 	bool switcheroo_ddc = false;
 
+	/* Dual-mode DP connectors share HPD between their TMDS and DP outputs,
+	 * so HPD alone can't tell them apart.  Try DP first, and fall back to
+	 * the others if there's no response over AUX.
+	 */
+	nv_encoder = find_encoder(connector, DCB_OUTPUT_DP);
+	if (nv_encoder && nvif_object_constructed(&nv_encoder->outp.object)) {
+		ret = nouveau_dp_detect(conn, nv_encoder);
+		if (ret == NOUVEAU_DP_MST)
+			return NULL;
+		if (ret == NOUVEAU_DP_SST)
+			return nv_encoder;
+	}
+
 	drm_connector_for_each_possible_encoder(connector, encoder) {
 		nv_encoder = nouveau_encoder(encoder);
 
@@ -425,13 +438,8 @@ nouveau_connector_ddc_detect(struct drm_connector *connector)
 			enum nvif_outp_detect_status status;
 
 			if (nv_encoder->dcb->type == DCB_OUTPUT_DP) {
-				ret = nouveau_dp_detect(conn, nv_encoder);
-				if (ret == NOUVEAU_DP_MST)
-					return NULL;
-				if (ret != NOUVEAU_DP_SST)
-					continue;
-
-				return nv_encoder;
+				/* Already handled above. */
+				continue;
 			} else {
 				status = nvif_outp_detect(&nv_encoder->outp);
 				switch (status) {
-- 
2.47.3

