Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB7A606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Gh+WTOYM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40E1210EE94;
	Mon, 21 Dec 2026 08:36:45 +0000 (UTC)
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazon11013004.outbound.protection.outlook.com
 [40.107.162.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5443510E8C7
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:40:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ELREDgNdnzc9l8ofP4MR+TCXgn3J4gGgXdhpO9AZhYsLFUQJhOnwiQEMqZALFWjQYIoLx04xrMn/1jxj+8ffOGwIGFe3y/3MwiWTQDu8MXojKl5AXd2FA+5/qP7ree+2KwaXADcc+2HDqP+zZHDXdTX3ciKQ2d9309UMX07g5Cna+EmHBV9kUFnEOdWj2WPt/pDiwz+YwInkOcjEI5d5MnIRQHaytJlO/VxPlbQk4VH/cFaaRerrtnePNe7/jZrL5F6eHfASFPwqQgWNLBPVyTjGn/milzhr/VL3+rBXU4wuJP/123TA+dijgx/MKzfupSztwPXw/dWq8w05R6N1pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F6PEhMTQYssH0l12fMBwYccLqoQUqM2IQDW3L2seevA=;
 b=Ewra8+Df2QE/iLzYPHrNKN0sT3D+0k2fNlsn/5YWau4Gq4Er/egEGm4Y91GNzhhErYrnSV37MQUkypao9MvuBBIXz6C7iR+w19pQgNmBnIj/CBaVH2t5dtltWjJY1dftLd4ZdraRY516H6ato0YnhKWgg+U/ZwGNjDg4yGXC7iEYILJxccLV4YtgZmOH1OQrdJosqgMd2KarWTw7dfirBpCwoN60p4qala8j62THkCgHzoQpiNi9j34T+Apn+i3HfccfBBL6BXhZ3uSoXhBo2DZI1Zg474DRCPY60W+A8SXJpgYfhRNGJh4XLgMHztNSh92L5hr7mWu1zOkcElrFcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F6PEhMTQYssH0l12fMBwYccLqoQUqM2IQDW3L2seevA=;
 b=Gh+WTOYMT7n5On6QkTcUWvD2iKz9yj8OolaDqUo6kMuN3Nt3IG7ECvpsDgBlpD6/LOCSeguAcnpDjOlgrmNNbXbpHIs/n3vr6PPCb8CstEn4IQJfUK/TOZGgyse9L9rv/FhTrU99bJQ4pD1Qo2jbPhN1MAhL4Hd6XgxOUCKM60F9ww4X1OwCAmCTM25qh+K0KpCmU8raQk2aIu9e3VKBGBcqJ/rw+CDYMFDHmbUBoHxemzYOe687AsDJsddL0O12Nwh9asYpw78JmGzsxxORHH/5rA5/5DYgSV8UfBymgR+QdesNIsEQQ/AaZ9qFtLKg22PFAFZe3dCvtK4Jbpjfbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DBAPR04MB7318.eurprd04.prod.outlook.com with HTTP via P2P;
 Sun, 20 Dec 2026 13:40:48 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0731.010; Sun, 20 Dec 2026
 13:40:47 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 Stefan Ghetu <stefan.ghetu@nxp.com>, stable@vger.kernel.org
Subject: [PATCH] drm/bridge: adv7511: defer before creating the ancillary I2C
 devices
Date: Sun, 20 Dec 2026 15:40:37 +0200
Message-ID: <20261220134037.611617-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0001.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a::11) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DBAPR04MB7318:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6298c4e9-390d-44b5-b562-2177e60f31d3
request-id: de80a5b7-6561-43c7-caab-08df5e9edab3
X-MS-Office365-Filtering-Correlation-Id: de80a5b7-6561-43c7-caab-08df5e9edab3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|376014|1800799024|7416014|366016|18002099003|10067099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: +2NjFVPxe3UG7xjYJ0TtODs++biX3lUBEjErLsZypCIzPxMK7DNx09/F5N2Fep4f2Q6JuS4lW0zXr3pUy0qUJEoJWnYgGOhRmRke65BjQz2QQnbdGgpqVXWOzB2Zo5AKFyiBJUC2cmXwT2RKxp9sDwAaO5gpILUwAAHT1fEpK1kHfKv7ifWkOLpnA7TyBYnJggBxA9ZCeNsZawRFc53uNpK4gdNoFz1VWQca3s8YOPZns1zaweY/XLjvE/hQOi9hVn3Jf/4XUoVhwgpRmjnu+CvS0lfZhQYzPMz8tZuENuuQLcz68kIyEds3aoxKUYdFi+Ph3a+RKNvcxFfo8GD8jaG+sswrgY+C8gMdeXbDZMjh9y+AqXbjE7cwDvTUPEt6+iHOIrFOt5j+q3gTdX/IubzdHSTn1QGGH95cOapEq6kChIJb33acBBfj8YahthMnjcXKmaJUR3CODVU0wV2CA9up+korgZwIdD35gAyJhl9fYPNodayxW1Q9Nv6GWVcyFbMqovkC8LVKQmoHememiKdS3TmCaYB4wHtvlTGLUun+QcjWAfL0M1X+Dn3aOVxm8crxeDpC5SrjJOObISlwwHZS3jM50CjpAmqMXZbDC1wtsHWZZXUcxbhEtK3JYwWmTumRHLa82dK2sxdhglIlNWyzrxWgN0lR51oSQuBSw50=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(376014)(1800799024)(7416014)(366016)(18002099003)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0ltMr05HqdJEzD0gq3+b/Xdu489D47d5kOiTFdS/rfatdp6RNE9BxNvFMpuO?=
 =?us-ascii?Q?m0EtYwADufUQZLHh3cV7U3JSaY8NRAb79cbPNYxE5uladIKVdyfjrQVp6Anm?=
 =?us-ascii?Q?/pvSRzPK7jOOJx8SXHpXVWB8LwEfPcL17NTRbteFWbqowOf3IOY4mpjseiry?=
 =?us-ascii?Q?BqtABlXuS6YHUjwRysCZP+yga7XWeWIrofBYKA41rYcopXlm8EmZQKZQkSed?=
 =?us-ascii?Q?M8yc0EBNlK5alH1NtxIkARjU6fh2WqAs0dnnulfaY+RrDwHHAw9/7HGcYkrm?=
 =?us-ascii?Q?M5To0orS6p57Wya82pYsHIY9QFmUT5hL8xxaX58uD2MXb324AYGORneOa9ra?=
 =?us-ascii?Q?V1D7HLObJ2dohIO0/WzMhv49LlXlK24S6l/+RqkhemdOUcxS9wnvqumlr60z?=
 =?us-ascii?Q?mby51XkX/uTiw4HlSPqwW39j1ZSzMHeY6xuWBlCdXlti24Vzf7X2+0IBs9tj?=
 =?us-ascii?Q?5pzHed54zZ/rXCZZ/5AyND67dS4PPXsWVJE62QlfNcdYKx/tEdob2JDHBBys?=
 =?us-ascii?Q?mnLwcc6lKIBmUDlNyEAdIGRrHEhbWD8kjn31ZYQBDqEpzrmnuwdxBy0QLT0t?=
 =?us-ascii?Q?82eqbqo3J3olhMfCDXSyiFelB2qDjxd21TufuGuzriqgCz+rk0tsJWX0+BNs?=
 =?us-ascii?Q?Hp1lq6ibWWet/ffIP1Dksnm+t4MoA9o5PZXuexKQL+B9hFoCSXXZDID+oOHE?=
 =?us-ascii?Q?RlF55QWzXFv197cWVdyT6Z8BoQedtOLs5WD0SEsRVHj9J481IVV5qNekTca7?=
 =?us-ascii?Q?biJoCsP1pF5TZIeqZTuZI+DjfUFCJIJa/XpDOI0VFKdNYTWqyjJSR1c/mgi6?=
 =?us-ascii?Q?5rl3RbRsEaEqa9xsqw8RijxjEFikQshPdKaYHa9oszMk5mdBP/sSLOAsinzp?=
 =?us-ascii?Q?Gc8wey/yUaQbO9CNycrQwlmWJRNG94TayxN7YMAo9w0DWWy8Kzf4r6WCv9f9?=
 =?us-ascii?Q?I2GWStmXFH2KPUwAgth82H0jWcGrtADYz7HLgDIU+m3a/5vet+6TQAYK0SEx?=
 =?us-ascii?Q?7eJbPrkI2PAcLWzkBR3RIO7Q3N2+PcRD3wbA3AsZmLNTGvIkIUF7Eo+2rSwI?=
 =?us-ascii?Q?0AZWM4082QSnDzp5Zl/+wpjl499mMvRcbRcnsnMjeFWZsXPDczi8rOelD59E?=
 =?us-ascii?Q?zpBDNywdblH8o5fsjBCmOexYOYuQy+lhSJkwzymdwM8dZ1uCPMcegvkxik3L?=
 =?us-ascii?Q?67G5zE/Iu4cs22M9aYPsAD3R2X1c232/osCU71NPHnAyFdb3tzg4bkinvdYa?=
 =?us-ascii?Q?qfdHN1H/Qd5a4OHIFh3U41X6PKncRzU4jBsivZJXjaoDBRFhYxeDmjO4OWOl?=
 =?us-ascii?Q?NpM2fwBuUtfzM0lmVi9ZlCTMMfQ0n/cCaaoOwmd1EmNZ8ktEQggmJx1xtX/O?=
 =?us-ascii?Q?c2yUT4dvNMEGIwD0h32Wn6XYyFgnNnVbg7ljc5pRbb+YG9MMb5NHzeij6LT/?=
 =?us-ascii?Q?RcZCkV0TiIVHk1GQ4eFKItaHzI1KR/ZqtmYPpRa8VKo6PgTOM5jCvkx3OXM8?=
 =?us-ascii?Q?7lEilMJtCbt5Vlsto8BwjBsOW0mzhAPR8u8zns48VGZc4eeULxVJiJn3xjqg?=
 =?us-ascii?Q?086Cv9NR9PddXcHYUtlGoU1vU0wqCUXnqAz8i+wZF6QUZl7MPsbk53wbvcmy?=
 =?us-ascii?Q?Tb6jpA3aVdhbh/omdJreTMVa+AsO2hYqsIecJSLzh77OpULYzFS8aO7a1Key?=
 =?us-ascii?Q?UuFaAOCW9A63NTJFp/Iy3OXuWYzs1gv1BXCefJdjMLa/c4Y/h5+rCgyOi2hx?=
 =?us-ascii?Q?F827WLwCDA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de80a5b7-6561-43c7-caab-08df5e9edab3
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 13:40:47.8471 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pWkFWD3mZG6hAhbvP1qPAWFXaBD0LntWINHSgN8AnVri5j7KC1+3mTtg6PkSNOvxvSwNkQlopAOR/Odh0bfxbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7318
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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

