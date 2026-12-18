Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7888606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GU80nu84
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14B531135F7;
	Fri, 18 Dec 2026 11:32:53 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010039.outbound.protection.outlook.com [52.101.229.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1FE41135E9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ctjFAkPzKuSN82hlR27d3bXK/fvZ9edT+KFZvuhDuKtaLA2/7Q5h/mq/uDruu42YMiRQyfeofq/k2KziiRnwN1J8ap2OD4yR30XiU5F8RflUrs3yhFDwC275s/7ObZ9j6vgahRQsUQgomWlR1j5ggh92ruNvzR9d9mPT1Y84a2ngNDrzLLLurABKwViFz+DCcLx8KquTTECDO6WoJktqHIKOZf7rZURDXLwmlsAzjhoAjQBghvKtLhH75e0TSOtKzcN4iGrqRVzLhfdWkEt8FCDYwL/rCAu140TQzMJrMm1eo9MNEHA3lJS+rDoUkCmuCuaIXxPGoaisCP0F29WnEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=igmgdKLKFpoZ73wF1qvnAWq2gVlR+FknuVSHr0wNa8E=;
 b=jlDkamrAEXd+cbnBo24BJ8/vW9gL3RvBHTPxmpzvVqBxLqINNVEBigIKXbhojHlUQdDBwlOdC0iJ5vwyo2aep0+pEQmSLPf64iWk2yvkfOS4Gu1th+ZWqSCDPsyu8vA5NwcU7eCyLDFy8t/5bPoMIzZuxsTuhYzJGaTJDjQNKB3Hm9Hq2+wlDAx+3TR0WSPzt5FIHKQ+9bRLU+XtXih6Bu2WWhmaY0vyD8uA3yA+FSssG17u8XtB0eEeiTwTQvWB9gba5ppEBYCyA7AooU/6UgPEFJi4HB5FSLQNyOhZqNY+TMUhyW1mqmb9/oOgG4CkPJh1Th0Z+1+HKGEuXCOkIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=igmgdKLKFpoZ73wF1qvnAWq2gVlR+FknuVSHr0wNa8E=;
 b=GU80nu84DWxYIHggMl+kyZATxTguDaskv7MesslyVlZJqqwBdjyNaXXBmrv61YJ/X3V8Li51KcL5D1c84jCG3wKASuKatjrieSpPWTDAD/edGA75+SSKyaxiaaDxPsGAMDGN+mxNlKbL+eL75T1J0YF82RVYwAEllAqdXXgJof4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:41 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:41 +0000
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
Subject: [PATCH v11 11/13] drm: renesas: rz-du: Support several DU instances
 in one DRM device
Date: Fri, 18 Dec 2026 12:30:25 +0100
Message-ID: <47136b78a9a94a0b68af12553ae8cdec9732a177.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: f57b58e6-a931-4dc2-d207-08df5cfaa03c
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261009223327099003|261028144727099003|261026140227099003|261022075727099003|261009221727099003|261009223027099003|261009220027099003|261009221227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Zzn8CFXho5BMRrGl4pE2LCn5V40M06mH0vkXaZKRcpTa3ZfEFAxTtPOudf9cgEAOg62cUwPOgitdP2Brg4NYv8nQqeM62/80mNJYR4zJSFbKrjFEbGV10gKRbo2maiOcUFG7WZAn+4m48W2IIrPrejl1gWimebyz6M95EDSbnNLW3CqtNJ0iW4CpBIJX8ExFUSCThVozerU28p76zFeU7JmDQsMvpVKd86hBjdX7KAsHNkSgSnUJzjkgyTsRw/40hIz609N+DoSnRx2aKAQta6U1shpf7b8C9XGwU1AxBM9nPzSiHPWlHQHO8zPTEZKz3hs7yhNbMmCycCmJyQr34VmmC6ubUWHfhoenmCWMxF5y3Hu85R3YhkL19T3Al/O8B3lO3zKYTpr82jrg2YSxdwxEk+K2eN3c9rCL5Rc/Nxb9XVy//hN5ySziB8BlcyQzmeuMNqvCLL87JuLNPDViec0sNBUOrS0mMvwqKiH0/KYNv0BnmQfEbnXjQFvjLDnbJ4UHk/yUzytTAumPwtn6F632aEe2bl1DLWyPqGG2HwStQdysIlqKHNEgFyl2BCF1tKdEpttKrqPMQS23MJliNqG2ok4CthvvqG0Z9J/vSUhZfbIUSRgVvUAI1IyNOwdZMEHMStouJntAkOS/l82l9XUI7RIZRSOFgsyQN+4JSX+3388kaIjYAEwymizDhm6zKkLC6KeWJfCXm82ZxbL2gO6U3Wt+H+aYi0gYtMYDehs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261009223327099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009221227099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9MrptzZJmOKD8WRTXpxA92vPVcPHLGFilzNX86aXcWTMdAst6Pf+GrD7mpG+?=
 =?us-ascii?Q?g2f47zy7HA/OQW7iyhIStFgnstMm/r/1kI8wOluwzpL6sQ7DIQyXOXMzb9n4?=
 =?us-ascii?Q?xk1t6jdjnJe3m26vlMHOU+pMublYgzVwKD5yPPUiOaXdtQRJszFib+NBYaqB?=
 =?us-ascii?Q?tn6Bb54lF0S6kYf3SMOnXVja6G/dA3uzK0ux8TvdgMzsUT7I33Nhy3vXWYkK?=
 =?us-ascii?Q?NIqfAzHlSavV9fZgXl0G/VftdAGQUu1W2EGJYME2af2sNtUUHXrFURoIHKE8?=
 =?us-ascii?Q?InvsLHIn29t+5EEnOKiDum5iE3JYN9VL0U1M7K1W11LXEPrrl1NXcYZSUAZp?=
 =?us-ascii?Q?MjoJ6OOYj1pf5GDwB0+zhUugybK6K03+jyPnG2WEE/SCLsytuj8KTquxmtTx?=
 =?us-ascii?Q?GM2SR9WPkFFhVh2bzFPQ3glGCxk1zI+mjt/0Rn32aNpFU9jvQvpJ4jP+Axys?=
 =?us-ascii?Q?g32A19VMryDDWmvKnz9xfh04EpTGfkjao2ng6w/81MHLEEv1VlpgJjkwa9Ns?=
 =?us-ascii?Q?wNqsVpHye6G05A2hygyI7+7g0tIE8t+vhKNdjB3Incd2BTRBTiPvJNYpvJc2?=
 =?us-ascii?Q?aUoNWNGKFr0tzv00BGeHlmGl+khiOOv/61Y0SjBy+au2nXbVa9RKPEMM1iDe?=
 =?us-ascii?Q?TNWKy+ez6Wlg/FCpONSGR00M8lfrBonVU7STjvIuTimFTPYvRTuoJ/1jGMR1?=
 =?us-ascii?Q?36xXlh0qfmrsfbrFZWsTqXbTwW23GAMxbQLIrs/X0SPrhv01klbXvMkEaGiK?=
 =?us-ascii?Q?Nf4vhE/9jFqZPdLavjEx6xB0Vgx4y2vjYKoDFp9JhScL8Pgx6LZgRk78AGSG?=
 =?us-ascii?Q?if2J+8gmzz0u/XLVgE08wgzomACzUIzTBg7xJltClTchcpkpjPEh2EldjOmW?=
 =?us-ascii?Q?IuXz61VVbjJe1gOKgxypO2qFHorRR507G1xb7rialSJtphc+AgDbeCNwBylB?=
 =?us-ascii?Q?WHxr/J7BjT2krnJhOp5v3Z66K9Q/tF2zZuN7gi/qPfV973Ygr9uLquw2La5f?=
 =?us-ascii?Q?rf4t+cR2A6aAxEV5kt7K/78UVYJx7cgA/cgllP3HQ/WDTsSKIEUuEZH9qhLS?=
 =?us-ascii?Q?x/QoiLZdopNeIl/STzhfKjGFryuBVWt/2LL0L8jyr0AIT9lgQwWLvG0Wgf29?=
 =?us-ascii?Q?O0NrFfdo/0VWwI8EVV8VjUPQ4O+qfl97Qk2hTUbGYpnSQqi35bKTv62GfXmk?=
 =?us-ascii?Q?0m4gWmz/IVy2QWF0HJmaY9w6Nnv0dPSLIi20f29NA3V45Y9d3VafeHNzzMXG?=
 =?us-ascii?Q?sJRjFnYH9XMamW80hB/Tr3xVWpQjwt8DN/EI5CvZQ0jfNE0rN/T3cJITlm7R?=
 =?us-ascii?Q?+fvuQ3DPmv1fHs3j74cVuY2koKqRlkYYdmNHvYegFa+NABOu8O/5ZWR1zFFc?=
 =?us-ascii?Q?s67aOWV7DS1We7OXoYhBjeu9kf+6E+5++PUbpuaRT9O+xo45OJP3MSUb/a/Y?=
 =?us-ascii?Q?MX5Fwh1q8OrgcLzCPS6tYWVvoFmOUZVwDGoIIrVniw2CI4JFu6EdFJAwOf89?=
 =?us-ascii?Q?YcT/nP5gEEJQWDClQNCkHcMcAzBW2iGWq9hOX6i+0WRuSNDvAK+TLliSD8W4?=
 =?us-ascii?Q?Kglu1iu+t7lqmsumV6j+vqg7c42aGdOjmGG+YF7IX2PJ/7p+0Vj0s8EWLsYq?=
 =?us-ascii?Q?TNGOsG58AhsUfnnuHpKIi7de6jyUSnMUGXjxqM0JsfXID8er3K3qq4H7sWEZ?=
 =?us-ascii?Q?KVj9uGBChNp8EpEqLzCfcQzbxjFD7/0R8ziip5s5R9BN2VZ17K6CiG1n7tCx?=
 =?us-ascii?Q?bRmulWxiikn5/+Wa5i1NJoQEy9JMLO+oL81B14GhcWmjIcKSWBe5?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f57b58e6-a931-4dc2-d207-08df5cfaa03c
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:41.2579 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lkLvEr9I12gyqgkayMsHXAJn/B9LgJOxrIwTJwq4G2Zyb0S7O1y5AiJG6SjM9Z8u6icn+0SegoVXodCwRQqOS/ur4bKVBc9Q01oC1B8o3spVpXMhLh1sVqeyRk5Q1naj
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

RZ/G3E has two DU instances that share a single DRM device.

Add an RZG2L_DU_FEATURE_COMPONENT flag and use the component framework
for it. The first available DU instance is the master and creates the
DRM device, the other one binds to it as a component.

If only one DU instance is available, it creates the DRM device directly
at probe time, as on SoCs without the flag.

Set the index of each instance to the number of CRTCs already created.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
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
 2 files changed, 130 insertions(+), 5 deletions(-)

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
-- 
2.54.0

