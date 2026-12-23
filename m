Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6993606A33F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IFyyhBP4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47E0110E3AC;
	Wed, 23 Dec 2026 12:01:00 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazon11011041.outbound.protection.outlook.com [40.107.74.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5427B10E31A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:00:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fgva18QgDKawkPAfxXSCH15LbGs5/isCvOHfyYLVuXcN73ZuQqMTD01EbKQ/OnsmKthmtatpmeWpRiCpXjE9iA7801wtTM1MxFd0Adzl8rX9cfoBseqNRtWEUtIL5cjt6XbCHydcyUgJB3UAz+ywAx0yaAqEvpVnMfoZFzuRS0WVALpPZAGVnYbPpjLQMTjPt/uIliLbYq1wfXKNB2xHSh6pfxwpICa25+8qx5n6S0A3Rs1fzIUnc9tIQBInWNEZsnZ9Dhv0+Y06mT9DtzMACwuhqYUG9do8CoPbyc5bsJzNeC9PYQ/dBnfjvjOyhNKE0gATnesHw41t90U0LonMag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Z4dYwR40sGvqeUZdBFpDp6FoRADXN2Oo5c/whD7Nvs=;
 b=e+5Mw3UcfqXOpl6+m6ki+B44bOvGUuZha7RzCZ9/eLtgsaF3Pexc79uckeVXKI9n7wCZ1t92T1uEmtdP+cznJen9/056niUWC1LFAP/aGP2fYpFQQqJBFY8EF6OKPsSBFEY/gVWTIP4T/vyfHakz0J9j57i64AOet7zEEDddi3hbXUntepCmxZoGCoHJVRRyKY692c+84ILg+yXln+tQsKIreiuksZ6n9qu+mz0zgHkVMZkBorOqrF1MzfXZ9OjD9qtjz/QnCB8PQ6wfgjXt0wUI7MylBF+IepyWRV/Rdytl9uauYNsQ66SNRFWTSSpk6h29daSbb6FJ9dLx1OqMRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Z4dYwR40sGvqeUZdBFpDp6FoRADXN2Oo5c/whD7Nvs=;
 b=IFyyhBP4eMsZBzND/5nqwax9uOSRVGXUE+emvCQ/9iVv4GvSKRADFKjtnSbAzLggqtmmK0V+CWoQoXk6OyytOIw06e5Y5VaV1t/8+Zizj/vTu2KvHjtDs6XlLeUuQwkPWS4lfTUuESDTuEGC1VNvhM+v3QNCcIBWTAtaGCE5Y/s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:00:46 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:00:46 +0000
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
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v12 03/13] dt-bindings: display: renesas,
 rzg2l-du: Add support for RZ/G3E SoC
