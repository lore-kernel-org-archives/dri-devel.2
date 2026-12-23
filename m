Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7DE606A339
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Yu7laI77
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ECF010F147;
	Wed, 23 Dec 2026 12:02:04 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010056.outbound.protection.outlook.com [52.101.228.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBEEE10E0D7
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OYFLK554ctMxnc8MCqwS/deWgJ62WZiBcFyZ6lyLVPGjK9m+4CCxRA0kuGIxNLuJqBS+1RKLj7WaQiEpjKyYAKKUlLwxCTxVNw1kaxx8NcNmaOEKTPfbkQyXNVANN1HHnkDS7sc31nZrNGEQteP2DywuVa8/2vwa6Ycp3tbxKSiPUXf14MlzuoeZsbgIlek2DJuEtgynf0hpGUEns5SyAlJQqP6C7jYBsRaJh7zU7a8ew7J644W6YnQEV9BBU8geKlSINzJaGK1pWa28hCILi0l8M27DRSN6Dd8DWRWClFrPhALV9kfXnXkkSgJulZc5LIN/j1q/neFCS9EU3GDt2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+w7Pvis2kQ7gURKwg3CDyG9KoY4H/ZU6k5sPNIlhhMw=;
 b=bc2sb8XQNjxfH4HoyvNrZF4U/myoXQXCsu53ZIq6ZOwkyWKenZ/LH5uph1QI8ZKLkR4KOyYEMoznTcNiqNB1AHCQOqCA7MyL8xCTu8b2xBpCVn6fX8xfpeOZZmR+oGoZ72Wpr/DiKMCu+7k50f0upbcJhVGiR9+tXm866VZ2EV5nLnfVVxi6aZyM8dbAzHEcM/dhtXFKHqE3nliNSJ7dLA4S/IDz+rtui5DnaQJbE+VQimu3rD5yVcZ/9lSIJK0oHky0JXiDOyZokaX6VJuTEJ7RYHWXxote82p+R4KouEw4gC16NwhTYa0O/DWCPJUjyG6P4QK2a4YeN2GRwi9r6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+w7Pvis2kQ7gURKwg3CDyG9KoY4H/ZU6k5sPNIlhhMw=;
 b=Yu7laI77Stn0/6bZPsgnKK3iUVi9prg8lRegZ4Hkmv6fJyH/XgCYYefzzMKjzWXuQNk6IdTO2ksTKufSpYbgq3KsC8DBxwOhyTiAqyaiCMz6vpYYcjb9FWlXNDelr/oZS77UcCZN4HBzi8wBFqmB2SeXN+edphTOnQ2PgtVMXho=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16412.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 12:01:46 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:46 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: tomm.merciai@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Cc: linux-renesas-soc@vger.kernel.org, biju.das.jz@bp.renesas.com,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v12 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU
 support
Date: Wed, 23 Dec 2026 12:59:55 +0100
Message-ID: <1e50569492fea8ad46b81952219329549e2355c8.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0516.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::9) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB16412:EE_
X-MS-Office365-Filtering-Correlation-Id: 38127728-b1a3-4da9-dc4f-08df60ec84d1
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|1800799024|366016|23010399003|7416014|376014|56012099006|11063799006|5023799004|6133799003|3023799007|22082099003|18002099003|261022075727099003|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|38350700014|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: wFd2t9TJiuu/fSrzwJ1mOkenVpTtQ5aNT5cMoC8Che9foV4U5hOzV+4nQvLcJ08y9ALIXWSVXbRaIdAZ+6OYCNiSklZkkmsYzvmpdmTc0ZgdRvLZVNid9gZkNmgVIoqedsuLzOaNU8NlMILOB1wnaX4EFfnJ/k4ay10tICEx6gnZ1yhPUiyiRQam/x6GD0v/KURH7026cOcYOLVFtQjZfhp4aldTwhMKUvRLagD0gHbWEqczegcRg/kBPLgTcF4a8bxCSRtTSqGyWuSl1+TPLjEBElniV3MJpNhlqEWiiWHO0sEjbbcBrnHHCpN6X0PHXpuP9QzqsW/RrQ1deRX1QWGJfhk+uvJ8UrZlJsJY0hips2v7JslzLfGGnBfpOBhezSkj0u2V3XSXkNw5fnchs1C3+HCYzHXNCdMiALTzbeuX1eE3p8d+W3vInBNj68USfwkgxmB3Bj7nLghs2yxdoDxtuOZ5YuGhOjy7TmENrELrBajFz3IwKPSxkjgMEFDlEJs0oQa70G3nDlo/92Vb+OB4MIl4irtAB/PINMppVjgOL5CJkBDrpeOp4rwVqopyPSSNmiRzqxyWxIXwflZkFG5OLpT4JiSKfDlVc4dR0jacnPDe9zghZtNgEu8qdq1d/emIHTGQyLZKFFjL4Krmy5axqQYd6nTVFzSA8Lg4M7U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(38350700014)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4FQyxZqCCNdrb+etEaDw9y+ApXulsjJ3KQ9ZS0geaapO9BOE7aimycRM+Y7q?=
 =?us-ascii?Q?XqtU5v0xRRknVEeA4TCfU+GfxkVS1ArXko8zatCWMx6wZJ60iS32bBHOBDIZ?=
 =?us-ascii?Q?qmeAzTnq7vkKSGx9RZb3DgmUrS4fs4s5zoiqceFDznPRk/2UQwkb9u7Urefn?=
 =?us-ascii?Q?frK3zdG/jZgvHdRuMExQbJbZP4N5tFFkh35etakIRUcYS2TA+Hvh1OsYiLsM?=
 =?us-ascii?Q?OizHx+qj9GT5GsXyOrR5wFdmMbeO5RAkvs7jJ8AxZzHg0g63Ne4PaxYZHckf?=
 =?us-ascii?Q?X9uuFhbU+QFoH6X0wIloSvyu81G45qddGT05IrzkWgdRTvhW6LiIs3EyO+N5?=
 =?us-ascii?Q?9YlJauCYQ++VN//l+c8uktbzEPEd25Hozb9q4kXJqHoujjkuOKjmV+KgTMVs?=
 =?us-ascii?Q?ONfkv8pnIzVubjgUupP+Me88yACj4A49i3ks5Mq8wocD8DSOjGzvvuESsED+?=
 =?us-ascii?Q?cm4XuzuwJDJnulq8KZC/xivoivNn936zhl6ruQABwAdC1oCvIhiTjPdABZhc?=
 =?us-ascii?Q?yXYddG3w1x3Sm20Q70+T1eKE0cgMO71+cZQe3Adt9qdTOr3v6SwMEmzWW+j2?=
 =?us-ascii?Q?hGHi4TV3wk2gYnCvEWXCITvj+KNq9d0qLJukd4AjydfAaBjYC84E9lcZ6ZRQ?=
 =?us-ascii?Q?OE54y/ejeZPXF63KvDySNAQ6j0LlnlsRV4/AQHp/LOJs25FpXs6/0FwFgTg4?=
 =?us-ascii?Q?LbCKQtqUqKQNeZdPZ5pcQuP19x9FEkb4upnAO2gkuphNNicSSxkydt5nfZVc?=
 =?us-ascii?Q?mIm050n0AWOM7tRsXp2vOXIEGScjU86vULTAZfUj8W198CfXr4PJnDJCbPS3?=
 =?us-ascii?Q?sfA8/3AQvQHGiWE0iiE7C6bIEUBSfzkHUSySnXxhGWm38QTokHq8IOMxGrRk?=
 =?us-ascii?Q?PkfSMqlFs/R5bi0RuDnOK0eV7dGuUz8beFsBpTDY6C/AnwhQLukNFUV4J/I/?=
 =?us-ascii?Q?z/4hittWCyb8/l4imVpZgJw6gIf+ONf+ocSqWlRgcQJSEj5kKqZcJhoTdyvH?=
 =?us-ascii?Q?ZGUNdx241l/d72OQSxluLtgDQlL0BfxEey29fq5OuCjDrtojVLGGFuL3bdY9?=
 =?us-ascii?Q?jb5UMD+h5/Na3p6RUwRq7JO51Ma49g2n0Wcb9ICmCb57kxwcrxvfW+N2rsXB?=
 =?us-ascii?Q?vh/Z4hR6tuV1EQ0rPHci6/QB5Vb6Omz6pJs5GpslggWAwLZD5ip/qOEtnZYi?=
 =?us-ascii?Q?UpcmrA+jX6INErpJ5GhQ6OogF240tBuINYvl9z0ldTUfSru5YTdc9E/9Ug+/?=
 =?us-ascii?Q?F+qtv/ofAH66sMyGmomzBuxfUi/GFPjY1gq0V6RwHhdkiXRYQARXJo1C3hi2?=
 =?us-ascii?Q?1fyMyvDNf27a0jVYEGnGphRyNIQHpmufMzEP+ukvHbfCIGu6dd8j/8WcI8MD?=
 =?us-ascii?Q?QideDcOkMfyU9MPhm1FW6+Ly0o7SMykCxRFXAX3ewWgTCrjTmtqYvTE0qoow?=
 =?us-ascii?Q?Jy94WR8M4VWZ2nG3kDHcODqZiQiwkdmniQCjycZWGWbVTxkkulkd/F+y+28P?=
 =?us-ascii?Q?D5WEDHDhMw/x5Tldgb7fCAiHJSkzrNzvAeZpJq3UHJ/UnD2aR3+n6zw3NV8o?=
 =?us-ascii?Q?4AGLPf7/o8KASpc9jxPf0NjEFmdTWcn4zAHk9Gv4Y607tmBjpdVz/8ueXdm6?=
 =?us-ascii?Q?Ia2D1MuVLexEndY0G2zHPg5tjbOAmB9HZLjKi3P+qN6Ue+khUiovRXmTzSny?=
 =?us-ascii?Q?lxwtfH+gq2hmRgwygUDpQ0KdekosHA4lvt2KxBMgUrcU/3shUWv+ntj7gYbR?=
 =?us-ascii?Q?wkoqINN9cVErAXoscJhQfQShxMdfWgdEiphnp4qLTdMxSU1omkHf?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38127728-b1a3-4da9-dc4f-08df60ec84d1
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:46.7455 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ncyMBi7DHKqgUcKA4LVrfiKKhtlv2Pa/dqe7Ia1Sc41m7pNbEjxQWmD16DAlckXf9tT65HrAcBCOuQ+HDj1vOwZJYTHCj0Scq+X8ovjt3BAGf7kkpyvHres285/tn5W+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16412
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

