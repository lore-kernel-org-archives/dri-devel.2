Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522A6606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IsKWV6Xf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B00D1135E5;
	Fri, 18 Dec 2026 11:32:01 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011065.outbound.protection.outlook.com [52.101.125.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB2E410E623
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:31:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L1HKCwrhDu681c0OKTg0eaHvjA4zT4eY/hlEqPym3D+t7uBKepkMUPdApfQuXv+Moy1ZcGSk/+2O52LEtuzluN8eeiyq/QYRlgwx4YS3s3QnRDRF5kyYwafLmOwPp5KS+m2ef5oGlMTk/9RQ/w3eFSLCQBkN/Xpu1J2xTMh5iU9iGzfNJK5lcM0LVYgqwYpZyGbzMzbtMIHdMJyLz94BR70qETOwQ9PSfX8kEYPfADxhbn8p6Iyt0BmlxSWoT9zi5op2cWGS/NLth39JU79UZrsV/s0nGoFJFMJx8PCBtYJfxrID/5Nl0h7A5qWTU1958jLECZ1UmONIGFm2eXKA8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yLPlwOGVxU0LCg07wi0wI34NiYTqe5vF+5Utf4KBNEs=;
 b=r4MUSrrKxwsrAUJeew57/XWKCMFfXU3ZymKsM/EbptSNMt9gUhrWMzo7Og+atXxf8d4j5lCWMAAxJG9cZWrL5anWESNtgTp5tcwRJEiUMGrwk9UGTpf0Pazf6R9BoE5FgWoYfNJW4aK4wAURA/Ib9mTK6S1ZvcvgtnRXGBqtXjkT8m9XEHskvWs8z1GsHbJ8/WbEtL6V+qoSRoSbBLTe48KjNWMu0QKl0BPB4znuO1lp68kkcMT1GztcB00Kpv0VmXKR5R2md4pbgfSK1HiOeJTiZ7LiNNnUU7tq+DR7Vu9057Phc0yspJK0fwG8PNF1gUK1LUlgd5CyF6L+WkjMRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yLPlwOGVxU0LCg07wi0wI34NiYTqe5vF+5Utf4KBNEs=;
 b=IsKWV6Xf2Wc1PkhCHeIJ2KVMicV6tKllToC2x59QtUN/tTO6A/POa4HwsNlCG+pdfaqB+nQtVDop/RmkA5SpylASrzFb2mCcG9PI21VHJ7/R2jKXJVSFIM1XMLHjBlnbS/olfRU7Gh0c254dlvOuIcDv/dWYCMpuoProBEhtAUM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OS3PR01MB7238.jpnprd01.prod.outlook.com
 (2603:1096:604:11f::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:31:49 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:31:49 +0000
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
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v11 03/13] dt-bindings: display: renesas,
 rzg2l-du: Add support for RZ/G3E SoC
Date: Fri, 18 Dec 2026 12:30:17 +0100
Message-ID: <2dbbec28da45fef4732caf0c0de4786e9873cff4.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OS3PR01MB7238:EE_
X-MS-Office365-Filtering-Correlation-Id: 924d0089-727a-470e-8473-08df5cfa816a
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|52116014|366016|23010399003|11063799006|5023799004|10067099003|260925022911599003|260925021911599003|260925021311599003|261009223027099003|56012099006|3023799007|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|6133799003|18002099003|22082099003|38350700014;
X-Microsoft-Antispam-Message-Info: p6dXGvhBM+eSjnjApFaY7IXZTO1l7XpzUxEbBqVG2s7jQJxTUyAaw6+TAKLrbFaCYt5oJNL1yWpArp3OCD83Mj03rieHhADppHQVmKzscx3GLoFWoUZEYR5EyySlZKVsx0F8aX6Ij8DSrcPk3KAxyWKbERwoJMqBbWhuJAU1BzrJR0sLbczriAPVddhVebujYN7x62Ye0mVjH0LEweNSF31PPBCgp0SpahT6PlIHEbvs0yuVPRtI8ff3LQarpYkVyS6kgSIV8n9hX0+aIyReO2fLCEEkeKwk4kOSbTyHOsM26b5KaYy70DjTGGdHFzAXE2X5mzv5jFJwZkYiEiNBwFkMkQpTg4gSZRTK7MsWMakrtJLo9ElYZl/V4ESZLw6vsBAE7oIvLYi3pJMO6wTKCBxpSshjuhwBX6A7NYgJwo/xjv76EJ0sAKSDlrQyLswmvcpkP9QbD9o1vowt4IalH9XYJ9r1bwf5zE2mpqbuYx/iOydvq5nRnfTLW60HABiZVzSnoMpCChRfyDcY9cflLn8D2P3k1sCVgGUyuq1yNNpoqBWWwOAjWtIfSpUKUvs7LvIeeFgK8Fs/AkShuL8LmtfE07EHPk+8UvkVlIV9pdRch7ICUS7BDrFIMlSNdZxdAHpbOdusqVhCIZNoWlt2V6p/w8kQZ8VDZpbH/qPNNww=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(52116014)(366016)(23010399003)(11063799006)(5023799004)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261009223027099003)(56012099006)(3023799007)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(6133799003)(18002099003)(22082099003)(38350700014);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?D7f5glVPo2oOkLDwiLPEhJTd5n6g2QiZf79xjsRBwl2p6NxYGTb3GwbJQdlJ?=
 =?us-ascii?Q?FkaROZwOddJMAgaYhNTDPp3ZSGchzC7hkxny2djxtOtmtMR9Yoxq2tptgShP?=
 =?us-ascii?Q?3Mv5ooXWe1mO8PPvzr7tENl5rQ12qPhpBeIaFsMmGmoO77kDaKg0Zq5Z/Cgt?=
 =?us-ascii?Q?rrHdfAgkvltIcEHL3dj/B55Xbb6qdjBVygkMZqm95peyMaI/Eon+D6DpQjxx?=
 =?us-ascii?Q?ho0znyvWdPL+JI16LZersleOj2oDXtTA38i9p5atwriU2VkT/p9vV0RtQGmS?=
 =?us-ascii?Q?JOzqoX0yV1WbhWmmlknKt5VSiuGCM1XdzGsUOrqB0A/T9h7ZRg1AUOwADZTC?=
 =?us-ascii?Q?x+17LPCBum/DdTAbqBB/JB9DvqSG+4bCgT0F4D0JdQ/2NpjHqM7M2pNOuFGL?=
 =?us-ascii?Q?RxAFNn8n6WQO6Ut1wwGVVg2i2PRnEDA5b/XjCBcC9hUvji0KTJzILDp8ZyVG?=
 =?us-ascii?Q?yq1Ne+QI+8Air8Tx2JY3sXGMPIw9xLQANsSX5LbOd+LCR4f4fok723V/8RZC?=
 =?us-ascii?Q?FTWt4LenFKWLHfLopLrFwWXHLUu4xegn98rW7U91Eg9m4+m0rCqMfFM/Zyxh?=
 =?us-ascii?Q?ur7d6PBtRD1sfT//vA6kLI13gQJVb2QXCugOfD9q9Z8PXcNDzIjksmuoauXj?=
 =?us-ascii?Q?0Jxvf2eeotb3nplgG4P7zNRm/erm7yHp0bXgPV2W42WkZTPrGLuo09grwgeT?=
 =?us-ascii?Q?tHgKZhCEdKf0uCGd04b+AUOhAaE2Fs3gG9gB2M+V+g8m/GyM3fQjbnMAW+42?=
 =?us-ascii?Q?Aphw6pzC6m64wmEVwihg9QvuuT3jYPSBhGucIBqJqpCBGzkfhNj5hiyxp2VO?=
 =?us-ascii?Q?j3H+bt7sM7orAnnr77oWypWnhtsoZAjiU2BzYVw0s2fLIfbrXrhaSuPzHfBA?=
 =?us-ascii?Q?oGYKuxO5ZLF8+EgjPOT7X1/DdP/AXw15v3a4FHwPmCkHAQxoZB4haWUJxmiX?=
 =?us-ascii?Q?NVGloPH+9xXa6MfbQP9RPGsdDAtCwTIMFUXyV34flsI64BdUGfCHGvEKnFWu?=
 =?us-ascii?Q?s0SAVSdzvqUjdbiDcNn2ptPLxvc1H00e38LOktY9qvVGRDg/eL/QtN9pR7p4?=
 =?us-ascii?Q?64gzZ09aSnatihyHK5CNp9S2cMfSwBrFSp/+c7RZhmzNw+KfRB4AUgdZTLtZ?=
 =?us-ascii?Q?pgDmow5/DxbnL2UlurKAxoKqZZOA2AZxFdmyiyWTnaoxv/xNOFuhx/byUVAd?=
 =?us-ascii?Q?rqPhCI6NFqVgUT6ToxyT63mGbbIvbTcJycvX+nNPPdDOenYH1iYkf6UhgcK2?=
 =?us-ascii?Q?Vjf0KmCE7M8Vq5qkki+pLfM+dZ3S5r7SUP8I9lfQQclU0cgK9xiUuyo8rz1G?=
 =?us-ascii?Q?U9aadenZ8LPeb/9r7h6xfdnu/yTC1pioAFvmuVX7EIlVysNy2dS4Uu7gMvgX?=
 =?us-ascii?Q?r+5GpqaK1FYvdgjmw5Sap4XtGp0relnkp4OzPQ99oYqz4DF5SAQs+WB7Y6oh?=
 =?us-ascii?Q?Rwhj9W2jEAKv2QmcFBb9ShQsoORGk4elXXvVuK1oMfrodf+H8Cw9e/P1zPqt?=
 =?us-ascii?Q?RCcBLxQrQWxUhK7EcTd/fEDsx+/py7wLFV/fpTw71UKtLIDT5jyC3FlnMuhK?=
 =?us-ascii?Q?Si71WdBEzrBjaXcpT2N1VfepOLJN2UHv47NE3qenAQrpmZseGeYO6ZUWimMo?=
 =?us-ascii?Q?KqTWxc0bwVwdRWQyV9ri+U4zc3IlfTUILUNN7dAq3fG7xGk6B4hoVW2mMGYW?=
 =?us-ascii?Q?eo8Apx0ley0gMSbjQU7pigXFkvOetvtGNDOdfwHrx6OLzjlteBbHC5YLkrQX?=
 =?us-ascii?Q?nf2R2OuNCG6BHSMr/LcSsd02mPvFBY7o1TAUwu9S2v6NsEq51jQL?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 924d0089-727a-470e-8473-08df5cfa816a
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:31:49.5537 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K74R0LS5dJ3rUikekvq3+piAMVHqytff5/VZ6d5rzehgctwEtBm8OvQr6l0bjK6DGZu3OHtvYqZfkFCEvwfRkGl/ikeFzgu+JUviZ+GiodSEQ8uiA/OBIUKV3j66cj/0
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

