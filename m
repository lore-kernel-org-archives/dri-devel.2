Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4216606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:14 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8347C10F4BD;
	Tue, 29 Dec 2026 10:22:13 +0000 (UTC)
X-Greylist: delayed 939 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 10:16:35 UTC
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on2127.outbound.protection.partner.outlook.cn [139.219.17.127])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 962C310E36F
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 10:16:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GO359LuiBuajpFajug78oWhBxJOAUz9vpuqnSp1j9f/B6BAVjtFxwUOCS4AlVM4KPwyerjJkLtoUhvGNuOP6eQ+cDAKOusgrtID/4lsY9eRh4KswB+GfoySw5jsakVNra4GIImb5sCLJuPVkeT8cELAvjw0/PhO5LAGbKDm8+UOGkigsqdxBqOqmcDjW8/kPWxk3liDwwxofasPBjYh7GE/bxBEfpjBXO7OAbk2NqCwjKM5LTrEXcwlgo+T7wAGkaIRWlhUUdrn09pYu5gchlk9yF4gTY2KXhj99Esbf9Pm9Yilg/EXnQEFdRWIwi+sbcDBst7vChaIU8TgV1VhtTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OwkYnKj13oCYoaCnU5rUlym2Ul9KFNzCM7UXbQZEt/Y=;
 b=DFf2K6gfbH9EhtlJrgMSavBx2BY3ubUWCMRPNpdLDztpP1Jnf8qnOZj18IR/Zh4lbbll9WH2FxFVjlDQUtF6I8wB6ymZfg1ej3xTcc2+HyCgalEVs2DW6fauXgz5waPMFoCksnPLUJ+pBGJ5J3DfbX8WedRnfjzF3pqZVahPSKah3wOnPZR48EbgvWWLkQaGmR1efcv/h6pBlFvNI1f6SVdOwXcfbk8TGm/AYQPrJkyvoqHiwTM/riCsQXedeTgZdKeDK67EPLTy+8tDvNVZdB2K0cgaXznxdYBiLxPx0xYipKiwLgRB0HXn87nLTHGVRL0fZTB+zfAkiNnwmdR5VQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ2PR01MB1322.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:11::9) by ZQ2PR01MB1145.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:6::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Mon, 28 Dec
 2026 10:00:49 +0000
Received: from ZQ2PR01MB1322.CHNPR01.prod.partner.outlook.cn
 ([fe80::d3f5:bd3b:8597:2049]) by
 ZQ2PR01MB1322.CHNPR01.prod.partner.outlook.cn ([fe80::d3f5:bd3b:8597:2049%3])
 with mapi id 15.21.0731.010; Mon, 28 Dec 2026 10:00:49 +0000
From: Liqiang Zhang <liqiang.zhang@starfivetech.com>
To: Andy Yan <andy.yan@rock-chips.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Keith Zhao <keith.zhao@starfivetech.com>,
 Jack Zhu <jack.zhu@starfivetech.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: RFC: drm/starfive: upstreaming plan for JHB100 DW DPTX (BMC-side DP
 engine shared by hosts)