Date: Wed, 23 Dec 2026 12:59:46 +0100
Message-ID: <0060e9d872a2e12bd18c7eb2f0c9d6d24225cb2b.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4989d545-c067-4f7e-7fe6-08df60ec60be
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|6133799003|5023799004|3023799007|38350700014|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: xb029zoiNBSuE7lVZL34v/iP9ZIlAUtRW572ZkehE//MuoqWJ0eBfS9hWGPwlOMqU3PKKOqu8zbtQyiwYOg67H1y7Lo+7e0ipEm99o6o1dDB9exMxP1sh6aBbiMI+6HnlkBrf/PXc8lPGkLoMOflnFBlTEe6ZZFInuEQODh6EP8Mhwiw/IO3edECVFDAcTZYGkPk3H/wzSBwFi7vV/kWLOWJLZubqCBKQ+SYu09suuBoGvBwJd3WLlyMotQjTU4nQHbwhUFmOwesHQYFxo4g5OtRoF/UWjX+mK/j+6moQiqjAEBGP91PVPNmCqJlZjy7j49DCpv20mwe13xwHdfEQMPD+L1oG6ysEZZmBswCeqHyh6BbuKs6Yd/8Azk+3jEFKJ395de3exTxnGzCPwPpL1/dFCeCU1Wu6MCVQsSfp7QLinqcnmCrSfdh9Fh2Wq5tj8Il58cNnyPWm/tOVFmosQShJKDqABEeqLh0//e8u9oRVa98+lb6U48ip7mOruYjxoQu4AJ2fnvn8qMIPCEnRsAa0HMEF1P+wWPq77odSRCr3karp0m7agWG8vNlJChrApV65aeEE4pK0VyBx2R84zKjRFS6aUvhvA5xHBcSL6+ineW24iDz7tcNynxhnGMl5rSiY++ZwIErAxDamJFZGRaBcY6r10LXs76cMa+R5JY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(6133799003)(5023799004)(3023799007)(38350700014)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pAipeDq7qVoWRD4JKZFi5RPH1TnS8WRoOCdE+FC7TadfnsYdfvk6vYak49kc?=
 =?us-ascii?Q?60ZAgRDQ9U/enVMW5yTwu6SzO/YGJZSmAy/3zDSRE6bVMbUpGbwPYlFyHQQ0?=
 =?us-ascii?Q?pJP155QI5rfl4QnvAglaStnkgH6H/4hQdT/Jz74dRMZpR+/WsjdW6mCghPgC?=
 =?us-ascii?Q?FDncQQ13u4hTGu77CjFNZ1na4mMonf+AVvySxlSvxVQrgxmJnAkcUmcn2D+Z?=
 =?us-ascii?Q?fGiqtPAu34FHHXkRJzRMUs5ZNB2w+S1iZG03k8/qJ0sdGizUjs/UeQ2fVzp4?=
 =?us-ascii?Q?rQNCJd6kHTjue/PH5lWrUI3TMJe3V1z3dkIMhxqGwCEMPJZPA3MTJEZxj3u2?=
 =?us-ascii?Q?vsDgU8S8zImqfVIgoJrqBCzTp9pas2F1LFQbtpN+8UudKya2u4Q9+cdNo+Q/?=
 =?us-ascii?Q?QJF4fME0U1XJYjHgKwMjeZRTJXt9p500zDnkg04NBeE00eM41aZihwpxmHPu?=
 =?us-ascii?Q?7ETztYIvDmKnYxJNXExdUGkPam3iFUgQl87nSV+/5FLEnjtl3sX0wrs9oVGL?=
 =?us-ascii?Q?PHDVgWeBTpO1ECXigBpnrXvfJwoGFsW1ibkftyGcGB3TouIhJdSx9+qqi5tt?=
 =?us-ascii?Q?x1CRQHOrptEvGw/icvfh5WVFs4YUtynGCXRJt+mo/xz7NtgNNR3HbuQZje3o?=
 =?us-ascii?Q?jL0gqZcB46ZQWxLgSSEKzgVvwJF6We5qgYinrxrDlI6GihAfK/YT9G88C1Gh?=
 =?us-ascii?Q?zleUUO8ltu/V9xLTB+X6BHcBt+DpKTh1rXbNLKrUf3bxPAvk0TxwpZMcdOdv?=
 =?us-ascii?Q?pFA1VtAqkJ6eDwkvtYLQtrdxjtQSZZsE+3LyqFJWBCGxwt4rDrq7SIczdXo3?=
 =?us-ascii?Q?ZdgxDCMRjnuEG2tJqdiwK0EkTvClmPl0iXfd6NaSg6P4zeZHJTJiaB8wVjq8?=
 =?us-ascii?Q?jGeGsIlAy+Gg4t27Sf0t+ENKAXVlGc6gPlzRrDZ8CTmoXvIrpd7cSExzTnLj?=
 =?us-ascii?Q?UYUTsr+yAgVEse8j4I+TNgZ84gmhJSfW5wmYj7meDYEnMEEb+BUOSGJC7wh4?=
 =?us-ascii?Q?ypazyUuckiB6RIMzADFqisoH0gNc23mJcqNSZ9OT5n/jv9zJdhzhnzaNnEQQ?=
 =?us-ascii?Q?+UBNohE+A0I624bxlMnAZoLWfJm3Jhx914tieR1MJuzaxmdX6MyqM4vdqiTC?=
 =?us-ascii?Q?w1Guffdytlq8zbn5NPKl1yE2P5fIaZq/uzP/rIyhTNR7E52YnYVfy8zYU9xP?=
 =?us-ascii?Q?V4TexEneGOJon/nkoCJ+qbB8sOEzgyEBpVdHListt84HFzURYcxoOacwOglP?=
 =?us-ascii?Q?wd+qnJ25qY2VdYQldRBhinGhuofoU3rkbvL+bIrDs39+utET+K2B7r01DXeE?=
 =?us-ascii?Q?lXX+SAVLsB7KVmDaTYSxJkW10OlA7wtOLOI3KZ/PBIPwrdCveJh8rkgxoogz?=
 =?us-ascii?Q?Mtf3ls4slKwqFvGVrEqpfuPWEaZTeXBTW0kj2GeQDAIIPk6hcqCUElyYHdOs?=
 =?us-ascii?Q?MflsOXvuRM2TPWpgd7oHItG/kMOFalmyobzLqnbKrObq4bgCilGNETce1Tws?=
 =?us-ascii?Q?e1wykpBNQ7nB2CBLPCQsYQEOTsA76nxmpSsfh5LXUChs81zShxBsxJYcl/hr?=
 =?us-ascii?Q?8M4abBdEXI8mBfrvkQPuJKYCplHRygGPR9wx2+e+dY6cWGCopSYH0hGfdSIH?=
 =?us-ascii?Q?YfFL+xcMIJiImoRLqujaUutQpCAuhUTXU4PJ/Iwo/rMirVdzpuiZMh6JptWb?=
 =?us-ascii?Q?rF7Fn6iwrjpOOS6r4IM3SL2TUQeMWv4HVUVHIPmMNFiDFe2POhEEIOxuphj1?=
 =?us-ascii?Q?Kvy5AMCMkxYqgBZDwk2Z/hNJhkWLep6SVjYnqzr2eWLj9RpKna4D?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4989d545-c067-4f7e-7fe6-08df60ec60be
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:00:46.4381 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NqHNrBmIQYWmIYxRMz7S3bh1e7dRmdgcv+5FUcihvO5Oip1gIBVSVMUnJK1mh16xttX9ZVyukSja0zcOwecPsVzHdr33F+jEQidb4L2Nx1KfnnH5mFgPmyh0YT8meyrU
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RZ/G3E Soc has 2 LCD controller (LCDC), contain a Frame Compression
Processor (FCPVD), a Video Signal Processor (VSPD), Video Signal
Processor (VSPD), and Display Unit (DU).

 - LCDC0 supports DSI and LVDS (single or dual-channel) outputs.
 - LCDC1 supports DSI, LVDS (single-channel), and RGB outputs.

