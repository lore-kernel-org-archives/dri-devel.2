Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D430606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SNFIaU2N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49D5A1135C4;
	Fri, 18 Dec 2026 11:32:21 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010013.outbound.protection.outlook.com [52.101.229.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E60D81135C4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TCAbPS7l+aUxYKmy6hVx7BfNKuFyM0sF9j6AznBYtsnRGa+wusM2CQOC39cdNeFauHRlp3424rqDiuZrxkf6N9tZEFSoNdwQBvT59c7+FwZauT+y8moGDGo9smcgASTB9jJT3wCULXr5ykO02AZTeMzpAYIsKognF4Y/N70UaVrooaD14BBIkCnnQ2t9Pmbwu7KkdzRRKfiZPOrPL/aHiS/nQ6fmolC8z7vMWjT64qBMYZ7s30HQcKOXVcysNGZlaxJ5nRHRi0AA8Kfwbk+LGRFM80bwwEdkN86+tND+ufMA8g7ICw/isGprMsw7wiwvLp7YGm7PZe0dpYLXH43nVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=72PIcZGCb9zNLbaMqPaPF/6gCIW5gmZRCKPfsh7Ol5o=;
 b=mYSUXK/WdDNY4dXZF8++DU+Nz7/y9tAcYeHgQ1C3iHAAceh0GES6qEM0XMxjgNEg4HesZybDoIvNfLPQi01FyoDwE23G9R85CnF8lsHZRM4b8pDCYfbCXlvONA52rEASPn/L0tSsWMu+eQQ5qeK1Fig4qRP+elDR2S6XGI6y86DcOyt4iV93Z6R4XB7Y+lfTaU1nNWCeIOQpmgM+zTjGx0t+NiMNReiPUiB++O6rQ2m1UT4EL6wdDkyZRR6Y92C/ljpy5/ol8LjpNCYZx8hfkudTi8nJ27Ng8mmFuYz1M4OYiU4axuxW8nPCmvH4YXiOGsv7OLczwYnGZDz8D7UbYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=72PIcZGCb9zNLbaMqPaPF/6gCIW5gmZRCKPfsh7Ol5o=;
 b=SNFIaU2NMxcMVNI611I9GNZiCLR6tD5NdjOeAq3CFJ5wXabRKwXAcBX/oyExF4cHnJhVPe3dBMpu3wlWAJprBtJN6mS900Udr5KUdf+C+PrjcZCccFSQwhV6pTBQULlsyoIS9rZ45e8zTm4W5U2nDQVEv4tsEWaxtnX+zYC4VEA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:08 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:08 +0000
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
Subject: [PATCH v11 06/13] drm: renesas: rz-du: Split the mode setting
 initialization
Date: Fri, 18 Dec 2026 12:30:20 +0100
Message-ID: <08740d8ae23c81880dba726fde478dcc16253a8f.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: ad91ebc3-cc53-4efd-dd98-08df5cfa8ce6
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: VVvBteKomV63r+ZLrVOeT4sxsyTpfBddPBIahMstHMrR1BUgUUABh3FO2fT16qDU3x+r6lVHo+8tQtQRmJNdMwx7SC2jJeKSxJSiApt0mwMZ/y+/YtJvMkpSA8rN9BtU5MyF9icClR345FM9aJUA8bijXj3aNDW1KeW4YiHEzK7D0b3LFGbE6RdvzjaPlEnwNBUwam5n1hyRvTKFfCp35SlnwthGEcY3e7yXFZO44Dxn4LW1U1sDT9U1GZclI082Pg+9d3kkmvMnfME8PcZsq55AjvifWWhJthFlA5UN62iptPkofS3C6k/MeI4HZNMWenUJLkj7ZBduS0lS079K1YidBtlAUwwKHyvuy1Af1kPPNZZCN8otZqOxFWKHEJCvQvBZpq/3drRZDF+rV7doPFaW3KwwYbgi3S6ObsuE78aZU2FxJwtPNhG0s4jyHaFG06ZABrwg93B+bgZxZcegpAH/WuLHfSTUW7ALYWHNC8/AVUGq4NRdlHadmTT8chhgqvZ/gKJh8ofgmAdMW7QaqmzMUjiyJSi2lIuikR9IMO5JrT/2JuxZwiRdmMZUYq+wGv6U/33uUs9bkKD7PYKCcC823va4hYxxns9e4SH4fr8PhTeme0ycqbYEdL1N4mnQ6xeKwtho8VJbo62h1fLMQI6SXMEaJuV2t1Y6tYpyeHWA2hswJIRUeo5q8pDPKe9RgyKEgu+0Hja9J4cdt6Sy8g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YtmPvbskKqfBhTmkE/m4btuuBgxliL40AxucLAogFri/HsDb50zETwzRq0v0?=
 =?us-ascii?Q?mdBVZQkctQdN6O/DpITqHZHjLYJbYUiotGnVJ31JMy4rs0hLiTvfixCRtRgW?=
 =?us-ascii?Q?wATIZMV9c7DBbn2NujTeNqa+G/jgHEvcrO3jIl+pI7wdPYEEDgyqy2I7fxRY?=
 =?us-ascii?Q?BEHKsaxhjp1jBKZ4TCGHIP6hDGBV4yQhe7vtdXhOzVgTymLAJr8y7pBiXJHp?=
 =?us-ascii?Q?2SdbBtLt8a+/BNuTKIZUlitLt+OhlUp2rjjN0br6Yx3sSaU0odveJMgguux2?=
 =?us-ascii?Q?kjGGPiEvPNd33jbp1rtVo9VBuU6Gr6246T5t3RPUKrI2DQCAWIpphFMDejm4?=
 =?us-ascii?Q?HDcLky0BcYHDGoJKc7J+2/DOT88tr2xadIV8euBnJb1sJhKe4YpLymHaF5f8?=
 =?us-ascii?Q?Mfpn3kgGDDjp7PzM3zjRmNwccnjyPgskHkeoJA6NuSgO+Glj1JB0Iir3dBZr?=
 =?us-ascii?Q?U/AonyvHvUjRRJ4i47gDKMYqlr7UtXVt8uKuRt9afpCsN5ksgyNLJSoMViV7?=
 =?us-ascii?Q?H0QEWbkLGx9eAP4tQiJbsGQxrIMuO2I5fPY+A3W+mkq6FctSLC4xPEr8jj4O?=
 =?us-ascii?Q?2cGseTWdsR2hV0jDit/nfcpI3b5tIvGZ62Hs0ko7UpARncUdMTI/5QNhEDfF?=
 =?us-ascii?Q?9ahKWGSb+lgtPgp3rhncMIA3MfdarYj9+jOHUt0fWwRQKXp29Ob3LMvrJAvt?=
 =?us-ascii?Q?chHQPnryxd4f2d4CRg2xpW9+wZC3FeDeOvqPvI0prj8x/hzzMA48mlVIIux5?=
 =?us-ascii?Q?YTQ1vtRLJ4on1+evWfEtRvO53K7Qnokds53Jix6KHa7yKqlHVgZ5otLFNTSf?=
 =?us-ascii?Q?PS2E6NxE+TefwF5jfulUVdgiYiTtKiKGMmEjV3IQ6bEY0aQ3co4Gp9aVjMHZ?=
 =?us-ascii?Q?CnB0MFnsSJxuU510LF8lA+VrdJ0ZZU6+YF1rGG8ih3mrn/S9puaIDWsMk9KW?=
 =?us-ascii?Q?L58PaKJUccVXbD6lMhuMKz9W3W9nxXJeLe8OED9taq4hfFc9uIKdNsglzKmY?=
 =?us-ascii?Q?AY753TEwzZz4FhdIaGROs+9VYxWuzKsSpGJzi0GqlzDzhOY7giJAB6Yk5mud?=
 =?us-ascii?Q?sO7u9aSDdWV/KjPDWfGd6uXetHnFmo7kDHfhwXKSFnIHh0kof8LZpbFCQ2LW?=
 =?us-ascii?Q?emHgRIA9VHvBlxC3tyKys9Zx/faUJgfrbBNvdvNVSkNJhY/n+BPLJ0M95qWB?=
 =?us-ascii?Q?ts3SdQvfBG/RKQuka1qVj47bjGyVWFwKTcLB/cupqkHUebBHQti3hvY/uAi2?=
 =?us-ascii?Q?JP3Sz1tNxoo7dC4SzGIwNWqjBMCidxiaYwzCUth7c08vf8vbWGE9ogPEHKug?=
 =?us-ascii?Q?JrSrVtvPfp/UbxQhyU9rCvERw8m0K2tgvL9Xn0WIbn0RmnfLAqJYmrWqE0LV?=
 =?us-ascii?Q?QP+VV1RfLcXwtt4SSeWnWI9/AnUKNB/BBV3JRfc8AbKith9eaJqP67EfU6DB?=
 =?us-ascii?Q?H6Yo/YFgAlGF03BhzKXh0Tl66rYn51w35tkOnng6TSRoVe1sI5O3ezCFY8wY?=
 =?us-ascii?Q?2rvyptnAicfidxc0tbEEhouaaorWol4bpcKrDGc++tp0mxqW7HfvyopwoSj0?=
 =?us-ascii?Q?yaF8aQPLVmU/SBM0C0AUgm8q0/y/LiaGXZ/vgGdlG9QzY5eaGI/35NbnU19Z?=
 =?us-ascii?Q?NDbK1gvo6FJ59ClBupgDW38mlbwBQTrx827QxNwXtsYmRWhcVed2QUXvjKIu?=
 =?us-ascii?Q?DLToAb5n+W3qDIT+Ld4gE0WKSdzb0kKe/hqWSutixPSqL7s/oVoe2cz8ymku?=
 =?us-ascii?Q?F6YhN4z/WQc7UwT2s5loibXDEqPFpdGBBy/pOS5YGtUWbYOOtf3+?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad91ebc3-cc53-4efd-dd98-08df5cfa8ce6
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:08.8242 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vg4JabfzRCXeWoNgV/XyR15d+2j0cTEuTWDuAVxizvS/icBxaGlJrUlvtrcWpDgk7iNy4a7aHfPaBFFD2+Bicmm02FdJg99Ltn7Wt+uybQfDyzebku9oz9Nt0tsn7PON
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

rzg2l_du_modeset_init() initializes the mode configuration of the DRM
device and creates the KMS objects of the DU instance. On RZ/G3E two
instances share a DRM device, so the mode configuration is initialized
once while each instance creates its own KMS objects.

In preparation for supporting RZ/G3E SoC, split them into
rzg2l_du_modeset_init_drm(), rzg2l_du_modeset_init_du() and
rzg2l_du_modeset_init_finish(), the latter completing the DRM device
once all instances have created their KMS objects, and call them from
the probe function.
As it is no longer tied to an instance, take from the DRM device and
the encoders what used to be taken from the instance.

drm_vblank_init() is sized from the number of CRTCs of the DRM device,
which is only known once all instances have created their KMS objects.
Move it to rzg2l_du_modeset_init_finish(), so it is now called after
the CRTCs have been created rather than before. This is safe, as the
CRTC initialization does not touch vblank, which is only used once the
DRM device is registered.

No other functional change intended.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v10->v11:
 - Documented in the commit body that drm_vblank_init() is now called
   after the CRTCs have been created.
 - Use a local rcdu = renc->rcdu in rzg2l_du_modeset_init_finish().

v9->v10:
 - Dropped rzg2l_du_modeset_init(), call the helpers from probe.
 - Updated commit body accordingly.

v8->v9:
 - New patch

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c | 32 ++++++++++-------
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c | 38 +++++++++++++-------
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.h |  4 ++-
 3 files changed, 49 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
index 139249bfeb42..0a776fd6ab0f 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
@@ -223,17 +223,17 @@ static int rzg2l_du_probe(struct platform_device *pdev)
 		return ret;
 
 	/* DRM/KMS objects */
-	ret = rzg2l_du_modeset_init(rcdu);
-	if (ret < 0) {
-		/*
-		 * Don't use dev_err_probe(), as it would overwrite the probe
-		 * deferral reason recorded in rzg2l_du_modeset_init().
-		 */
-		if (ret != -EPROBE_DEFER)
-			dev_err(&pdev->dev,
-				"failed to initialize DRM/KMS (%d)\n", ret);
+	ret = rzg2l_du_modeset_init_drm(&rzgdrm->ddev);
+	if (ret < 0)
 		goto error;
-	}
+
+	ret = rzg2l_du_modeset_init_du(rcdu);
+	if (ret < 0)
+		goto error;
+
+	ret = rzg2l_du_modeset_init_finish(&rzgdrm->ddev);
+	if (ret < 0)
+		goto error_fini;
 
 	/*
 	 * Register the DRM device with the core and the connectors with
@@ -241,7 +241,7 @@ static int rzg2l_du_probe(struct platform_device *pdev)
 	 */
 	ret = drm_dev_register(&rzgdrm->ddev, 0);
 	if (ret)
-		goto error;
+		goto error_fini;
 
 	drm_info(&rzgdrm->ddev, "Device %s probed\n", dev_name(&pdev->dev));
 
@@ -249,8 +249,16 @@ static int rzg2l_du_probe(struct platform_device *pdev)
 
 	return 0;
 
-error:
+error_fini:
 	drm_kms_helper_poll_fini(&rzgdrm->ddev);
+error:
+	/*
+	 * Don't use dev_err_probe(), as it would overwrite the probe deferral
+	 * reason recorded while initializing the DRM/KMS objects.
+	 */
+	if (ret != -EPROBE_DEFER)
+		dev_err(&pdev->dev, "failed to initialize DRM/KMS (%d)\n", ret);
+
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index 8b579c79e77f..67690a5926d8 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -400,11 +400,8 @@ static int rzg2l_du_vsps_init(struct rzg2l_du_device *rcdu)
 	return ret;
 }
 
