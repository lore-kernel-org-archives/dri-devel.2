Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1A8606A33C
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=rv/QA5xx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61ADA10F1AF;
	Wed, 23 Dec 2026 12:01:56 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011034.outbound.protection.outlook.com [52.101.125.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0265410F1E0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ltxv2c/oQUF5sLlLior5x1UBVaAZJIJE38uJl74AYNBbYImuscXhM5CfnTnUh6ONCzL6RJ/jozZ9UT0IHlnzA+R/VTpJlgz6tAyN0hyhLjYWnOjSJfZQhnejcR9hBEtzHqHoXVap//NJLSMAjID1GtNase/Tf0z7qu3OraWOHXUlEFL85aV6w7U6q2jPTSftSLKYQG0NvSU2KSTZH/JCSFQK4PNJUaoASXmW+P38LCWZwNF4eje+XwQg19u9CM6v4NnRTmTc5aVVsljabOAWonfNAFQD5zO74E/Alx1A9GUh4ihLJ2N1YJqwj24iBJi2Z+w1j4PPtjkNidIEqbUPNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9b+uQ+1U7PN9OK/noLt7dgxSXlwZerGXBJusnmnAhGw=;
 b=W5o05gI5dNCcgIrfD8FgQ5if7eZ0zQPdEhyVkl8BLh3I0Oy90RhGp4s9MrZQMV+6nea2Fj2cDG1GvtMb57YUAMveFsIS2x82ViChvkh1SeUUSJtemr5CcaWzrtdi54GBuqQO1JtD2lTtyBSTn1Yy2tAnO8YUz6z6dWFB+A6PNLXMt5pBAO7Qq7bHP7SsceSjyDC1pVZ4brBUQBPUy6r8c3yHS3pjVGUvzaTfnVh3jjk/71RPIpu02KD/BX9h7yaSW9eLPDyIXUHMWqHU2GPYhmsPaARxN4zteQL47xcwsaaIzBelaNw/gA+aXaHXdmYy+t91qVyNDazmkervq6433w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9b+uQ+1U7PN9OK/noLt7dgxSXlwZerGXBJusnmnAhGw=;
 b=rv/QA5xxqjoFsVNtdhJXRrfh9oDb/Vvvn/0gSTkooUqDeeEjWsY5VI5EVNTev2VgJLhbAsCTlDQtto9mzySbRyd47PfbYdEVDLWpMa6PXtdCmVbqICz1dQ9GFqod0aJt8wM0m3pXOXUzk9k2rHdjQ1HfTjxqK/xwXPsA1dGYyEw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16412.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 12:01:40 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:40 +0000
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
Subject: [PATCH v12 11/13] drm: renesas: rz-du: Support several DU instances
 in one DRM device
Date: Wed, 23 Dec 2026 12:59:54 +0100
Message-ID: <b49d7ced26c2fface55bd2da6c731d0f8ae883ea.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6e6cbf7f-5936-4f90-0d31-08df60ec80ed
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|1800799024|366016|23010399003|7416014|376014|56012099006|11063799006|3023799007|22082099003|18002099003|261022075727099003|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261009221227099003|261009221727099003|261102123227099003|261009223327099003|261009223027099003|261009220027099003|38350700014|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: xPYF6rugC4TN+Ay84ReyDNKNi3Sdb6MsXLEqaEtEy2Nrr3yXDbQKN9pbRSf6ieiF/+ILRGi9bF4Vl11G/Pc2MyYZu4eXnu9YMaHOZjUDQdCoiptoVGKU5LP+gTAKfON7W1rNHzQ55dxYAP1r8FXU4N3UD43Lkbi+tYcep4q5QaP6w8YWwO7JHGBUSL3l1doN1I4YKwp9UcQEQ2QFkO/oX1MvjGE7zYHkc2lHGP4QA4JpCascw1b8BC7TzJnE8ZpB1KzLWIzsLDKDVdOXPI93clJ0eE/yzvfCmWIDrDqDtMs3lbrsER3qKbK0nEAmeLsoNqsWlfHM7pi4g/Hz99t998cIPM26erO00A05vrC1arhDaD5/N+BdujXgpkYl3sUM5pGoH8kO5agp8expSvY2QNh5cqeU0rHOJOFHlLB0DGgscdcjbf/v6mlg/DCFIX7odesWjDyoWNK67m54p8ky837dh9Bl994QvZkc2aPElq7SETVY5cPIkjsky1SLIfngeGDZLX/bgtpeGIk9k6+vE9ar9El2z1eFgY6SvuRyDzfvLVEjxpxIEy4i0cnMkaB+aVL1aJPCs68AbbMr9Z200ES5Zt4I2713WGlnAoWUKi7q30wA3jrPAbbz1fJGSWm8MwLYv7f4JZvgISTwa5ooZuqRsOo2R2g2oFK2Hwo6NYowquf/ew5zSMivhldhGujWSEQIQ+GY90p4PoWoZtlqcCnn/622SvPBUcPrcTLnYvQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(11063799006)(3023799007)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261009221227099003)(261009221727099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009220027099003)(38350700014)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5aACcg4RQ4RyQSXafhX/3S3oCtxPUAxsFd4bC8tas35uGYhd6KDBj9cRazXx?=
 =?us-ascii?Q?97Iqc8t/sWNmvX0FeQIZiRHnMmjLe5KoOHp5hnlziaL++72Rq9lIY8gV36hZ?=
 =?us-ascii?Q?95verHNR9QSeq5sTiMgVZb0ITiXgyqwiQHbemfXLUkwKZq0dhlM7gSrkeiz4?=
 =?us-ascii?Q?n7pKPjoFSHGukcPykfvIsU6qjlqRvhAPej65IAM3KXFZ+//gMIdDFvL2OUyn?=
 =?us-ascii?Q?eqHkpDNPFLH2CJo/FO+xIlS1reWXYtuSUmfM/aGo92O3JoebfEhPCO787uIH?=
 =?us-ascii?Q?b1G7JWJ/k2SsDnA3w2xRUbJQ8azXgi7Swlmbnr7rCt4KbSROVmUmIq3Xccya?=
 =?us-ascii?Q?hdvJPocNbkEvOJcZNeLfI+6xB+6jxkw34wltgCGyfqd+I/vuPqVVZ/kyoFb7?=
 =?us-ascii?Q?9a89FMlojhlm56HwpkQqeFxPXYya/3yzIDpRqDVsCGackfwKdVDnpUXR2tKw?=
 =?us-ascii?Q?yTSvdCY3IduUoPQl3pRgvGNiU/yfjHj4hjoMQbQ1cegvj+OkQs+qBPzbUM+d?=
 =?us-ascii?Q?IPd5m2Li/SkEHQTUnD7140BbAzxOQyWWkCEHpwlbDQ+JBH2K/+m7nb3Nq47F?=
 =?us-ascii?Q?VPWG8wDwbcqG/VRcN876ofV6lN5mTalFwIpJssHiL8/jpNByVuWynVQVXxYq?=
 =?us-ascii?Q?HlIA0sf4wUHP/Yx0BtCa1IfQqOZxOqdU0TIR1fj2z0fKfeZWhlhrRBdwXcwp?=
 =?us-ascii?Q?/RAx4/TJgxg/6gKn8sZHUtbUv+tVjTnNUnLOa55IEWq2H0G4Rjl82exQcy7Y?=
 =?us-ascii?Q?4flP9+KeZMNeJaxlEP09EZombbM19koRN55dhIwqyw/VgKFsjJhn8zsy5MI8?=
 =?us-ascii?Q?OuePjXlRsF26pLJMNU5LZtQbdseNP2Dfrzd5wPrY6NeXtLJ45sY8VOZtHhDz?=
 =?us-ascii?Q?zY/zcyFvSX0IKtRNSyUZbVacKAZPiusJr2NK7r+ianTayw+/FQnnbcjgxVIo?=
 =?us-ascii?Q?8e+EuwAH2aDQJZQktaAkEJBaEAKduLjM2W76Z8B5nEXCkFIQaDNXGo23tnfi?=
 =?us-ascii?Q?cJ80+mRnjaAv7p+wzhRwx6NA+TUMpBspTaYMrpayldwZ56CBcvcwLUJGg81Z?=
 =?us-ascii?Q?LNRSrZ7M9g3VEyLO8CJXf2VMxk6K+qxsgjCm8MyKFMgVMk3DfuBU6SoaChWc?=
 =?us-ascii?Q?A6ZvKN2VvtplluTK9l7oF9X5zsGHFm4IukwjiluP8/9UOVOqWn3nFBOjKBlX?=
 =?us-ascii?Q?6zhzm9QoR+8pbkjNxb4NuVo2UsjXVcUkMMoxDwIeHhJ2BRK9PWuVFtri5IcD?=
 =?us-ascii?Q?HSOFjHfBw02sBo82hdF9gH0OXrCj1AqnFVBZrStRm+ZwRLBKZ2KAfE1Q540q?=
 =?us-ascii?Q?IeXcHXvoEevcNgjpepQ18jrs6rnRWenr/kFmIWXZME3ViXLYYUP/u8me8gRt?=
 =?us-ascii?Q?L4WBJkvRanfASNBTVIWFeT+pD2B1zsBM2GVWAbXPCNXEs2NyFUPId+bgKRbJ?=
 =?us-ascii?Q?XGtCRt+6UZri2dn0PCBbJCC7Mk9kVgdrSqlZm9TPL8aqHOECXn9E0wGjONbN?=
 =?us-ascii?Q?9Dm6usiQ/kE3F8O96SlPrNJ/9UBciIJmeZIQl1msSXxETNOOiClLYUGSFhxn?=
 =?us-ascii?Q?G6aai27HkU1UCwg32edJL06kfrj7YuMFPGwRoyu6VT/UdeyMXaJw657d7i5e?=
 =?us-ascii?Q?kGkJg4jbBvYXvx0Pzy3v0GzrqCm5XBGHxt5sVpBRwLyXuo6eaNWG2ihnyO52?=
 =?us-ascii?Q?FoVsRo2GMv11YCxROww+5uVqtb6uYb1klSBc34GTkuSEwp1hZptJIiY6pf2h?=
 =?us-ascii?Q?H6t6h5qHLhPNpuDWmw1cs0afQ7bmVHbsEJdUnbwCEvX/vReqgSgr?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e6cbf7f-5936-4f90-0d31-08df60ec80ed
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:40.2062 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7bZHwVB/Fzh3l/3IfWZ74Iy58jrq7RZZ9kwLj9xae0U2ZwkxftDJ+JbkgLO6HwHBv92rHCUCuDjJDVbkwIk9eXk88Pq8HTOIDZMiT9LVgXZNTLpQcIlvrGGZdzypxcfE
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

