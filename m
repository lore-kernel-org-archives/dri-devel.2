Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F89D606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YI9Lz5UG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AA9010E31A;
	Wed, 23 Dec 2026 12:01:06 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazon11011041.outbound.protection.outlook.com [40.107.74.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 960E010E31A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:00:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HWVuobSTvgqq1K2NYvjdVgwfzq5cpZoc5VlNqPsbgC6MQGC0HluMZPbE4OaN9N1j+FRBES+i5gSJZjkcA8FGUaLG6LWQfx2wjDAHSkne6AmxgzzNsxLhl+mJ+cP4TxSoyJxayVx1wQ1FcWuiBu6TvgoY/DOQaj/qevj3+Ka8ofRaj862xLN7/D3qRnWFKOfSLKrzD2uttDXPCU/H4u1ECvy/myiqaBV1KsA2WLqJwdIapVQ0ffi0p//1YVs3uSEy1DWVXzsC4UeUgfgQ73dgVeSKMz+y6zV1r3sDS8JJCKQ/jDruBO7RAGXFG/tJGHud36AjhWHNzh/rB8cxv9FkPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p+IT3CHH/DzJh3wOJ6T+Wf43SHTV+jXhvrlZsfBVxYc=;
 b=FQy89ICjqIRz7x5RVx+XtHmuvFa+fmFPFG9ETDHvz9ZDi8BXy/ix4p8AEMhTWcb4YVz1C5iHqnvJtNBMI4EvGljIEf5KTMTJz+fEgo19s5nvpjzgAAuToPivQCeHGTK7LGMI6fp9E5EMolhWN+gpgMAdc/bssflrcfnHzmGU4Q8TWtUcgMb+YHmkihrCj/AbY4X1RgDKpYs5CNJ6V8gIVTYzYgz85kby20NSgx4Ksjp3s0rx6vqcgpQ5OlaXN+QMUtG55tgwoO9L2rfDlgsw4gk/7AnuFqeowbULjtTYnwh8C9DDXaswoKC1gpOf6TbIykjWU/EIIWnhk9NYEBV/GQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p+IT3CHH/DzJh3wOJ6T+Wf43SHTV+jXhvrlZsfBVxYc=;
 b=YI9Lz5UG5a39Aj5oxJT0doF7LE/CSYVUfpT4PpqNSR7OFbUaGWbV5gQ0vSRueB6WfM5pHuzgSwGjV0xSTmgZbFainzTy9YpyRVYf5KJDFbLHG555OXlXvFDkx9OMRZbHbrDiPqjCiWWLO+h8iivGGzkc93NnAkbJ0rp5FNbkkUg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:00:53 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:00:53 +0000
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
Subject: [PATCH v12 04/13] drm: renesas: rz-du: vsp: Match the VSP when
 looking up the primary plane
Date: Wed, 23 Dec 2026 12:59:47 +0100
Message-ID: <641c52bde6d7e2bf9df3e170e8782548056b83fd.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: efc6121f-c531-4b2a-b821-08df60ec64c4
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|38350700014|22082099003|18002099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: oLvj0w835tJSKDMx0+fjz107aGK4FFYeV12Q3iwmf00WwtS3QVzZtTfVHXsV19EIIgT/q0Z1o46AXgZBa0LPSPB00r6yJ/xieCjUbPdy0cY8M3VWZVoD85XDx1qGJoA0vD4YCBGXOAEG9NH32A/LpbTaFJYUVVbhpfXbBQigD+RTett2L9FOWMXYifVS/i0XRHyQpAoRPg9e+mqYvVS9s0iZiAiSHd0+6kdV3qmrvq4WnFioVwYUPYwUE9TMoGQ7w3pcCef1IO04LqGq8+ntWz3KLem+ZOBvL/ll4Z+z8IRUvNibPDPadvnz6oqdT3Q+VcreWDbluh+H2vTbIddfqBLU60GTgXc6rAsehV4j+2V/ffjle+vWJTDg9gDnVaI8qsMeV6adG/XIToAGzVRgTZ56Sw5C1joBHfSQxgODIPo/1/lpd5oTNi2axJMFzsA8h97EcW4L7CSXVcG7wwvq+74fH7xqjp8zcn+gtyGGT4a8ry1LrMX5feWwBa5P2q33HjT/NRbnSP5Qga2ogNINP1HelBZI35DTrn3lB9DBEZjgTTA7ruGAvCvZLCEEgDR/M8k0fHu2AojxdJTVnm22m6sHFkRLWHgxxYlJQ0NIiC+hYHbHXPtzXtRAoPDNTdgHBqaO7W/e1/f/tNZ9PZNPyCPUqjfO7dpQiNKac0+boVmrxzrMmOyswesm1QLYyt0iA6pk0QIn/PpIKsAuzVv7KlyQL/ZzowqS4Eg4pOyRAEw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YWw23jMFSCrUDSVMxfUN6Cy36DWQbawPtvM/a2SlYEnlSROuW823RdeHMevJ?=
 =?us-ascii?Q?pLTiM6zRWoKkzUWcZ74EODj5RmnqCxrp8/X8wLXyaqrKGV3cLtrITt5M/bik?=
 =?us-ascii?Q?v2poFX2CE7twyTT0dsFJHwA0kMW8D2BxH0qqULYr1ybD8v0Bo0QSmPB2lKpy?=
 =?us-ascii?Q?NfFr4UueHrtLBxsVSdRBMHYlDSzA/iDAFy+p+tI+UMJDzo6p/LrqVFfOxisy?=
 =?us-ascii?Q?Ohq93Ezdzxvlb2k/GxxEBdI9tO9LVtzIA7h6ZR8gag70dTP0+cRhnGcIGPbC?=
 =?us-ascii?Q?BSz0gjZNOwOfKgD7Gl3NcloafCS+zeKIhF3FvA3RZJUq9pP7nPllRyUKBeQx?=
 =?us-ascii?Q?dlOIQslvNsCVzLOUxsh2xN1IZkq5nAWmKNu/k8vAKbvO5WeDNYQPR840xMgZ?=
 =?us-ascii?Q?HOCaMmpeS382KcBzkF+oMleuFTHjcgmsZIw7RJgTHqbj3VudG0ppmZURD8bj?=
 =?us-ascii?Q?Aw4+8gsZeMcFTeJXPxReRxIACsPeMxrrL9LmH/r4YavZAA6Rr9KfU2BRBz3n?=
 =?us-ascii?Q?54q7eb536wa7lQTpmdnkLLz6bR4HKrgcsd7EDH76dg5W+AyyPOBitZDQzV/Z?=
 =?us-ascii?Q?6MvtmIcU3ueV9Hxy2uOVjj5t9ogjFpNslpQLuj+BlfBK5bd6bi6zdxidxZUB?=
 =?us-ascii?Q?+iWUc5G+YrO98eg+cornUFRNHXZt37IP85ELpTTn2wY7jAzaqMsQIFLN1aXB?=
 =?us-ascii?Q?gmlho4PAfzcwPvZNkhJkj8SLbFo7gPz/t3TrEkimF+x2u6P29M9BuwprxIng?=
 =?us-ascii?Q?xPVHAuIhO8s2lYT1ZyGQGaQHmyx3PIFovpm10But2KWrjBA8+udnHnepc/po?=
 =?us-ascii?Q?938rVs5ad7ueKZTgPEL0sEM1We/+kQzqaaZhxzOR8x3iH2St5TX4OVe5zXBi?=
 =?us-ascii?Q?YGHxfD+a6aHDzf0yWFOLcja/CjZ3kSEiNGHi9D3u2Mh9N6FtniDOsYFVHsBw?=
 =?us-ascii?Q?g2Sg/L2h4cSC/x5C8FQrtRQoWQqtUztO4lAZkn+8oF8K6bKdQjIateCiHnAj?=
 =?us-ascii?Q?NLPG2I2BxfA5BHcaXsp8Iy+D1vhCMLiVn4pfI3id8yN5MPi6hyBDulFxNtI8?=
 =?us-ascii?Q?ZVFwzxAyJ1hfLRnNW+fHmUY6Wolmxa9RPwyUx2aId7FhA90DfHXNvBYK1mAk?=
 =?us-ascii?Q?vVSTX0mXILK5ShNgly4mW2vMxOGL/E91GoVhejhQh7zcn46vovsL5ZmVcRGh?=
 =?us-ascii?Q?USQYA3bLgZ2dlKSImh0QsubBCprWPaY2bsKrYIIyl9mqzDkFL4FIrbFgSHY2?=
 =?us-ascii?Q?+YZz/wItTaw+SPINJfUH7W4RFn61Ie5eECrKyq/1qjvpteDXVOCXHvGEWEHh?=
 =?us-ascii?Q?6O35G6dpcwXPNN/O2ilug7UoECv/wb+1WukMxdRle2k8W171VBYo2N1qO5AG?=
 =?us-ascii?Q?ZHL6nj3AJbm61amq89Vtxj8cNk9faL4043miw7DKpiKvTdOwVlEDfKygYZgQ?=
 =?us-ascii?Q?P0FAZrfjSMkkBEov46xn2ptEI1D2QQVaRmQeNDAw/pd6bABuMW2vXhOuVCl6?=
 =?us-ascii?Q?SnsMvsYxZ8Bp0nqKdF47+EApZMaAMmUwykUu0l7STDDqQeADpEfpOnrcWfJz?=
 =?us-ascii?Q?q7r3Z6NlKoOyamkg2vahuKF1/96fQoN3EqOhlrIvf20o/qd9/WAMUwuRr6Pg?=
 =?us-ascii?Q?XaZ8FSPLctYWa/82ngX2GnP2mPl3sy/ffa6NwIocdMu14ZPLIOGob+l/VY/Z?=
 =?us-ascii?Q?TSyH+6XLDAS840wtupUJfKRzC1FMj5glLrP16MMaUAiN2q6ZmsTZXj59LjgZ?=
 =?us-ascii?Q?FnB52zqFk5epBm6biQBQdn6JwE7pdr38Z4Rfm05H+aisZ/2eER/F?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efc6121f-c531-4b2a-b821-08df60ec64c4
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:00:53.2519 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sjpDmOIcql/Ev8OglTbTIIaWdk+6abVvkWIlhJL0CLWJDkZuK9GSLK4m1l3NlW3Ja743lTjYd1xUSyQef4/V9lsGNuVJ+zeUpvP6RasySZVWxMlt4wg9Yecyg0uEq90H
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

rzg2l_du_vsp_get_drm_plane() only compares the plane index, but each VSP
numbers its planes from zero. With more than one VSP, as on RZ/G3E, the
second CRTC gets the primary plane of the first VSP.

Match the VSP as well.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
index a60fc913bfde..a18cfcb7ea16 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
@@ -80,7 +80,8 @@ struct drm_plane *rzg2l_du_vsp_get_drm_plane(struct rzg2l_du_crtc *crtc,
 	drm_for_each_plane(plane, &rcdu->ddev) {
 		struct rzg2l_du_vsp_plane *vsp_plane = to_rzg2l_vsp_plane(plane);
 
-		if (vsp_plane->index == pipe_index)
+		if (vsp_plane->vsp == crtc->vsp &&
+		    vsp_plane->index == pipe_index)
 			return plane;
 	}
 
-- 
2.54.0