Date: Mon, 28 Dec 2026 18:00:40 +0800
Message-ID: <20261228100042.60048-1-liqiang.zhang@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0009.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::21) To ZQ2PR01MB1322.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:11::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZQ2PR01MB1322:EE_|ZQ2PR01MB1145:EE_
X-MS-Office365-Filtering-Correlation-Id: a9721259-3985-4da2-9c95-08df64c97346
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|7416014|376014|261223233116899003|23010399003|366016|1800799024|56012099006|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|6133799003|3023799007|18002099003|261009221227099003|261009223027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 0tTH+ob+FHhwoxkwf1MxBsAfCCdUXFQK0XHUFgUz+uyLNzlXS1num/YgQ6dCP1CX3psL5YVkCXmmNnRpSi5zYagNKlGQS19UT2ed5pBVcWRCXTy9fsryMU/GFEihd4iGkfMx1g8S3NZhYjZQLTelGmPalvocuB1YvmNGdog++h9LUQ5w2b/Iyxw2xtHdNgroCNe2pxt1L0SB6n5/WF2XnTXyYWkhRZzM3kbHBIZDGGjUWsLUO1DxReZGqpqVAoAnTOYodZddpoEN+wgyZTJZF0aPU2lFdF4Oo0Jm39mbCSDy+2lIMsCiw7yPyNxHZ9/iP76zNM8I3TpwekHmsZJj+2s0gzZ35r66cCmmJ9Ndbvs6PeCjG89euJBx8w2PEnWj5CO8TB+9dDOzW1bv/hJDVYAygdsNiHBgFwxCEY53gDeRbFJAHnhehtAULsLQkSr+U1AZAcXhSfNzCMBKC/2DB3VyB0cA+yfQUeVhgu4mEXhDCcPmI3W2XMSV7Ag3ukOdNe2ci4hQFTYUaTc2mHoRB0a4Bb5xteX0JquD0M7euxlkLnSvvBqEMxyVP2VlGeG9
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:ZQ2PR01MB1322.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(52116014)(7416014)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(6133799003)(3023799007)(18002099003)(261009221227099003)(261009223027099003)(261102123227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NJ/3H21pgkrilz6mNOeFHwt9yR7MO4NdNYh/wbOpK6Gi39soPyIjA9Mn4Lr1?=
 =?us-ascii?Q?QxIPjamJt/u0V5jCOIpjtZi/WpWDHhT7ekdjs6smS51YR4i3PKEEY/WtCLB3?=
 =?us-ascii?Q?TvHw/vpqX1fFtZuiq3904LOyPQxgP8bBIQ/cIB9zambcGYOiRbLRfznXfAvu?=
 =?us-ascii?Q?uUYFCdgsVk4Ze5IhEGNZVbo8+BbW99p5SzIb8cYo/lTu39/9cKcHasd7udyw?=
 =?us-ascii?Q?06OK/PAgtZ9taHyzeL3QgFsvEuOU5U+cSI4w8sW9qOG/Zo85aUho8N16gDhE?=
 =?us-ascii?Q?REwv5qVibhpeh8x3jP3yvaQiJU6lbqt7WD3li11xQWbAPOz94P3q9UMZjNkJ?=
 =?us-ascii?Q?rvCewyRp7/MdkFrKTX7JjSLLtAkeEMN0EDcN3xnq7v51gdqCbuwgatj4LIGO?=
 =?us-ascii?Q?Zjue75hR6trBiYCqWn15q6OJWXwCjU6zAEqzC1ZB8kYoCXlc2MoQgLHWGPoS?=
 =?us-ascii?Q?1OlcjB7MOzSQoNOO1PoL4HdU161zbWEvVXlnXjtwtHWNdLr9/6BO6TS4vr0R?=
 =?us-ascii?Q?rB6Lh/d6A9iYl+E0DAv8//PzMA2kclFQy+U4kCc+Fspf0vo6cvzDDBoACFD0?=
 =?us-ascii?Q?SnBBpk4oDf/XkeXu1xPOLOQ9Ux+GqhMfhv0Ibyuedd+s75T5AIn8B9H8kl+v?=
 =?us-ascii?Q?V7u3+x05B3XhoVcYtR29mMglDhULjys1dynCzaq6A2df2LpOx6np4HkBnSXv?=
 =?us-ascii?Q?YSrGKTRSMsY/wYVkLU8qoLgaQ2fDgzv2kZwxMr3W40oPbFgrXMVICd1Mp3t9?=
 =?us-ascii?Q?c6kJp66aVyLFRZ+c3QdSasGm5/H2JaeS1urDC93TBi9cIFim+BGoC/ez+Qkq?=
 =?us-ascii?Q?6oGWlUdjIHaFXrvXsAbFNlJ4eTQ2QUWZzSrW2AyxQgn+k6/vXORBeCLRLxjK?=
 =?us-ascii?Q?mAIFd4TeSOxRJqRWsC/7ZJKuVB9fk2gYU8oY7nDemqLmi71/w1UO8eBUZwQU?=
 =?us-ascii?Q?xfvqX3jBYexLtEP1CupFRuXkjGhHNnITZy3dZooQI2c31WfMWqg7ZTT44xY0?=
 =?us-ascii?Q?b2Yv+9XHsOvFmDU8cUfuyl5pgYh7Enh4E3RoPkC3o4RoiSIihJlGbH8vjDtT?=
 =?us-ascii?Q?GD599rCU8ZIfD3EffRawIxudObnwHwYLLx8cO659CkKCop8UoKYLPNEvylBD?=
 =?us-ascii?Q?uNqJXNgvz9zVotmNdqrRMoEgkiMB/5vM3qygx1YVQYSr4jN+1+kxku0RNTcs?=
 =?us-ascii?Q?/xQD3Zj/sCsZIvJtX9VORDxwUJOgm2LGUAx4k1PWxX8VIbimPdLwDbt9AmFL?=
 =?us-ascii?Q?81xJ0uvdzrZl7+bi9G1Nj2hJqRYG+xPKyzxqVBj3GG2ygPVqBAzdvwI3BrIA?=
 =?us-ascii?Q?UNhPDFT4jDllpmx8o7xzDIj+WZzCXkNlrTylXLnM1AWgNQNlKP0z1aYZfHus?=
 =?us-ascii?Q?jh14UH7LaVWYYZFFcd8vbTSSmABfeimslRzd5NfWnHWzC/7txu3qIZUTaMwE?=
 =?us-ascii?Q?M4Ysri14s7AWy66tEuUKTqFPw9gnARI2bPitHu5iOKzlzQaj28jLRVIwkKtF?=
 =?us-ascii?Q?G+XOi0G7JyVaRa8/BXdlCVdbuorcTQBvBxRrDT0ViCYa0PZCCZmrYxnyFiFc?=
 =?us-ascii?Q?oC1uOtFUiolyjyQ1TV+jj+AbY/iSi2C8zgLob5CfIOJhMXPdYAdvUohKSAaf?=
 =?us-ascii?Q?rrbuoc3FTmeW2QYChwdrin/8CAS+M8M86Vkm6k4BODKnISxueObL4oUi52yz?=
 =?us-ascii?Q?sul2aN7/h5jv8GQ9td2JKDHWPiYLs1Bari5PhN8WWjGKwW0F/Io5CRFrrEdY?=
 =?us-ascii?Q?Fh8U4OxjwNI25MXUaS7xFXcCfFemels=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9721259-3985-4da2-9c95-08df64c97346
X-MS-Exchange-CrossTenant-AuthSource: ZQ2PR01MB1322.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:00:49.6201 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BKmua7lD5K3rnx0JLWZJie8siwpmmS0YRfTLixjrxVqLAI/kC0Ap5/Sa+RdLWDhUgewgVvMUlPSPTbbw8yRC2C7JFCtrpHvIxWQBdye4Ak0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ2PR01MB1145
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi DRM maintainers,

We are working on DisplayPort support for the StarFive JHB100 SoC (Synopsys
DesignWare DPTX). Before preparing upstream patches, I would like to ask for
guidance on the expected upstream model and subsystem placement.

System context and position of this driver
------------------------------------------
On JHB100, the DP TX controller, its PHY and a video-output dynamic switch
("dynsw") are BMC-side hardware shared by up to two external host processors
(Host0 and Host1; single-node systems only have Host0). This Linux driver runs
on the BMC side and owns the DPTX/PHY/dynsw. It is not a normal KMS output
attached to a local CRTC: the display timing/CRTC comes from the selected
external host, while this driver acts as the DP output engine and proxy
between the external DP sink and that host.

System block diagram (host side / BMC side / sink side):

  +---------------+     +----------------------+     +------------+
  | Host0/1 DC    | --> | BMC DP (DPTX+PHY)    | --> | DP sink    |
  +---------------+     +----------------------+     +------------+

  --> pixel/DP video path (dynsw, DPTX and PHY are BMC-side hardware).
  Control: H2B/B2H between Host DC and driver, AUX/HPD to DP sink.

Host cooperation flow (current out-of-tree implementation):

  External DP sink <--> BMC-side jhb100-dw-dp driver (AUX/HPD/EDID)
  BMC-side driver --> DPTX + PHY + dynsw (link/video config)
  Host0/1 DC --> dynsw --> DPTX + PHY --> sink (pixel stream)
  Host0/1 DC --> BMC-side driver (H2B: mode/CRTC/dynsw messages)
  BMC-side driver --> Host0/1 DC (B2H: EDID/connect status/IRQ)

1. Sink -> driver -> host (EDID/HPD emulation):
   The driver registers drm_dp_aux plus an I2C/DDC adapter, reads EDID and
   HPD/DPCD from the external DP sink, writes the EDID (up to 384 bytes) and
   connection status into the B2H shared area for the currently bound host
   (HOST_BIND_STATUS.HOST_MAP), and rings the BMC_TO_HOSTx_IRQ doorbell. The
   bound host therefore sees a virtual DP display attached to its own display
   controller. The B2H mailbox is shared with the VGA bridge driver and
   protected by vs_dc_b2h_lock() from the dc8000 clock driver.

2. Host -> driver (mode/CRTC/dynsw control):
   Host display messages arrive over H2B shared registers. The dc8000 clock
   driver on the BMC side owns the H2B interrupt lines and dispatches H2B_TYPE
   events through vs_dc_register_link_notifier(). This driver subscribes to
   that notifier and handles:
     - SET_MODE: read a struct drm_display_mode from
       HOST0/HOST1_DISPLAY_MODE_DATA0 in shared H2B memory;
     - DC_CRTC_ENABLE / DC_CRTC_DISABLE: start/stop the DP video stream and
       wait for CRTC-disable handling before the host switches modes;
     - DYNSW_ON / DYNSW_OFF: configure dynsw pixel source (Host0/Host1),
       sync polarity, and output routing;
     - CONNECT_POWER_OFF.

3. Driver -> DPTX/PHY/dynsw:
   The driver converts the host display mode into DPTX timing and link
   parameters, performs DPCD capability reads, link training (CR/EQ, rate/lane
   fallback), PHY power/reset/SSC configuration, MSA/VIDEO register setup, and
   starts/stops the video stream. A GPIO switch IRQ handles host binding
   changes: disable dynsw, update HOST_MAP and B2H EDID/connect status, re-
   enable dynsw for the new host, then re-read EDID and trigger retraining.

Current local implementation (out-of-tree, JHB100 6.18-based kernel) is under
drivers/gpu/drm/starfive/:
  - jhb100-dw-dp.c / jhb100-dw-dp.h
  - jhb100-dw-dp-aux.c
with DT binding Documentation/devicetree/bindings/display/starfive,jhb100-dp.yaml.
It depends on StarFive-specific interfaces: b100,h2b-syscon, b100,b2h-syscon,
dc-syscon, starfive,syscon, vout-syscon, vs_clk_drv.c notifier/lock helpers,
starfive-dc-notifier.h, starfive-espi.h and JHB100 clock/reset topology.

Questions for upstream
----------------------
1. Where should this BMC-side, mailbox-controlled DP output engine live?
   Specifically, is drivers/gpu/drm/starfive/ appropriate even though there
   is no local KMS CRTC/connector/bridge pipeline and modeset is driven by
   external host mailboxes, or would upstream prefer drivers/soc/starfive/
   (or another non-DRM location) for a platform driver that only reuses DP
   helpers such as drm_dp_aux, drm_edid and drm_display_mode?
   Our uncertainty is about that subsystem boundary: the driver is clearly
   DP-specific, but it is controlled by vendor h2b/b2h syscon interfaces and
   acts as an EDID/HPD proxy for external hosts rather than as a KMS output.

2. If it should be modeled inside DRM, what abstraction does upstream expect?
   Should it be a drm_bridge glue driver, and if so how should a BMC-side
   bridge be tied to the external host's KMS pipeline? Or should we reuse the
   existing drivers/gpu/drm/bridge/synopsys/dw-dp.c (dw_dp_ops) for the
   low-level DPTX/PHY part and keep the mailbox/switch/EDID-proxy logic in a
   StarFive-specific driver?

3. How should host-emulated HPD/EDID and host-driven mode/CRTC/dynsw messages
   map to standard DRM semantics (bridge enable/disable, connector detect/HPD,
   modeset notifications) in a way that upstream considers acceptable?

4. For upstreaming, how would you suggest splitting the StarFive-specific
   dependencies (h2b/b2h syscon protocol, dc notifier/lock helpers, DT
   schema) relative to the DRM-facing code?

If helpful, I can prepare an RFC patch series (or a small RFC patch + DT
binding draft) on top of drm-misc-next to make the discussion concrete.

Thanks,
Liqiang Zhang