RZ/G3E has two DU instances that share a single DRM device.

Add an RZG2L_DU_FEATURE_COMPONENT flag and use the component framework
for it. The first available DU instance is the master and creates the
DRM device, the other one binds to it as a component.

If only one DU instance is available, it creates the DRM device directly
at probe time, as on SoCs without the flag.

Set the index of each instance to the number of CRTCs already created.

As the master handles PM and shutdown for all instances, create the VSP
device links from the DRM device rather than from the DU instance.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Create the VSP device link from rcdu->ddev->dev instead of rcdu->dev,
   as the DRM device is the one handling PM and shutdown for all DU
   instances, as suggested by Sashiko review in v11.
 - Update commit body accordingly.

v10->v11:
 - Dropped is_master from rzg2l_du_device. Added rzg2l_du_is_master()
   to check from DT whether the instance is the master, on probe and
   remove.
 - Stop adding component matches on drm_of_component_match_add()
   failure.
 - rzg2l_du_instance_probe() and rzg2l_du_instance_remove() now take
   the struct device, rzg2l_du_instance_bind() passes it to
   rzg2l_du_instance_init().
 - Check the DRM device in driver data instead of du->ddev, and clear it
   with dev_set_drvdata(dev, NULL) in rzg2l_du_drm_fini().
 - Check info->features directly instead of rzg2l_du_has().