-int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
+int rzg2l_du_modeset_init_drm(struct drm_device *dev)
 {
-	struct drm_device *dev = rcdu->ddev;
-	struct drm_encoder *encoder;
-	unsigned int num_encoders;
 	int ret;
 
 	ret = drmm_mode_config_init(dev);
@@ -424,15 +421,14 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
 	dev->mode_config.max_width = 1920;
 	dev->mode_config.max_height = 1920;
 
-	rcdu->num_crtcs = hweight8(rcdu->info->channels_mask);
+	return 0;
+}
 
-	/*
-	 * Initialize vertical blanking interrupts handling. Start with vblank
-	 * disabled for all CRTCs.
-	 */
-	ret = drm_vblank_init(dev, rcdu->num_crtcs);
-	if (ret < 0)
-		return ret;
+int rzg2l_du_modeset_init_du(struct rzg2l_du_device *rcdu)
+{
+	int ret;
+
+	rcdu->num_crtcs = hweight8(rcdu->info->channels_mask);
 
 	/* Initialize the compositors. */
 	ret = rzg2l_du_vsps_init(rcdu);
@@ -455,6 +451,23 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
 		return -EINVAL;
 	}
 
+	return 0;
+}
+
+int rzg2l_du_modeset_init_finish(struct drm_device *dev)
+{
+	struct drm_encoder *encoder;
+	unsigned int num_encoders;
+	int ret;
+
+	/*
+	 * Initialize vertical blanking interrupts handling. Start with vblank
+	 * disabled for all CRTCs.
+	 */
+	ret = drm_vblank_init(dev, dev->mode_config.num_crtc);
+	if (ret < 0)
+		return ret;
+
 	num_encoders = dev->mode_config.num_encoder;
 
 	/*
@@ -464,6 +477,7 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
 	 */
 	list_for_each_entry(encoder, &dev->mode_config.encoder_list, head) {
 		struct rzg2l_du_encoder *renc = to_rzg2l_encoder(encoder);
+		struct rzg2l_du_device *rcdu = renc->rcdu;
 		const struct rzg2l_du_output_routing *route =
 			&rcdu->info->routes[renc->output];
 
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.h
index e2c599f115c6..98627a6de4c4 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.h
@@ -29,7 +29,9 @@ struct rzg2l_du_format_info {
 
 const struct rzg2l_du_format_info *rzg2l_du_format_info(u32 fourcc);
 
-int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu);
+int rzg2l_du_modeset_init_drm(struct drm_device *dev);
+int rzg2l_du_modeset_init_du(struct rzg2l_du_device *rcdu);
+int rzg2l_du_modeset_init_finish(struct drm_device *dev);
 
 int rzg2l_du_dumb_create(struct drm_file *file, struct drm_device *dev,
 			 struct drm_mode_create_dumb *args);
-- 
2.54.0

