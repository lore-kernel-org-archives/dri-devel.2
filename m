Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A71606A68C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Wl6Kc6/0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C71371135EF;
	Fri, 18 Dec 2026 11:32:26 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010013.outbound.protection.outlook.com [52.101.229.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37CA51135EE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K+XPB7o/MevXpwgc21wDrZJvQ+Z5aB/bM/VDxaERVtRau9IAt4zUSgip3gKUBp6rwxysIFSNsBMkjEvSLSrD5leQi17X1gDfANxhfTxn5MGL/HQ8QT2sRuKNLkM68FxzbEK3YiXyvCDPmm2CQgrFgyYtAnNqzYBJEktB0OSvlg4THGnTacY1OgOylLXhvgchPK6PeO6UL/QI40MxhTKozCTbb6tNy/MyqqaRji4V+DFvqRc3A8s2aWdjEh6dCbkCXlFmf7w4PiJLh3fldMTGwlX8aESX84pTD+D8FWXwwvmYYTO20cpj9tLai4KAu4gtmqX4e7rgiFZcgzoyFammpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vbgYnQ0i5f9tXjaIsA0KWOtT6I24wPIPGdw6xkBVQdM=;
 b=bGzaAeuCWEwVGp+o81tgJixH2XgII0EjHd/dabDEaQGWqjKJo1A3UMwmeNH25VpcxFy1eFpCGAg3X6JLgp+clvixlZQZX+mY4doiz8TiMXfRDMThuD8eeI/I70unlDrhtMNoAehtNCmz1pq6Pz6mBlNF1QNFInewRZMeSAVjyEPmnLekDlcdjJVYmtLWoYlHdUiqy/QK9TzH0PGUn768cFBec7X/9mel+iy3d23yA9EYzYxDZz0sh+zZFKFmdlRPIYElfI5T1FV8nrgQ50Aty5EXMnfX/qofrfllTcOh+UgaFc+mvfTXCfy5gP1QnIMI4zaJWfRhJaCdS0Oogl2chg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vbgYnQ0i5f9tXjaIsA0KWOtT6I24wPIPGdw6xkBVQdM=;
 b=Wl6Kc6/0bWDneMmZ0R9jiKGIABpbBrLjOD8H9g4yfvpzuf889/yQO/VxEzapjaGxi3u2NEWx6NtPZmDkblx8C0idXjKGT84aYCAigo/AexHCxQ/76Pecfw4GzDi6LTccVVGe/XvtgpRvvqFtREbbjlz3mZV0RFRVgZQ07zuFK/g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:15 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:15 +0000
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
Subject: [PATCH v11 07/13] drm: renesas: rz-du: Make the CRTC index relative
 to the DRM device
Date: Fri, 18 Dec 2026 12:30:21 +0100
Message-ID: <73bd28c65b408c1cd1c4b0fcfebaf0a9f42bc339.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9affd476-ec00-4c1a-85d7-08df5cfa90b8
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: cJyMKOfP1WVmwBgdnB5LwRxt3jkh6LZQFt8CwE7u2kf3Y/pZJgj/jOLNJobKtBpJnWmjs6pHNCg5+k4bKzITOt6OeU74c2SrqktygtQKnQ+9xMIbknkAzcX9UEuhe6wYBXa2j4JHeOoUmjFZHP/7mk5ypr+9Dn3ChHEZvjJOVZFQJ+Kw+i8+KmJRamaf7/j8y0d6UaCrL1etw2nlgrsCBNSZ0VxFsUv53w1UHOyi/jYxLj2gHgY58ZFfrsIqj1HalvFbpXIujW724tAtZGGDXNIGvKYfyRECSLoD69SAP/KTto5ESdGFs0CXsJ4nD/FODSab6+7Hp5cOKaMAVYkY9YPlBk5e7dAHzDnxIpfuGeAtD8syYYJZuXZcUGBHn3LsJ9vFzAYvz+Au/cfcIzfHU9l6k8qBP53E7vQExYfijFWl+G/ZOoeI/knKxDfwfY+XqFhWPZYyraqWJRS1CkwzBmiKk2CaAve3TH2EyzggwNc4Nc1nhQy2xKDgdhc8XuqEOBFc9Ym2j9rLi3uTHz5ajYrcSPyZ04jpYZ8StBzQos+jp5RVronoDvSP9PFiP9PhXuA0bJdFWIlCjiMTqIsDdvI//6NVsDlkix/aj+iUB4dTBsX3dzzwPzwlvOUeS4FIqq5kdje/ezbE4EirBwsGdqV7gmC3k5IbN7wJ4R9udKdk0SQPeXN/GIoS8GOjqlnwRiFAKV8JawaOk+pqUQtAq9nwusLbK1znzhOJkQbVNqo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HhfR+pfsJ8aUg6rM7OvqgwQlQRSyTvB+CCu76iL8X6c2Sw9H9rDf86do4EVh?=
 =?us-ascii?Q?e7ojO2piyaFGxZM0lH8iaPt9jg/gS/4W5wg90B1BcituRUQXU1Cd70l2TztZ?=
 =?us-ascii?Q?le9FC3vNHbUojJMdZn60YMngk36sPN3lJ8CkFrLefhu44qiOfDSRPqqngiq/?=
 =?us-ascii?Q?W5wj6I0UG3TvI7FwthxZ4OkSE9sPlm/+H6vAVGPpnqA6uFPFCncZK98hhP2n?=
 =?us-ascii?Q?WqZX2kN2rQkEuB4F4c0doJH3k/gbnYgXhb/PhPoPHQFBa+11mPDu8dm1/LQu?=
 =?us-ascii?Q?m4B4IezHefJd5qGOwCQ9AL/fT5rn1CqVhOcHN9Fjnaj+X3YeXAWWpsmJQMQN?=
 =?us-ascii?Q?9ZHZKrnHDKM7FxdPKsfD2nHnnD1yCGzNJugnK5g1ymSUh7nOL0PjdQc1RyIW?=
 =?us-ascii?Q?oF0/SAwD7qrowsGupVccxe4OXS+c7XbcUfEodj8JljeEz4Q9NLHEggSJmrPQ?=
 =?us-ascii?Q?uSd2a7wBhxq4hqscohHTDDnATw0rIAWjfSuy+rjYtBjJEsOVPBS0/+fxIL7Z?=
 =?us-ascii?Q?dHBgpX9MVPMEbWIXoZ+sl2ApV/2cOXFLHwe0nbN6KHFnO+1KB81Gt8ub4vqu?=
 =?us-ascii?Q?FgxKcDuzY/oxQL9jocZLnn8qJJSQHIqTcbtC5JqkYFksBMMoaufS2doiUq3j?=
 =?us-ascii?Q?Ds/RaOJhjovaTLlgDLKrcZ5D6nBCQLdObaz2X6ijtvGfew8PoH6YILcUHJ59?=
 =?us-ascii?Q?HxW9qvH167geiKRaWljwH/vKEaMbYyYH8EXhD5cW4Cfqo7VleDoxBaSeyjkq?=
 =?us-ascii?Q?yYpFaFKBd9twDN2KplETcUDty8yiMd7WBDD4guHRtdfVCFFGqeF/AUmCP84K?=
 =?us-ascii?Q?sFaUd5mMIqpMQ6vzCsJplukdKRtY0+QV/9j2BE2JWNu5fniZaILCkVu3XK5m?=
 =?us-ascii?Q?wTuy2lvG1gk3o6uvW5vFtA69SZrKkM7/TGfKEDmn2gwPVxUIm5x6Y9hdarD7?=
 =?us-ascii?Q?3nAnX0dgb1d+KBkZH2eu2cH01eTJcziv5bXUS7lnq2ve0rhFGt0+D06j5E1j?=
 =?us-ascii?Q?A/YO/9LXqbkD1Qw2Pm7UgMWYtnJT2+/k5SupHryP3exclyawjAIewr/kJtl4?=
 =?us-ascii?Q?CMTxjtLRVWkgQVIQUoLeo6vwYNM83Cc/gXS0sctapjH5EbTp4xNjnisQSHGH?=
 =?us-ascii?Q?+EhmyF6YP9/NFLjKHbWRb/3bEgpKjauzwLWKpjLEBtlhFIYUpN3KHIJLvauC?=
 =?us-ascii?Q?ZSFYbxm0VuwYsnwOfWwHuSAWXEiPDo6fCu6xHjV9V7YGFV4if0dbxM0jobU8?=
 =?us-ascii?Q?n0jlonYYANQNkcaLzITXGYRm077aW7/bJxiM9MfdcJTg7jY53mxz7bcqTO+o?=
 =?us-ascii?Q?ZvjaUKVglD2PqH6dHIIsX9I1/ozey48i9mwOQHmrMURqnVHrf3Cbj8Vh3OFF?=
 =?us-ascii?Q?Y06BiNc11HJDYJFv5kwVvRXuuxIJK3GNU356lOtue3Yryb8btUwAsvdrmxGq?=
 =?us-ascii?Q?nV1+F5c/DhkkT1gn5WN+XcnV7WTdEexZUvKgKxyKdt0oj0pMHE81N50PhVQC?=
 =?us-ascii?Q?OI/cUMlNWrF0e11ZEEVWiPZjvE4Amn7DJ1oS20w3kH4z6dFylFSZLBwzxf5u?=
 =?us-ascii?Q?ulIFOWnEYz+hkiQWYztLZv6LRc8teqjHCuhN0njQdZ4DQIOug03zctoaqpKf?=
 =?us-ascii?Q?LAvMnLlmeg5J9pfnZAmYENbYpz26lzDi1212ldpq6PdMoogbc0SQD/keV42K?=
 =?us-ascii?Q?JGl5jViC2c2/75gmVGLiGSLDAcUeP9TOWtGaIxmorUJbiCk+Nml7u6zUiDPl?=
 =?us-ascii?Q?66I+QoKOQnMeHXed0qTVvYzAfXtf7NgZEcIKHofFIqyRJ4DPJQlo?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9affd476-ec00-4c1a-85d7-08df5cfa90b8
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:15.2485 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zqbm+qOIFgAaInloSpVElZCfVdu24wQxrvOZ1CZj7aXHnbtODnBO6ykX7+3dc2JCXgWihzVy2geTzQElLf1PUK+K15ftVDED7TuSVVIfBShQ5a50qQh2crShIMu+5gg/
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

The possible_crtcs masks of planes and encoders hold CRTC indices within
the DRM device, but rzg2l_du_vsps_init() and
rzg2l_du_modeset_init_finish() build them from the index of the CRTC
within the DU instance. The two only match while an instance owns the
whole DRM device.

In preparation for supporting RZ/G3E, where two instances share one,
record in each instance the index of its first CRTC and offset the masks
by it. The index is zero for instances that own their DRM device, so
their masks are unchanged.

No functional change intended.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v10->v11:
 - Use rcdu->index instead of renc->dev->index.

v9->v10:
 - No changes.

v8->v9:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h | 1 +
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
index 47ceaf892339..2952c9d7348b 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
@@ -70,6 +70,7 @@ struct rzg2l_du_device {
 	void __iomem *mmio;
 
 	struct drm_device *ddev;
+	unsigned int index;
 
 	struct rzg2l_du_crtc crtcs[RZG2L_DU_MAX_CRTCS];
 	unsigned int num_crtcs;
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index 67690a5926d8..ab99c17edf58 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -367,7 +367,7 @@ static int rzg2l_du_vsps_init(struct rzg2l_du_device *rcdu)
 		else
 			vsps[vsps_count++].np = args.np;
 
-		vsps[j].crtcs_mask |= BIT(i);
+		vsps[j].crtcs_mask |= BIT(rcdu->index + i);
 
 		/*
 		 * Store the VSP pointer and pipe index in the CRTC. If the
@@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *dev)
 		const struct rzg2l_du_output_routing *route =
 			&rcdu->info->routes[renc->output];
 
-		encoder->possible_crtcs = route->possible_outputs;
+		encoder->possible_crtcs = route->possible_outputs << rcdu->index;
 		encoder->possible_clones = (1 << num_encoders) - 1;
 	}
 
-- 
2.54.0

