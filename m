Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22C2606A33A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dgxQLrMB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F5A110F092;
	Wed, 23 Dec 2026 12:00:52 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazon11011041.outbound.protection.outlook.com [40.107.74.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 066E510E31A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:00:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xrKz3bVZ8J6kFnOEbQyYX03v+h6PMN6UnsrGUn4kWQ8qei7MpzPOKjbqYWqqsk+zGmFjwSo7c0dzmlFsQh1EjAytpTsELXapfqTPvbME8EtEX/Y0fmrlGNi247BfvuslDMM9SYBLmsNAGlVU2iUP05SWiPx8SXSLMyodX4I11FPnsdoJupqWQ6G5W51fNCrXnbxxw30RW9C5Eh8l7WEu2dG417lzqLFV93B4qJqeQpc298CNcSbolzZsgjZ4f9Xq5g0SsvMRTmFQuksZGnoY9+QadwV3BXfvSz6487rmg8sUEw5PFlFujh5Yr+pX9A+L/WXZqK8MqS55DriKMh+acA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qfDMXD6iQXDTzUuKiPPtx3US1wmOUO8V2AX1/zwe4dI=;
 b=XABe2jzNHsoa+/dYrM6fyUy/MXVBGaJ6JF9+nRPBQtBJwwN3Tpj+d6CxUM9/G2CxS7OZi2ivI4+G244GsmCWza0d5b2SFaBk39BcEUIdmpWH+cXWNqx3OqqAETCtbBOZqx/R+3i8YFuU681/tjEhV7R5kMAAE8Fv3hO5TSu/Y5V1nDicQJouBZDgOiAg1OJw0/m0qSotQo1W6mxqg9DPoICzn6hfmd2VsHqbrWsJWNvlNGhZiNirU7hh7szP3tMWAqSohf11eJInCLhoVnurPF6MxrtTvw2MRw8IG5qIcja+wSZS3lsaX8vWLjsHObj6Iz/+PQEPffGJDu5xWMeTbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qfDMXD6iQXDTzUuKiPPtx3US1wmOUO8V2AX1/zwe4dI=;
 b=dgxQLrMBvkYN5yGK7bhueEskLIvlAIkhk2kKtYaKhzhu8MJffwCoqetl2K7QPJmBcuLTwKX2drAJZSl8qxkBG8UtrLK6Q2qmd/JQY+GFtgwxK/iqt+zPJtMDo+Uj/735ys9oEnGlW1Erw8+ZoFpLItO7jItdOwC8Wzc4qdH313k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:00:39 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:00:39 +0000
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
Subject: [PATCH v12 02/13] drm: renesas: rz-du: vsp: Fix error path of
 rzg2l_du_vsp_get_drm_plane()
Date: Wed, 23 Dec 2026 12:59:45 +0100
Message-ID: <bbc8036c107f115141f7f29ec7d9c33b6045838d.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2cd12450-117d-43b8-8fe0-08df60ec5cab
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|38350700014|22082099003|18002099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: RifTKO+tqOcxrftbC+awcaU3/uNgiL9gzhwTzzkJiyLuX0Ir3WODdBZyzJb2C6cSC5jOi1kUuV75b4QVcIR9z1ZegE8NGVFx7NI0dvXeDvP7L8LvN9SYvyjFzDKf/oLxftzyCfSQjm0Y8PpyBxQRnBfxjm3WjXQfNuErHGhzevTjqPABwNpXunbh6EKXrQnFYWXMghvoze3n+ItbaMNVjWWBhgb+8xxP3sWfoWO1P6tyWz3Ev+oLcAps3ZwYU4to9qXDXTHDsEu6UOLy0KWBexOMZIIrLX/CIOWwqnfaVbvjizyhZWst4AZXI3jCwfAR+MaCOvWGzQXQVLkMU9Xbc9L/2jH/10zwSSdtZLSDZd1zNxvX3e2A6/cjd6BHfbduR175ewKhO1G6zc+TBXDBG5NNSP373RIEJ6XgYOGRNDPZwX5tgeS5rwPXloBSopjU11tlGGAqw08v0dDK5Ir9uA5+TZJ1GLU211DAznYl7VuD1pJJm5MTtkrv0aGUj4irvGN4D6XOGIO92iYCnyxv2hL7Hlxa9PJZvwgvF7t2GmjoIgCyTZUALNuHDPdr9FXK10p3YvacBK/Y03MKR1ZSX196TdnRykIctoLTKh/rjye9fND/y/xL68pGcMMUttiDqR70dILyDGFhncA6MU0qHGVEFRgo79BfueG7hb1xvBegLc23i9qsyoKPyRkMzZ5d4Rvh3EPZY3MGq2b6hbCbRvJrhi573Y2EKZY+K9T7vUI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?z/sssh8FHCwHoSg/RF2oP2bPMOzXNKz8nz3m0EMSH2j38cEqLNT50d0UolYC?=
 =?us-ascii?Q?K+kzDFiU6Ft/762bWU3qLvyewCqU91d4rffSe4naYq3te4+i5gdxc5MXniKy?=
 =?us-ascii?Q?a5Q0+GOWaTo6puf9Djf2w3srosdpfQnhqJ+vYUcMa2XIVm1oKOGfslBkwYoU?=
 =?us-ascii?Q?AHoDyEdRtYyPAMwEQPp1/5xsmMVEY5WSZX3m4haEWiTSkMmMWaAoxKFWvGOI?=
 =?us-ascii?Q?xmRyAYkaoVB0r7RXDbX9NPeMJnYukM7+ij+fx2bfa/5lGLQQ+sPdY2sqYjZ/?=
 =?us-ascii?Q?5qvsX4yJaaBcEZimuGX+moV0PDJfyce47CkT/uJBV4H78s8CMzRJ6Ubphfen?=
 =?us-ascii?Q?cRaqvE22TF6LChytY3pOl5KwPe1lAxIlAyAtAhC5cAj5biPB2X67lKTdoW4v?=
 =?us-ascii?Q?Sg+Yc/GbH5EJ/JkJdLQWJ5OSom3UgC9jPHA3/ja23mCu4WoM7DyADxNxFVCx?=
 =?us-ascii?Q?27FenAzsUe2UzRn+3A8ImsEa6ZhOu9Q4D/ZXI/oiR9MA2kOToUwVcCwslJJ5?=
 =?us-ascii?Q?ppMC8WYXnYYvzkoWAx5W0EwBInV71GeWkkqd1WIxmY24dvxeG8j0fJpK3dOu?=
 =?us-ascii?Q?+zIkk4sJ1EED8mrG1tFB/d0TX9i1SGzE/QB8dIjiDTr8azjxV4iVqRc7/kPQ?=
 =?us-ascii?Q?I0Cmjrk2EEDLQsUWaHrAq0PtbuBgv5eliuhh8hbyhMvnY/PCOM4bC61FsGtR?=
 =?us-ascii?Q?RFU0aKa5KKYsrdJOkwnwsdBAtR/NnHX2DYRVFVhhLrea3lLJ7sFtizWdhSig?=
 =?us-ascii?Q?UZiLN5urym6VW2EVlGHZ9xQoTbXvOL9UL59kd4jph5vAWe7nFmJto261ob//?=
 =?us-ascii?Q?Io+BYfo9n03pt89JQXWTL5DsAhYV9XWfWqmxKR0SpfhP0FvSchzvMyhSf+Y1?=
 =?us-ascii?Q?9PyrXXw0IVBFX60qDyIJ8JiI4pcP9dWJSNXnfAkpJwuDADEEjDBbB5iyb6WB?=
 =?us-ascii?Q?irYTJATFB5eSW9+AymK6/w9XepuBGyxLYNTGbnFoxZI7tW9RyEqcfjiL32/4?=
 =?us-ascii?Q?NM5+GT9c6PlHUAkX0y77Gwl4cG4vWfRztYCscUVtrn421tfNO+GmSmehZtN7?=
 =?us-ascii?Q?6NsHKtpKsECz2k+kgp/OahwHhluB8xEDy4Ohro25oeH3NdtJobolQx+5T8zi?=
 =?us-ascii?Q?czblAmA6iQQDrOrR+Xe4wgY49LQeUGADMLoLBwd5D5xCL/hjpW5gcaSEzGbY?=
 =?us-ascii?Q?dh5lFe0bQdopO5qmgdKTqkHgp4VkiGl+sdNrGXgJg7WK4NSb4Ytp/lClehRs?=
 =?us-ascii?Q?aydpuoFyRMMoIsuNBDZ+SaI8cElUvDV8OLiIe/B/0b4xh+YLaU6zJThc6pmy?=
 =?us-ascii?Q?sMWZfJdONgN489PpsdmF1J52JeENIiMSC2ifyy+M+eVazyxfAILc3rDB9CQk?=
 =?us-ascii?Q?5w00k7pdOZk51oteG++od89UTh9OAPflUk91Nt22PNdUo3datY1rIUtYNN83?=
 =?us-ascii?Q?aPKVT+4PkIkea7XiOVKGOTKsH5V8ahmiPR4Hmu4vZJD9o36pprkzKpKCL2hC?=
 =?us-ascii?Q?KxNjA0IIINVB+Ab2qPai75510miYtU+2fA6wkEfABQX/0Rsf7picLi30ppeP?=
 =?us-ascii?Q?lUC9Mf75KhLkDsHv18ORk9sCrc0KHh2WVoFIdQkkntNNQ4S+GZn9ehmDdxX2?=
 =?us-ascii?Q?yGXl+65VxknGG+h6JM0aQiZNSZED0ItgUESg1U57RpyyHLeNOTSAc71iWaOX?=
 =?us-ascii?Q?5LT7Hf2aWKJ8nLBF10QR0xE8o9TpjWknVKZ9lxYDbsDD03Lh9ZdEyQ7qmIVn?=
 =?us-ascii?Q?Cw53sekU8aiGI9Iv5hhkPl/MdhTSnnZt6b4NbP/9tDRvfD1iRvCi?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2cd12450-117d-43b8-8fe0-08df60ec5cab
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:00:39.3933 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UzJPgTG5r0MbXGUoekkoCGpcq0B0LDgrY/+9HYP/yHQvtrNOXtjE/zdWMtydyCEzxd+tSl+1SRW7tl8LnOSgcGF4S/mzLb/lxTEGzZHY0ooAwLYGIUZLW8vyT+GoETVz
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

drm_for_each_plane() never leaves the cursor NULL, so when no plane
matches, rzg2l_du_vsp_get_drm_plane() returns a bogus pointer instead of
ERR_PTR(-EINVAL).

Return the matching plane from within the loop and -EINVAL otherwise.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Fixes: 768e9e61b3b9 ("drm: renesas: Add RZ/G2L DU Support")
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
index 944bc9ac9589..a60fc913bfde 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
@@ -75,16 +75,16 @@ struct drm_plane *rzg2l_du_vsp_get_drm_plane(struct rzg2l_du_crtc *crtc,
 					     unsigned int pipe_index)
 {
 	struct rzg2l_du_device *rcdu = crtc->vsp->dev;
-	struct drm_plane *plane = NULL;
+	struct drm_plane *plane;
 
 	drm_for_each_plane(plane, &rcdu->ddev) {
 		struct rzg2l_du_vsp_plane *vsp_plane = to_rzg2l_vsp_plane(plane);
 
 		if (vsp_plane->index == pipe_index)
-			break;
+			return plane;
 	}
 
-	return plane ? plane : ERR_PTR(-EINVAL);
+	return ERR_PTR(-EINVAL);
 }
 
 static const u32 rzg2l_du_vsp_formats[] = {
-- 
2.54.0