v9->v10:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c | 134 ++++++++++++++++++-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h |   1 +
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c |   2 +-
 3 files changed, 131 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
index 1cc1fc9d0bec..68f30aaf2f35 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
@@ -7,6 +7,7 @@
  * Based on rcar_du_drv.c
  */
 
+#include <linux/component.h>
 #include <linux/dma-mapping.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -14,10 +15,12 @@
 
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_crtc.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_managed.h>
+#include <drm/drm_of.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -165,6 +168,7 @@ static DEFINE_SIMPLE_DEV_PM_OPS(rzg2l_du_pm_ops,
 static int rzg2l_du_instance_init(struct device *dev, struct drm_device *ddev)
 {
 	struct rzg2l_du_device *rcdu;
+	int ret;
 
 	rcdu = drmm_kzalloc(ddev, sizeof(*rcdu), GFP_KERNEL);
 	if (!rcdu)
@@ -178,9 +182,28 @@ static int rzg2l_du_instance_init(struct device *dev, struct drm_device *ddev)
 	if (IS_ERR(rcdu->mmio))
 		return PTR_ERR(rcdu->mmio);
 
-	return rzg2l_du_modeset_init_du(rcdu);
+	rcdu->index = ddev->mode_config.num_crtc;
+
+	ret = rzg2l_du_modeset_init_du(rcdu);
+	if (ret < 0)
+		return ret;
+
+	if (WARN_ON(drm_crtc_index(&rcdu->crtcs[0].crtc) != rcdu->index))
+		return -EINVAL;
+
+	return 0;
 }
 