The RZ/G3E (R9A09G047) has two DU instances which can both drive the
DSI encoder and channel 1 of the LVDS encoder. Expose them through a
single DRM device.

Request the LVDS duty cycle for the new LVDS channel 1 output as well.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - No changes.

v9->v10:
 - Dropped rzg2l_du_subsystem.c and the separate DU instance platform
   driver. All SoCs now go through the same probe path and the first
   available RZ/G3E DU instance acts as component master.
 - Split the driver preparation into separate patches.
 - Reworked commit body.

v8->v9:
 - Added newly architetture support creating an ad hoc component
   driver for RZ/G3E display subsystem that embed the 2 du instances
   into single drm device.

v7->v8:
 - Modelled using ports/port instead of port/ep.
 - Rebased on top of RZ/G3L du support [1]
   [1] https://lore.kernel.org/all/20260826174854.199139-1-biju.das.jz@bp.renesas.com/
 - Added mode_clock_min, mode_clock_max for parallel output.
 - Improved commit msg and commit body.

v6->v7:
 - Removed feature flag usage, rebased on top of T2H/N2H LCDC series [1]
   [1] https://patchwork.global.renesas.com/project/spl2-reviews/list/?series=694&state=%2A&archive=both
 - Reworked commit body as now outputs routing is based on endpoint id
   instead of port number.
 - Fixed rzg2l_du_r9a09g047_info instead of rzg2l_du_r9a09g047_du_info.
 - Added bump of RZG2L_DU_MAX_CRTCS and RZG2L_DU_MAX_VSPS to 2.

