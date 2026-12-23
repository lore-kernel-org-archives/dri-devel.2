Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B211606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WkYp70IQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B278D10F1D8;
	Wed, 23 Dec 2026 12:01:28 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazon11011070.outbound.protection.outlook.com [40.107.74.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F18B10F1D8
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K9Sjd1mcJ8zDY5XNOI82t8GrDWxqiVyl8dSQw9ty/VtpCSxFLNKcLc7jc21Ceu5NNw6iFMffJpFGPRYCDkbeP7vJl8YqRom78pPr7R2kC1pl45eMRlPCm6RgV0tya1TLxZAu8MItAh30gY5bjqZdZdfBXR+IjeRYpqmOsAgPS8qhGsn4k5f9nHW6OWX0LIFRkmsqWhJci/zJWJpg2WAW4q6oOGjY/Xd0Ex/p+at2/7t0LNKMUjStjLk/GYTDVo3SWInIR2UxQY9qI5QND9Bcdtc4166x8U2UJQdl1CIC94UrdCWKAmBXTjIfZojvC3RXZHquuHMWj0FCVXuVBoKDeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=labCmeV5hmz5zHKF6ONrQFALarsszT9jNFe2Jdpsd/M=;
 b=sjf+qZsxivDXmv9rfZat9JOdsoY+v2lPcngDuLg0ayFu1QpvkOWauw8VNnFqaepmnsPjaAz9WDlojaNk75txm9PEw7YOgiCSw1M5NYlqxZGPGflzRgS/76yoe4UhYqPOzj9KWOA7CAwRVOm1zzub/gOGfbVrkiaTwsqCtMRRxom01p8SMmvFTRPKnxAhKvh/L2v/N7HWGzpAgErSbd1TFwc0NWtIfOF8EixQ6HxQ8vClCvO3V2mbwRxyv1Y8hbCI5h6nJAwPvQy2zS7jMsum2tRhPJs+UvmmLJmddeRawSxKvQgbJh2g5FkGWnUILAfqWonjZw07aoZGP4nxiv2Yxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=labCmeV5hmz5zHKF6ONrQFALarsszT9jNFe2Jdpsd/M=;
 b=WkYp70IQeZMoFc9O5lPqNkWthRWFTWaWG1RksGq4k5iQeXLkm4N7xcoPzGbONWCJTC67Xd8mRzlythUeSCLRQPpolsEQCUjsoH0zwDQ7NA9/RqOuuETZ0g8Ij/BYU9K9ZkB/GpcCOJYnwJQoo37wp5Cm6mzgWV4nWO3lduuFMjA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:01:20 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:20 +0000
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
Subject: [PATCH v12 08/13] drm: renesas: rz-du: Share the encoder of an output
 driven by several DUs
Date: Wed, 23 Dec 2026 12:59:51 +0100
Message-ID: <f1df3d73975104d67650b8e052a9ec70c800e299.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 0a5aea1a-fb6c-4cbb-250d-08df60ec74f3
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|5023799004|3023799007|38350700014|22082099003|18002099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: guwBzn6c/R142s3qiMza8X74lZjtRl2xzwGkZdBmPPnoKr4ytj9laz+xuyEyBXlm4yEq/yw4Ki1q8qG2H9Qd2alQMDzc1Hp/dHyDwweBFAicaOo8RpRwFSumtw/1aXw0wzbkgHV0tY8ro74f3dCx+VIZDsJ6QoV/dJ1zqAS2u8DpDLXlIs2f08rzL+ymDMl+lxrpaRCSrnIITzlCwDPfm+wmeUAuf6NNbbqnl8OEACJDyYq164WnxVnl+D8cxpfDu5ahAG9yrZMXDsaaCQkcomxoaYU+9cf50r6jyBa75oApHT7NMin8mty1s3G4QUSpj02DFksEYSQd3R2oc9NIIu336/OtUidzmgTu2JVTlUo0eKFagVECe6/veka/znTOecfqk+CNPtc8J2osjMmYM5s8kDODaH+xsln3EUNLiwexESx827piF9GDwfb+Aw9Lf95mmpPUgcNU9NVtWYKFL4oyMjTUT68qHeRAwqJSeeTKj9e+mF9F2Dffl+YK2YxR1brTJBHrrn9rPh2rk6w0hRgJdCC4Sd0tf3hjD/USNy3+cx3aeGxN/on0QUt4KGkx7Hw5wXKGB6iplu76V451PEcHTjbniVnT+dvMlaTcTgKVm0NQuZRIbynXUxiu1FCrEF8w7GROmy2ZqUXExmcFMI9g+0Hcv4qP6yiVoFmYzZ2eQJBTDJ3YZvwSH4kvqINu8Af+hqUPFOjL2aeAes0SdROFRdQTNJya+V+MpjVJ5s4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(5023799004)(3023799007)(38350700014)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?L+iEkMTga+EkdgJAq7ctiIgPzyNUoj2en1e51+//d+9Mpm2LZiIfHbtRvmaj?=
 =?us-ascii?Q?E6NHVEodevCDsBG5asJmxtoMjWEk+Ojna+FmR/HLmXMFB7fCvByD4jv0naMJ?=
 =?us-ascii?Q?6Wq4wJRCx/NQMB0hRoby8tAF6914OPRZB0ECqLuth6oFm0Eaty9Q7n6GfoaE?=
 =?us-ascii?Q?u0d53gWXBBsCpyZeHVQcTwE7dwIHDw+EDB2C7AcCVRpZ4EO7ateKtg5EpVp/?=
 =?us-ascii?Q?kezUtcmNAxkQVfwkrNPsdwxqdg3uezWOoe0DePCJbL9HwUohVEB0eXsKraFU?=
 =?us-ascii?Q?QBLnHzHJNcJNZ3E4Ad3nWCd68/wrFDznpW6LfPbeL6oW6EXTgEdtNOiy2gY3?=
 =?us-ascii?Q?8OjRMMwTDINgc5tklTUJ6eNhXyOjayLqG/WX9zv6LkKcLgtfKLiBpjHDvVvV?=
 =?us-ascii?Q?yjpAgOny8isgxizbGs9Don44NV4V6dtZ4zDXkjI0ZU1Tq+jQ265GZAaan0xj?=
 =?us-ascii?Q?R0TtsBk08NT4qPQARPoaH2b6prRCsDfppOvm2/Rh0Ht4l2kK78G9gdvBUsMB?=
 =?us-ascii?Q?EychRxOHfznJVr40r3TQ805vhvMCNssnZJih+7rcYZlL/ZS0Ky9sBgtserF4?=
 =?us-ascii?Q?GEolgvqNDz9R4WPjIo9/+FF/GUc/6xnVDi6dGWbGeD9uHmnJ8UvnlAHxIOgc?=
 =?us-ascii?Q?ithbFAv97KZn0xtGgyg0U99v6raJwZOvceBsboVHRU5v1squCeihQwWV6BPg?=
 =?us-ascii?Q?YLwPHmBq3fD3GXgcKo6+TxuBBJMhuO11Cg9spnLNA9nSQAszafSdKAaXkWL6?=
 =?us-ascii?Q?10OiDyvvV5rEUhgHddYpoGjSTolp/mh2t+9kfJnuEnrjt+3WfqMlMxrn8vxd?=
 =?us-ascii?Q?qOO1iyhGepFPmf11UhNJVqbT0su5lpIoHU78PJlCYtmj43U3sLvUQvZgxasC?=
 =?us-ascii?Q?QP8E5PowyJgHBowpU/p4yA3OSuObBgGzXb/p2slWh6A4U0UYHECcpUrjWCe0?=
 =?us-ascii?Q?3HCmQOUTMkPZW+w2wH/yuTmEU7Sn05Yy75ZusPi7qtEJjJos4aJERo2neDmV?=
 =?us-ascii?Q?qjc3OQAvJEf/FR/BaL02+wsgDesHjelrMVfVU/lstkJHnmhYL7O8rw4Ggfjd?=
 =?us-ascii?Q?J5odrzT53yJ2XL9dH2vrwec1QT4T/8aps1Km6y1PwyaPl+3EjcD4N5VcMwGL?=
 =?us-ascii?Q?WCJQ2npu5mfsv8Wakzetf0Qj1400+MlUx/3pLfaRU5mr1TBJCxq3b0AVyO8K?=
 =?us-ascii?Q?0jledk2cSNTRL8ZPJiCzGI/nSg04p3a7zzlszHoxh6o4cxDmUVQWrMqECJ6t?=
 =?us-ascii?Q?NQCUhOlyvsOckkLII6jg0jDGr2IEGFuPgu3h4URKmVpIbkCTc9JmmwPfQZ6P?=
 =?us-ascii?Q?Z1XcHw4+gasDuGwHFEo9n9XDD+yTkLyKoK/EO7/W9eh+2AN3n96QxHI/CoJ1?=
 =?us-ascii?Q?OKNo5SrTtyRb6kELfLS+Ioa7DqLZck1saG1Dgy4ZgB4br9SSUDPds+Uj9Wii?=
 =?us-ascii?Q?bWq2n/8q5qBcW7MIp7hTWFDqPbLlmh2LzIR/xipJxCXsiA6HPQ57IQTsAqH5?=
 =?us-ascii?Q?QCT+hnQUz3RiFzS0tCWdoEsJAajnAiVTsuOsEpZ6zWEyFAVZ3GEWVadbD/Qi?=
 =?us-ascii?Q?LD9VdaubqGSEoPYVb2QkfayqUhGRblOkPvCVwFI/bKnV1h1Buq1L3IouQCj7?=
 =?us-ascii?Q?CaE2RGN5u+NoTGvuqah8VXd0BGZaK2q+y46MxR0Hwy5LrCZ9HADHneYCgjiG?=
 =?us-ascii?Q?Ul58lNVCSFwiFKQpslRnxVNNzR9vn5iyMQEtiJGX2lzi+aEODuTLX0TJCPkt?=
 =?us-ascii?Q?SRwPP+GxESh/kn/2dzgBGOVQ5IwA02sah6zXBisGTdDnO0LHAVET?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a5aea1a-fb6c-4cbb-250d-08df60ec74f3
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:20.3395 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9rzoldiEXg+PP/4/B7lj/VXlJ7FNII60fDS26kUEWGWpuUG6E4KKWiEmut0DX7qCIUjcbxqyCNYma8QlCu7jOc+PnNayaVm7tM8LiluPdOVlx2qySi3p+fOP2XcWyljx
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

On a SoC with several DU instances an output can be reachable from more
than one of them, but a drm_bridge can only be attached to one encoder.

In preparation for supporting RZ/G3E, where the DSI and the LVDS channel
1 are reachable from both instances, let the first instance create the
encoder and the others add their CRTC to its possible_crtcs mask, which
rzg2l_du_modeset_init_finish() then extends rather than overwrites.

Without this the second drm_bridge_attach() fails with -EBUSY, leaving
behind the encoder allocated just before it.

SoCs with a single instance are unaffected, as no encoder is ever
already attached.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - Improved comment, documenting that bridge->dev and bridge->encoder
   stay valid until the DRM device is released.
 - Use rcdu->index instead of renc->dev->index.

v9->v10:
 - No changes.

v8->v9:
 - New patch

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c | 14 ++++++++++++++
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c     |  2 +-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
index 9bbeea9403d2..e147db784785 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
@@ -129,6 +129,20 @@ int rzg2l_du_encoder_init(struct rzg2l_du_device  *rcdu,
 			return -EPROBE_DEFER;
 	}
 
+	/*
+	 * A bridge can only be attached to one encoder. If another DU instance
+	 * has already attached it, add this instance's CRTC to that encoder and
+	 * reuse its connector. bridge->dev and bridge->encoder are set by
+	 * drm_bridge_attach() and stay valid until the DRM device is released.
+	 */
+	if (bridge->dev == rcdu->ddev && bridge->encoder) {
+		const struct rzg2l_du_output_routing *route =
+			&rcdu->info->routes[output];
+
+		bridge->encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
+		return 0;
+	}
+
 	dev_dbg(rcdu->dev, "initializing encoder %pOF for output %s\n",
 		enc_node, rzg2l_du_output_name(output));
 
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index ab99c17edf58..ec2b7eb6d3c0 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *dev)
 		const struct rzg2l_du_output_routing *route =
 			&rcdu->info->routes[renc->output];
 
-		encoder->possible_crtcs = route->possible_outputs << rcdu->index;
+		encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
 		encoder->possible_clones = (1 << num_encoders) - 1;
 	}
 
-- 
2.54.0

