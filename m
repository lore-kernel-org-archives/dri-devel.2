Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4313D606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Qf8xuBmH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06EAD1124BC;
	Wed,  9 Dec 2026 16:51:20 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52984112497
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:51:06 +0000 (UTC)
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 25FEB1CF5;
 Wed,  9 Dec 2026 17:48:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1796834901;
 bh=J5F8ypfga/T6ALAZOX/VM3R+xJyCxIg+F+8S075vlvw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Qf8xuBmHHD/GaxySj4sAHR2jLcJTNAPVWhCiuMvxx/9CIPY1Ak2kjhnwLOvTFUn9z
 79r/cnUGrJCacrl75chpVD8Ji6GKMFTY70PKGfDiCn1ud2GJGh6wkykHaHcQURcQTO
 vw4n2o8X+MWZ0B92oqfteppdpclMvJpJadwFKIx8=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:29 +0200
Subject: [PATCH v6 06/12] drm/tidss: oldi: Use scoped helpers for the OF
 node references
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-6-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
In-Reply-To: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4910;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=J5F8ypfga/T6ALAZOX/VM3R+xJyCxIg+F+8S075vlvw=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbtnSXc8/B8huKKnkgVmqAXLhTEbhMJaAsQb
 RqMQBfxYvuJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7QAKCRD6PaqMvJYe
 9cqND/4qPwYVtzqov0DO5fjxTXvA/USlRoSJOvvELXvuX3aAOhLQWdPf4LcBl144uAjTArvLJhe
 opKQVEvYMYEdBn1Fl0XpPgUAlaQQw2U0mbfrsYu0Jayhmi24a83SlKpuizwSneu42PxGWT7etai
 SkqhBepHJOIbnLrG6TKD+l++hMgJABuRzBPZXJvFbX4KtSfWmo1jkRzaPmSCSz6XRWInlcjaM1r
 35v4yyvFKO0vVUnpflTOiR+BdNWXbRUd9GiLOL58h6zsKEiY3wLErz/AtlDTB/HIr89bnzFEdkd
 r1RNld7gTt/hrKcbMAEPUFUfoL9uFs8oOvpXPYrfDufx8I56AfrjZSoUXDI290/+vtiSpLHSj/m
 b9UC6PpQwq0+hJ31IPFfi2/lMAwd0+TT71pQJUMesieu6g3uyEethaEtVpwTOEUqstv3p3AUE4L
 nmEcmRULFvhL9mW+sD2C7/+6X1U0ynsxJeTEP867HT/PiZiPCFAZwBTvmYr/HYtjfe4G9QHj1Se
 zESIg71VYatg5iStbHGt+pegl8qJJvU6E64Eljg/tur2h1eg6mHHeN4u9YHyYNwMcPCUVnE1U4H
 F/7LISm6C/mRJuEQ/98WtYinoaC2FDlYyyoDVexnebeZZa/DxGwqIeIyADg0FBzYJ+9qMJHizEC
 jsbwsFJEzkH7/pg==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OLDI driver does quite a bit of manual OF node reference handling,
with all the related error handling gymnastics.

Use __free(device_node) for the node references, and
for_each_available_child_of_node_scoped() for the child loop.