adv7511_probe() creates the EDID, packet and CEC I2C devices, which
bind to the dummy driver, and only then looks up the DSI host of an
ADV7533/ADV7535. If the host is not registered yet, the probe defers
and removes those devices again. Their binding has already retriggered
deferred probing, so the probe runs again at once, and this repeats for
as long as the host is missing.

With the driver built in and no DSI host driver, as on an i.MX8MP EVK
with the MIPI-DSI to HDMI adapter and DRM_SAMSUNG_DSIM disabled,
deferred_probe_initcall() never finishes and the boot hangs.

Look up the DSI host right after parsing the device tree, before
anything is created. The DSI device is still registered and attached
at the end of the probe.

Tested on an i.MX8MP EVK with the adapter: without DRM_SAMSUNG_DSIM the
board boots and adv7511 stays deferred with "failed to find dsi host";
with it, the DSI device attaches and the HDMI connector registers as
before.

Fixes: 864c49a31d6b ("drm/bridge: adv7511: Register and attach our DSI device at probe")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/gpu/drm/bridge/adv7511/adv7511_drv.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c b/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
index d3964adbb1067..bdcb3b71bcc69 100644
--- a/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
+++ b/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
@@ -1245,6 +1245,16 @@ static int adv7511_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
+	/*
+	 * Defer before the ancillary I2C devices are created: their binding
+	 * would retrigger deferred probing and loop while the host is missing.
+	 */
+	if (adv7511->info->has_dsi &&
+	    !of_find_mipi_dsi_host_by_node(adv7511->host_node)) {
+		ret = dev_err_probe(dev, -EPROBE_DEFER, "failed to find dsi host\n");
+		goto err_of_node_put;
+	}
+
 	ret = adv7511_init_regulators(adv7511);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to init regulators\n");

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.53.0