v5->v6:
 - Aligned ports numbering with the bindings changes.

v4->v5:
 - Fixed RG2L_DU_FEATURE_SMUX2_DSI_CLK to RZG2L_DU_FEATURE_SMUX2_DSI_CLK,
   update commit body accordingly.
 - Added features field documentation.

v3->v4:
 - No changes.

v2->v3:
 - No changes.

v1->v2:
 - Instead of using clk-provider API to select the right parent clock,
   based on the outputs. Just set the correct duty cycle based on the
   output, this reflects at CPG lvl to select the right parent.
 - Updated commit message accordingly.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c  | 29 ++++++++++++++++++-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h  |  3 +-
 .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.c  |  3 +-
 3 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
index 68f30aaf2f35..6b3fb2833d03 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
@@ -79,6 +79,31 @@ static const struct rzg2l_du_device_info rzg2l_du_r9a08g046_info = {
 	.mode_clock_max = 87000,
 };
 
+static const struct rzg2l_du_device_info rzg2l_du_r9a09g047_info = {
+	.channels_mask = BIT(0),
+	.routes = {
+		[RZG2L_DU_OUTPUT_DSI0] = {
+			.possible_outputs = BIT(0),
+			.port = 0,
+		},
+		[RZG2L_DU_OUTPUT_DPAD0] = {
+			.possible_outputs = BIT(0),
+			.port = 1,
+		},
+		[RZG2L_DU_OUTPUT_LVDS0] = {
+			.possible_outputs = BIT(0),
+			.port = 2,
+		},
+		[RZG2L_DU_OUTPUT_LVDS1] = {
+			.possible_outputs = BIT(0),
+			.port = 3,
+		},
+	},
+	.features = RZG2L_DU_FEATURE_COMPONENT,
+	.mode_clock_min = 5400,
+	.mode_clock_max = 87000,
+};
+
 static const struct rzg2l_du_device_info rzg2l_du_r9a09g057_info = {
 	.channels_mask = BIT(0),
 	.routes = {
@@ -106,6 +131,7 @@ static const struct of_device_id rzg2l_du_of_table[] = {
 	{ .compatible = "renesas,r9a07g043u-du", .data = &rzg2l_du_r9a07g043u_info },
 	{ .compatible = "renesas,r9a07g044-du", .data = &rzg2l_du_r9a07g044_info },
 	{ .compatible = "renesas,r9a08g046-du", .data = &rzg2l_du_r9a08g046_info },
+	{ .compatible = "renesas,r9a09g047-du", .data = &rzg2l_du_r9a09g047_info },
 	{ .compatible = "renesas,r9a09g057-du", .data = &rzg2l_du_r9a09g057_info },
 	{ .compatible = "renesas,r9a09g077-du", .data = &rzg2l_du_r9a09g077_info },
 	{ /* sentinel */ }
@@ -118,7 +144,8 @@ const char *rzg2l_du_output_name(enum rzg2l_du_output output)
 	static const char * const names[] = {
 		[RZG2L_DU_OUTPUT_DSI0] = "DSI0",
 		[RZG2L_DU_OUTPUT_DPAD0] = "DPAD0",
-		[RZG2L_DU_OUTPUT_LVDS0] = "LVDS0"
+		[RZG2L_DU_OUTPUT_LVDS0] = "LVDS0",
+		[RZG2L_DU_OUTPUT_LVDS1] = "LVDS1"
 	};
 
 	if (output >= ARRAY_SIZE(names))
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
index a53d96427c0b..0a44d3ee8b4c 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
@@ -27,6 +27,7 @@ enum rzg2l_du_output {
 	RZG2L_DU_OUTPUT_DSI0,
 	RZG2L_DU_OUTPUT_DPAD0,
 	RZG2L_DU_OUTPUT_LVDS0,
+	RZG2L_DU_OUTPUT_LVDS1,
 	RZG2L_DU_OUTPUT_MAX,
 };
 
@@ -35,7 +36,7 @@ enum rzg2l_du_output {
  * @possible_outputs: bitmask of possible outputs
  * @port: device tree port number corresponding to this output route
  *
- * The DU has 3 possible outputs (DPAD0, DSI0, LVDS0). Output routing data
+ * The DU has 4 possible outputs (DPAD0, DSI0, LVDS0/1). Output routing data
  * specify the valid SoC outputs, which CRTC can drive the output, and the type
  * of in-SoC encoder for the output.
  */
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
index e147db784785..320b1634e15c 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
@@ -81,7 +81,8 @@ static void rzg2l_du_encoder_atomic_mode_set(struct drm_encoder *encoder,
 	 * - LVDS path has DUTY H/L=4/3, 4/7 duty cycle.
 	 * - DSI/RGB path has symmetric 50% duty cycle.
 	 */
-	if (renc->output == RZG2L_DU_OUTPUT_LVDS0)
+	if (renc->output == RZG2L_DU_OUTPUT_LVDS0 ||
+	    renc->output == RZG2L_DU_OUTPUT_LVDS1)
 		clk_set_duty_cycle(clk_parent, 4, 7);
 	else
 		clk_set_duty_cycle(clk_parent, 1, 2);
-- 
2.54.0