The initial assignment lines do become much uglier to my eye, but I
think it still pays off.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 73 +++++++++++++-------------------------
 1 file changed, 25 insertions(+), 48 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index e8cbe232e3c1..57e414961a00 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -356,8 +356,6 @@ static const struct drm_bridge_funcs tidss_oldi_bridge_funcs = {
 
 static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 {
-	struct device_node *companion;
-	struct device_node *port0, *port1;
 	u32 companion_reg;
 	bool secondary_oldi = false;
 	int pixel_order;
@@ -366,7 +364,8 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 	 * Find if the OLDI is paired with another OLDI for combined OLDI
 	 * operation (dual-link or clone).
 	 */
-	companion = of_parse_phandle(oldi_tx, "ti,companion-oldi", 0);
+	struct device_node *companion __free(device_node) =
+		of_parse_phandle(oldi_tx, "ti,companion-oldi", 0);
 	if (!companion)
 		/*
 		 * The OLDI TX does not have a companion, nor is it a
@@ -374,16 +373,12 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 		 */
 		return OLDI_MODE_SINGLE_LINK;
 
-	if (of_property_read_u32(companion, "reg", &companion_reg)) {
-		of_node_put(companion);
+	if (of_property_read_u32(companion, "reg", &companion_reg))
 		return OLDI_MODE_UNSUPPORTED;
-	}
 
-	if (companion_reg > (TIDSS_MAX_OLDI_TXES - 1)) {
+	if (companion_reg > (TIDSS_MAX_OLDI_TXES - 1))
 		/* Invalid companion OLDI reg value. */
-		of_node_put(companion);
 		return OLDI_MODE_UNSUPPORTED;
-	}
 
 	*companion_instance = (int)companion_reg;
 
@@ -396,12 +391,11 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 	 * OLDI TX ports are connected to. If they are marked as expecting
 	 * even pixels and odd pixels, then we need to enable dual-link.
 	 */
-	port0 = of_graph_get_port_by_id(oldi_tx, 1);
-	port1 = of_graph_get_port_by_id(companion, 1);
+	struct device_node *port0 __free(device_node) =
+		of_graph_get_port_by_id(oldi_tx, 1);
+	struct device_node *port1 __free(device_node) =
+		of_graph_get_port_by_id(companion, 1);
 	pixel_order = drm_of_lvds_get_dual_link_pixel_order(port0, port1);
-	of_node_put(port0);
-	of_node_put(port1);
-	of_node_put(companion);
 
 	switch (pixel_order) {
 	case -EINVAL:
@@ -437,26 +431,17 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 
 static int get_parent_dss_vp(struct device_node *oldi_tx, u32 *parent_vp)
 {
-	struct device_node *ep, *dss_port;
-	int ret;
+	struct device_node *ep __free(device_node) =
+		of_graph_get_endpoint_by_regs(oldi_tx, OLDI_INPUT_PORT, -1);
+	if (!ep)
+		return -ENODEV;
 
-	ep = of_graph_get_endpoint_by_regs(oldi_tx, OLDI_INPUT_PORT, -1);
-	if (ep) {
-		dss_port = of_graph_get_remote_port(ep);
-		if (!dss_port) {
-			ret = -ENODEV;
-			goto err_return_ep_port;
-		}
-
-		ret = of_property_read_u32(dss_port, "reg", parent_vp);
-
-		of_node_put(dss_port);
-err_return_ep_port:
-		of_node_put(ep);
-		return ret;
-	}
+	struct device_node *dss_port __free(device_node) =
+		of_graph_get_remote_port(ep);
+	if (!dss_port)
+		return -ENODEV;
 
-	return -ENODEV;
+	return of_property_read_u32(dss_port, "reg", parent_vp);
 }
 
 void tidss_oldi_deinit(struct tidss_device *tidss)
@@ -615,31 +600,23 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 
 int tidss_oldi_init(struct tidss_device *tidss)
 {
-	struct device_node *child;
-	struct device_node *oldi_parent;
-	int ret = 0;
+	int ret;
 
 	tidss->num_oldis = 0;
 
-	oldi_parent = of_get_child_by_name(tidss->dev->of_node, "oldi-transmitters");
+	struct device_node *oldi_parent __free(device_node) =
+		of_get_child_by_name(tidss->dev->of_node, "oldi-transmitters");
 	if (!oldi_parent)
 		/* Return gracefully */
 		return 0;
 
-	for_each_available_child_of_node(oldi_parent, child) {
+	for_each_available_child_of_node_scoped(oldi_parent, child) {
 		ret = tidss_oldi_init_one(tidss, child);
-		if (ret)
-			goto err_put_node;
+		if (ret) {
+			tidss_oldi_deinit(tidss);
+			return ret;
+		}
 	}
 
-	of_node_put(child);
-	of_node_put(oldi_parent);
-
 	return 0;
-
-err_put_node:
-	of_node_put(child);
-	of_node_put(oldi_parent);
-	tidss_oldi_deinit(tidss);
-	return ret;
 }

-- 
2.53.0

