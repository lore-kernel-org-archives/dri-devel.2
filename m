Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD12606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=lvoooDca
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CF2810E540;
	Wed, 23 Dec 2026 12:00:38 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011029.outbound.protection.outlook.com [52.101.125.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57E1B10E31A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:00:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w8Nk5u6QD5kzoYGRFuQilRgLtFJI4kOBnJnQ49hOpreKlcxAwG5GMGi2z7Tx7zUK5EWOyKiDtkEeyj1V13gDCIyI01mETOg/yVjAad1IsIUMID8rXRhfjWroe32eCNNVg/AKxnbG9VKNl3OU2prMr1DLTA2Clr8uOUh+XTJQdMWRHjaYjLv8KSwv7x3VZqgqlDpbC4pb2/9Awliv1TOCEqpaXwYkCeRN4UU3cpY9rbzqaKHe00RwNyXw3FvNcZN/B3gDQYHHh87AkTw49QW60uwD5nMF3zTjXh9rJtYbAnlvJYywNwC8SJfpDb6tevXqhH6IVm5lUFv1iuWYj2UjFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5LxvgWB6U4yOrIonvMDZ+kjG8XSSgILy+0fROyYUpPw=;
 b=mttzlqRdLu1uphtArJe6ZSFOdjDyQwl4B2TLJ+KrCtMpJNRucjwhWt4MdFvcKClUWdXSxtAdpVHEPwPp8lckbZucIK5fsfN5+mm+rOHohH07VZBWTXARcy3FTuscfpyR4WdpEepxMXRW9PDTHpJp9H74R4YSjYXNrmzHJRzGkEqOSvYl1nO8q5LCR21K1V4tzO8Sopje4cbtUEeSwMkryZJ8ThjReeljgUG69+qaX3/s/vG+JXUSh91iz1SDX5l7beyxXNb0cgE0tSFd8nyfR9TSGGhqH1zOqOCSU4Hir5ZWgM0yOLTDa4LQqkNZGoqJHa4crwsAXR3gHRD5rrp3uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5LxvgWB6U4yOrIonvMDZ+kjG8XSSgILy+0fROyYUpPw=;
 b=lvoooDca8YQ+bRQ07+IIiAeRP2VXfhcWWWIuB/oppz8A+JKAYW7qPBMMuZ+B62Z+PbgDBpo+4c10yvrugJswclQf+LlyCKH3RaNltTblUUAPSy11fzDD8ThHbBuzWka2KupN8yPiA7I0U7eB8Cq462u4loe/S/66ee/lnZvzByM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:00:26 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:00:26 +0000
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
Subject: [PATCH v12 00/13] drm: renesas: rz-du: Add RZ/G3E support
Date: Wed, 23 Dec 2026 12:59:43 +0100
Message-ID: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0516.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::9) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB15880:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d903688-4662-4dd9-1c18-08df60ec54db
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|6133799003|5023799004|3023799007|38350700014|18002099003|260925021311599003|260925022911599003|260925021911599003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0Fro2HDX2/8UKxrPG46l8FofrQou6m7Bn4zO1qJjYTh+QhuPw5p2GzFrHEP9k7jxkRnto8rsU7uPxqij9bBzIEn42TqBVevyJ596BCDdmvZ1xfbIV2Ar7PfrV5P/pqS14c7CoLiwJlN11jhjaY9DAsKddFeXfZIjNEOLoA6s+icK6Jj1ohz4xMwbfZJGDAC1POMaMrVECyLKaHD8j73JmZpFeYTPRztLxTdmngxn4OqbXru4cvYdpClUe+nxWlTngX6iC06VFuJUhjgcOVN7qmsvb1ekGOeA9Wg1Sy9f754nveXtxpgvX9EjmKvMVup1XhbE4yJ7cSxVyhkZFobHZ4THrOrQorcgvWUKYs5luCsYW/M3QeKyPvLAChp16kw88IJ+hgc8zZgfRB4Sw6WitvOsUOEBnMT09aL+LDzYmNhtWeKrYJ6kzQsb3YDuJNNpwm90sCqnYpnEeL3kE73MyS9NrtUteI5SF60Naq/5lg0CPIm5mbIv1V/m+4VtoQIBe2QtmZEXpWzwKJ3rnPpm++e/475HhZFpb9mRHAO58aFr9j2kxMQu+NYme/ZFC3qYfi3FznIL9T9A7cV2uiq3vgN+EfUmpVMB7gz+sgFkmGg7APm1XuLtlHFCCNw2Gm5mXP7awXWychpsmD7/Zl3GmghB54+zsthSHF5M2M6Vkq4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(6133799003)(5023799004)(3023799007)(38350700014)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?y3PliqipVNPR/JBxTnalNljujAimzFBhXw7X6WIlrO9PARNRvC+FiLcViQ94?=
 =?us-ascii?Q?WhFwyaax9cU/48xDiw6MZ/vULjAZ7z/HTwE/xI5q5rXAhDZvGxhHxbjeJ+lL?=
 =?us-ascii?Q?MPZMOIDtdUZJ78qC4nH5wS3Sqd+dfik46FDDhcL8DloMaX6P7Dj4uo9QjLg6?=
 =?us-ascii?Q?xsPAd+Dpz2VLAjo/MwcJ0yyNn7z1RnTX9ficl+xnTeIbfWKh8HwVvNgGzM8u?=
 =?us-ascii?Q?T8ireYrcJBxtyE7FtshgP5sB799zX8NNUcLi7YDt1C+uy9WEqiNMCMsPM9F9?=
 =?us-ascii?Q?+lImDGceVptxnWnztgg+11boxRRwV1WkRLym7VB+f5Pw8dfP0TwfTXFnpV7b?=
 =?us-ascii?Q?jQCvSNga4OJPP/smWCqrIr/6nElNvvNhoKfsZ3jx/gT6RbOOsSPtDWs/iM2o?=
 =?us-ascii?Q?jlN/gojFRjnGZ54QvHTMYWD08IjAE/McebzPuHB7Nv1KHMAIQE6XP7JYZNbD?=
 =?us-ascii?Q?2sXHjhBLKmER+aBAcB4Kx7QuRbbeUYse4ZvgBYvuqqysd3e+S0MLYa7DQ52N?=
 =?us-ascii?Q?YMB9KQvL3vIT3UAzUbu1Dgk91ljTFjMd/AzxK56oFuMSr8pVEWCoZKnPoY43?=
 =?us-ascii?Q?XZWh0FToaRVyiLppxfGJz62Drg+zK2FbmlptlhARnobAEeQ9Lsz1WRhdkTKm?=
 =?us-ascii?Q?Z3hLFaUD+/ceKjsSBbGZ6Xmzw0YRnR6fjvRzZSlY/UqlTg4N9rC5KdkjjL/b?=
 =?us-ascii?Q?9mlFls1mStNR0vLe4gCOTWEurQfYBy1qO6rbxJQuiUBmfe00hKR12AzUlbXY?=
 =?us-ascii?Q?GnpID/UsMr801XHkxFs2oT9HKPJwYqhzVv+5/R5c2wbS86tRLIaJxz1JEraI?=
 =?us-ascii?Q?jIasjmvYq1H+TQr3dIi6LY0dvhKbKAhdrV7hXNw3sjNp1ty6IUd9BbSi+elW?=
 =?us-ascii?Q?xBwAh9WRkWSQLRDgXye5A7MJq639KZCm6v8uV3vtvVi6lFdBkOAMdQR7ljGB?=
 =?us-ascii?Q?sbyO0orku20NserIvY7qkvccV1THXVbs+z5GwrOYfqPHb5g9QDCt9GuvrhHo?=
 =?us-ascii?Q?c+4Gsg+gl+25IFEisc1JurDnI98JBng7S1TnlJ9RXkmVgMsc0kFjckld/WJh?=
 =?us-ascii?Q?93g0KG1L0lPh96S/YUcX5DqpcVfeDUoTqhs2ZiuzD5O1mXcBfo6pK8Gslw/S?=
 =?us-ascii?Q?inz3jcSYvmZ6jXhxWaC26NPb+yYtw0lL6EmfV2o3/mK/1RVaKsMWfi3ZFMjI?=
 =?us-ascii?Q?2S7WJkLt1fQmNoTGpn0SkKgMgES4XE7oEDG73VYRg2YA46ye7dCzVuiK7OLf?=
 =?us-ascii?Q?VFGMtNkL+Y9e94t8SxscYp+mT5PX0HqUTuiNvwy3SqvILw85bi/yHayD/pdg?=
 =?us-ascii?Q?NJvjBNJexI68z89Yz+/jKOFTcU0WTZk1kF3PjFbflB0nnGvX3zUPDY/GG1eZ?=
 =?us-ascii?Q?15rY3tEwUX+8uGKv2r/TnnjMRk8ivcs0ZplNd7eZXwLhRtEtjhYhcKn8LL6t?=
 =?us-ascii?Q?vd16TepwFzBPHJxhHW9vwiPGA0Q+Xc42dB6gB9EZx5qPF8QO4FsXXUPh1VDY?=
 =?us-ascii?Q?ccWyFGuFBjH/igd6ih1pm4OqIkdbnUe0FGpkJvqiTDKNeYGPDS+c3mdSWx8r?=
 =?us-ascii?Q?fCyAFbmlqjoNfpsJx9mrdHA8U0zTQMzYn9Ouilm838x3vsJVkDZxWq9DFzWB?=
 =?us-ascii?Q?nILM/ohjiAUn6aJx6oRbLBL/xoZQUsqVFS8JGghRUOcOwjpE0Q0ACMF6XiNC?=
 =?us-ascii?Q?pguqtQHms+RCpcoUJ1W7VsOmBvymS/TjrQq0TWkMkbplvS9j1MAWzv5deat6?=
 =?us-ascii?Q?KaBOdtL624jjRuusv3HrazZDUXtuI4Xkf2aDEDrTs1n9rVVPyhPx?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d903688-4662-4dd9-1c18-08df60ec54db
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:00:26.3022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GE5dzrxCZyE1KS5RXMFJR8wm+9QAee5DIOAKZy1cEXX4DVaDo+0IrLDYRVuRT9aFL0wpb+boqhjz5HGNzOm5m+P6zMmYsbzpUfaPkl5AQJwM4lnEaUYwbB1IggIcXg7+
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

v11->v12:
 - Collected tags.
 - PATCH 11/13: Create the VSP device link from rcdu->ddev->dev instead of
   rcdu->dev, as the DRM device is the one handling PM and shutdown for
   all DU instances, as suggested by Sashiko review in v11. Update commit
   body accordingly.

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
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c  |  17 +-
 10 files changed, 411 insertions(+), 91 deletions(-)

-- 
2.54.0

