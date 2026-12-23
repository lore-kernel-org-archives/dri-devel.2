Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC97606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=vs84ds07
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EDC110E0D7;
	Wed, 23 Dec 2026 12:02:12 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010056.outbound.protection.outlook.com [52.101.228.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41AA510E0D7
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c8DH3xB24ojFkCF0RzapOMKahdpTQRTDpPX1Bgf19GG+GKCiGwjP7PmmrwpTJoSa9m3V8aNUKps0ihemxGBrpSUYLr8KFf0n8tJrTH32LEEYnBApGncwQ/L2T/SAWZW7VUMNAnlH4mMDRBQ8t0L52kkyt4LM/5AeTRUdBoHzIwn6sMVLpMPmUfqFzrWunsZdL1UBHWmN65Btt595XUy/cGJixAeG46Hf3K5idpg0SQpbpOrkzYyreAUqmiSEpIu4kwn0Au2jfSS4Hnte5ujtLgLYWMkRGKEc+9FEiwM7o3V/W3wEWCaxrwllvqNx1XJ4bY1z0NN1XL6YF173XEeiiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z16aAgS/mxdf3zumgqT6CkYmOgCfZKa1pG+TjRqAzek=;
 b=UGaKbAT2XAlKmwnXSQzDAwxEXmaPxQ8Zw/+I4UDJGzVhPS33PRL2Ta7a+NJ3pbSFJTB8k9co2dCWOewEhjRMFYrgdTyrHU7PXHXDgihaiRAnnjxvkkMOi0sLKJxM3QKn/CxqMre7gQtciIojYRxnBNX8gAWb3aqJkJcc255YoB28/xnu5XUIFQFjBgQpNv7JkQYh7RtCizM4iuqSiAAqVb0wIWavTkT/txqOfqXc+Euz5IBAzXwO+SCy2OcYnPjLuI/ktCPNI/vMTwYdQNNfP91MsIZexye1woTFr/CqQgeTxhA2SV11DRmAror9AGskBXTzGMO+DX1W2eFHx1sZsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z16aAgS/mxdf3zumgqT6CkYmOgCfZKa1pG+TjRqAzek=;
 b=vs84ds07waYOyh92TuHVLk1uwwjW4pcNqwzX2YIGmf93+smYZVnQ0IsXMJUfpXIRb3n8VXrp0//LNGGrUuMlrO2MMTttCThaE7HqOl7MRT/BXbgciBij2usJAloR5BGfOCFPjKspjhOkLAMyrYUhz38BUxX2a7La+NHuCW0X5zk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16412.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 12:01:53 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:53 +0000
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
Subject: [PATCH v12 13/13] arm64: dts: renesas: r9a09g047: Add DU{0,1} nodes
Date: Wed, 23 Dec 2026 12:59:56 +0100
Message-ID: <4e9c4c2f96357052344f491f5402acccb605be99.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB16412:EE_
X-MS-Office365-Filtering-Correlation-Id: 65c7af1a-b462-4e8f-2116-08df60ec88b9
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|1800799024|366016|23010399003|7416014|376014|56012099006|11063799006|22082099003|18002099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|38350700014|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZjiSkuZJcF8iczbXxZPm/PKIn005KvFx6ku2MnNZZSXyIjSziual4R67BUSsQPxH6NO/Uh6kIUOyftSjtPhU9gQ5c/Dg7cuPs2F7zrkceNOthv6ee2JC5AlIkru5xtomIW3BgvWyPWDntCs9OfiFuFOjgIGddWo3FNQbkVTCJPXZ54RMJDw1oY2Z7WUfA9kKsTmTLaAByphdstK64VhSzihplDQR8yRLUpKkGmWlf+J43GVV3WLdqb6MDRZVH+D4Z+nQt+UCxXlpVinBAWBtY7CZprzUlBipl6YOniNBe1/lGNCF0TFtjSMZV+gS6DvrMHGVEUrvRA3UoBA5KDjFPLfejI6jCFvPktitb7hyxqOuzl89xnZOgJjkCxcFvHZaIx+tFRm/KSbXqXgvAaHwK/PoiGmkB7jeDCyKBcn59Dc90dQ0+aEVjx2o2kQDjQXFJy905afDX98jigXeF6oFXOEr5we9wgkVscsTY6FXyMCYfaSIrEdgjlJZNACnyHKUasKqFGxmeFKw9d6QVJ0BhE4R+FLNmDhi99A0fKtID3dOHZULuTv0PN2oLvBpa7O6s4+bmUCuB5DgsullRp0ZtyBapjhfZteYcjPlS75cc/HDkgU2JIjGGTQFbhK+X89SHp0CQs5qJiBFji+SiXX8T+HvUQ4S/pTp8BoPktt2ixkzNiMVv59SArPjVK5mXwjuF++tfIhbIJ8fqSJ2vmwFs8fLX56Ij7fCt0a1FmZfb9Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(38350700014)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cltRK0ywXjZu56nKsE/EBdViB2iT3UelayUcxTASOMtr2rrMmVbpnZNcEp/K?=
 =?us-ascii?Q?WKCmB6jINXJ45VkH+BohlsiLBWd1+0avuDOdXz2Iry/HhBIBqY4cac+6huhj?=
 =?us-ascii?Q?3aMytqOwNWuTiZpI+fW+LkTvKTjfxy5+SA2FtSppZqifJ6UOuk1orvRR/WFi?=
 =?us-ascii?Q?7ismPQNyGVdf2khbbIDynfObVL/KS7OXrQyT39Ec/iQbJ47IPgClhrMsm6GZ?=
 =?us-ascii?Q?/iCG56k5iCC/TMV4xmQjvh5kwjEOcVEy4P00IEiveT/ZoXFDCiLpsgweTBc1?=
 =?us-ascii?Q?LOuCZ5NayyRD2JKb2YH1aK0ygVpPKz4l2gcgsMjo3UyEe/pgmyp+qNN9ExUk?=
 =?us-ascii?Q?PuCnz1bc0dhCci+KDuCF4cy1P7+CHkHjfmEKr6UMmWo9tb17JOQORo31uw7r?=
 =?us-ascii?Q?WQZbpbo0cYph2s9YOG09WW25VJ8JdYeCqetpyfWNNSISkP0tYbpCTSou9/h0?=
 =?us-ascii?Q?48HwgJWgVAdUTS3xCsiDBGeuxjBUsRy+p8qj58mpsC/wEPRzUje9kthIjhc4?=
 =?us-ascii?Q?Mm/gjhzMxU2R/ugX084jh87dCgUXCim3+IbxnFfVDDNgLZTp12bvGNAZT/0o?=
 =?us-ascii?Q?hOay3J5M2dq3hZ5JUWGkhYV0cU+Xjw6q9S/dQJ3SkuO57eAIRfXnO2e8k/Er?=
 =?us-ascii?Q?QcK0AxB+mnJaDcyx5TNlelNjEJwXC9H7dMhmUEJu4jKzuBi77axpnWLnf/3U?=
 =?us-ascii?Q?NIspO0SERmQh6kYFnVrthDufuq+MdMZf0I1MykHtWiKgsgVd3mqMGNVzm7aV?=
 =?us-ascii?Q?1GreHzXJmeUpgjX5ucQse3T+lzQyJKWvKnHYqDGPsEbMZ33t4rkucTP9sFJ3?=
 =?us-ascii?Q?NFWatbDxiQLSvIvaF6zolXyZu14xfjzOemV1kRDRSlUq1kv0Pe+mEZgHg07a?=
 =?us-ascii?Q?XXl/8mPn/1WodjD24oVoqchGa4QzzyuH1JD7PSNi2wwhSR+/SFfWmxceeyH/?=
 =?us-ascii?Q?jhd38rGQL3G4oFk0t5ypGrQdYiZmj7HRJY6ZmFzxaTK9oU5kKUc62XS3AI9/?=
 =?us-ascii?Q?7lnYUjH3cg2U7Exgl68obY+N8fXO+ay2L2OF1XMzcjornPYFuRVAs/IvycIl?=
 =?us-ascii?Q?nHf9CfVuRMwsa55wzsSIae4UjMH5WFoZca5JHUmLujetmDCIVGoqSpBTnkpe?=
 =?us-ascii?Q?5W9+jEO0GStizEXqxrwWqYrLquuDpoTr7HJ3XCKeb5lSwQ4LxnnJS6eIk/JN?=
 =?us-ascii?Q?gcqi59rhf3Gr/qaH2ImgJn14/zzkKTkt4XdPN/OxNW+nKaxWUxZCZ5kCfNSG?=
 =?us-ascii?Q?24T6JTjJLqEHUqmGagmLqnBzawr/qrWYCK7IFsyUwCEbFZG9XuU1+IyAlTmf?=
 =?us-ascii?Q?WMmr/8DuNgjMVhUq846EvWn8eItnT2v3zi1DOfJV/IZJceAur4mt6wMOpZY/?=
 =?us-ascii?Q?W/1+GV6tWXmSkB/C3zq1jPfWSgDQ2m3vhNHXvdHG8B1XOFOBdIzAA+4EZaZK?=
 =?us-ascii?Q?E7D+BQGBa1BGL/uErLplcN4KDFazvYpbLglvJQXCmct4nz74VBLAajuYdig/?=
 =?us-ascii?Q?3p+RwY83z2hH7pV42W7eAKagCnH1OvdoFp5scLuuYNEh8pQ6xtPgZCHCtCgD?=
 =?us-ascii?Q?i/aDRYCLY8Adz5tJIJ2w2w11wyioLJ5wgpAHq9Jc5z4Fn2+TIwlLQAyY+yEX?=
 =?us-ascii?Q?pIaXlhgXLjyx6/Nqcwek0+TR06wdAZKLE/kVR1c6YK5UnW4F728IgGhZMuGm?=
 =?us-ascii?Q?WKTVoTcYrgbW8xuSr89x86X+LzVf0rAuwfWiB0I+8V23rl9FGdKvazkECBxS?=
 =?us-ascii?Q?DARvY0uZK/f3V8TGf3p2q4ZzHLd2/30+6M2Xf68dWVwza/zUngm9?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65c7af1a-b462-4e8f-2116-08df60ec88b9
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:53.5081 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wr3RVp5COxsnTCYtsr+agRNqeqeeYYEb7r/1flt6gvk+1d/7R1YFTFL8BmTcDlbxA7nAnPEaq7UAnXQ1vBQ9aX7pu97AqNaSUQu7ju1cgNHN54ks8eE34ZA0el8sIo7z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16412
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

Add DU{0,1} nodes to RZ/G3E SoC DTSI.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - No changes.

v9->v10:
 - Removed display-subsystem node and du*_ports, updated commit body
   accordingly.

v8->v9:
 - Split du into du0 and du1 node and added newly display_subsystem node.

v7->v8
 - New patch

 arch/arm64/boot/dts/renesas/r9a09g047.dtsi | 74 ++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g047.dtsi b/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
index 737bf1c60451..0c9c6842e5d0 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
@@ -2239,6 +2239,80 @@ csi2cru: endpoint@0 {
 			};
 		};
 
