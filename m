Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B68606A337
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=MI83nlSr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50CC010F1F0;
	Wed, 23 Dec 2026 12:01:42 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011034.outbound.protection.outlook.com [52.101.125.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73EB810F1E2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hCOXZm5HdO4k32gRQB+o71COJ+9vCOhKESiV+bquYXrmIqN58bdeXWoO7qWhZdW4wO5wxEmMPS/mWSMkbOjsuIKbnpVwr1LOm9QWusTwh3diak4saNwE04G0q3400Nhrfpy9WPjhSukaSOypGPyejaryckrugKVR2fzjybGr0+lCn+eZjhRML1MsOGpyHLK2beBVV5nnWVFoQ44N2m2U4Lo2iZUCwhOmDbWk2ITiXl13/ibAvsdPtKZfl+tJpK56OvXVBOdAeHEYHo/Gru1SIlSnPZjMafXLnl24SLcZ9nodO+GtFzHTqojfky+N/YEwL0qD0Mu81eqN2wmW99faxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j29N9i5ouHeIui6IpMK/+j97AnQIONdptLdp+/9JyWc=;
 b=Ppgtl6fQ1XJVUMgWFi6LhynbRw3XznUvyCyQpuZK4gvEKr0Y8+lHw7UHagRdtXnMFJtIaE3rhwAggrvQMfwxchdCS+ZdKucr4ikjS4KLLzNZA6TgaGhkq8k50tAXzpqH8EckCeYTQve6koCfKraSn1Ki7K92GEYiXOHVGKuaSU8ZPgxbPCLG23OJjVz0gYepRdMHK2Jw8AXKbhiaobKAmwk56XCIIUFXCOAgD+CXnD53oRMhNRxTI3zNnGT1pF7qyLFc60eICVVqt9I7JH7xct/N5p+LqRoMyl2EgcS0CU5TiFoEMXd3Q7ZdKks6/LhPHgPeGT23b5A+9yHiMYXVkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j29N9i5ouHeIui6IpMK/+j97AnQIONdptLdp+/9JyWc=;
 b=MI83nlSrcCsP+zkOmhrzdwD+qziUl2R1US/+VBhoNl6Zpk/UUFmmac781w19x1oyohDrmZT1ZX3isAVtg/KtSZHvmlh9N/pa0O2d/0xvw82RrnfFgBfh1bQWhfI1kX7IBmCJ0ALtg8LiLIAVxgebR2zJNdAVLZFDcPtuyOriwiI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16412.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 12:01:27 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:27 +0000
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
Subject: [PATCH v12 09/13] drm: renesas: rz-du: Separate the DU instance from
 the DRM device
Date: Wed, 23 Dec 2026 12:59:52 +0100
Message-ID: <f6edfde3a8297f2d0c1bce73b36996fe71f8c75e.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 71809fd8-4102-4252-f5a9-08df60ec78fa
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|1800799024|366016|23010399003|7416014|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261022075727099003|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|38350700014|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: vjGFUp0FLR0kJfzeTYSZ7yqD8Pw1rBrTXZ6E5pI6GXnym58f3tLlRkqiMhPei030cQGieK4c1SZv9jpMXIalqcJ5b+dUe5GU8zSve7ic1pH12/ATaD35iu5MHgfwO/rpd+iMv0axdAkK0q3XcQet6CpYcui5GKxcwlEebsccyhhcBepv+gXO4pFZh4IaddEfaA2cURzCwqoB5wSWYK1f3BHb5BcpZDWcBNY1QHt2O0sZbFq3iUelSzgNikW+TCzAK2zkddUDLGu8HMULzax4aP14eDZ2azZaF8371AH/SqJCITgsmI/1yf+2CH8SDrBBRsaOup3cMxiZCI7R96MrmstQw0fDumG0/d9hcMl2VwnVo7C13G5aEKTZnWjzFM1LikSEd/E55qWlmCM5yIiFnyto8cJxN5W3LbiCcKeAXdu9hHWvTE79Qn3v1RqutsQTadYz3DrkQ/6OEx6/hu7gchyaeTPnrIekFTWXTAhHw55I1uHBBVG88i1GZKTN9k9cgnjy39/GBexFMaRcFVV5qnee44V9CJV/97qXuccydYw2X4aP3dAI4m/29nkJYh/rEw3YPcv9OtnTbD1g0aqdKPeTZUe29cug2sGk+wND9OEKck5UYHDwn98lEciPUm/q/7vyOLCI11lic3Pk2WwnPrQ+pqP/BBWq9xHK54DP31rHwoM6+RR6LDbmj8kxHpg3jwd1s9MWPIN0YL9N1c7cQ7sQFDxjoT0KTJLCbc1Jl5I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(38350700014)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8HJltGTu+5SUvVWG5O+F6KhODGt7YqnQ4aiOIjRg722b7YQ5fceMyHuP0qR8?=
 =?us-ascii?Q?jRjE7c5UasAhyaR94Lqr9BaK8FzY3Xk1a28CiA1IMUM2EJYtjNzXYllPHrlM?=
 =?us-ascii?Q?MC1LAg7wSNENCQODYWxNR2N4TwdKVFpelY41nO/OepS+VqhhcuzxYbGGiCJF?=
 =?us-ascii?Q?n9wVgTgtGUompLetIylDq3QXVTUffIMvj4kscf5p/MsEDZiz9OHh/9Biiarw?=
 =?us-ascii?Q?Av46WlUFnCUJQnzsmDM1uoCv6MlLc3rbIjLTlMeCmr6HxRXS3olGgXCokcfZ?=
 =?us-ascii?Q?OpYBYO7j4E+9jX5VOCA2a4/sKmYDjCKuuDTeMVIpZf2zAtbnIDeTBXkG3VGP?=
 =?us-ascii?Q?cqykuX3iTbYWKokYMPs96/avsfLUnf8HCp6XbwU6UT9tk3bPEIc63KNvahQU?=
 =?us-ascii?Q?+DboPWQByNaaMlutsWtlRzGe0bO/2hsE4ZZrA0/aACmNGVFH25QL96Dw7QAA?=
 =?us-ascii?Q?dz3KmWoh3XQvgVS7vJokgypuO7T+fug+ehLQUEY0CVcb2NgjW//qxUVI/kZA?=
 =?us-ascii?Q?NSgzcdW/fmsWOiZAgf3ozTL665WB4G56YU2rrxA9OX9zeIBe4+cQOMValZmx?=
 =?us-ascii?Q?UBJXvfKOcEOfpsYeoMvj31pQ9PFJZFhi7ihdP8UWg4B++hSl6ak8/3J5uNI1?=
 =?us-ascii?Q?591mXMPU1cj4b0eVdOTrMwphDjSS1a8vwlBwTZ2bZ6dSp8fVeBG53laGK4MW?=
 =?us-ascii?Q?XKQ0uHx1sxOAuvvDhQnzxupxwFRtBHBYrLp5212boJljRYQc6XVcRcsiKe1t?=
 =?us-ascii?Q?qYpsmHJ+Vb9R47iJH9ia1j2LedmPDGhgDEjNOUaexQ5R/3EnMphmvmqpUYXI?=
 =?us-ascii?Q?aosdSrXZQns96uoQoEFkpIHAi2czVEjfc1HnwHEpfiYaJ6U4IgjGAAlGtTT4?=
 =?us-ascii?Q?YWF1w0uTKTBuKodL9MkrdlKFBC2EKiszFIXPy8RSG/TK0uV/5Ggt6LtaCBa2?=
 =?us-ascii?Q?n169vHThSQwSLm29Fx/9Jnj8Q5L7THgN9VQ+4Kp6wBTmav8lNUSjhH/8smc/?=
 =?us-ascii?Q?Px6t2CP95ixSx/8+BBgQIspeB9nA8FENvJ4Gnz3+wibCzOiy56UCt/OX2Nwk?=
 =?us-ascii?Q?EY0jONjX40UvllDSl7RrKtN0+YaiScVspuBoNJPrmrqm1HMdcWk2SLCV80h7?=
 =?us-ascii?Q?JYiYzvEWaDtO3+cb4+Qo9QaULlbT6F2ZLFqbj3KRVVxTredHXw9xUq5VcUse?=
 =?us-ascii?Q?jkleb1+UCPHaoWtOEqjogL6Xu4hLZohbH3Gd/mmztyJmxhAQTc2W/9c9XONE?=
 =?us-ascii?Q?Vp2icyBHFPPLhqr6Ln0NIj9qnjPowpZ5QlE2jbREz4auX1C7gBVw/uGhl6DQ?=
 =?us-ascii?Q?5pD4+u8fKa6NhhfrWh1N+WeDZFKPq9qixNULZdqldmI9s2H+v0mAZiHFNwO6?=
 =?us-ascii?Q?lyUFynvktMo/l1uDGgHFregcobjGQ/5a52UD1eAmuMvKbprQX4zmr7QkL1sp?=
 =?us-ascii?Q?xVHYt0bo8oD03dAVDSMhnC6SLqeKr/5HG4iieuHGY0qjPn3t7tIwATVsxYYt?=
 =?us-ascii?Q?4NIDv5Vp9DMjCaIXxPS2JPhcTIsOIUh2ux3A1b9Yqxcis9shsKYXuGvuuI3M?=
 =?us-ascii?Q?4O8+Wn9YLtEA7bktJi3sKPVWQTvfQzhReUhrve1OYwgaC1I25sNf5AlEYqVv?=
 =?us-ascii?Q?yoTZ0VWtiWtr5AEvZqIVSPkIHl93bQ3MI5UzR1OPop2o8Tmm4GWPYPBIvJAR?=
 =?us-ascii?Q?JLfzbmFD0DbiY35POY+loreFZ6EP/s3QOVXGweD6TCao9xM+hdiRWprJGxeB?=
 =?us-ascii?Q?vt1OpsmSRlup6bvnOCFbCMY4Xz4DsK+CrpZrMpiswD7VDWv8Q35t?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71809fd8-4102-4252-f5a9-08df60ec78fa
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:27.1096 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Fih01dyKzSnrdcjF6Td0PPialBMiJey/fk9gwoxVuUs3awitoXupM0vXdOh2RAsdWEHe0JXyOrnN/ctC6Wju8n3SymH4c+fIRvht7+aV0tK/T2lYH5imz+WQG/B1ZNG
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

On RZ/G3E two DU instances share a DRM device, which can only be created
once both instances have been probed.

Move the allocation and initialization of the DU device structure to a
new rzg2l_du_instance_init() helper. The structure holds the KMS objects
and is allocated with the DRM device, as they are released with it. The
registers are mapped there as well, and the DRM device is stored as
driver data for PM, remove and shutdown.

No functional change intended.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - Dropped the devm_kzalloc()'ed rzg2l_du_device. The structure is now
   only allocated with drmm_kzalloc() in rzg2l_du_instance_init().
 - rzg2l_du_instance_init() now takes the struct device, gets the match
   data and maps the registers itself.
 - Store the DRM device as driver data and use it directly in PM ops,
   remove and shutdown.
 - Reworked commit body.

v9->v10:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c | 67 ++++++++++----------
 1 file changed, 34 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
index 0a776fd6ab0f..04c8e39d70dd 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
@@ -147,21 +147,40 @@ static const struct drm_driver rzg2l_du_driver = {
 
 static int rzg2l_du_pm_suspend(struct device *dev)
 {
-	struct rzg2l_du_device *rcdu = dev_get_drvdata(dev);
-
-	return drm_mode_config_helper_suspend(rcdu->ddev);
+	return drm_mode_config_helper_suspend(dev_get_drvdata(dev));
 }
 
 static int rzg2l_du_pm_resume(struct device *dev)
 {
-	struct rzg2l_du_device *rcdu = dev_get_drvdata(dev);
-
-	return drm_mode_config_helper_resume(rcdu->ddev);
+	return drm_mode_config_helper_resume(dev_get_drvdata(dev));
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(rzg2l_du_pm_ops,
 				rzg2l_du_pm_suspend, rzg2l_du_pm_resume);
 
+/* -----------------------------------------------------------------------------
+ * DU instance
+ */
+
+static int rzg2l_du_instance_init(struct device *dev, struct drm_device *ddev)
+{
+	struct rzg2l_du_device *rcdu;
+
+	rcdu = drmm_kzalloc(ddev, sizeof(*rcdu), GFP_KERNEL);
+	if (!rcdu)
+		return -ENOMEM;
+
+	rcdu->dev = dev;
+	rcdu->info = of_device_get_match_data(dev);
+	rcdu->ddev = ddev;
+
+	rcdu->mmio = devm_platform_ioremap_resource(to_platform_device(dev), 0);
+	if (IS_ERR(rcdu->mmio))
+		return PTR_ERR(rcdu->mmio);
+
+	return rzg2l_du_modeset_init_du(rcdu);
+}
+
 /* -----------------------------------------------------------------------------
  * Platform driver
  */
@@ -172,8 +191,7 @@ struct rzg2l_du_drm {
 
 static void rzg2l_du_remove(struct platform_device *pdev)
 {
-	struct rzg2l_du_device *rcdu = platform_get_drvdata(pdev);
-	struct drm_device *ddev = rcdu->ddev;
+	struct drm_device *ddev = platform_get_drvdata(pdev);
 
 	drm_dev_unregister(ddev);
 	drm_atomic_helper_shutdown(ddev);
@@ -183,51 +201,32 @@ static void rzg2l_du_remove(struct platform_device *pdev)
 
 static void rzg2l_du_shutdown(struct platform_device *pdev)
 {
-	struct rzg2l_du_device *rcdu = platform_get_drvdata(pdev);
-
-	drm_atomic_helper_shutdown(rcdu->ddev);
+	drm_atomic_helper_shutdown(platform_get_drvdata(pdev));
 }
 
 static int rzg2l_du_probe(struct platform_device *pdev)
 {
-	struct rzg2l_du_device *rcdu;
 	struct rzg2l_du_drm *rzgdrm;
 	int ret;
 
 	if (drm_firmware_drivers_only())
 		return -ENODEV;
 
-	/* Allocate and initialize the RZ/G2L device structure. */
+	ret = dma_coerce_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
+	if (ret)
+		return ret;
+
 	rzgdrm = devm_drm_dev_alloc(&pdev->dev, &rzg2l_du_driver,
 				    struct rzg2l_du_drm, ddev);
 	if (IS_ERR(rzgdrm))
 		return PTR_ERR(rzgdrm);
 
-	rcdu = drmm_kzalloc(&rzgdrm->ddev, sizeof(*rcdu), GFP_KERNEL);
-	if (!rcdu)
-		return -ENOMEM;
-
-	rcdu->dev = &pdev->dev;
-	rcdu->info = of_device_get_match_data(rcdu->dev);
-	rcdu->ddev = &rzgdrm->ddev;
-
-	platform_set_drvdata(pdev, rcdu);
-
-	/* I/O resources */
-	rcdu->mmio = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(rcdu->mmio))
-		return PTR_ERR(rcdu->mmio);
-
-	ret = dma_coerce_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
-	if (ret)
-		return ret;
-
 	/* DRM/KMS objects */
 	ret = rzg2l_du_modeset_init_drm(&rzgdrm->ddev);
 	if (ret < 0)
 		goto error;
 
-	ret = rzg2l_du_modeset_init_du(rcdu);
+	ret = rzg2l_du_instance_init(&pdev->dev, &rzgdrm->ddev);
 	if (ret < 0)
 		goto error;
 
@@ -243,6 +242,8 @@ static int rzg2l_du_probe(struct platform_device *pdev)
 	if (ret)
 		goto error_fini;
 
+	platform_set_drvdata(pdev, &rzgdrm->ddev);
+
 	drm_info(&rzgdrm->ddev, "Device %s probed\n", dev_name(&pdev->dev));
 
 	drm_client_setup(&rzgdrm->ddev, NULL);
-- 
2.54.0

