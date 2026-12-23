Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552EC606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Fg2zIVNy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD7AD10F1E1;
	Wed, 23 Dec 2026 12:01:21 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011058.outbound.protection.outlook.com [52.101.125.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EDA210F1B5
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o2dlyeBs1eCxp0cwrhMxB1fY7GZkUjY/O4T+3EdZnbMnsa2mo4jEXqTQV95KhubsnN1CJAJxyRmj7EdTNu5rrgHLCtl4csZ5hSyrfS8C45ua/i/ntvBe+mOZ9f5k/GfkhEiTlNRG1YARUiTDYecnA56S9R4hP7IwOeniQgdYkh27i9e09799147i6xFkgqhyS4qMQSSOcx+/Qxt1zbbri4L/e+kumgrt/QRsfnTqEsBmkk/c2T/v4yAovVl3dun6MaxJE0kx9bihQSbQyjdluB7BgrFnrch0jBs+sXVIv+b1Kz+cjFj3faU9Sk+c3KRt80unJ8rw/OTJDrH8m6tOmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TGdDd/L14IKcNdRQOFSvOgZGTYmb1JEId57lBUfHMD0=;
 b=Bp5gzeWDDwymJJ5/z4mKUNsYFUTAXzGQntxSmmf/tRtQ0RL8rSMNARCHKVJeAME5T6DIcxeRp8fLIliHeVVrWZyJp61I8Dq4NEUg/DTyVe+HfPCRRZ4XxOke/aVV4yIkG2bBe30aQc2SyHwZrR0FH4NaN0hHGOrB/ojBfO47aDRqEGGowEYBDiQQ3vijsfEN2AJwS2vgQmQtSu54gBEen70vkPR+9gr9NlSfI8RytrfdKZwRsubn+3A6/DvjTZ+jnttAnfimRIdb7UDGdLMcad2V8giUpcc47mUyGm9b9yjBcT8PoC+fXfrpwKgZPLLE5VkZ3Co7VhR+1P/6S6zT+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TGdDd/L14IKcNdRQOFSvOgZGTYmb1JEId57lBUfHMD0=;
 b=Fg2zIVNy4fvYSj5Pjj+3+oYQIJ+TTSAGuCV+ajBktkbEW3YhZ5OTkbq+aZA2lQXFbAoa7Ap48vGDcxrSd+fOn/Tkiwa3HRqdgu1epOSefi4TPhBLRSSXBT8ceFAoyHgLoFo3MxUfrrLu6/7CJFTCIi5WTpJVIw4bxFz6sHXlaAY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:01:06 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:06 +0000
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
Subject: [PATCH v12 06/13] drm: renesas: rz-du: Split the mode setting
 initialization
Date: Wed, 23 Dec 2026 12:59:49 +0100
Message-ID: <f6b6beba2b3e95f6f9004f26001d4cc44aba6daf.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: f913260a-7ee3-4b01-6869-08df60ec6ce3
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|6133799003|3023799007|38350700014|22082099003|18002099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: /VdCwd5/AvUVOuKEm000mxEgFph75pTlMfQvX6FTC1SoxD8mZBTK79/5fQIBRjLXVjXJk7+uqJ/aomq/qirv08fqAWAaAbVIDsC6Rgda6pen2qRR9XQqbCLHUJ/ENOuZXi31TtTBF016v3/UIpBLLq5mdhainKNSOcbDdYbvHKT6XR1srX/aZ/Vr8ew/H2oEpjRBxXaTloK2Gd5OFq/erhYWJ9mItXywh74bxXYdzzFCh+qQ3Z8z79Rw5E81F7vd/eB85iV1gavlA28EgipNla/oIZnbuVG/WwB2JOy7C3TF2EltPRQ5wBZwv1M1wJH45PuVMTfgd2Exe1hZKSa59VuS4zIsL390CSGBay5fOBnFFTXur50VO+7cB5Qy7jx+QTuVXkZPqb8IrnDzsfai6a7xQe/5Qw1cL7PBAcM+rNrvWgIvG65OmGUt6G54NpSegMEvpkmJ27IAVWSexmsItuUM8DCgmvze+Y5zkGR4QZRxKmgtJ8ugmGZKmmALooEROSSLjRIdXM8/QfW/cmSha/O7J77DnMu1qRFzfYcjcecstG4tYEsN5qopw+U7UzJPpaNLggAmo9ygAGIm1soK8aFRGAAoBchsmpBgdzcmSjAKTi9r6UOoSJWJsXIlJTrdFAfAEqOhsb7QC0sQAzsIZsBQ8V7TfdD9iOINvQNPK6YISna9FtYM/1uzlQ9BVfthHTrum8CX29PdKLGJRSml6w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(6133799003)(3023799007)(38350700014)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3R3vO25PEcBhb5nSvBaJb7wrIg4oiWq1FjFiR47ytF3R17EuuAIgwf/IDmlA?=
 =?us-ascii?Q?dCoo/Cmi9aA2FeqnHjEhBo+7rtjKr/egn9ZWMz83yepHLbZVrQxqG5SLrFSU?=
 =?us-ascii?Q?DwAdIWErsGqJiGYMMi/s3fXKKXbHGifScAeArhlHNeivuaZ9eRWFzNeGUi3L?=
 =?us-ascii?Q?jVYw+zHo7NDD/4SeFDp6PYscj8WeA1HRcQmdveIObQGDJczGmxpZZoS8eRAD?=
 =?us-ascii?Q?Wqx/xmx6KBYli+0lOxyvjdzRW/l2Sfcg1+jSU/a1U1hnzVjrFzZah9efnsIM?=
 =?us-ascii?Q?NX36Nl0lqBgFmp+GQfJRM9oBe2FJbSuD0I7dMl9U5oZGDUcuWBJaiBVvu0UV?=
 =?us-ascii?Q?Tzr2QWgIWyQE2eqY2pHGKLsFcqOD4QoZ7Kn0l+XM93Jm60An2pEflCFm7XWr?=
 =?us-ascii?Q?XEoS3QH1DwBZmtmwWBCH6e9dcAtEcAcvJTdvhvu0b5lpyUKNGzsDY2DFolq2?=
 =?us-ascii?Q?BKoJcx1IfSYkgiEhYlU5eSY2/91lP6wQC0kQb0m+x1aKrnIBeTLog1RHIFKk?=
 =?us-ascii?Q?8IlVy98FdjP01q99g6SeYI/iNi0XZJFJCoA6AJYhjaqhOmO49i5oYGAKUto1?=
 =?us-ascii?Q?FfAlHmw97wk88GIm48fy3M1aBdI933yNyUZQy9+OqyFlerFM1ubVHkT1kB+i?=
 =?us-ascii?Q?zmgYY9EnfbuLan5YPOAOggxA8GTrdoaBBl3nEpKT2aQIvBHIE3BAxSkj1Stt?=
 =?us-ascii?Q?uUZQGCCZytfw8IlkH1ZZS6RyrY6r7tolXzZBapBV764ZOls3qRecLJDQqcr+?=
 =?us-ascii?Q?27NSQkY3GO4q8p0pMA/+lBAGAV5XxhLZ4U688cVn1i3pgNGJDGv0P6t3iDMb?=
 =?us-ascii?Q?iioeAp2RIUpxyQkYUFtC+5Pn0dZ/Cll3kjyntH+Va7NjJJRyCfoKFjkIr7DU?=
 =?us-ascii?Q?Be2ha2iVCWGFR1URrXhDPyqDg57HimTaOLNPf+CE58+wQ3MlJokEhOOi2HfA?=
 =?us-ascii?Q?ZCOJvtG89mQMuFQg4wL2ZIIVhzAybkaINZsXdCb7PQAhGf/O0QRAN/n6lCKk?=
 =?us-ascii?Q?P0foajYrfUEo7bYCO/bLq9DRnyt31tMR8A8GFjClxoNWymJlxPoOafpxse/L?=
 =?us-ascii?Q?2UzcuVrcFrMEcuAxT7WjKRYiBSuXjmJOZ+gfOdqYauT+k/eJBoAHFR6ZPErt?=
 =?us-ascii?Q?mxNse1igAdrjqZODDYdjozui3fZuFxknZX2SGl+P/FI1yuk+5DklQA0+mSgD?=
 =?us-ascii?Q?ye2H9ulA3gKyAtL697lk39RlucuizJD/QFwhUYY1t1cTXUQuiOUyIrqzPKY8?=
 =?us-ascii?Q?KM1ovBkPbPBWnLFUi71hAO/DaPOnwWvgvxMfePGazbu6E6c3orpNtAixBDlp?=
 =?us-ascii?Q?WwzJSOYj8F7HMXj54qeFLkuEUmJ/bIbJwiNCRhtX11WfiJqeRRIMI1cH0V24?=
 =?us-ascii?Q?PpU0P/oTFz7HSRbntrX6gPCvnJa2bgQnE0h6G/NkxoJQU74V7bXKcBDKa/l/?=
 =?us-ascii?Q?OWY/FCFY135rJSwmAyGVOEpqVhMgcbPWsT2S8+OVJR/1bexplGJA+qWtLCrQ?=
 =?us-ascii?Q?Ipp00CxCuIgA1XYnFiQ7m60layfC53jKAjbj77fiKF4qMkrpQ/0xJkD/XfxR?=
 =?us-ascii?Q?w4+MDWoK+vBi9z+VS1td9ZUkf6dYAbGZwt+IJ5+K+xp0sjrM5OaiaUwFjZZo?=
 =?us-ascii?Q?3FC01RWDcDxT/Lp5K12Fsb8oF/6HkUe13VFtzrZTysw/L9gt9qhyI3db4lgp?=
 =?us-ascii?Q?lGHzFArFe8DAcoa6AblrsQkA0593QCcEC+tOCaULuMB+LldawDlpKIw17Mww?=
 =?us-ascii?Q?C76DMsydzMzpPk67XhLCzuJI/DOhxY0pp5rfXDP+06bhfXBKTfuw?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f913260a-7ee3-4b01-6869-08df60ec6ce3
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:06.8197 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1rRlg5pDJTcI9AH4BRt2/aL598wuiW0+m3UtNgvUOYQ0q+1JpEWYC6hDP7Y85dXWFcdlL/khts9ba5IeaifyTY3SRWq2kI+UpKtZfhoUCC+UAR9cclqFUKyvBZad8qCy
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

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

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

