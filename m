Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D2A606A33F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZDBRTUAN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2043A10E782;
	Wed, 23 Dec 2026 12:00:46 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011029.outbound.protection.outlook.com [52.101.125.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7E3F10E31A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:00:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o4Km5MO7kRbZUpeX5i4Gqii/x029Perh7QBPOM/9yu0o822vYGOGDzGebI52E5ZzKSdKXk4el9t+uclRWmhc18tPoH1kr+BEK5dTjVrbGC2JwO1jIUsmZKsEru4hjofIRu+ljEbkIvha4vT6n/ZMksKpobw+Av5iUDt2mshdwyLiiGJVRNcWv3SwBtAVHrKqzSQXR7UHry56oq73ABfazEyhgAw2nqRb7H0AIybmhVEiBj52JTnGFYAyzEn4IXdybK92MgZcTxoR+OaBYOf1C8fcY/5dcf8RBSt/hD+z/krkMXpQyTmo1T9RoA+ytnU+blrRN7WAIIR/jGIqb0NoaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1a172HH4LZzIDUf0JuTofj7RAEiOUhCFhGbConqxBU0=;
 b=hBPnW2gu4pGWD93oaTTf4u0EsnWh63QlxdXoEz5X9lHPkEOeQWn+1Bb8xbRPpSyTBd7WRyCFObq66WbPlr50e5K0rFLt8Kcr0TBIbPhLR/oA3abZcU/Ffupk479fagoDRbT1JTj/bJnIPt6k+6qLmYscWoRL5Tidn6JGbLjrCE1DjS+QbmuLP7D2YgOJdUSEdAMnuIS47GL3BbZfW6qFly8Ddl7BwfLcem3/AVoBE/T0ejZ27DMM23GCZweeJ6Wq//KyzQxozL4igVwkVqh7tsmAn+7X6B5c3qVFAqtzhOZMblMi+7okigN+l1h7G90GiD0fABuk4+YKDOZg5Q3xvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1a172HH4LZzIDUf0JuTofj7RAEiOUhCFhGbConqxBU0=;
 b=ZDBRTUAN0vn/4O07lCRW8UVkjklHN1hHi11jBCxtkRVe0yEE6v2/AAVssHfCBRkygnkiLdUpsxmG0mzSS+XUOYU8q0z7/+zszy8jDrCvGsMhunGSV9s966nahJXu3cOLlDp7Pzl0Le/Uu+rCLT84yXytF5KFGqHsXd7M8RqjOzI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:00:32 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:00:32 +0000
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
Subject: [PATCH v12 01/13] drm: renesas: rz-du: Count all registered encoders
 for the possible clones
Date: Wed, 23 Dec 2026 12:59:44 +0100
Message-ID: <9f80389217d5b644a27fe27a11190220c06e4d9d.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: a9bab412-a7b4-4566-b2e8-08df60ec58c4
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|5023799004|3023799007|38350700014|22082099003|18002099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: B5NqlHvZTwzQsKB/Vj72L/8jrBqI+vKKZOQzcTG0L38JonD24eI/3DorC2sXW16/6JZ/mdG5dqRoE4QiYxDqEwhI8j4iaB+tDAnQtDNk28RYg1S1N7rjqvINKsB/OiCOd2o4LIUE1wiGOicMEsABF1XaxsJhFSuRuNiJycZLD4k4RQ4beHINCwesgaoZYqcGS8btSJfUIfI6nrBA5N73zqm0w54VpUiwNuKAZKuribMx3kTehf5jozm9m2ZIitvsukSDm+mxFr0tDi4i4OwzH+axyHJiDTW/vfCWQHlAff9t16MfKhIcixayKvjJE6M7ytxxsvH8fKWVwKyD6OKq9gTThv4ao8aegZSXViOgFm2KDDryiiVkzCL0OvMMEt0Jvfuj2YexL5NsGv1LcZ3K3URljV8cjJJ3ifuYvdhD9KraNyeaPgelkCb0KLOxermNoG9Tmas0tWojDrsMmAsPz1tW8u39G0k7UyLmCnrd3Pl7+cqnSgIiZihQDF7iugExetScXgwUMtdAU/miu8Dliy+ar2GGdIOMLHajNgZR4j5Oz3V1xL4O/SPT5axnSvRLCrr/jBp2HRpefaQtYoLYe9omqrhknW0SfEesTsG/gAoA5m1equWow0UbNkmZsp+C6L/29sOHdfOcmS5APda5cj2StEqhH18MwwLXqmwkZcp77jMXsPlQSrfxB91FgfVZMHCkzrGCK/AluqTlo33icz5cuhqnHclMvItI7oSD9mQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(5023799004)(3023799007)(38350700014)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Sw2yI6qovnGfXN6A6lTLKG2/uhYq4bDEU2E+MGkDnX1EdxbGu3rLJfCVYOhw?=
 =?us-ascii?Q?+F/moTlELAvWXV0bvdGOYgJbewonc3CE0saYh143LKmbqyXrmTFY+wX7fte2?=
 =?us-ascii?Q?j8iUXmHnsFdlczmXLToCBBv8T0Ib2kLZS8kT8DRhjPoNCy1GrmLi38lOP/c2?=
 =?us-ascii?Q?/MROrURgWedMqnpOeTdXor8M7wTkcqDuvntokkgd+FINgOI/z/JBakfvz07f?=
 =?us-ascii?Q?cpjP1A3m/BIlxS5geTmJ3H+Wf8BusoBenQEgn1tcU4maUmu74xhK86IBtK/8?=
 =?us-ascii?Q?COI2sAI5TF3ERFufcdmOxoTwDU9ef5pePa7LM7US9f+b56pEJXDS4wwtCpBj?=
 =?us-ascii?Q?KgOt+iFemz7iEGZJ+ltBQmM8uCqFNuMBT3ZWqcHayD2i1SJkJBl3MHM0lXMw?=
 =?us-ascii?Q?wePH4cJ6yPC70S9VttgUMRH8nPkMJ2udhjYP0iXeUSvoTGeRfXPQ2AvNLXOU?=
 =?us-ascii?Q?+RXVcAQEMwQM7rOHqwwGBhZ653LEdBle7wARbnV6/d0vQFzFGm6fOcI8pxFX?=
 =?us-ascii?Q?loMBeZQmwCoo73cck9r4Mmxc6rUHOHVNR0fbVsTmwVBpr62NBknQbLxq0WWL?=
 =?us-ascii?Q?oSqNsYd0NroDDpXF4r9uLOtcZ772xoU+DNgcjkdfjWBGR58OLYszo1+k+TTL?=
 =?us-ascii?Q?xmU3nkr1e6NdFLfcv7+vQr5H6SJGzhkd5bQTSpG+VWPA/huYRCQ/4CdjcRrx?=
 =?us-ascii?Q?bSeMcLfzT0lpWGrjYRrpw31yCkde5IKS4gAaQewvRk0zWqwjLA0uK6tfTgFB?=
 =?us-ascii?Q?1NAUnR1oy3UnVK+irfAbMbgD5Hoe1bkrnd5Djfc3MtzQ05esAVMueNzuZdP5?=
 =?us-ascii?Q?s0R59MB+02XZ4Y5yMzQyl2cLbITqC1ITPZBekV8SNBs//p5jqg2E+7uizpQs?=
 =?us-ascii?Q?OL+khr+eL/GfwfmqXRoFbaddDqBSnEceugq8fxR2xL4xR2CR7duUSysfgrvb?=
 =?us-ascii?Q?KPG4o3q88DvT29wsBqLXOKJycxfMJia66fmMRPajhhbo4jDoFoChDlfmzKXR?=
 =?us-ascii?Q?f9i3AStBBgfh4mT90ZQLiB/fEz0wZaO5eDdhajsQl9v80SZsXyWkXYjRTlNk?=
 =?us-ascii?Q?JA+WA/E0R5pviDQVQCeNRvv7w4K23zo/KwLBZkS/rMp/AtEsIMCjbpnRxuh1?=
 =?us-ascii?Q?gOUujYuUA+a+Qmyu34y1A6kK/4IyEqpo7BkMkSnqNw9fcLB88YTSlkKx16n6?=
 =?us-ascii?Q?BjCmBFrMmZUaPgCnWDDy0A5MpK8YveAwsEXqOXXiZt4Ye9Gq/+SjDlPyjkPa?=
 =?us-ascii?Q?L+f6KauVUJliGutqySLeFwqBoFTJaJ9KWNBQ9YaDxOvhiuNbnevAF0y1kada?=
 =?us-ascii?Q?EYjJOVNMjRr+w6MC3bD6tdZmXX9m6MaShEWmHou1B2GlwqL3HV5zK0LTUG9q?=
 =?us-ascii?Q?hZ6yX0aDP5lf96FCvWBfgTUnMoCQ4R+lRe2ONY19+D+e2PrES+XUm9h+9Lh+?=
 =?us-ascii?Q?gofvrxOF9aAGauOxBF5Q7hy/bixk9rLqSw7UctiiNAAk43bDk5DPhugu2jp3?=
 =?us-ascii?Q?/KOfkDZ0rn3BZQZdZVrEqD4kCn43dwk7fkMswP0Hyjesj2ATbkFlNLkld3xM?=
 =?us-ascii?Q?RGjYJ1qsEPBojyNckovDpd4yhzBn16Yl0QYYYBby/9xujCXzTau7oIZkYG4F?=
 =?us-ascii?Q?jTb3Yl/w4n03UinlXYK44PK6VSguGN0I3zN9cJO6N8tp6ucX3APc9G1UTdRa?=
 =?us-ascii?Q?vuuk9jjZJcYzrbLjStwRRac25jxLl1hL7FxIhT+0HmS79gAj5lAE8ifWg7z/?=
 =?us-ascii?Q?NE/B3IbYaVfSJjP988wuUHtT1GE0WFB9JoubHfUrf9hLfYYUMoM0?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9bab412-a7b4-4566-b2e8-08df60ec58c4
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:00:32.8328 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H2W0rEaUNYZwVgJGBjXNc0H9vfUPcPUWhEDcoIng0Rw4YCqrIzv2e+hXamqcXu/W1+q4XHRJ3nBJsBnFg/Eel+0pq+MlHA0LKIBSfpt9PzRLFizlmaEAlh1HPGKo2WQ4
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

rzg2l_du_modeset_init() sets the possible clones of every encoder
registered with the DRM device, but builds the mask from the number of
outputs that rzg2l_du_encoders_init() initialized successfully. An
output whose bridge fails to attach after its encoder has been allocated
is skipped and not counted, while its encoder stays registered. The
mask then misses the bit of the last encoders, and
drm_mode_config_validate() warns about bogus possible clones.

Build the mask from the number of registered encoders instead.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Fixes: 768e9e61b3b9 ("drm: renesas: Add RZ/G2L DU Support")
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - Moved to the top of the series.
 - Added Fixes tag.

v9->v10:
 - No changes.

v8->v9:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index 07171f2f3052..7d2a8b2cd739 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -455,7 +455,7 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
 		return -EINVAL;
 	}
 
-	num_encoders = ret;
+	num_encoders = dev->mode_config.num_encoder;
 
 	/*
 	 * Set the possible CRTCs and possible clones. There's always at least
-- 
2.54.0

