Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2D1606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZVUkZkQw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EA631135E2;
	Fri, 18 Dec 2026 11:32:08 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazon11011011.outbound.protection.outlook.com [40.107.74.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 947FE10E623
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sqE+Iw4ZAjn8rei3T/XzOsouch9zpCtNXQqFOXqOYBA1uSnnKH2VNLrT/k5PC+a+7Fod1ewtDy5N66kqwdGu+S+jw3DRw/i7A4DVLq3YZxY54onfRWee5e0v2wrd9JdK9p5PQoqS4eqlzTDZ2eJzYcMrc2NR9ktFdWIuj7J8Qdz8eObORGzXV9OmLmW87LWNJJUrqx1+KErODJMNpQFRxv6gsdCnNsItlxjb5lmO42MehKAxOJmskwoplcGeGiPUiVrgSEgBcwonGC3s16pDfU0+LHQ39m/Crr80Ot4u3IT9II9uwOAijtokaOf6U6Ft6l9kmO6Z/8Qd1OIDGfrpPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Iq6qFYUM5y9qNSF70+5y/fpYBfHcJ92g1y0COLN3Gfs=;
 b=v7f8FpWS0f7pKiRbIUrMt3sK/27Fw7vyT5+Pb7Fjkl9lEHnA0kjW0TQxZogfNooaTsOFvXvVCmWJ6dwygO47T1BG0rZCLYu6qbDBRfOhDvb6ln4tM57q24VJUWCHoinEzJM6eiT8CAjAUjjsP5WVSom9ojv0QdMomp18rHfNp5JbKIh8jfuly6JLiROSUGxYgSdClbDgdhSsX8YM06bTG/gYYtGrNwSnw0GBjHzY97LCMA/A8grG/unJQ6+nE5cLgPhvI4bC0U5VS2C7XzuY35htFP0Ohh5udhuUO0Tyw9ZWFKLMFbTilHHpVNje8HzZ7DM1LlJta0buTu8Ow6FCHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Iq6qFYUM5y9qNSF70+5y/fpYBfHcJ92g1y0COLN3Gfs=;
 b=ZVUkZkQwE37FhTe0/GUYn7qPRkZPTN4hFKKaGK8RpXr0/9CYMctTEi92b10WJZvx4AzQI7v9PRHyRCfrcuSoXAP1Z3BcIhLaJIQuhkMn3zmojbvVGTXqWGGdSnFnZ7MBaJMXc7dv9muAzhDKeewpxmvTG3ONkikcifC3x6nA0r4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:31:56 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:31:56 +0000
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
Subject: [PATCH v11 04/13] drm: renesas: rz-du: vsp: Match the VSP when
 looking up the primary plane
Date: Fri, 18 Dec 2026 12:30:18 +0100
Message-ID: <6a3fe79161eb1967a18fa98d436a3b060e4f1386.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4c487d68-f067-401c-f317-08df5cfa853a
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 5MWYMBDpSz5iTWn3DBmcFKgivE1Kz9/3dFJpIebzDIbSessW5rkm5Q0qIndm+xzw+2+NG/QXsMLchsaiiVHTNPPfcmV+KrNg+hbHIZVJOdJzRQDmaN5pZCUvUEv7SpOF9cenS/CalMsc/rlzvih3+eRa0o+TJrTzcGbkTz+qNyQ6NqYtXxm3Lts2GYe2Vc56wL+H+UzZZHA/TifCjWsjvziUH3wmKELAao/HDNILb6Hs8SVV8xOh0qC5YjCIPy8kivmOKH+l1Cjda2z+196UuaiODF2z6R+UogdBun993MdvbrUXB4/7uLAXr4e6c4gCesVZukxhSCoW0swqfrhCqYKaNC82gvgSboJh3kIJyJyOfyDdsV6rSnaaZfwKpXyFTKG4u+Lyq8xFGPXm5hiyQsGLZXp/wzH8lQJokf4/R2bJtScTV181nAlcY549EG0UO5KOy+HOMebA/eo1PhgpuanmPRBdXG2OT761ZsV4d1iP383GkkL99H5HTbhFxRVaZqRj8QKu6c+xkY9q82wlVO9OHX+u06kT4JwTI+FCiHJzoAp+NldwLafq6+wpvEnUBveu/l+l5Q0IZYCceJr08NYdPVBoC2YNVqVUwcGbbjQiGGj0vC+osRX4vQH59j/tuVN1KQzDi0aXgHsBOhJkn7spj5xEIFLJKZKS9884uCTjQvoA773kbPmcREa2ZATpJ4jarBqwlCW9xK1+zPTrV8mLsaAcXgt8BtHSG3E6h3Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?O79tf43t6acm5HLWestFccPCoSKQKHKzVFvwZ/+Hs1wlh8NcEpr6P4qBIrxg?=
 =?us-ascii?Q?LnES8bWQKu88qCihIWt5AavC1Fw68hGNJSotyn/TlDGX1329zZUZFFtvbfYu?=
 =?us-ascii?Q?xZhehWlJ8+UzM6RlacvZUiObNiAcvSEDScEJii98kdXVe18lXvksDuuuxhp/?=
 =?us-ascii?Q?wQeKjSYksmpKoTpcQPI6Le+CCD9pvopigSc833KBkvi93R6cVMrYgv5Eos0i?=
 =?us-ascii?Q?QkohsB+30A5senwG0yx+t30tnzIptz1C3tbp7wHHG6Dm13DHC+MI7VbpjnBf?=
 =?us-ascii?Q?GD/xSasnidcLgmkqRjLt8TZZqfCpb8RIWbN7ZAh3bCe8qO0mI0zIuicWNfx4?=
 =?us-ascii?Q?dtur5hOsawwnAmRPFvySSfulRPUY5oOShU3qFDeZ8g9jOVDHATQvOlS4jwz9?=
 =?us-ascii?Q?oMZfNpP5aXW4Xp98krgbvNXA8So9JLtltbO5Q2FJr0MdBaQ6GBqaARLpZSZ9?=
 =?us-ascii?Q?SNXC5p+H0FSmLtTyNVLDpvLdYM+BlXU7V66RWnAWxjgK5wHmiLO/stYwnibG?=
 =?us-ascii?Q?lDbaVFE7jUhs0blQ+npZ2Fj26/FtsRfMw6T0Rm+qtOjwvO8dkOLHG92NZ+Ll?=
 =?us-ascii?Q?+VVGdrOGbGItw8e0PYiEnkCXOTxOn40unOJ/tDHmp4BivaKIcR/mRkwU85bX?=
 =?us-ascii?Q?duUxkbclvDKyUcLMs9kmF11EtxcvAIzcYNWaOWKlKEFEvJeRNkWQ0hZz0kK4?=
 =?us-ascii?Q?LnyvPFDJXQhTnRPIMUyDBw1lYeepRsOHI679i7m30fORuh3LBabq9k1QTF8T?=
 =?us-ascii?Q?q9r6cSCmi9sXwc+dtB7IbdZY9NpuwNf4pC8EMdERK84fgeH6o2T1/YzZTFRo?=
 =?us-ascii?Q?4LqmWFHhQIB+LY0gYNdpLV714O3ljrCI8so1hxWnZOVF6T6SSQlG92YBiPQQ?=
 =?us-ascii?Q?pGqiovVF98vG0h+RqguxnSyngAXl3Jm50A2+x7vhA7y89vlTNuTLgy/tczdO?=
 =?us-ascii?Q?nbQjMA/l0OmOz3tpMk/KZMMZ8glpSIJoEJVKa2L8H0C2VRd8YT0gKLR7ScJy?=
 =?us-ascii?Q?NJilc6D+h9PPcK4+yftLNSePbNcg7lnyr8viSw/IG5jJH7XXq0KmEyd6gp8A?=
 =?us-ascii?Q?BAIw5XuaXRhP8T3oY8zGcpVFpP3/vmL7X4tX/noJO2fLMfl4RD70ZgJJkIRa?=
 =?us-ascii?Q?hd8IDqeis/pqhjSSiu0cymQqMdf4YMzdivziqJQvA01XKagXDKiVdvGiVcGn?=
 =?us-ascii?Q?c1hOtMmwyM10/pgvdUXn38v+dj2W3ejKbu3C6UrYcv29kAWDuidWViorUqkT?=
 =?us-ascii?Q?HjaOaGAqTDXXdv6wrp4eaCf7PbQEY23EbvcoROJIf8R0o+hFEZJO8uHVo11K?=
 =?us-ascii?Q?zaNWOqg4aF9f8fJFPd0JGuvHQaiaMtIsNDXsiJGT4ErBkn3j3cz8595diwuH?=
 =?us-ascii?Q?t0iHjCURw7SoX9rMA9PO7ODsOweypZ8LHUf6vBU7lRU6aALFiMb9mL/vQzy8?=
 =?us-ascii?Q?sRTDFJ5GR+Sbl99bH1zJo/erH1Z8zkHU0NAHlEfAy0EKe2n0vozB6eiP4Fww?=
 =?us-ascii?Q?aP+CU6nl2vHweaAol/0NawThYn2Nu49OHhlK4LJ5Iiu9E65ZOHobdZwWqWdB?=
 =?us-ascii?Q?MEpDCePTnIBc07q0hQSSGkwsUQfYbIzwHnZ0irAWR+ZAe7YmFX5zJZAYBNLc?=
 =?us-ascii?Q?+6V6qikVOR/zZpV6cYmOQtbW66lDv/XFuPiJsgCzjZ8BLso6ZpSkO+8O+NvQ?=
 =?us-ascii?Q?9KCdolU3VJUjUmHtIze+XV8fPCl1g20KsMvifkVYA4H5wW2fLJaqE9HmXs3K?=
 =?us-ascii?Q?yXmI/csqBQIXpBy51IFoWXp2EO8mON6biXsjgla//ai91M1HO55v?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c487d68-f067-401c-f317-08df5cfa853a
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:31:55.9897 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dg0m25ZDebUXu8EwtvAgnlJyqK0KSnD/lC4U6rFGq+5lUVE16kKFsjCFDptgdZC8Tgd6mY21obkU1m6rwKi8E1iEm23tIfsFKscRt0aAluRQKM44b/8cxnB7gg5YlHV5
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

rzg2l_du_vsp_get_drm_plane() only compares the plane index, but each VSP
numbers its planes from zero. With more than one VSP, as on RZ/G3E, the
second CRTC gets the primary plane of the first VSP.

Match the VSP as well.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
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