+static int rzg2l_du_instance_bind(struct device *dev, struct device *master,
+				  void *data)
+{
+	return rzg2l_du_instance_init(dev, data);
+}
+
+static const struct component_ops rzg2l_du_instance_ops = {
+	.bind = rzg2l_du_instance_bind,
+};
+
 /* -----------------------------------------------------------------------------
  * DRM device
  */
@@ -189,7 +212,7 @@ struct rzg2l_du_drm {
 	struct drm_device ddev;
 };
 
-static int rzg2l_du_drm_init(struct device *dev)
+static int rzg2l_du_drm_init(struct device *dev, bool has_components)
 {
 	struct rzg2l_du_drm *rzgdrm;
 	struct drm_device *ddev;
@@ -210,6 +233,12 @@ static int rzg2l_du_drm_init(struct device *dev)
 	if (ret < 0)
 		goto error;
 
+	if (has_components) {
+		ret = component_bind_all(dev, ddev);
+		if (ret < 0)
+			goto error;
+	}
+
 	ret = rzg2l_du_modeset_init_finish(ddev);
 	if (ret < 0)
 		goto error_fini;
@@ -232,6 +261,8 @@ static int rzg2l_du_drm_init(struct device *dev)
 
 error_fini:
 	drm_kms_helper_poll_fini(ddev);
+	if (has_components)
+		component_unbind_all(dev, ddev);
 error:
 	/*
 	 * Don't use dev_err_probe(), as it would overwrite the probe deferral
@@ -243,13 +274,106 @@ static int rzg2l_du_drm_init(struct device *dev)
 	return ret;
 }
 
-static void rzg2l_du_drm_fini(struct device *dev)
+static void rzg2l_du_drm_fini(struct device *dev, bool has_components)
 {
 	struct drm_device *ddev = dev_get_drvdata(dev);
 
 	drm_dev_unregister(ddev);
 	drm_atomic_helper_shutdown(ddev);
 	drm_kms_helper_poll_fini(ddev);
+
+	if (has_components)
+		component_unbind_all(dev, ddev);
+
+	dev_set_drvdata(dev, NULL);
+}
+
+/* -----------------------------------------------------------------------------
+ * Component master
+ */
+
+static int rzg2l_du_master_bind(struct device *dev)
+{
+	return rzg2l_du_drm_init(dev, true);
+}
+
+static void rzg2l_du_master_unbind(struct device *dev)
+{
+	rzg2l_du_drm_fini(dev, true);
+}
+
+static const struct component_master_ops rzg2l_du_master_ops = {
+	.bind = rzg2l_du_master_bind,
+	.unbind = rzg2l_du_master_unbind,
+};
+
+static bool rzg2l_du_is_master(struct device *dev,
+			       struct component_match **match)
+{
+	const struct rzg2l_du_device_info *info = of_device_get_match_data(dev);
+	const struct of_device_id *of_id;
+	bool is_master = false;
+
+	/* first available matching DU instance is the master */
+	for_each_available_child_of_node_scoped(dev->of_node->parent, np) {
+		of_id = of_match_node(dev->driver->of_match_table, np);
+		if (!of_id || of_id->data != info)
+			continue;
+
+		if (!is_master) {
+			if (np != dev->of_node)
+				return false;
+
+			is_master = true;
+			if (!match)
+				break;
+
+			continue;
+		}
+
+		drm_of_component_match_add(dev, match, component_compare_of, np);
+		if (IS_ERR(*match))
+			break;
+	}
+
+	return is_master;
+}
+
+static int rzg2l_du_instance_probe(struct device *dev)
+{
+	const struct rzg2l_du_device_info *info = of_device_get_match_data(dev);
+	struct component_match *match = NULL;
+
+	if (!(info->features & RZG2L_DU_FEATURE_COMPONENT))
+		return rzg2l_du_drm_init(dev, false);
+
+	if (!rzg2l_du_is_master(dev, &match))
+		return component_add(dev, &rzg2l_du_instance_ops);
+
+	if (IS_ERR(match))
+		return PTR_ERR(match);
+
+	if (!match)
+		return rzg2l_du_drm_init(dev, false);
+
+	return component_master_add_with_match(dev, &rzg2l_du_master_ops, match);
+}
+
+static void rzg2l_du_instance_remove(struct device *dev)
+{
+	const struct rzg2l_du_device_info *info = of_device_get_match_data(dev);
+
+	if (info->features & RZG2L_DU_FEATURE_COMPONENT) {
+		if (!rzg2l_du_is_master(dev, NULL)) {
+			component_del(dev, &rzg2l_du_instance_ops);
+			return;
+		}
+
+		component_master_del(dev, &rzg2l_du_master_ops);
+	}
+
+	if (dev_get_drvdata(dev))
+		rzg2l_du_drm_fini(dev, false);
 }
 
 /* -----------------------------------------------------------------------------
@@ -258,7 +382,7 @@ static void rzg2l_du_drm_fini(struct device *dev)
 
 static void rzg2l_du_remove(struct platform_device *pdev)
 {
-	rzg2l_du_drm_fini(&pdev->dev);
+	rzg2l_du_instance_remove(&pdev->dev);
 }
 
 static void rzg2l_du_shutdown(struct platform_device *pdev)
@@ -277,7 +401,7 @@ static int rzg2l_du_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	return rzg2l_du_drm_init(&pdev->dev);
+	return rzg2l_du_instance_probe(&pdev->dev);
 }
 
 static struct platform_driver rzg2l_du_platform_driver = {
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
index 2952c9d7348b..a53d96427c0b 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
@@ -21,6 +21,7 @@ struct device;
 struct drm_property;
 
 #define RZG2L_DU_FEATURE_DPIO_OE	BIT(0)	/* Has DPIO output enable control */
+#define RZG2L_DU_FEATURE_COMPONENT	BIT(1)	/* Has several DU instances in one DRM device */
 
 enum rzg2l_du_output {
 	RZG2L_DU_OUTPUT_DSI0,
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
index 153a488ec828..d3ba98c3d76c 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
@@ -324,7 +324,7 @@ int rzg2l_du_vsp_init(struct rzg2l_du_vsp *vsp, struct device_node *np,
 	 * VSP (supplier). The DU will be suspended before and resume after the
 	 * VSP.
 	 */
-	vsp->link = device_link_add(rcdu->dev, vsp->vsp, DL_FLAG_STATELESS);
+	vsp->link = device_link_add(rcdu->ddev->dev, vsp->vsp, DL_FLAG_STATELESS);
 	if (!vsp->link) {
 		dev_err(rcdu->dev, "Failed to create device link to VSP %s\n",
 			dev_name(vsp->vsp));
-- 
2.54.0

