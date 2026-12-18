Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01623606A6A4
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=lxuqJLeA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50C831135F6;
	Fri, 18 Dec 2026 11:32:58 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010039.outbound.protection.outlook.com [52.101.229.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F4DF1135E8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uRD+sMyLKlQVLtRiffqnhthJGAGG5aqZOAyDm1fylyqgo1XcH4mC+eDASIjujci3GBew7CjXaDpXGzx4+Dqi/I9sqALyuMkRXqlpW2O3Ud3AYGfcvu9D22qOQnjm67tlqLXq/k68lZtPyDbNadSDeAAQOZZxyBXJ68McECE+ltMLQTQKcrZMijQxU43K//ezxRoR+P0rSNR3wt4AL7VxYmZrrgbqd43h8GBE3z9jqGPiLTFGp/R0CYvEwo1RQ7NpW13GXtOq37b4wHH6InKGDQrEKPssdjDklatC8Jxsod4i2KvN9J4dLeCxLNM3Je6VgXT5Fcqq12+prxIjNUEIuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h0iksSiG9DwsemOX1DBXlYwXZjirHOqz7UU9H2JpuX8=;
 b=R8FAxIalkOMq68RZdUUCbp9BzjxRElgIIagL5f0zPy/nnberHXgPEcQbyiJSPxRdzDAIeW7VZhofI+bQAoIqvfXo0uJ58ZWqZ45H8dQv3EfFN3t6yJiac3GigQocg+7/hWG+vgCz9ImOnf8mW45kzPDnu4XQSMF46oXecLgAIZgh+U0GnBGDKhYylx2Ve+nfNXb2/8NPCfSb8dBCPDzqloR5rWdvh9PKch1fvbR7q3XxU5TMg46wnkIhjwQGLenzx3qP+n3a0xQ1UHoRadzkFNQl8IGx+M+BUq0x4NrbdaC07pOapHtvpahF5D/0hq/2gGteZoAGjndJZTvnMgl6PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h0iksSiG9DwsemOX1DBXlYwXZjirHOqz7UU9H2JpuX8=;
 b=lxuqJLeAg++sjBjRLJLULlWYJrw1gZiUlmjBGqL840XAxuJhHyk19uKLdqmtm3eA3fg9KDal6Aw2DMPjlNvTeEB3GWy5gO1eqt6O9+myFVxk1FbaUHbCuYkH3JNa3zMw1kilxIz5AiN7DxERrGucxoLCiYufJbmieNN9MAWTilk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:47 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:47 +0000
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
Subject: [PATCH v11 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU
 support
Date: Fri, 18 Dec 2026 12:30:26 +0100
Message-ID: <6a92828d491a41055f5f8a1ca049a2c8ff8041f9.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: fe0a6ecc-a18d-4bcc-39a3-08df5cfaa41b
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|6133799003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Itg964h0FkWYJPvc/h43ueXIfd4dDxW+wdC/e21/y7ITia89iTFhsuEEeb2L012MYko+TbG53wQQ8n2tErKng/Zn7/biaj+3LyPODQpdBqS9m5p3sXP7VfYZbNCkhvozATKuB4vQKe0j9740ARvtmKCYt0WKedNhtT/SnL3I2sdxEAOmJf/PLaKMEyi/Hfg4u8UTaUyVbg2V84hQnndTCamhw2ASIIBrZCR0mw7CLdoj3XMGkXrbktmZ8jxgfW8giLEGByg792UnYYhUTafCzpMltrtA58dxxb4mkgaqTQ3ao7PcK34lj5y0eT+FUceRgUUzGqepz6VJVaDL50aoTdREPJLe7VSKTIJ0kgdqVL08A2xuXMYzhl93f6dya/uyUFEZtQf1od2y29XlYq4K9/O0cIOLYjTB7iQ1Woqba3MmyiD2IhzIan6XoWX3Ya16ewBYBbOwIcn6ISML4OlhILvnEFjOg1vfbKR40EkPrFQqfvuyz2sA/ezeBpFUwQQP+yZXjzVYEOmpwm7RaN95J8iadkPMQPALcnHRvfpGdzQnH6ajdmJoRH4V0zzl1t9q2+7MUcf3MMNaUZ3CgMNzmlLnaS9AxtwKzsjCemlE0va/bDhQCh0lomk10L0nxvLiyXJ1cRxnMtnAMAmLNHLeoKkM8DKX48g7GDEeZmmjlgY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(6133799003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MSus8LsMORKKuw678CjvYZQ14WFq9RISMqcUZZaJauTxpy0wI1Zc19gYVJae?=
 =?us-ascii?Q?ihkBziLImT0+GzuBI5ABuAZJuy7vEz6FhbimlAhWFjNz/kgawV/+JKTdZVBJ?=
 =?us-ascii?Q?/a47nnhFbCh1mwRM98LQR+/ziC8xMe1gNJQ0V5aJnEg8zP2S0HsXxX6LEyCT?=
 =?us-ascii?Q?PGlcZfqH+aK1ry8QP6x8caRqstiFj6Y6bi++LdNJDGOCkb2yqpIZXVhjQfCh?=
 =?us-ascii?Q?zjAEMz7thcFBFrQVQwn0XAZZMK8X/arElFvKGphnwCYxz/jwLdK45LR5EC7/?=
 =?us-ascii?Q?PziV5hIOefCs5QadUcL6fm6d6jkbaCfWTPt8uXVLK3ByTwnKwXN42uiw7NkH?=
 =?us-ascii?Q?cN39x4F8Jiq6rKn1Dxsi9CW2W+Txs/3mB/nLrT4aNGuTOt2k/8x1c1wWyx7u?=
 =?us-ascii?Q?SkRLRbHifhtoqIDsePYeoZAVpSC7XZrINTS3Qp+b2bQ0tTRo5O9fbAurA7qB?=
 =?us-ascii?Q?e5MPAGE9ytlIEGCjLNnA2d/2nusfw0xvMeJRb8IaF/kXLQYvZI5uIEkV519J?=
 =?us-ascii?Q?j7etVO5nEyMfrZGFI4l9Zrz/BYGow2LhmqxyH9d5YqbnacPi+iolIDsJOmDt?=
 =?us-ascii?Q?MdX484KSjw/d9YbFyJXG7oErTRy3GGWAZ5qyeQmsspA8wXfctj/BAqzm74Z+?=
 =?us-ascii?Q?XCIIWCMBpp7ga8KQpMjff7EfGH4Zo5xRuRRNJv2i9BVA0wKwzz3CcYNPIBLm?=
 =?us-ascii?Q?RCeHHI80EuwGGLnSHeHo84A0TUv8RkRVz/nT5u9bEmnCHavBGWWEecg+/t8y?=
 =?us-ascii?Q?2OBbtxqacB7eoVsMtXczeVS0V3J4J5eMB3sH5kvk6moqVHzvQV4f2PeolIow?=
 =?us-ascii?Q?nRZculr8lLoG+dngdlCl9OZTg4eWtNkF91XfggQOmOk1EiVTZeFExgx2BvEl?=
 =?us-ascii?Q?Yy8ZD42CIgQfBT6pXJWwSJegXn3NTptgF5Xwazy57VPSwntHdj+f+20qY99i?=
 =?us-ascii?Q?vvi6pNaEMpVXIQ1AcVJ8g70syW/LZ4nCBvlomoeAunWvXAyPT38qdLQ+AYsD?=
 =?us-ascii?Q?8piGRa0CT82Wamv0tr2J6VXhhVqDxbxMRh8HLguNv29BnS69kBDYbVNmQrkf?=
 =?us-ascii?Q?6TD0KXK5cljPWENn0yNlaRSz9mmLn5kBX9NmBZyPQfBFBEZOLZcMdq4VSiR7?=
 =?us-ascii?Q?sr9T/hpleQgKueryUoY0t+D62mqJ5wDgX1dilThiutplmGh6HCUC5Ucc8Q1O?=
 =?us-ascii?Q?qRiDM40VqYEF35TYDmYND+5ISXmZY+IbuxYzH6WldVIhbFEpA53o5MyxXntm?=
 =?us-ascii?Q?ixCBVSYdoF7KbzBDd6wkPVb/K7Jun5oLtxeLDySkvijTx53VlX8Ig2lHFwV7?=
 =?us-ascii?Q?NSyyI5RQxmgT0UoLscEcdcWEnsRzA/AVZRvKSC1FkZw+Eh+uYz5c48ctnShE?=
 =?us-ascii?Q?Lk+J2KPJVz8K0rSTl/54Jz1LBGuKtT4DJYf2F5QoMfQwE8FZtUIyCgOOUDno?=
 =?us-ascii?Q?OblGeeYkZaF1wkFzx2bMmmU5/m1KJqP77Qj5bEypdSyg4MNRzcVUcznaCKGF?=
 =?us-ascii?Q?QQx7QPQwPeh+rBd8tb6fQZ4eChzI2kAtBObBX3VganjJJucaG5fZQawqyEKH?=
 =?us-ascii?Q?zBHBn27hR4Pj4CCIr03TlEjoOnRMjFDq6xIU/CKPo9x+YTCFl0Lhx+0f7boN?=
 =?us-ascii?Q?L2hhN5hEFgY0iaa9MbDCP8zb6t5150sq6mV0KtuQPcZPdwX/MEUTO7Kkn+Nx?=
 =?us-ascii?Q?RrYITpM86s2J7CRz7kPFL0It9CO0HJMsZ3OovlyRzqzZfoHzyLNOum7c/VZc?=
 =?us-ascii?Q?oRdP+XDB584J0mM13iL2E5HSlxHhIy+HmfsNIV0giL4kQyug7wKW?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe0a6ecc-a18d-4bcc-39a3-08df5cfaa41b
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:47.5607 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aQZhgwWSaHyQxtni6J/i2vIdLF/mFEFHSyTC9ZTYXcLnoWfjf2Ar6UXhHfILN58y1aKSwT5ini4uT7PtE9kfcEjlTGhFLgx27tnx8idztc2+P2driFZt3Zus4qTCDfoJ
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

The RZ/G3E (R9A09G047) has two DU instances which can both drive the
DSI encoder and channel 1 of the LVDS encoder. Expose them through a
single DRM device.

Request the LVDS duty cycle for the new LVDS channel 1 output as well.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v10->v11:
 - No changes.

v9->v10:
 - Dropped rzg2l_du_subsystem.c and the separate DU instance platform
   driver. All SoCs now go through the same probe path and the first
   available RZ/G3E DU instance acts as component master.
 - Split the driver preparation into separate patches.
 - Reworked commit body.

v8->v9:
 - Added newly architetture support creating an ad hoc component
   driver for RZ/G3E display subsystem that embed the 2 du instances
   into single drm device.

v7->v8:
 - Modelled using ports/port instead of port/ep.
 - Rebased on top of RZ/G3L du support [1]
   [1] https://lore.kernel.org/all/20260826174854.199139-1-biju.das.jz@bp.renesas.com/
 - Added mode_clock_min, mode_clock_max for parallel output.
 - Improved commit msg and commit body.

v6->v7:
 - Removed feature flag usage, rebased on top of T2H/N2H LCDC series [1]
   [1] https://patchwork.global.renesas.com/project/spl2-reviews/list/?series=694&state=%2A&archive=both
 - Reworked commit body as now outputs routing is based on endpoint id
   instead of port number.
 - Fixed rzg2l_du_r9a09g047_info instead of rzg2l_du_r9a09g047_du_info.
 - Added bump of RZG2L_DU_MAX_CRTCS and RZG2L_DU_MAX_VSPS to 2.

v5->v6:
 - Aligned ports numbering with the bindings changes.

v4->v5:
 - Fixed RG2L_DU_FEATURE_SMUX2_DSI_CLK to RZG2L_DU_FEATURE_SMUX2_DSI_CLK,
   update commit body accordingly.
 - Added features field documentation.

v3->v4:
 - No changes.

v2->v3:
 - No changes.

v1->v2:
 - Instead of using clk-provider API to select the right parent clock,
   based on the outputs. Just set the correct duty cycle based on the
   output, this reflects at CPG lvl to select the right parent.
 - Updated commit message accordingly.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c  | 29 ++++++++++++++++++-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h  |  3 +-
 .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.c  |  3 +-
 3 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
index 68f30aaf2f35..6b3fb2833d03 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
@@ -79,6 +79,31 @@ static const struct rzg2l_du_device_info rzg2l_du_r9a08g046_info = {
 	.mode_clock_max = 87000,
 };
 
+static const struct rzg2l_du_device_info rzg2l_du_r9a09g047_info = {
+	.channels_mask = BIT(0),
+	.routes = {
+		[RZG2L_DU_OUTPUT_DSI0] = {
+			.possible_outputs = BIT(0),
+			.port = 0,
+		},
+		[RZG2L_DU_OUTPUT_DPAD0] = {
+			.possible_outputs = BIT(0),
+			.port = 1,
+		},
+		[RZG2L_DU_OUTPUT_LVDS0] = {
+			.possible_outputs = BIT(0),
+			.port = 2,
+		},
+		[RZG2L_DU_OUTPUT_LVDS1] = {
+			.possible_outputs = BIT(0),
+			.port = 3,
+		},
+	},
+	.features = RZG2L_DU_FEATURE_COMPONENT,
+	.mode_clock_min = 5400,
+	.mode_clock_max = 87000,
+};
+
 static const struct rzg2l_du_device_info rzg2l_du_r9a09g057_info = {
 	.channels_mask = BIT(0),
 	.routes = {
@@ -106,6 +131,7 @@ static const struct of_device_id rzg2l_du_of_table[] = {
 	{ .compatible = "renesas,r9a07g043u-du", .data = &rzg2l_du_r9a07g043u_info },
 	{ .compatible = "renesas,r9a07g044-du", .data = &rzg2l_du_r9a07g044_info },
 	{ .compatible = "renesas,r9a08g046-du", .data = &rzg2l_du_r9a08g046_info },
+	{ .compatible = "renesas,r9a09g047-du", .data = &rzg2l_du_r9a09g047_info },
 	{ .compatible = "renesas,r9a09g057-du", .data = &rzg2l_du_r9a09g057_info },
 	{ .compatible = "renesas,r9a09g077-du", .data = &rzg2l_du_r9a09g077_info },
 	{ /* sentinel */ }
@@ -118,7 +144,8 @@ const char *rzg2l_du_output_name(enum rzg2l_du_output output)
 	static const char * const names[] = {
 		[RZG2L_DU_OUTPUT_DSI0] = "DSI0",
 		[RZG2L_DU_OUTPUT_DPAD0] = "DPAD0",
-		[RZG2L_DU_OUTPUT_LVDS0] = "LVDS0"
+		[RZG2L_DU_OUTPUT_LVDS0] = "LVDS0",
+		[RZG2L_DU_OUTPUT_LVDS1] = "LVDS1"
 	};
 
 	if (output >= ARRAY_SIZE(names))
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
index a53d96427c0b..0a44d3ee8b4c 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
@@ -27,6 +27,7 @@ enum rzg2l_du_output {
 	RZG2L_DU_OUTPUT_DSI0,
 	RZG2L_DU_OUTPUT_DPAD0,
 	RZG2L_DU_OUTPUT_LVDS0,
+	RZG2L_DU_OUTPUT_LVDS1,
 	RZG2L_DU_OUTPUT_MAX,
 };
 
@@ -35,7 +36,7 @@ enum rzg2l_du_output {
  * @possible_outputs: bitmask of possible outputs
  * @port: device tree port number corresponding to this output route
  *
- * The DU has 3 possible outputs (DPAD0, DSI0, LVDS0). Output routing data
+ * The DU has 4 possible outputs (DPAD0, DSI0, LVDS0/1). Output routing data
  * specify the valid SoC outputs, which CRTC can drive the output, and the type
  * of in-SoC encoder for the output.
  */
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
index e147db784785..320b1634e15c 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
@@ -81,7 +81,8 @@ static void rzg2l_du_encoder_atomic_mode_set(struct drm_encoder *encoder,
 	 * - LVDS path has DUTY H/L=4/3, 4/7 duty cycle.
 	 * - DSI/RGB path has symmetric 50% duty cycle.
 	 */
-	if (renc->output == RZG2L_DU_OUTPUT_LVDS0)
+	if (renc->output == RZG2L_DU_OUTPUT_LVDS0 ||
+	    renc->output == RZG2L_DU_OUTPUT_LVDS1)
 		clk_set_duty_cycle(clk_parent, 4, 7);
 	else
 		clk_set_duty_cycle(clk_parent, 1, 2);
-- 
2.54.0

