Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACDD606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=p4I+pSAd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D7C61135D3;
	Fri, 18 Dec 2026 11:31:45 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011065.outbound.protection.outlook.com [52.101.125.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 137D91135D3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:31:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iZoM171xoWjYk4PgneiuomIfmrO7oAhOuJITVpmkj6Gfq7cy71VoW0wBlQ55VgFYK0ILztV1C205hvWfLh+23czRGAK/vleg/CwiXeSwRQw4qPa4nei5An3m6WWGcM6WJuFz+NDeEUwRBJ+KHTCVgqbdvigwZUnY7ndvEz/tW+rP2zqAW9vxI7ko11q8V2f9ZUVz/PeciQ2Oo2vph9i2BMclj1C0KWLxqfB8zJuLthHl9batbiieDP7DFILmAt/yUmYp5B/8j/9a0RomGnAv09jxhIt9FSJPtn9qV/L8D4SRMHLvwREP7BP7eK+hAEtgF26ih4tGoTCMfGev2XZ+/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bajSCc5GFMZ/xkn/4tAAjZMm9ZO+XWGYmx+f4W6qXjY=;
 b=FfF8TMYSnxFixWGaDBs7Na00lr1fHfyw9bswUZ1GWkWqG3xUy86IeXj99Np4i62u2mUqfr487QIIX6jmeXtT9mSZroi12lq6XPIDr95cQkXCC7IEDMjxX048o7F9jD0SNiwdfwQvxnFcDP3LTUs3jUcQ4EHxxv3Ei8WEIFlbGaJjgb1hIPPCnWxg+M06bAdtSyD9+9k3Y/AtW7urS+U/NMuB8mCEBgKDwJZvF0pD+wHYheT3nJTRBPN1/fQ4OFWCHqdGJ48gyKFT3I1fTndA0mRRdZBsYltH7YJLRZ8I4BxWe/sLzpo8S0kCUr8tqMoVUVHDPG/OSgSjYLtqMQjGsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bajSCc5GFMZ/xkn/4tAAjZMm9ZO+XWGYmx+f4W6qXjY=;
 b=p4I+pSAdNOJ9bKdkdb4PsPFdfPVAoFIMlqGrg5vIOPERBSulGcIrAc4ltSbWj9UXQ7xvqy7VVVGZjIeSwRGgfF8kzpss8xOoOzYwJAHcHOAMD8uL3ITQKviNWnekaSwPddl+X9wXjpNtGbrh6C0qpIzoWPXzpLRuUZBE9Kdn96A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OS3PR01MB7238.jpnprd01.prod.outlook.com
 (2603:1096:604:11f::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:31:30 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:31:30 +0000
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
Subject: [PATCH v11 00/13] drm: renesas: rz-du: Add RZ/G3E support
Date: Fri, 18 Dec 2026 12:30:14 +0100
Message-ID: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PAZP264CA0240.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:238::15) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OS3PR01MB7238:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cb68b89-f81e-4d0a-1870-08df5cfa75fb
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|52116014|366016|23010399003|11063799006|5023799004|10067099003|260925022911599003|260925021911599003|260925021311599003|261009223027099003|56012099006|3023799007|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|6133799003|18002099003|38350700014;
X-Microsoft-Antispam-Message-Info: JbdVxwdx/tKs+hLnH3imAkk2gXPwyMIH5cyqqtIfD/l4KX/DVX+GxHsXjUsgYGTYZWRq4gCfUq6J8qgO/hKosBATC3YPay6IRQMfGUn//CfBEBSlB4tF5ih4+Zv5H06WtELIC57oT08ILfw1uWdQZU2nPVoe2v/kzqylIODDZZqtw7YKreAL8RKQRBNdtmp28uQ9daNeYMK9zB1a3lfY3eb5YPZiqIu8U8hiQQb4GdD+23WxVdqV6eIp6ybBh3Dk5m2srJe7ouOrM+VJOiojNkrd2k8eNbU238oX661n+8YPx09Nw8vhzZTyXjUIKV/R4TmG3YS3m3+l0m04++DC0UQOr1T7kfraQ4Jwk9VJ+KzdjYgvSnQrlg3FpC0GrL8TjmCOUMCG/kOFbi2UhLaOETXyHYxGdPnQWJySVP3a6TSEwdLaPTa6jIzue7BBt/u0wLSCa1E9NWBCLg8unDHMlpk9/MO0zV8bbZRpF1j7GcaMuoljJEsTj1d6wTztrOj8mIxNSRVs+yuJ38X0+wRtVbv1n8XX4jkVQCSaVrhv5kf31DMGzlAIaDC4qI0UsjpQdyRoajja2VZPaWUg8uh/wKO9MxaaL5/O9Ul2WYbCIKJM+6ZI/g1tJkVhFQxmhL1mlmdp/LrqpgjcA4L/M4gdRSaDlgD6N7DcB/nsMJM0MpA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(52116014)(366016)(23010399003)(11063799006)(5023799004)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261009223027099003)(56012099006)(3023799007)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(6133799003)(18002099003)(38350700014);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wajumpz2JgDMxAxgtb2xsMbu244Bzr/yW3Y0SRQwBKhq1dA1OaMHdNddHdCH?=
 =?us-ascii?Q?aLxzVgtnQQm0N6bQ8iEZY56DJgU6lqMTF2nsEOhFBlycq64lNBQKXN2f0YNa?=
 =?us-ascii?Q?WhlJdWTGJ6/2D7HtU/mvo/+zyfNMkTMfjdYjO6azgaZVf6jC1v8mNmTVFuP/?=
 =?us-ascii?Q?G0zSmLv7Sf81WjqErq9oA2biSkJ8AYKVEX5k0rLGcbKSAXsXpi2K10apbBr8?=
 =?us-ascii?Q?s8PMKiXCu4tRyhjGomyPj5k4Q5YRppaniNH8Y2FC7cKk3PX7r2eVrItIYbM1?=
 =?us-ascii?Q?bnzOUrKK5IqCY87eWaHGeMNJDPt2MwJiiXKa3zr0xWaxD6UfjqhjjL3yUITf?=
 =?us-ascii?Q?sFb7tI3gxXEl94QT+E370bAFlU165fwyvHJNSgleAiXTYmiBWII1CiA5N3EC?=
 =?us-ascii?Q?xWRW1UBxS3sVYN41mIZBKWylgk8X6Ei5PXmjJqdOOXeaYwmmKPy0ZYk+JxTz?=
 =?us-ascii?Q?7oS+8gTHkvuHw3e3UnQQBhFGGRATKMFHtyta0t7duWa+hj7QtwGjx9w3VLeR?=
 =?us-ascii?Q?R3vlT4LUaLsoR2BsB8cDzJROzoYcWgOKxmt/aKwoZ2ISJhvwk2ly8GWguHrY?=
 =?us-ascii?Q?ty6tEzxfWKVauN1vHmUuBJaA1roxLtwSvLO4FkU9w1SDLHoHhcX+TyeZwrqq?=
 =?us-ascii?Q?2ty7jKqq7LzzDyupPtWGWf1BLNnHIhe902JDnh4di/Kin557G0pQFe+Mps5c?=
 =?us-ascii?Q?At4JbvL+tu53wCvtXFMphLvWwp2JIvM5E8jmjZljgJRGbnwfWOe/YPlFqhG9?=
 =?us-ascii?Q?5xYHEiaIHE2Qmsv8h+UDmXiqDKV/55RlyYLvWDnQ+NkSX+4rLoCA7TQUcBzr?=
 =?us-ascii?Q?YTcTzjR4TEAck0EGXz/fhOK64uY5XuD5a3Z6ASm+Mqzf9vb9468GW6wKb0ud?=
 =?us-ascii?Q?cW8Jy+0hZnEB6++kgts8luXFkGPW0LrgZ9YRBLx+KZUTq4rMWeOkQCSaKul7?=
 =?us-ascii?Q?lQ2YGErtxz+pIJ63fGKLIo+UMR4IkYEv/9tmN1B5q8zrDPF2YdXp0NRpjCIM?=
 =?us-ascii?Q?dapTN8YXDYtX4nl8Fhbt+LmnyOAshipv8sKiprBs/3GkgrweUwUvurilmqXr?=
 =?us-ascii?Q?jg8WqL/iz8pfDwApfWdfLOHv18QS+3D0wIOvzgoBkY3IXr9miCeAYie/FAE0?=
 =?us-ascii?Q?Z7T8oL8tLOGVKTVebG99CDD1E/Bped/MO9aH+cv0t5a6VPksH1k0qBHhRqNP?=
 =?us-ascii?Q?BdIkXefevK7EvCanFO+P+6gpcyOiVob2I1yBNBmd6ULNGbYwxVgMSSOnzFzj?=
 =?us-ascii?Q?wAkoCnFo2cArR8IzHvQ3fjV6ZADBWNsYRtsnYSdHQQ2xMdYjV+znOe7NG5Ck?=
 =?us-ascii?Q?8Dh6EYsO6ZSHIJMCYdfZkzyTkls26pRG2vbM1xa8rAPm4g9LDev/snhN8I33?=
 =?us-ascii?Q?R+qyqVExO7x5BL8sFQghnUyE9tAOzlHznV1QCz4K4nFY44aQ9milhtO7vHCx?=
 =?us-ascii?Q?teH9Da5GDXjbeqq7ujRM1XDDgv5M81OjT63J3zauKMRanjf9+py8hUbO+eqL?=
 =?us-ascii?Q?ea8MYxWTLa8PK2JlEfeRGGyZdBO+razRKcjRPRJurC9boNBJlxz7htKg29mR?=
 =?us-ascii?Q?1gDVDkvQY73ltPPs5R/e8G3YS8WjRyaWLyAD5r6PqzD3SBOlx8/ipB9oQjat?=
 =?us-ascii?Q?7WgvhSpI1r8ux8VN9glXnPsSpfh83dujMFJfbfOQsferKA6aneE9VDlkJnSh?=
 =?us-ascii?Q?Skjx21KenO6WSWSO6GUsksuEgDkICwDWYaODbQjuQu6wytWic8OoHYFcUCTT?=
 =?us-ascii?Q?7lcEJki91bD3DMkiUzX2c28Eny89YXDa6xzQpfmrRMQqvorkzAsK?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cb68b89-f81e-4d0a-1870-08df5cfa75fb
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:31:30.2151 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dDhOczwrU1m69pnGDiq9cbHFrE2exr9G5sqakIgIkMauMXyI5NV2t2Lsm2zUgubsvsDaTravTSfs63iXOzhUS5m6XKdxco3EcUpxpyY4Fs2sC+P7NCL7SxugnSjBi0Hj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB7238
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear All,

This patch series adds DU/DRM support for the 2 Display Units (DUs) interface
found on the Renesas RZ/G3E SoC.

RZ/G3E SoC has 2 LCD controller (LCDC0 and LCDC1), both are composed
of Frame Compression Processor (FCPVD), Video Signal Processor (VSPD),
and Display Unit (DU).

LCDC0 is connected to LVDS (single or dual channel) and DSI.
LCDC1 is connected to LVDS (single ch), DSI, and GPIO (Parallel I/F).

RZ/G3E has two DU instances, described as separate DT nodes. To expose
them as a single DRM device (one CRTC per DU, as R-Car DU does), the
driver uses the component framework without a virtual master node.

The first available DU instance is the master and creates the DRM
device, the others bind to it as components. If only one DU instance
is available, it creates the DRM device directly at probe time, as on
single-DU SoCs, which are unaffected.

This avoids adding a virtual master node "display-subsystem" node to the DT.

Kind regards,
Tommaso

v10->v11:
 - PATCH 01/13: Moved to the top of the series and added Fixes tag.
 - PATCH 02/13: New patch.
 - PATCH 04/13: Replaces "drm: renesas: rz-du: vsp: Keep the planes in the
   VSP". Keep rzg2l_du_vsp_get_drm_plane() and match the VSP as well as
   the plane index.
 - PATCH 05/13: Renamed rzg2l_du_encoder.dev to rcdu and kept the
   initialization order of rcdu->dev and rcdu->info in probe.
 - PATCH 06/13: Documented the drm_vblank_init() move in the commit body.
 - PATCH 07/13: Use rcdu->index instead of renc->dev->index.
 - PATCH 08/13: Improved comments. Use rcdu->index.
 - PATCH 09/13: Allocate rzg2l_du_device only with the DRM device and map
   the registers in rzg2l_du_instance_init(). Store the DRM device as
   driver data. Reworked commit body.
 - PATCH 10/13: Adapted to the changes in PATCH 09/13.
 - PATCH 11/13: Dropped is_master from rzg2l_du_device. Added
   rzg2l_du_is_master() to find the master from DT on probe and remove.
 - Improved cover letter.

v9->v10:
 - Rebased on top of next-20261112 + [1].
 - Dropped the "renesas,r9a09g047-display-subsystem" virtual node and its
   bindings. The first available DU instance now acts as component master
   and creates the DRM device.
 - PATCH 01/12: Collected KKozlowski tag.
 - PATCH 03/12: Rebased on top of [1]. Kept rzg2l_du_device as platform
   drvdata.
 - PATCH 05/12: Dropped rzg2l_du_modeset_init(), call the helpers from probe.
 - PATCH 08/12, 09/12, 10/12: New patches.
 - PATCH 11/12: Dropped rzg2l_du_subsystem.c and the separate DU instance
   platform driver. Reworked commit body.
 - PATCH 12/12: Removed display-subsystem node and du*_ports labels.
 - Improved cover letter.

v8->v9:
 - Rebased on top of next-20261022
 - PATCH 1/10: Step back to v5 -> 2 du model du0 and du1. + added refusal of
   port3 for others SoCs and adjusted order and ports description.
   v5: https://lore.kernel.org/all/ca022fdbba5236c36e0cb3095db4c31e8e0cb1b8.1770996493.git.tommaso.merciai.xr@bp.renesas.com/
 - PATCH 3/10: Dropped the vsp_pipe bounds check in rzg2l_du_crtc_create() and the
   now unused num_planes field, aligning with rcar_du_crtc_create().
 - PATCH 9/10: Added newly architetture support creating an ad hoc component
   driver for RZ/G3E display subsystem that embed the 2 du instances
   into single drm device.
 - PATCH 10/10: Split du into du0 and du1 node and added newly
   display_subsystem node.
 - Improved cover letter.

v7->v8:
 - Rebased on top of next-20260827 + [1].
 - Improved cover letter.
 - Modelled using ports/port instead of port/ep.
 - PATCH 01/9: Add RZ/G3E support on top of [1] using R-Car like architecture,
   improved commit msg and commit body.
 - PATCH 08/9: Use R-Car like architecture for RZ/G3E and added
   mode_clock_min, mode_clock_max for parallel output, improved commit msg
   and commit body.

v6->v7:
 - Rebased on top of next-20260605
 - Splitted the original series into smaller chunks for easy review and easy
   merging. The original series is available here:
   http://lore.kernel.org/all/cover.1775636898.git.tommaso.merciai.xr@bp.renesas.com/
 - PATCH 01/13: Collected LPinchart tag. Removed wrong fixes tag.
 - PATCH 02/13: Rebased on top of [1]. Use single DRM device aggregating
   both DU instances (1 DU dt node), modelling single port for each DU0,
   DU1 and multiple endpoints for outputs.
 - PATCH 12/13: Removed feature flag usage, rebased on top of T2H/N2H LCDC series [1]
   Reworked commit body as now outputs routing is based on endpoint id
   instead of port number. Fixed rzg2l_du_r9a09g047_info instead of
   rzg2l_du_r9a09g047_du_info.
   Added bump of RZG2L_DU_MAX_CRTCS and RZG2L_DU_MAX_VSPS to 2.

v5->v6:
 - Rebased on top of next-20260406
 - PATCH 1: Fixed rzv2h_cpg_plldsi_smux_clk_register() removed u8 width, mask
   variables and replaced with direct use of smux.width and clk_div_mask(smux.width).
 - PATCH 9: New patch.
 - PATCH 10: Extend patternProperties from "^port@[0-1]$" to "^port@[0-3]$" and
   explicitly disable port@2 and port@3 for existing SoCs that do not expose
   them. Reworked ports numbering + improved/fixed ports descriptions in the
   bindings documentation. Improved commit body.
 - PATCH 15: Aligned ports numbering with the bindings changes.
 - PATCH 20: Update ports numbering accordingly to the latest DT bindings.

v4->v5:
 - Rebased on top of next-20260211
 - PATCH 9: Dropped renesas,id property.
 - PATCH 10: Collected tag.
 - PATCH 14: Fixed RG2L_DU_FEATURE_SMUX2_DSI_CLK to RZG2L_DU_FEATURE_SMUX2_DSI_CLK
             Added features field documentation.
 - PATCH 19: Rename du0_out_dsi0 into du0_out_dsi.
             Rename du1_out_dsi0 into du1_out_dsi.
             Drop renesas,id entry from DU nodes.
 - PATCH 20: Use DU0 -> DSI instead of DU1 -> DSI.

v3->v4:
 - Rebased on top of next-20260130
 - PATCH 1: Fixed build error: https://lore.kernel.org/oe-kbuild-all/202601311423.gWtJuxiU-lkp@intel.com/

v2->v3:
 - PATCH 1: Added missing defines for duty num/den.

v1->v2:
 - Rebased on top of next-20260129.
 - PATCH 1: Added rzv2h_cpg_plldsi_smux_{get,set}_duty_cycle clock
   operations to allow the DRM driver to query and configure the
   appropriate clock path based on the required output duty cycle.
   Updated commit message accordingly.
 - PATCH 2-5: Collected tags.
 - PATCH 6: Moved clk_ids to match enum order.
 - PATCH 7: Collected GUytterhoeven tag. Fixed "dsi_0_vclk2" position
   to match order.
 - PATCH 8: Collected GUytterhoeven tag.
 - PATCH 9: Use single compatible string instead of multiple compatible
   strings for the two DU instances, leveraging a 'renesas,id' property
   to differentiate between DU0 and DU1. Updated commit message.
 - PATCH 10: Removed oneOf from clocks property, which is not sufficient
   to differentiate between RZ/G3E, RZ/V2H(P) and RZ/G2L. Use the already
   existing vclk instead of vclk1 for RZ/G3E DSI bindings. Updated allOf.
 - PATCH 14: Instead of using clk-provider API to select the right parent
   clock, just set the correct duty cycle based on the output. Updated
   commit message accordingly.
 - PATCH 15-16: Collected tags.
 - PATCH 17: Squashed fcpvd0 and fcpvd1 patches into a single patch.
   Collected tags.
 - PATCH 18: Squashed vspd0 and vspd1 patches into a single patch.
   Collected tags.
 - PATCH 19: Reworked DU nodes to use single compatible. Use vclk instead
   of vclk1 for DSI Node and set to the right position.
 - PATCH 20: Fixed: dsi, du and adv7535 are part of the R9A09G047E57
   SMARC SoM board then add entries in the rzg3e-smarc-som.dtsi instead
   of using the r9a09g047e57-smarc-du1-adv7535.dtsi.

Tommaso Merciai (13):
  drm: renesas: rz-du: Count all registered encoders for the possible
    clones
  drm: renesas: rz-du: vsp: Fix error path of
    rzg2l_du_vsp_get_drm_plane()
  dt-bindings: display: renesas,rzg2l-du: Add support for RZ/G3E SoC
  drm: renesas: rz-du: vsp: Match the VSP when looking up the primary
    plane
  drm: renesas: rz-du: Reference the DRM device by pointer
  drm: renesas: rz-du: Split the mode setting initialization
  drm: renesas: rz-du: Make the CRTC index relative to the DRM device
  drm: renesas: rz-du: Share the encoder of an output driven by several
    DUs
  drm: renesas: rz-du: Separate the DU instance from the DRM device
  drm: renesas: rz-du: Move the DRM device initialization to helpers
  drm: renesas: rz-du: Support several DU instances in one DRM device
  drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU support
  arm64: dts: renesas: r9a09g047: Add DU{0,1} nodes

 .../bindings/display/renesas,rzg2l-du.yaml    |  28 +-
 arch/arm64/boot/dts/renesas/r9a09g047.dtsi    |  74 +++++
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c |   2 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c  | 296 ++++++++++++++----
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h  |  12 +-
 .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.c  |  24 +-
 .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.h  |   1 +
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c  |  44 ++-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.h  |   4 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c  |  15 +-
 10 files changed, 410 insertions(+), 90 deletions(-)

-- 
2.54.0

