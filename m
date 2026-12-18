Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70911606A68A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=XUR9iRNK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA8F41135F3;
	Fri, 18 Dec 2026 11:32:39 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010013.outbound.protection.outlook.com [52.101.229.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A83B31135F1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v8MF08ho40fdQgWm5yioTfj9uiuAEI0+zJyFQsJ2ThjFAMzPWnOZqBBN2IgerMUfygnHUrQbIE+zLXxJz5m3gYB74QqLI4tMlfJFuaObBLsi5ml/dov8SBc3dgxhNn54CaNyT3iSaL1OhKafBRgObih3qATdUSi8WspDr0nOlq/4dFOsmRaPMgAGnN1If8iwXNTrPi/V50mLXSHHci6yv2uxT1+wYzhHjcLPCv+UhT67FCv+Bs1lxPOWA0N5hKO1XP4vU+McgFED7N9GpFMbIs5LOSe0PYZBFzcAVm5gelvQ0x8ihJFNl5Jr0xKs6c3QkMobyUupQrraWsnPJ6JI7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vGOqVZe6+S3JYEy0b9o+l+zsa+/62x9CjLXl16ueBt8=;
 b=kwXKOyqFFxi+dEYVWQ8Yyqk1aB5wTakClWVb9Ana1qi4DphWtxcbHHtZKC7L5JZo7XkpiigfF48OlguoUJpV2cEyBciExHpw+o0GOEi7FqsYwTymKmZPgmJtfapySzs3+Dy/7rGv/pr77R7wKciUU4gPZ+ED7YYu4im2aDRGFUMub+edj6tKTNrimU9GvyUD/Beh4BMX+3H/nxm9icUMZQOO4ze1ik9gegcdaWb7hNWmUwXPLpcfhqBwa6DKXVK2NwigucjfAwFu33tqDx2WsclIwEwnsJcXUssyqDRJSjvfeEJ4sxwTbCRBz3IlQT0qj+j3oepYu5F5Ad7x1+SlQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vGOqVZe6+S3JYEy0b9o+l+zsa+/62x9CjLXl16ueBt8=;
 b=XUR9iRNKBZwe2+xbDQSZDfc/DtXc8bWdg6q+EiNSRBp2buxS9R34//IMZaLF6ChXvu7rNxVH6Fnprwz4nLSu5ranvgqnRMln0GKhrZ1lQrqvPbNpzmvnsRny45yvkJADMpeGw6KxfCv+6/9dFA9emKax7jFF1XK3LFVvzgaIwK8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:28 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:28 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: tomm.merciai@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Cc: linux-renesas-soc@vger.kernel.org, biju.das.jz@bp.renesas.com,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v11 09/13] drm: renesas: rz-du: Separate the DU instance from
 the DRM device
Date: Fri, 18 Dec 2026 12:30:23 +0100
Message-ID: <7dafc73758a71136fda5d32bf10385b8296adbd6.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PAZP264CA0240.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:238::15) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TY4PR01MB14449:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ff47ff7-449c-4075-da47-08df5cfa9870
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 9u2dG9BM3SaVlyHNBZCOSDuCQQGWFOqC/RWpnHt41tRA8ICLeaJJCdTFCHKdpl4BRpWGRpUf3q47cPK7EsGh93SFn4VmpPNSP/eI53l7vX2XYgK5muzdbQ4XkTb90cj0zfhMt8fHjP+Z9HSner0jHRHO147CiVkwZfr0MgKHG9wh8yblithSOKHnuPmui+Ch0tnWRjnVdDcNDY+Aqln34KoIjZhpDUq/+HJHM12KINi4OsDdsFIuwtl0LAJhCvBKqs56Z9MT6XjeXhvQOBHvuLyyO9Z8bbumaOzsZ+dSd76kQqegnPFGnpzOKqCrcJYvsOwqdHkcvSdmjZzzcpVafwZ097cnuVluvOViMCoQCTdvMXgVik4EmIKW8ID70WylHDxFYsJCMRJCH6vloMsiLCStBDO/sBCTNzADHcTFLaF3rMpHUAplylHHsc/hHnL4wtM+O6an4EEYFv3j7p+axEqKCYIg/AmrfEA95CWXQpM/YTEV2hjAyT7kKx+/P13pL+/PRuMYJ2cI3xf7+1d/omfgKhAPqNcnhFsa/g6u9xLTOX7OEUuoR4hfDgYy3mANq85GlnfuhJjLRMXDSu0nyH1mfpBZ6DloHyuDerGQ4UvEB8bliB0qIFQzokNY2WOZJ4U6btCQ/PYj6qIVtnT6JzlzgvU+pn8gz1+bUCq7L1fDxtzihWkulSXS9iUWig7rRyp0OuM3aZYFhYjtBesdMX2mS3nrtSzQbef90ZA2imY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QcdyzkL/JrsD6sS8O0zcvs3lvIrj0CV8+y9z17w07iuyawDkZKVvBTYx6QeF?=
 =?us-ascii?Q?u93lfKM21ivLn/IPB5NxzMZ5MBwZk/9XiXSHrcB2aj7GzvD8e+Un04AmXis2?=
 =?us-ascii?Q?aWvEN7Wdnz5lAFLYQrSIEIN6G2d5Z+7dzDgxzW3GYZ5CNWlxIHU+8y/S7EiT?=
 =?us-ascii?Q?H4BivGv2A8mDfTos/1zhvqs5MKbXe08pSfk97EoHc+8v+Z5z67s38D7SJ9+T?=
 =?us-ascii?Q?zAngFUwuX/HX7qCwd2blKTYyfQru7FLMruJeGvAitgFkZtp5RLOehcMPi3MX?=
 =?us-ascii?Q?2xgpe6Ke21teLKIaNl15KfO9xlYGSop37pU24Dg3GoyMUd3RVJwP556wJ0wj?=
 =?us-ascii?Q?vUds1u3iTzcMii9na+2R3/eCzS4O6Gyu5FdK3hPeljQU82eodEnheKa4Nhui?=
 =?us-ascii?Q?31EmosD+Uif9ZEFLhH1zt7PABoNdH6BmNB4YNOA4Hxnxon7IQDJn17xp9cR6?=
 =?us-ascii?Q?rubmY5eBggiJqL3KaFH0j2rq4YVJA5AWuJ3+Qg91vXvfZabr09DsyW8u2EhT?=
 =?us-ascii?Q?5TB4fHQ6eEJ/r+Ukto6o5MHOSL9iOYi2UNLl2CQ2Sy7s5/ami6aNszmSLu+T?=
 =?us-ascii?Q?yPRlZg0t4F5/fan8reZt/2K5Ttep/+Qkgzp1QJvz0u9y9kAWoVc+hfHa0mhl?=
 =?us-ascii?Q?zIV4yrTTbTEtjhyCOGIMYxAmMLDz2/JskfQW7BMjfNI9Fq4OSrJ7JW5qGQGz?=
 =?us-ascii?Q?OAL9YgZiJH1oNi1rnEbVEgu59EU8p7MgLta5viIVjsDVUZG0rccGDcuS5wPW?=
 =?us-ascii?Q?ElBWCLwGCKwrCz6lnU8zfSItF9wVVfBFiXBYt2zlvfabc+mGvq1Zv+u6gbUJ?=
 =?us-ascii?Q?QT5R+K2P7fOTM5pySIaQFBuNAsNCDHVAs+GoF/bDRzAqyWc/Cxdq7EwYQb+e?=
 =?us-ascii?Q?BDhG7ymsNBLtJFXyA5MIKdSUCSMmiXhQ/MWHQrIgSVlOtZ8VAW8rK0zv81JJ?=
 =?us-ascii?Q?jKPf3r5BOfFFi2FD7GgY1jlTraQPmItPvcquAMdYH+lLs2djVQThFZDP59/+?=
 =?us-ascii?Q?+eEi/QoSnK4+ncka+WlKQhG/F+e+92+hN/umvANVMSR8G2dnZ8xZ2qYoDCMu?=
 =?us-ascii?Q?2dyb5lv0N+iB57MVnzGlKXbZ7FoOtopeZpitDoOmwuCIt2L+Qkvb5x98hcL7?=
 =?us-ascii?Q?LEH4hXlN670JzMmJoMtRfB41rF+pSQ9eRzaPIKK1qoHMRXk0ymXhG08jdEdl?=
 =?us-ascii?Q?E7cWvGWmB4biLWjnL2dLfY6p2P8OSmY5IO8zRzb3c61TJCO+iEdEiUF4VbkJ?=
 =?us-ascii?Q?zgXGJelTr7mLykiabKrRa9sARr/hBHJ3Vn88Ck37LyUiWhNdbuf5+9tQckkl?=
 =?us-ascii?Q?6/PXuUEtnK6ag0Z081a7Ww8SCEyQ0kM4JCDsXOKOIJxQgfC+P5NJDDkfemdZ?=
 =?us-ascii?Q?L8+BoyO1Qfnd40nZyX+QKvYtqtxFxC6DJfoCW25phMPWbt4z5TvknsiaeMLH?=
 =?us-ascii?Q?dC6J4e9Xe8c/I4MlYUtQOZIayggydeO5AYsMQW3zAVrRdOyzqsAXs1uB97Xv?=
 =?us-ascii?Q?Wd1N2WW6WHyt8z+3V/mjzmhhvEOsqbl9673aygqQ5dt0ADA2a61JjsKIzG7+?=
 =?us-ascii?Q?Us443agkD9/tTfL7F2tRQ93LD0n52wbPuS7uR/d9Kd1ZAIHxwCAeYzxgL2Q6?=
 =?us-ascii?Q?75SG5fYg/gyYtkp3OgDoRZ35ap3cyM4GvJk1aQ0hfJ3L80m+Bzbzfxw60SWC?=
 =?us-ascii?Q?yAkv3zY7GhJjcZeXvfgMcSJUWnpUIh9JVYryEJjM2dmQUAN+YYTuDdDq7bno?=
 =?us-ascii?Q?EMXrKQNgfQbkwAQxzUfRvQRcUHZo0jWr3cL6+f/aXBBcokHIBRiG?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ff47ff7-449c-4075-da47-08df5cfa9870
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:28.1977 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uc/VoJZp+SGdkYKMogo94S/Gp8eS5O1y2D66zZ5V/SbpexKHbsAeCFhNiD3mreMfJn/8qjy88BNZ7k4IroXT3n58/Ba3xK8NDQ6IvgNhiwbJijuPl4HJj7gurzJbUSBX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14449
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

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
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

