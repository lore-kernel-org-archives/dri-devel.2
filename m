Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E96606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Ub4im7Ma
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFC5310EA59;
	Fri, 18 Dec 2026 11:31:55 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011065.outbound.protection.outlook.com [52.101.125.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A124F10EA59
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:31:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YVRy7t3pX/3kJSXrny7XdCblDA+3+JNS0Tw8Nme2ehv4jXZqqjSo1gaxc/tTeFzFynBoSP1oBkOtVYy7YLZYfb61g08wjZuOqiW97nRO87clYlj5VgnenA4n+2eYYbwn8RnZPd1tJ16a85ZXSiHmogU04/PTWgwWwfqXjBb4YslycqggtZIo6/graqbNrQjRjqMjQi7CXQ/zf2zpjrqnTRHkU6F4hlOqrqmLT2XcWaN26llfYZ1+9KsBfj6OBwxa1nGmWwZEOUUN5xqAkS0SLs7t3rep1r7ZzZavWZ/iM2EaDBPYelHWzLwW3dosHg4AiOABhsLH0VnBEX8cfqSHww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h8Zu/0a1Ow2GX0kSJuVMoiXmzNgBlICggtuaHgD4Y+s=;
 b=LwfOGxLWZjZJFSIh8/JnzRePShimdhmkP/AzXMaofPv+9oMWeuCvdlQS8XOKzX/T7Yz7THN/uhZG9EotHqdfdJQc/Tq94TYIL/PLLut9hmiNMCIWOMgPb+rdTCo60p7QlWuSd/JT6kOaP+4kir9C8VvEGKwdMRWSgrhWKDB9CL3krpiJbTyZ3M6xmNMXJGJhx6Zbz6Z22Jk6t9LP2zro+5bd3WXRY7qQ36en/nJFrGQQOMOWlLi2qMwA1pWZEha1pQ4mx09eMV8HGaOJu5m7njCiEg3hwP6m18EmyBnfsQ9047+k/VAViPVllwFIJorbVVQtKr3/RPBeqrlAusCvlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h8Zu/0a1Ow2GX0kSJuVMoiXmzNgBlICggtuaHgD4Y+s=;
 b=Ub4im7MaGM3YJ2WockJZVdJHdw5ECX5EqmGFJMCis0QECgEJMC5BMWMczrFVtKry8IGalgVaUax3M3aRIqiDtaAVohyQrUoklLKPty0OEhor3htUwCPSemUR8nzUXJiyx+/TANnnW/CwqcqVoBvAsRHVZnfbtkK7SkCn6ZxoDLA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OS3PR01MB7238.jpnprd01.prod.outlook.com
 (2603:1096:604:11f::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:31:42 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:31:42 +0000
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
Subject: [PATCH v11 02/13] drm: renesas: rz-du: vsp: Fix error path of
 rzg2l_du_vsp_get_drm_plane()
Date: Fri, 18 Dec 2026 12:30:16 +0100
Message-ID: <adb7711c48f9c768f91b0d106ba37ea1ad4866a0.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: ac3b73d7-f65a-4dec-9180-08df5cfa7d68
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|52116014|366016|23010399003|11063799006|10067099003|261009223027099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|38350700014;
X-Microsoft-Antispam-Message-Info: 36o6IlO79hzFk98AYKDALEVMalY5lM17Z+o+zP3eFEpKlbBK4xMrsj8YXt0bQ3odZ3sxqWFe/1rNGhkUnVmYPLdawVybGQp9hjFF/BGe4XaYDTLvmd7LKlHRn2AukkmEtBg2GNv2GPZD7l7dqZ7apd4Wr6Blrt64ksVLEM32O/d58EysiNwWhy7BXNscnFuCDEqtlyEE2wOOTjGUO35EwEtwxwDvI1whvHgijdhH83dogRfJMKX/hfZzNsJFWBRPAwGJE0PtvAnrkY2C5hulNa5f15SLXkKFTlf1LB2fmR9ZsRKMCjaTTn7GX6U8s343IhZzIyXDFbeL/ohPQ1UPT5muFE6Ijx9TjSa4a+9ZIOYDNzFAQYbX2E7oSFGZ67vQ6T8/9aUvrmKZ+hT+u8tHKuJDjAcTHcfxqdM+Jj7LJqQk4N9p1Ghvg3Xx+ECJ7cm+yw/X7cfYuAsGETj0LzdfMunl0Ij6qZiyvna4zvV/XiD1hSBmMnqT2SWRXSfY0lOuizDXBgwQqSx01PEFzkumNZgKayKLV0o/VhCPtGDSUaATAPlQ2TwRFx7ZleDROqor3D3QK8qYlipoTpKjBEA5bm/vM4ENGa2iB1PFnmYZCigv/obkAJIDuHFZrmyN9cOWxJVv3n0Qc+LLZqz1Q7/sYTvYcmHlOpXhqJ5XNGATLC0x7hIpK66LC0sLFtqh9tP35I+dNOh/MQaQdj36oWHg63c7X7QI6fcAvl317i2UykA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(52116014)(366016)(23010399003)(11063799006)(10067099003)(261009223027099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(38350700014);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q6Lo0de13LR4+jDg3AZGxWT4A1hjxWFQ3YqPqLp/JCbHTBSb9uJt4ZGIWAZJ?=
 =?us-ascii?Q?FFdfGFU6SVrjdAEMCeGCIuNzEorusa1hMD4Gv46LgxdQjvE/GHC/fsm5VT3C?=
 =?us-ascii?Q?R86IKJhhdbzirI/l0MqYFZ2aTlZ0yUZQT2pfyYbNSWV8iNIsjp0CWd1NaB2q?=
 =?us-ascii?Q?tCGeYy5+a7AW28Zo7D4s7N4Rpt+7x+5XPw/fvfeCVUUkx1AyWPAyQraFKCGI?=
 =?us-ascii?Q?f7hW7x/ucSjJeSqUjn7BgqRsNg5GglnAmsTMI80Bo/i5at4/zhP671dVODr5?=
 =?us-ascii?Q?KGKUuhsLNtKKvDvvr3bU7YcsW1JYpi5kJhUVanSklJtu2vA7AAoaC0KAOjEf?=
 =?us-ascii?Q?gw6MhxiQRRNTk9/YDKf3lNNAUmZD5fWlwOhZWuRjdUvyf27UpRqCaZiU7mFM?=
 =?us-ascii?Q?XMqMiN7ADTJ2fangZS3deMRMsVTkZ/HT3F8wjxuRT0Ci+zA6Y9baeswbxFU2?=
 =?us-ascii?Q?v4RTG4NERkLFKTtySbF+uZOqI6cKdObwOZz5kufAomNBxorUkngIT76zc1lV?=
 =?us-ascii?Q?wZR/G21MUkrcxNveJCqe/Jk28IeWGoy5KjpN4ElkDR3+ZnlTQmkcHJAUuOgG?=
 =?us-ascii?Q?IC+mdZd62234bz8i+h4oZGKFdaQeTDrFy8bVBmn3tabrUQI9sdsMym15j96c?=
 =?us-ascii?Q?tbiRw3eW0yARMphgurbtO9Y4cKiPhMzrQnfksa+ib2Ug1JC3XQjYaaEHgNNs?=
 =?us-ascii?Q?XgDAmlnJbsSGNfgQEA8l6EMfFpad2E2klSPwmN4bbNDwiKzXv3nh+Ab4uStL?=
 =?us-ascii?Q?6U3jAavvv5XJAQSDGbXkFEEesOJ2/+xCGUdUgv7ofkhoQygCDZw0qRRPDbZC?=
 =?us-ascii?Q?wTbluvoAQSYv5xX2N5jmjwmCMcn+xWV1FQN8c0ryfko2KsrY0hqNwBf4xOWq?=
 =?us-ascii?Q?dHkxc5WjAHP+gX8nHIzh8lUgEIg66mJjL68S87d/nb0Zyo7pfkIT0IpXXpr6?=
 =?us-ascii?Q?OhrRO6m0Vs6PHAIkHobYFjM0Pd/h9LaFuwL5dGKPEYkrfBK1kf83vQl6ri++?=
 =?us-ascii?Q?x7aQmD59H7rVeKscxeRyn1hLfK66inAnWujwcRnNV0QaN6gHzBBXcU3ebs7f?=
 =?us-ascii?Q?kpRrzh78vvZPRKlh0AHgLQY8YE8C+s7HV7CgxD4QKImT5wyUiUMLyjChRhIq?=
 =?us-ascii?Q?+Uf9CKlXrCNctRW2DOVs7xPTsvykmHJyMDjcrYwhNJ6lEaPTH6Lb590tuo+O?=
 =?us-ascii?Q?mmWqts5HM2hP5emdq/zHD4emrHn/Cq/XkscMDZV0XPnByaIM4WeReDtgi9BN?=
 =?us-ascii?Q?xgSmSU2bDEnWr9hYiuSysIvf5kq1K0BmHZFs/RWgZuw6++wjqLBdgeCaG7ic?=
 =?us-ascii?Q?7ALVpZu3XAk6nP8l2suMYdvfjzBPHytKpI75gbLH7BZgBiQvdI09C5HL3iaF?=
 =?us-ascii?Q?zj2BkL2zusyFDYIdrpcxHTu/bmySIx8H/ByyRoFmX3deiDrcipVpS520nji5?=
 =?us-ascii?Q?eHsyv6AwQjx6AT+1femeezm07Uva+pll5JU4Ud4Z9OclE37RwdcKhdggsfdq?=
 =?us-ascii?Q?CGb5+VREi/JsWMuY19p+v9bzb+0lfKWVCL5Zjr6Z3+H0ObHsk1Zkc+CM3M6J?=
 =?us-ascii?Q?wfNceCFiGNG/dJGOxxkZJoRiC+Qc3UzpRUAgKitk5msxH14vi5blV8A8ybow?=
 =?us-ascii?Q?kPOtH9WBcRJaEVIPmtUkH6bkBQFJnp2x/OYN2zBq28csME0bJiR5Elwr5XiE?=
 =?us-ascii?Q?vIIJWPTPvESYq6m8YfYY2or8TU/zkJe4Vrt4YLFzByiMZ2Uw68N0FuqFNx0q?=
 =?us-ascii?Q?Zv0TDCNLbb31B6CMoxIh1np++s5ilicUhbd7KKb+KWPrpxG15svI?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac3b73d7-f65a-4dec-9180-08df5cfa7d68
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:31:42.8755 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V/AcqB+GN3y1bmUt6IWKegN6rPADw1IgbH4SkOxQZmuzg6iY6TWQN/yD9MU/8gln7VIjy8Na7ittvv3xk9mbytlGwfOrDnQ9rr0btCGXBN6JaGh4W2qDql6znEik5ki3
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

Fixes: 768e9e61b3b9 ("drm: renesas: Add RZ/G2L DU Support")
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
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

