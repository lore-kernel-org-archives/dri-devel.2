Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9EF606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fNTxD5UZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF14E1135F2;
	Fri, 18 Dec 2026 11:32:46 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010026.outbound.protection.outlook.com [52.101.229.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDBAC1135E8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aMvNGOVPrj6pPPrJPqewFHyHRmdZuTgGILQZhBBdrsBRVMMPQwcFiin+3ISnxB1it7jG8nG8grNeh2at8xw3tUTYBLG2Y3xRovmFpTODxe2kYkxE07hljLIN0yZl5hTW8DQkY8NelL94ptXAob9XRdnSOaYRUUA41jUHd1x21aE+S+OORA7NaliGci+P4cPamiz/EazfT7VA3allHWOVLX6P7YZ7s5pSsMX3MPsEu5Fc3NSAIxIWUKj2/c0TqNyo4PPBH3BQnifCtmXFxBTyhnuECR3ttwHb7xnqP73Wkw8a+t6LZrKy44s60JARMdXRSqbSlY7G6bY8t23KekU1Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iEHqnVnQMiUE489pnNvHjdxZVFyZCs3HfPvrUyUX0IM=;
 b=WHompFtKtGr/ltTx5yM3AE0D5+54nT0Mpeh6/MZ4Xih4bxceGYzCgQGDc5y1mJ3CvwP2160xXQU+vnuV+o8cE0tBDeUXD89+bss99MMEz4oQnW55OUq1y2zmnaeZ0e/+zMhchvy2KybkILeml5tCn6KpWAQnr/xzMY0Rn/xjMuR0GUggB2RgvgKEuayz10QzOEmXTkKMin9qpCaFovWxv/9HQshefIGLKvv19l5k7dAGVsg/NHiyDRgQx2NZ50tfrPVMiqvCF6xpFU7cd2NRvxG+oA2bo3S2kIVqeKG9ZD0zsUeBzsMM5Vu7T/TB7Gjobk2VrtoyHaGqegmwvdFjcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iEHqnVnQMiUE489pnNvHjdxZVFyZCs3HfPvrUyUX0IM=;
 b=fNTxD5UZwLc1yikC1dSuCl44WUtLaBHzuWSxgpBovGCm1KR0kgdzYPxHKaAZFOvsfjLyOWlyFE6qNHw/4nMdajNbnP2zit6x9qnpKgTzZENjvVZZo1u+l+Exbo+UTejm64UYKQr5SLc70+qSIEgwXVIZ2OVC7BMvqIDCd98rXqE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:34 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:34 +0000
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
Subject: [PATCH v11 10/13] drm: renesas: rz-du: Move the DRM device
 initialization to helpers
Date: Fri, 18 Dec 2026 12:30:24 +0100
Message-ID: <b7233277d2c3ed134ef63b2589b025fce09d6f72.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9918fd89-24e4-4240-c283-08df5cfa9c43
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: b82z8tWXcpNEd8/SbbzVJ0TfyMldpMglA/K50FplbIcwdJnXu/aMcvB18A99Cyztgsqq20InQPwOqW1b2j04wvxzkbkJtGfNBLwPEZlLbOATVB3EBdtGNZ4k3tMGBpjRRueiAjmEvZtbDAi07fp7ZT76+AvAaLeifperpUy+DxWUO3AOxudD5N5TU4J7aFhxDsu0zAAykE831IidlcsQcMhoCMX7L8LFVpz7XSD3kBpmVlyQYazOwCyzzefLxVUf1smHt5PATL/VCSigfedH4aRNfN1TFd2w2z+ncEf9FdnK8JwWTsRKBYD4/SiGDW7KB0h2VJAprHc3eN1o8ioTniWmoqo01wLB5qp7A1KZ8BGE13bZHC3L/0S0vcJmUvsYh6EgfBHsrnb09eRt1OyYWTZskTUTzsFrQ+J3R1hbtENUDiCYfmIr3WAH8GVrFwBcOYzjIonLO2SXH1nLKc5vgwDRnvRWy6M0kf9sdfKmdH9aqASm92LeYzTE0CJ5BDBjdHR6bHCc8DqX0OF7tlb5tG65voy1UeJIn/yEful7Hh9+ds1DfTb0K7IuOTqC+xKGKyDQ20Oj8v1dYskZS4mCb/MrKT6W8jEb0cfjbP9UferYHh3VsBloZOcJ6sIXtiA9jycjZnX9ow3gALoPXQCg8O4ZlcE+maL8HS8lRcDiOwC6FEwq+X2rn7UhuOjkDMlegU5j6VmKt3Dmn6ysgDJjCgdYsKODmXVb5PeSARQP7Bk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9cIa1iT2eevNqnPT1qyeCudaSzVQsJreAFEFWrO8vl0L0mvMx885grnFWzqX?=
 =?us-ascii?Q?kW3m951B7jkFJc0jqScg5CEGqNya47p/qL2Obw75Zu7Wvvw6JqRJmbXNs7rf?=
 =?us-ascii?Q?PnoQgPF0s37wWj7c4GeA0qdU7fH1l93NkprZFswWPIz9qhvsq+ki9BOB12oM?=
 =?us-ascii?Q?bGBsVL/6LAzz86ZxhLjs4VVc5d6gmZshhPcX17HORFHeT1smdJyYoOksgqcc?=
 =?us-ascii?Q?ylJEDxwXrqotx7RolTTztO7eBY4Uip9wUSe2J/3Bukjg4fAo798LtuavwBTh?=
 =?us-ascii?Q?w/NUKsPhlXBxMmoaew9KNETyTkKKYVNlkE3gyODAtit5ay4tVtUtaadXii5u?=
 =?us-ascii?Q?RZVFJ+3cFIcOPj8n1CETQcQMrTRGePqxKykkvirLELUnG9x//Rz0rDZB1Bg+?=
 =?us-ascii?Q?NwxUG3IjGIOPZprOvGQRx/PDZa9g28/pnT+6kli6pZQf36e8osNN8sD2ud9y?=
 =?us-ascii?Q?0O2b25aGVPj0IdN71xtLvTbxmq5i/FPnRmH34moFxvX0WORm/suAQMlqPORr?=
 =?us-ascii?Q?IuJ03Z3J2EfBGLkpJ3MOKBYAJEjCLa2AWRFDqoznrq2elnaDvgoZ+mvHFAUk?=
 =?us-ascii?Q?noiHeNrhCA0dtnV0SNXyq/HUV7HnbSNxsT9tS6ZRlDioDPzVGCNjVLBjyXdN?=
 =?us-ascii?Q?BIcmzSNXPHUwTqT231RQFVXlCmlcwHspo7FJIAT9nGkvW24+q51Lxk4amzlE?=
 =?us-ascii?Q?fdrMl3OBuDmIxCE4VyrnR0JzXwKKNFlf8jDReVF0ehp1udbyPos9uZwHTy7r?=
 =?us-ascii?Q?p17ZfO3lLQlanUtcfO+zNtdo9vEMAcl+tr71ERih8QlPYrqGXFvpjP758qt3?=
 =?us-ascii?Q?Q+xigR7ni8m/6eswpMMferaxWT1kDnSwvb5rxbIwXkZPbUdnwGQmnOqbfj7d?=
 =?us-ascii?Q?7Q66djl7IHyKi4PNs5WZSYikoYj/I83VI+YbKv+3A99NSlRJQtrsV/A7heK3?=
 =?us-ascii?Q?HgZyfG3SMx6PoHGZX5rAYevBf2rzv5fe6QA/yKrkaTwLjdcyef5LyZemf0nf?=
 =?us-ascii?Q?k0uN6RG62IQ34v0HsSBkwXWaraP7ClS0f+bgwAvu4jmPID4G1LsOzlJ7ND5C?=
 =?us-ascii?Q?8RR19OvqpUZCO11JaSgIxpPNZYvcdbjhXTLX9QeQes5T3yvbLMa8gMDlRnb4?=
 =?us-ascii?Q?eex3mhibvGnG2lsXHOY7K/rRNdj+i9EEQFnKmD4dhVavtrm3OKWQ0p2sUFRt?=
 =?us-ascii?Q?eS6higRQs87QoQ+cA1vhvVAn9TcDbgTGKIygiPGZfClqH8GiGwYDmZwp8EGZ?=
 =?us-ascii?Q?jKPuED/K0k1nriNOMx/EP3iFFb2CMYKVb5nme8YBr7tpuxqs60KigG9YbPE+?=
 =?us-ascii?Q?Fu06fQCxHDGgWkdq0bTs3KSBhWAF0hMKN7b0P9kT8mS6tIZn18pX0OukJXi7?=
 =?us-ascii?Q?Z1ZdrUFzx3Ff1OvBtTOWEFDJo/cF1CMwpKz9vgj9ntsSoEE619i55uXBkNXX?=
 =?us-ascii?Q?IqFbaIVeZebV15I4bX1rVEIvM8//Q98jsyDW6+Yf9xxCGEogjhrebNm3Yex0?=
 =?us-ascii?Q?/kViSnWsCx5cz8DZKEhYbpNGK8VUqZYKeRhIFvrG96imNBxmMyNa2EtV/8hZ?=
 =?us-ascii?Q?wc88G2D3T4pwAjoYvQiXQxxtsw+mHHlLnZLPUorJrI0k7qumcOqbMfEhMKBg?=
 =?us-ascii?Q?wJArTMMVaYP39PWvTvWdpnJyYyMym6RXdZ1knysVA8PmDrPTQuorRXHHxuIz?=
 =?us-ascii?Q?jotwx1KZyM7SgW6A7wa4JyCdTd7ujrIB13Cly7zvAr58nyDMIM9hYf7rBWYa?=
 =?us-ascii?Q?z3Uy/YFoRq0MzmQT4sW6CILzG9sholHFOPq/BY87e+LQXACYhA5O?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9918fd89-24e4-4240-c283-08df5cfa9c43
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:34.8454 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s0vHKNXM7HN7a5VwcyOKXaiYjcbjBBNzIf9W38UdsS3qHYOBO4+xHpVuoccBpSsTplBEbPjDRZkBg7flrUEqAhk0ULxPgjugSGmKfEHmX1V3Y3K9V0gWCQMXxANnkLJy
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

On RZ/G3E the DRM device can be created and destroyed by the component
master bind/unbind. In preparation for it, move its initialization and
teardown from rzg2l_du_probe()/rzg2l_du_remove() to
rzg2l_du_drm_init()/rzg2l_du_drm_fini() helpers.

No functional change intended.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v10->v11:
 - Adapted to the changes in the previous patch: the DRM device is
   stored as driver data, rzg2l_du_drm_init() does dev_set_drvdata() and
   rzg2l_du_drm_fini() gets the DRM device from dev_get_drvdata().

v9->v10:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c | 87 ++++++++++++--------
 1 file changed, 52 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
index 04c8e39d70dd..1cc1fc9d0bec 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
@@ -182,55 +182,35 @@ static int rzg2l_du_instance_init(struct device *dev, struct drm_device *ddev)
 }
 
 /* -----------------------------------------------------------------------------
- * Platform driver
+ * DRM device
  */
 
 struct rzg2l_du_drm {
 	struct drm_device ddev;
 };
 