Add new SoC-specific compatible string 'renesas,r9a09g047-du'.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - No changes.

v10->v11:
 - No changes.

v9->v10:
 - Collected Krzysztof's tag.

v8->v9:
 - Step back to v5 + added refusal of port3 for others SoCs.
 - Adjusted order and ports description.
   [v5] https://patchwork.kernel.org/project/linux-renesas-soc/patch/ca022fdbba5236c36e0cb3095db4c31e8e0cb1b8.1770996493.git.tommaso.merciai.xr@bp.renesas.com/

v7->v8:
 - Rebased on top of RZ/G3L du support [1]
 - Modelled using ports/port instead of port/ep.
   [1] https://lore.kernel.org/all/20260826174854.199139-1-biju.das.jz@bp.renesas.com/
 - Improved commit msg and commit body.

v6->v7:
 - Rebased on top of [1]
   [1] https://lore.kernel.org/all/20260429170012.366537-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
 - Use single DRM device aggregating both DU instances (1 DU dt node),
   modelling single port for each DU0, DU1 and multiple endpoints for
   outputs.

v5->v6:
 - Extend patternProperties from "^port@[0-1]$" to "^port@[0-3]$" and
   explicitly disable port@2 and port@3 for existing SoCs that do not expose
   them.
 - Reworked ports numbering + improved/fixed ports descriptions in the
   bindings documentation.
 - Improved commit body.

v4->v5:
 - Dropped renesas,id property and updated bindings
   accordingly.

v2->v3:
 - No changes.

v1->v2:
 - Use single compatible string instead of multiple compatible strings
   for the two DU instances, leveraging a 'renesas,id' property to
   differentiate between DU0 and DU1.
 - Updated commit message accordingly.

 .../bindings/display/renesas,rzg2l-du.yaml    | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml b/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
index 5c9b15a09dee..14315b2898e1 100644
--- a/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
+++ b/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
@@ -21,6 +21,7 @@ properties:
           - renesas,r9a07g043u-du # RZ/G2UL
           - renesas,r9a07g044-du # RZ/G2{L,LC}
           - renesas,r9a08g046-du # RZ/G3L
+          - renesas,r9a09g047-du # RZ/G3E
           - renesas,r9a09g057-du # RZ/V2H(P)
           - renesas,r9a09g077-du # RZ/T2H
       - items:
@@ -66,7 +67,7 @@ properties:
       model-dependent. Each port shall have a single endpoint.
 
     patternProperties:
-      "^port@[0-2]$":
+      "^port@[0-3]$":
         $ref: /schemas/graph.yaml#/properties/port
         unevaluatedProperties: false
 
@@ -110,6 +111,7 @@ allOf:
               description: DPI
             port@1: false
             port@2: false
+            port@3: false
 
           required:
             - port@0
@@ -127,6 +129,7 @@ allOf:
             port@1:
               description: DPI
             port@2: false
+            port@3: false
 
           required:
             - port@0
@@ -146,11 +149,33 @@ allOf:
               description: DPI
             port@2:
               description: LVDS
+            port@3: false
 
           required:
             - port@0
             - port@1
             - port@2
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a09g047-du
+    then:
+      properties:
+        ports:
+          properties:
+            port@0:
+              description: DSI
+            port@1:
+              description: DPAD
+            port@2:
+              description: LVDS 0
+            port@3:
+              description: LVDS 1
+
+          required:
+            - port@0
+            - port@3
   - if:
       properties:
         compatible:
@@ -164,6 +189,7 @@ allOf:
               description: DSI
             port@1: false
             port@2: false
+            port@3: false
 
           required:
             - port@0
-- 
2.54.0

