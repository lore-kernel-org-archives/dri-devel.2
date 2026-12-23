Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0C6606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=raz3Clop
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB11B10F1E0;
	Wed, 23 Dec 2026 12:01:48 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011034.outbound.protection.outlook.com [52.101.125.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7FB610F1E0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hcMFwrgYOj0ApnQ0IkhZZHV8uncm7zVGtgnT8HGiSNaInafiVMQ13Fja8bIIrpt6J2TAAW6qbSWUizUgu0qwNLYx7JLhM+ImiGeikpLQLymhhDsNr4N6UgL4CSrCN2+KKmASa5t7PRIhbP1xGEN8EHQF6V8rRTLfA69CHWLcboMusy9YMKRt0vZBSveZk9e2yQuflq4eIW79O/yXC2wFn8k5lJy6OC7zacROHI4WZIcyDY4PEMVjM/4z+y2b3CRboQ4MrSgVs3uJM9n86HInMu3ry4w/4F/wYLUQ6YpLNTerZmp0IBVhDcUX1CgqJDjYw3VHtzQhk3Xhnt9U7Mln8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vBpgQ7KWAGFLu4UKGBq4g0e39qPvhcm8cmYU0abd+BI=;
 b=U0DsWEXm+skx4GyzYo4XymjLe0mXmCsCtQrZooOlUEGRFrqG3UgRHGBR1fXnvzMwIUmXUpc4fmW0EWULXdnnz0CkbZYsBGenrb8j1q7m2i3UwDLopRpsKzJEMLJ2Is/jahlk44KvNKzdvZCvOqbvyGLQq78cA9/3y9ZNHEbeDnQGQwjAs+1H0w77rjkCxrIqdU+RInk8w5JRJPRbdi7XKr1s2/jGv5t8qqIMNLf/K3xKYWqWuviQWiTyf7+4sBs1Hw7cq5e4knVtYCVnf6F2as7nrW6q9ySo9Q6rJMZB6hoB3jKv7RuUCGDucW+pgWNoSPTNoPyYlbaZn1R0AMxbTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vBpgQ7KWAGFLu4UKGBq4g0e39qPvhcm8cmYU0abd+BI=;
 b=raz3ClopojEQf/bdwautG7iBxPtZkYTJyb10vDe9rQhLsUfffi4uSN6m9GvKpfjx+nTimC1wEA49QY6x2VilldzZDHCGvx1yyj57sPDEQaCvz4Qz4zLEt0vs7YRfpuqJ59BnKPVTGu67uBDt0f2Hrsmo5TF0jewqwrY+4Bl4z3M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16412.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 12:01:33 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:33 +0000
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
Subject: [PATCH v12 10/13] drm: renesas: rz-du: Move the DRM device
 initialization to helpers
Date: Wed, 23 Dec 2026 12:59:53 +0100
Message-ID: <524b62416b26678c2300abad10bcddda3c8cbe1d.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3792e51c-2bdc-40b7-b6b5-08df60ec7d03
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|1800799024|366016|23010399003|7416014|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261022075727099003|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|38350700014|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5uGUHbaaF+pfrW4Bp0cH3IggHYFO5AK8gGGbib9oPci+lK4Rq0oIeFcjX6QK/zN8oQH8m267LAdBCBGQwkC1FOAKkEzRT3FUGPPYxt/Ld+E8D3gKhRx7l6w4PvvQOpVCwI5oUJIcuhBN1slE3h9lmC8NUX03q8rDZv9gSPhSz6v0mYWhqxwArsl7Rkn2ixuVJt4VZV2lw9Ndmj5FIjCs6yQ4bkENcSRdzpgnbPFjzZ2rujArFyN6dDw9pxeAmlh1t5ZkRoDp0sAGqWEgc9pJ3UAMKonwRL/OpK45xdDbOvMSJVopZk8KukDPVE10aXv7DTlK6SJbZkabRWH39W59ADE0XiHUoluwYpWaSz5iEvQSvE+pxM0kuiMCAVfP1Z1fkOLRf8XwBL+FZEIgPhnIyrZMwLi6SJx/GuIyI/qC30dz+R07vVSggwwZiuajWSFCC440aLaPwHm+/G954Wbh2dkR9Bid3B3NgxeQ3knrV3oHWD9m/fq1dbrpDS+oOMwIkiqdqShwaDVH21+6N1/SFFYNUBKqNRHCWDJ0YCZ0YivtSAWswapxjFIox4sop0b/w4nUkRsW7pWMl2XLkTokAxduVOH3bSuZuNFRJ+N+YXwzO9Y0CpmsOQi9DDq/z/7ZiIeUrXSrlp1vB94JqizR961kuPhGAsIV5fKIF0AwV9TpjhG9/SKNCAHgTBAcdu93M95y7k9cnNDpi0YVAZwbMdpzFdQf12WauXzPA4M7OKc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(38350700014)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uNvXCenvkTARYj/InU/zK9rpbQttA4NRHKajgvUhQ7yBwkFqJ/wvEtiuao4w?=
 =?us-ascii?Q?j2Fnsx955bihJeZL6iCFj6bPKF9+GWPbm5qP//KrHItYOUeZFsVMGil/23/T?=
 =?us-ascii?Q?GUfXqmLNr0XfcLLlDWL49y+6/Xg5bHptTkjzEFBE3ceckAmB0SEwE1KmllrN?=
 =?us-ascii?Q?RUW8zhyZ1SS4UJWu90+ZruSGD+C0w6ui+5/0wQiBK0ySTM5rhHTTHv7joyp7?=
 =?us-ascii?Q?LfnWrt3epXFNrKjKASBlOS6jl/oHOebxk6IEndvX+B/3OwJ8w7gnK6iWcAdV?=
 =?us-ascii?Q?gojeef8GJmua9THgxMzxqQVbCf7bs3T6vZ7fpPXvk7pB+wu7QwCyUKbIlGEv?=
 =?us-ascii?Q?3aJpoMrD/7ahbNpd+Vn/Q8BWxJVxMwPIBh56fBICWuIsfyt8UDiWMSfE2hCX?=
 =?us-ascii?Q?XMvSbpBIR+cgIIDarTv8pnepcV99YEf88kDZYRPd2quByT6NqRHSC45eRGsO?=
 =?us-ascii?Q?F0UG6LPM5APJ9Okvum8xq9axPz6P9axZVcDqgxGhQyIH8AuFqA0hg68ynQPM?=
 =?us-ascii?Q?wBStYeNCY8O1ikfW8shZhi8z2RtapRbuItCOBjZxFxLcBQS9e71NKDWoq5mF?=
 =?us-ascii?Q?mDXQXFpOBMHUs+tjsD2cuQHWZ7ISU6m8k4G0UcuiOU6Z467fqz7jfjl9vI/U?=
 =?us-ascii?Q?OE9CiwB6sKR1FiuSBeQyWik0WCi9QPeRfJqOk1TJB9O4UWxFMKojr0RxYW2x?=
 =?us-ascii?Q?1OO/N5KFJ5eZQ3mBR4qbIUR45/gykoi3y7coce4qQHREZ3v2hXGLtqy69h90?=
 =?us-ascii?Q?Vkhc3DP9mHgq11hCoCCrwjEz0L6K0lPlvx9t0qqty9Uw29NrD7o3A6aFQFlb?=
 =?us-ascii?Q?vXYyvE+XbLkV+1acVTYEYoiI7/GP/0Xz0+bx1heCOuwkltx9+p68HX48RNga?=
 =?us-ascii?Q?amPIIeigH2BW672Lnn2KlrfaUTAoAOB+gRKxFniINsWUtmP4O6L/RQ8fGJpa?=
 =?us-ascii?Q?y2Uw/j+9R9pkg103ynNOlxGea6dwXdxX9cWd9NAqGIw2BX/4KJ4P6N2G5I15?=
 =?us-ascii?Q?e0COjkKXPKgElZ5/tOu6yUwOtMBMCniSFkCxqwvt12oThKW6Rqa2H6/Tir5e?=
 =?us-ascii?Q?CPjpQ0rpE/tw/buJ1tmN7B7lkY4Ku2Q0nNUBHrHSJa0fMU09mq5aoF9agZjj?=
 =?us-ascii?Q?ov/TXutMWMVW6cxHLht2k1cZ+L+d7lj0ldIsFTlErKNCRXeDbLyNr6OrIkAY?=
 =?us-ascii?Q?kGZHKt3PiY9x3LlxcOm/ERFDRWkrw/viCEULM8qymP1VxQamh48bULCYZwoI?=
 =?us-ascii?Q?NG24xB1KLvMy140/frA4AiNePvoex9r/D0bP+tlAxFfssl15TezKqTpm01NB?=
 =?us-ascii?Q?NAGAlCcA8N7Xcr5v+sUlNj7v7PK4xOu2HQjhK0l2WG9ZypiCZTmitwIKVJ5c?=
 =?us-ascii?Q?p0moZHuZyYBL6/pZWEzYLp9+LhhyASGoBDKfOn4j5GBLvYfZzVtZo6Dh0C1n?=
 =?us-ascii?Q?pOSy5cpuD4j6vk7nMSfCp47NWkx/bM7GBQ8sQ03A/GFCKU8en187IZFZMlDb?=
 =?us-ascii?Q?u8MuyxerJlPNw21bt8INIlT1rde6eXCKAP/heVq6hvSEbyCJCQrShR2lw2pW?=
 =?us-ascii?Q?zSPV+dh+ilquvpdNoQe0AaikLFKqB3gwh1aSayvYdcsk6zwRmK2zl3/SnsqT?=
 =?us-ascii?Q?YBqz9Z8qWmEmCyMs/uPkrzX7sxx+5bWHYSNC6v9tQFS3j5nqcm91XZsfbNo1?=
 =?us-ascii?Q?e/Ul4klmX6Oys025NBhSwYre3dC8opgrjGs2QLFgZcPM4uBUoLRtYXtjxppP?=
 =?us-ascii?Q?OLTgbRm1McRcAwUf9bNj5TNHS/VkB84u3gfUcdjtWOrVtkl5CmAz?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3792e51c-2bdc-40b7-b6b5-08df60ec7d03
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:33.6514 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8LpRT05f4gqsldeoLhWh1BwiJIUlhTYsTMP45pLYnEjoN8oAj5RdXCftZ8ksN/hLAwwOdVPyZ6LlVDXJDrjTBcuDzdA73NVAKNmSWPenh5gBsw8jOJ4kQ7/rU4fNPnkS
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

On RZ/G3E the DRM device can be created and destroyed by the component
master bind/unbind. In preparation for it, move its initialization and
teardown from rzg2l_du_probe()/rzg2l_du_remove() to
rzg2l_du_drm_init()/rzg2l_du_drm_fini() helpers.

No functional change intended.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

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

