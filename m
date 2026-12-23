Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A668B606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=f8OzBm6E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 091F310F1CA;
	Wed, 23 Dec 2026 12:01:14 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011058.outbound.protection.outlook.com [52.101.125.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFC9610F1B5
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KQfTew1wa7d/1FAY/E1A9sRXcNSr1iWG3QCFOheGMLI01jtyRdMJRUlibYQt81zc3IPICKiCx2WXn0NrFNY8nevmtM5nX6v899aKdZ8wW50CpIYj6If24FaZIVn8UxsVEJygPFhXYZaX7v/egYp3MbCxovijFLbOBe4YtL8pn28MB7BGFAHPMbRszAsFlDnFJJw+K+Y4DxTDVPIF2hv9rpxbw+I5apNyiHkgcul1K/hUFmqaWOFOlLRf0mZ27pyzwKuE5Fw6wdiWz6mgUhw6U0cXyMrzEqKTsKGp6xi/LHEt05vMelVR3e/xUxHdwHzoyWOCHhj4gTthJCQ98Eyohw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5/3mWLzyaCTutNyH3q7WyeGZ5F0iT876Cq1zRg41u7g=;
 b=TksnKRfmHYgE5wFcA/1nrgVNxGEF9Epa7MEGQQN63E+Mc4HAqzPCfxW1Fa7fPugmls8VzyapcnBENfdlk5sj0DKqd4aW4a/mJK3LJ8rpSVYIFkkfVBdM5teVBR0SYb8br8+BgCkUOz7fNpIhDSjdEMtSws+LmB+I02kc0k53CaI2ySK2Q4hpdsAP0y1hiM7lHhVu976rpmFrBvhEdvyzpcy5BdblieBB1Ez1vObgKiXAxBEiY9pVhgnJVH4gtwSFSjwYQi1OI6XmDokch95oIMyOmh9iKiWwOAPdXwvpxCIc0f1rRQJML2hD3G042oksGhwxMMWt9HHiUPwvMVq3rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5/3mWLzyaCTutNyH3q7WyeGZ5F0iT876Cq1zRg41u7g=;
 b=f8OzBm6ELqZMSEm4GQmB7m4ZvJboud518KG01MQAZxwtOlEfoU3vNuydfjNfCRqVK2BM9NAFZc/4dG2VUQTsf1NS3OLlTiPbLCLvJDEtOU9GhEwpvD4VTJWw3wHVkaRdndkthJglLArU4AN2AJ5vxG3z80S577PVPmJym5yttt8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:01:00 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:00 +0000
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
Subject: [PATCH v12 05/13] drm: renesas: rz-du: Reference the DRM device by
 pointer
Date: Wed, 23 Dec 2026 12:59:48 +0100
Message-ID: <26965e680fdab902dee1f3a1fce43bd3d4c43861.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB15880:EE_
X-MS-Office365-Filtering-Correlation-Id: f2d07c9d-dc7a-4ea5-e192-08df60ec68dc
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|6133799003|3023799007|38350700014|22082099003|18002099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: IKT/oIuRK1OL1p9Xed4XWt4InDB0+7T7fLLeE8q3Pomptzaf+o/s26PeyKPZ1tGblYKyG4pvmBil8OtX4y/ujLs+8pPFwIRKCPreEwl8QAt6iqe6aSdYsXkPFmDGRkcONh4O8AVCGWopsNzLSLny0fWXD8x/DLBdoESZsPTQVzsqsPq+wGNt/Q8yUnP5NVS+90DXXooASfytcMRBQyvPIdTxKvZdg8KyLTwpVbNT6pc/qfkI8Wz6/hmSGGwtaFq0uAdc88C7DrlMhYp1FF//wUEyawYAAM7FFlZXy1fv51SliCeu5HWu9gw+hICnkTrLWz3pl2UuVQrPCWGpNJlGhlCh9VixaE1fZF2jqg+CXSWAmV7sz2kLZqxKHR5149jUnHJPGiokPHjFLeB2UJDBANIdOHHa+JHwrJWdqunLQO5IIifDf+XN6VWZepHJNS/ebs8hF2wklYt1lKfmZ/kxV1sLi4mryfb/2ygYchkmmT5Gm5mRIOdiVwT0Mh5y3DGtOVrIJC9LEQ6LqnWKH/czlIpqAa+FQzWbjgQzOE0r9hmVX0v+XNaOQP1uxTU4uz2+o+NjbLPVe3Z5UEqxJZP0fNbaL1+VCXlJkRkFA4s8pUxzEEmajSu8fpPllpGjijnxvB9cAtPsQtalfEkV5QkfabNqoo9onBgFbijzcZmp97psjhdCzVkluy0nMh0eK0noastrQpltMIo0StzI85gG/4Rz9VgPfqt7ztLamlf+WcI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(6133799003)(3023799007)(38350700014)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gKPiqgmUd0IHEh+rxXtlCZfAXbHZWHNQ5UCipBSHQl1f4L23w2C8TUd0Aa2C?=
 =?us-ascii?Q?M/JkPOn4iNhDP6In5DyDGdpD5cPziP+RjXJiF/WNfinKkto0dEsLu21PERxB?=
 =?us-ascii?Q?wWNHccgKuNTPD2qaXZGg16hlq6Izh7uDs7cRKuXPU+56SphNt746F0rX1K4e?=
 =?us-ascii?Q?mS7WgwaPDhig0zq7FNxTAFK/k9WbHLf8NwXtv1UValXJpoZdA6hzW19ioBQh?=
 =?us-ascii?Q?H+nKUp2GQF7GecU35W1R0VyRcRohCYn4hS63QfKLHLaDgiNh2JHznh2oMgHd?=
 =?us-ascii?Q?IMHiRqUs6u2N5Xp9ahDq2Jyg8MUGmhkUSTuqAa5qT0ExtTacP5RS5WepbT3/?=
 =?us-ascii?Q?1Yy0BBEsjZAztp9ojR3rEwc9otEuKyR2IKHL4ssV6GB7fCGoMD9CUIx53qSy?=
 =?us-ascii?Q?0dNq7tyiWmX800An0HJsnnC0eimXQhT7MUDvgqBJMJm9hs44vu9tnSZWZFJB?=
 =?us-ascii?Q?0HciDXXL92kaGUYCjb4Z9qFytpwuQe4ga1+v5Bt7IBfc/zXJsQC2MDtVLQ0b?=
 =?us-ascii?Q?XrYAU8q34VrcdbdRWacAkbTaT4APFQU5VEzvebjwsM/kUvYc3P3lJ42abM/P?=
 =?us-ascii?Q?BGqOK80xk1pfgt+puTrLzwrDdWqx66PPTVtRB8mebGjt1O9+zQI7QpDlHKQK?=
 =?us-ascii?Q?Ui9ZfRkhsH6gzSNRgvAUFxA1z2f0sx3z3orzBw4bI9D2d0nuaYtlEf9ClNxj?=
 =?us-ascii?Q?A05SDNF2TP+hpGW1TKHTPopEta3gn0MB9qyMWMsfhjNqfkM+qicA2FrUvZaP?=
 =?us-ascii?Q?H1TOfKee7CZFVEHoUQPgVm6U2jxGA+PLsBDt6PS0AuboFSkPgoODR519Ge98?=
 =?us-ascii?Q?7ym1GVtStmK5+XWj4EE+AcYhElYy1iU7pyW/mwNInli4bxZOQYY7AQMupwt2?=
 =?us-ascii?Q?RSWFLku680yvrvWhEm5KJcLckyAu0YY9MAzf3SYrFBQue8T3P5EGXBcAY59/?=
 =?us-ascii?Q?SlTvo4x88epJZHH1Tbr7jvndIFpFKIbz1UJoAx2aRLAEClhIa2Ilow+DRiNn?=
 =?us-ascii?Q?ua86SpXUb4gfQutSxItUQxKJ3w7VOjYbJdgQU1rx1lTyyJgH2Md7adA97v99?=
 =?us-ascii?Q?qJw8e57ir6bxEKjQtUshxOOXP7beyI7TAYat3SXDCMg46mtiR2DC/3dedAJY?=
 =?us-ascii?Q?+ENlBDLOO7fSUEvxWW7H5tZVm/2Y4VaMzl9ivUS7AY/r9gj2heH7/KJYrbrt?=
 =?us-ascii?Q?EoSyz7sTpVU7i3Q9w5VM4WnS/FGY3VM+zeNA9HXUb9orIqe9SXNISAllkVQN?=
 =?us-ascii?Q?eGuAwXLMqASgogOi+WxrQ0wYM3e4u3FLi947XsjVkgcB7gFpM5be76plWP45?=
 =?us-ascii?Q?CH04PgWZZG0A6sYW0dx7GIaWHt4t14iqst7KFxlqWK5HHDQMXatZMg4wCpeL?=
 =?us-ascii?Q?9F+/i5mOgChry86jJ8h6FRyurFXKXkuzeNsK1wOraG16brTSmPE8u+fdRNpv?=
 =?us-ascii?Q?PHSMF+8aOFdx9FjYXITaFshoY0kWTBBBzEOWt/Q8Sk/UaaghI+dBzmHcCAq4?=
 =?us-ascii?Q?xr+r/n+kPeQSBQxTTZE3WQriFwuItguvVy7lZvCjg4zkXWKrBc3q0Rsu2sK9?=
 =?us-ascii?Q?zmVxD+AJxj3BkyTuoGyY2pgAeW6uPWmufz7h1cpecRRPMT8d5pHTYAaWD0py?=
 =?us-ascii?Q?VhoPO3Zi+rK4oK00Wt1yp3MPvypqNaplflDTXzRJ1RHZF+t14rkWmvxJDb4/?=
 =?us-ascii?Q?nHInRzx/MLBznLClI4Yirs517UD8WsFfEYeP1ITCrsfd5BCHbpM7vJZdcBV3?=
 =?us-ascii?Q?ImaZwyhUqG2gdJaHf9+doxKN74954jWTwkE9IYbDRZF+8qoZ4Myb?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2d07c9d-dc7a-4ea5-e192-08df60ec68dc
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:00.0607 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PkTSQWS2djCh6JkQM6YK7nDS6/jVi1Nf1GbaojPnq7J4PMEXgoaO6awAIpTblHlAFEuyHZON5b8u9NLrEe0RRn0ff6Noc6NFNF8w+FZMVmIog9TWHnJ+uy/rf0Ep6qQl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15880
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

struct rzg2l_du_device embeds the DRM device, which makes a DU instance
and the DRM device one and the same. RZ/G3E has two instances that have
to share a single DRM device.

In preparation of supporting it, reference the DRM device by pointer and
give it a container of its own. The instance is allocated with the DRM
device rather than with the platform device, as the CRTC and VSP cleanup
handlers point into it and run once the DRM device is released.

No functional change intended.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - Renamed rzg2l_du_encoder.dev to rcdu for consistency.
 - Kept the initialization of rcdu->dev and rcdu->info in its original
   place in probe.
 - Reduced the changes in rzg2l_du_encoder_mode_valid().
 - Fixed duplicated v9->v10 changelog.
 - Rebased on top of PATCH 04/13.

v9->v10:
 - Rebased, converted the PM ops too.
 - Kept rzg2l_du_device as platform drvdata, use rcdu->ddev.

v8->v9:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c |  2 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c  | 35 ++++++++++++-------
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h  |  7 +---
 .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.c  |  7 ++--
 .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.h  |  1 +
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c  |  2 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c  |  6 ++--
 7 files changed, 34 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c
index ab2f24cc7683..de5f15074325 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c
@@ -413,7 +413,7 @@ int rzg2l_du_crtc_create(struct rzg2l_du_device *rcdu)
 	if (IS_ERR(primary))
 		return PTR_ERR(primary);
 
-	ret = drmm_crtc_init_with_planes(&rcdu->ddev, crtc, primary, NULL,
+	ret = drmm_crtc_init_with_planes(rcdu->ddev, crtc, primary, NULL,
 					 &crtc_funcs_rz, NULL);
 	if (ret < 0)
 		return ret;
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
index c7d71dd9198e..139249bfeb42 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
@@ -17,6 +17,7 @@
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
 #include <drm/drm_gem_dma_helper.h>
+#include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -148,14 +149,14 @@ static int rzg2l_du_pm_suspend(struct device *dev)
 {
 	struct rzg2l_du_device *rcdu = dev_get_drvdata(dev);
 
-	return drm_mode_config_helper_suspend(&rcdu->ddev);
+	return drm_mode_config_helper_suspend(rcdu->ddev);
 }
 
 static int rzg2l_du_pm_resume(struct device *dev)
 {
 	struct rzg2l_du_device *rcdu = dev_get_drvdata(dev);
 
-	return drm_mode_config_helper_resume(&rcdu->ddev);
+	return drm_mode_config_helper_resume(rcdu->ddev);
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(rzg2l_du_pm_ops,
@@ -165,10 +166,14 @@ static DEFINE_SIMPLE_DEV_PM_OPS(rzg2l_du_pm_ops,
  * Platform driver
  */
 
+struct rzg2l_du_drm {
+	struct drm_device ddev;
+};
+
 static void rzg2l_du_remove(struct platform_device *pdev)
 {
 	struct rzg2l_du_device *rcdu = platform_get_drvdata(pdev);
-	struct drm_device *ddev = &rcdu->ddev;
+	struct drm_device *ddev = rcdu->ddev;
 
 	drm_dev_unregister(ddev);
 	drm_atomic_helper_shutdown(ddev);
@@ -180,25 +185,31 @@ static void rzg2l_du_shutdown(struct platform_device *pdev)
 {
 	struct rzg2l_du_device *rcdu = platform_get_drvdata(pdev);
 
-	drm_atomic_helper_shutdown(&rcdu->ddev);
+	drm_atomic_helper_shutdown(rcdu->ddev);
 }
 
 static int rzg2l_du_probe(struct platform_device *pdev)
 {
 	struct rzg2l_du_device *rcdu;
+	struct rzg2l_du_drm *rzgdrm;
 	int ret;
 
 	if (drm_firmware_drivers_only())
 		return -ENODEV;
 
 	/* Allocate and initialize the RZ/G2L device structure. */
-	rcdu = devm_drm_dev_alloc(&pdev->dev, &rzg2l_du_driver,
-				  struct rzg2l_du_device, ddev);
-	if (IS_ERR(rcdu))
-		return PTR_ERR(rcdu);
+	rzgdrm = devm_drm_dev_alloc(&pdev->dev, &rzg2l_du_driver,
+				    struct rzg2l_du_drm, ddev);
+	if (IS_ERR(rzgdrm))
+		return PTR_ERR(rzgdrm);
+
+	rcdu = drmm_kzalloc(&rzgdrm->ddev, sizeof(*rcdu), GFP_KERNEL);
+	if (!rcdu)
+		return -ENOMEM;
 
 	rcdu->dev = &pdev->dev;
 	rcdu->info = of_device_get_match_data(rcdu->dev);
+	rcdu->ddev = &rzgdrm->ddev;
 
 	platform_set_drvdata(pdev, rcdu);
 
@@ -228,18 +239,18 @@ static int rzg2l_du_probe(struct platform_device *pdev)
 	 * Register the DRM device with the core and the connectors with
 	 * sysfs.
 	 */
-	ret = drm_dev_register(&rcdu->ddev, 0);
+	ret = drm_dev_register(&rzgdrm->ddev, 0);
 	if (ret)
 		goto error;
 
-	drm_info(&rcdu->ddev, "Device %s probed\n", dev_name(&pdev->dev));
+	drm_info(&rzgdrm->ddev, "Device %s probed\n", dev_name(&pdev->dev));
 
-	drm_client_setup(&rcdu->ddev, NULL);
+	drm_client_setup(&rzgdrm->ddev, NULL);
 
 	return 0;
 
 error:
-	drm_kms_helper_poll_fini(&rcdu->ddev);
+	drm_kms_helper_poll_fini(&rzgdrm->ddev);
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
index e9626ef37cde..47ceaf892339 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
@@ -69,7 +69,7 @@ struct rzg2l_du_device {
 
 	void __iomem *mmio;
 
-	struct drm_device ddev;
+	struct drm_device *ddev;
 
 	struct rzg2l_du_crtc crtcs[RZG2L_DU_MAX_CRTCS];
 	unsigned int num_crtcs;
@@ -77,11 +77,6 @@ struct rzg2l_du_device {
 	struct rzg2l_du_vsp vsps[RZG2L_DU_MAX_VSPS];
 };
 
-static inline struct rzg2l_du_device *to_rzg2l_du_device(struct drm_device *dev)
-{
-	return container_of(dev, struct rzg2l_du_device, ddev);
-}
-
 static inline bool rzg2l_du_has(struct rzg2l_du_device *rcdu,
 				unsigned int feature)
 {
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
index 3ba28496e948..9bbeea9403d2 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
@@ -52,7 +52,7 @@ rzg2l_du_encoder_mode_valid(struct drm_encoder *encoder,
 			    const struct drm_display_mode *mode)
 {
 	struct rzg2l_du_encoder *renc = to_rzg2l_encoder(encoder);
-	struct rzg2l_du_device *rcdu = to_rzg2l_du_device(renc->base.dev);
+	struct rzg2l_du_device *rcdu = renc->rcdu;
 	const struct rzg2l_du_device_info *info = rcdu->info;
 
 	if (renc->output != RZG2L_DU_OUTPUT_DPAD0)
@@ -132,12 +132,13 @@ int rzg2l_du_encoder_init(struct rzg2l_du_device  *rcdu,
 	dev_dbg(rcdu->dev, "initializing encoder %pOF for output %s\n",
 		enc_node, rzg2l_du_output_name(output));
 
-	renc = drmm_encoder_alloc(&rcdu->ddev, struct rzg2l_du_encoder, base,
+	renc = drmm_encoder_alloc(rcdu->ddev, struct rzg2l_du_encoder, base,
 				  &rzg2l_du_encoder_funcs, DRM_MODE_ENCODER_NONE,
 				  NULL);
 	if (IS_ERR(renc))
 		return PTR_ERR(renc);
 
+	renc->rcdu = rcdu;
 	renc->output = output;
 	drm_encoder_helper_add(&renc->base, &rzg2l_du_encoder_helper_funcs);
 
@@ -152,7 +153,7 @@ int rzg2l_du_encoder_init(struct rzg2l_du_device  *rcdu,
 	}
 
 	/* Create the connector for the chain of bridges. */
-	connector = drm_bridge_connector_init(&rcdu->ddev, &renc->base);
+	connector = drm_bridge_connector_init(rcdu->ddev, &renc->base);
 	if (IS_ERR(connector)) {
 		dev_err(rcdu->dev,
 			"failed to created connector for output %s (%ld)\n",
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.h
index 3e430c1f6132..8b048ca508be 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.h
@@ -17,6 +17,7 @@ struct rzg2l_du_device;
 
 struct rzg2l_du_encoder {
 	struct drm_encoder base;
+	struct rzg2l_du_device *rcdu;
 	enum rzg2l_du_output output;
 };
 
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index 7d2a8b2cd739..8b579c79e77f 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -402,7 +402,7 @@ static int rzg2l_du_vsps_init(struct rzg2l_du_device *rcdu)
 
 int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
 {
-	struct drm_device *dev = &rcdu->ddev;
+	struct drm_device *dev = rcdu->ddev;
 	struct drm_encoder *encoder;
 	unsigned int num_encoders;
 	int ret;
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
index a18cfcb7ea16..153a488ec828 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
@@ -77,7 +77,7 @@ struct drm_plane *rzg2l_du_vsp_get_drm_plane(struct rzg2l_du_crtc *crtc,
 	struct rzg2l_du_device *rcdu = crtc->vsp->dev;
 	struct drm_plane *plane;
 
-	drm_for_each_plane(plane, &rcdu->ddev) {
+	drm_for_each_plane(plane, rcdu->ddev) {
 		struct rzg2l_du_vsp_plane *vsp_plane = to_rzg2l_vsp_plane(plane);
 
 		if (vsp_plane->vsp == crtc->vsp &&
@@ -315,7 +315,7 @@ int rzg2l_du_vsp_init(struct rzg2l_du_vsp *vsp, struct device_node *np,
 
 	vsp->vsp = &pdev->dev;
 
-	ret = drmm_add_action_or_reset(&rcdu->ddev, rzg2l_du_vsp_cleanup, vsp);
+	ret = drmm_add_action_or_reset(rcdu->ddev, rzg2l_du_vsp_cleanup, vsp);
 	if (ret < 0)
 		return ret;
 
@@ -341,7 +341,7 @@ int rzg2l_du_vsp_init(struct rzg2l_du_vsp *vsp, struct device_node *np,
 					 : DRM_PLANE_TYPE_OVERLAY;
 		struct rzg2l_du_vsp_plane *plane;
 
-		plane = drmm_universal_plane_alloc(&rcdu->ddev, struct rzg2l_du_vsp_plane,
+		plane = drmm_universal_plane_alloc(rcdu->ddev, struct rzg2l_du_vsp_plane,
 						   plane, crtcs, &rzg2l_du_vsp_plane_funcs,
 						   rzg2l_du_vsp_formats,
 						   ARRAY_SIZE(rzg2l_du_vsp_formats),
-- 
2.54.0