+		du0: display@16460000 {
+			compatible = "renesas,r9a09g047-du";
+			reg = <0 0x16460000 0 0x10000>;
+			interrupts = <GIC_SPI 882 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD 0xed>,
+				 <&cpg CPG_MOD 0xee>,
+				 <&cpg CPG_MOD 0xef>;
+			clock-names = "aclk", "pclk", "vclk";
+			power-domains = <&cpg>;
+			resets = <&cpg 0xdc>;
+			renesas,vsps = <&vspd0 0>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+					du0_out_dsi: endpoint {
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+					du0_out_lvds0: endpoint {
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+					du0_out_lvds1: endpoint {
+					};
+				};
+			};
+		};
+
+		du1: display@16490000 {
+			compatible = "renesas,r9a09g047-du";
+			reg = <0 0x16490000 0 0x10000>;
+			interrupts = <GIC_SPI 922 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD 0x1a8>,
+				 <&cpg CPG_MOD 0x1a9>,
+				 <&cpg CPG_MOD 0x1aa>;
+			clock-names = "aclk", "pclk", "vclk";
+			power-domains = <&cpg>;
+			resets = <&cpg 0x11e>;
+			renesas,vsps = <&vspd1 0>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+					du1_out_dsi: endpoint {
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+					du1_out_rgb: endpoint {
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+					du1_out_lvds1: endpoint {
+					};
+				};
+			};
+		};
+
 		fcpvd0: fcp@16470000 {
 			compatible = "renesas,r9a09g047-fcpvd",
 				     "renesas,fcpv";
-- 
2.54.0