-static void rzg2l_du_remove(struct platform_device *pdev)
-{
-	struct drm_device *ddev = platform_get_drvdata(pdev);
-
-	drm_dev_unregister(ddev);
-	drm_atomic_helper_shutdown(ddev);
-
-	drm_kms_helper_poll_fini(ddev);
-}
-
-static void rzg2l_du_shutdown(struct platform_device *pdev)
-{
-	drm_atomic_helper_shutdown(platform_get_drvdata(pdev));
-}
-
-static int rzg2l_du_probe(struct platform_device *pdev)
+static int rzg2l_du_drm_init(struct device *dev)
 {
 	struct rzg2l_du_drm *rzgdrm;
+	struct drm_device *ddev;
 	int ret;
 
-	if (drm_firmware_drivers_only())
-		return -ENODEV;
-
-	ret = dma_coerce_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
-	if (ret)
-		return ret;
-
-	rzgdrm = devm_drm_dev_alloc(&pdev->dev, &rzg2l_du_driver,
+	rzgdrm = devm_drm_dev_alloc(dev, &rzg2l_du_driver,
 				    struct rzg2l_du_drm, ddev);
 	if (IS_ERR(rzgdrm))
 		return PTR_ERR(rzgdrm);
 
-	/* DRM/KMS objects */
-	ret = rzg2l_du_modeset_init_drm(&rzgdrm->ddev);
+	ddev = &rzgdrm->ddev;
+
+	ret = rzg2l_du_modeset_init_drm(ddev);
 	if (ret < 0)
 		goto error;
 
-	ret = rzg2l_du_instance_init(&pdev->dev, &rzgdrm->ddev);
+	ret = rzg2l_du_instance_init(dev, ddev);
 	if (ret < 0)
 		goto error;
 
-	ret = rzg2l_du_modeset_init_finish(&rzgdrm->ddev);
+	ret = rzg2l_du_modeset_init_finish(ddev);
 	if (ret < 0)
 		goto error_fini;
 
@@ -238,31 +218,68 @@ static int rzg2l_du_probe(struct platform_device *pdev)
 	 * Register the DRM device with the core and the connectors with
 	 * sysfs.
 	 */
-	ret = drm_dev_register(&rzgdrm->ddev, 0);
+	ret = drm_dev_register(ddev, 0);
 	if (ret)
 		goto error_fini;
 
-	platform_set_drvdata(pdev, &rzgdrm->ddev);
+	dev_set_drvdata(dev, ddev);
 
-	drm_info(&rzgdrm->ddev, "Device %s probed\n", dev_name(&pdev->dev));
+	drm_info(ddev, "Device %s probed\n", dev_name(dev));
 
-	drm_client_setup(&rzgdrm->ddev, NULL);
+	drm_client_setup(ddev, NULL);
 
 	return 0;
 
 error_fini:
-	drm_kms_helper_poll_fini(&rzgdrm->ddev);
+	drm_kms_helper_poll_fini(ddev);
 error:
 	/*
 	 * Don't use dev_err_probe(), as it would overwrite the probe deferral
 	 * reason recorded while initializing the DRM/KMS objects.
 	 */
 	if (ret != -EPROBE_DEFER)
-		dev_err(&pdev->dev, "failed to initialize DRM/KMS (%d)\n", ret);
+		dev_err(dev, "failed to initialize DRM/KMS (%d)\n", ret);
 
 	return ret;
 }
 
+static void rzg2l_du_drm_fini(struct device *dev)
+{
+	struct drm_device *ddev = dev_get_drvdata(dev);
+
+	drm_dev_unregister(ddev);
+	drm_atomic_helper_shutdown(ddev);
+	drm_kms_helper_poll_fini(ddev);
+}
+
+/* -----------------------------------------------------------------------------
+ * Platform driver
+ */
+
+static void rzg2l_du_remove(struct platform_device *pdev)
+{
+	rzg2l_du_drm_fini(&pdev->dev);
+}
+
+static void rzg2l_du_shutdown(struct platform_device *pdev)
+{
+	drm_atomic_helper_shutdown(platform_get_drvdata(pdev));
+}
+
+static int rzg2l_du_probe(struct platform_device *pdev)
+{
+	int ret;
+
+	if (drm_firmware_drivers_only())
+		return -ENODEV;
+
+	ret = dma_coerce_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
+	if (ret)
+		return ret;
+
+	return rzg2l_du_drm_init(&pdev->dev);
+}
+
 static struct platform_driver rzg2l_du_platform_driver = {
 	.probe		= rzg2l_du_probe,
 	.remove		= rzg2l_du_remove,
-- 
2.54.0

