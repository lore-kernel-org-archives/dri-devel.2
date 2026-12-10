Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE82606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=jVJhw3H7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07C8010E0CD;
	Thu, 10 Dec 2026 09:43:58 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11011046.outbound.protection.outlook.com [52.101.65.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8095A10E0CD
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 09:43:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RjeJpssxGaT3FLiCwuQM79lmtP8I6/1PdITSNEo27T88BSzf87vATDJ/JVb6OfjZXv4kNbIRs+aqWZNRPpI7oL72zkkZMZ++bVAJGnYv2Q1sdQofWHBQsPHs8UAbngY1niLhmgA4RbFOWMPLVux5WCViKtUxnwPBeo0g3DaF1M/NAD59whWMGlIAMR8h1idy1AUb45BXRJyz5RM7PhXOF5HwKTJ82rIqYe9kTPuYkf12QKJ9AHNcYY9pENeIseohoT7eXQv5oVjM/XXm2ktR4mGT/pBMSav+I3d0YfDIhKlb6h6dxxPHfPZ4wjWQVVHPJIAwRDuQDd0+CIhFyLXK1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FevTIOGYzYXFt70+rFOVyRPQ51mPrwdxwLRM0hgeTA4=;
 b=wPlEz61X8KW1229km4tiD50xQgWPbj7L+KG+3A9GbT4GIfgLEjiIkvP3keAs5mIUiLvwRc1Avl+HfwGWe39OBvmnueeLp6dJhdBU4R874aP+1nn2IqaUjrKqIhDovy1aOs8k6ONz202YUUX9jzbXZtVdxchjSjjIi08L97neQAq/UWU55qjV6h80G6A/PK/V0WNVdpku0F0ue9HAt5fKs6/nhskztGiNq957YlH3IKxiymp0GlRv++EzYteXHLicWftnKmKpjI1Zez3jbFavAJxKoqtPIuNWF+HdbgOzXHqEca++t6/WflYs5t8WUdRVc8kn1TUxRRPOQww/9xTlMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FevTIOGYzYXFt70+rFOVyRPQ51mPrwdxwLRM0hgeTA4=;
 b=jVJhw3H7p1JN+u+yMwUiw1S5olpeiVR+zf5wOcQ3/ZX37atNsOv1D/j3Q8pf6tLkysd+fmFJ4w2ILhQzAEIwvMcXCrWeQaY54wXGH1qMyAabU50agtl/2H3bHiazb8gF2ZDJEraFTJMTft9u+42sugxEaQn8CavqLZLNevuKio9sWgZmkCyJSE0P0b0rDu7B4bnTCJoX0s5oCiiMWmAagbhf7O5xqXUVzLEMYW4xKf4Zi/WLkBaDpweiZtmpsX/uGgFYfIIxqt6NkBLeSgvPbn4z4qY2gwIKU4Yh1RAUSYSAKHQIPhT/gfsQwxd/ClgQdxwyZ/VPycQfuJtLdKPMow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from PAXPR04MB8350.eurprd04.prod.outlook.com (2603:10a6:102:1ce::6)
 by AS1PR04MB9477.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 09:43:47 +0000
Received: from PAXPR04MB8350.eurprd04.prod.outlook.com
 ([fe80::d055:3f14:4cd9:8c6a]) by PAXPR04MB8350.eurprd04.prod.outlook.com
 ([fe80::d055:3f14:4cd9:8c6a%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 09:43:47 +0000
From: Guangliu Ding <guangliu.ding@nxp.com>
Date: Thu, 10 Dec 2026 17:54:15 +0800
Subject: [PATCH] drm/panthor: Serialize VM operations with MMU suspend
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-master-v1-1-64ce344db99b@nxp.com>
X-B4-Tracking: v=1; b=H4sIAMZ2GmsC/yXMywqAIBCF4VeRWSekkYteJVqYjjVBFxyLIHr3r
 JYf/OdcwBgJGRpxQcSDmNYlQxUC3GiXASX5bNClNkqrUs6WE0YZTG20QWt9FSDHW8RA53fUdr9
 57yd06V3DfT96hWJnagAAAA==
X-Change-ID: 20261210-master-f65626eaad3f
To: Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, Xianzhong Li <xianzhong.li@nxp.com>, 
 Guangliu Ding <guangliu.ding@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796896476; l=3788;
 i=guangliu.ding@nxp.com; s=20260708; h=from:subject:message-id;
 bh=Bu2IiveRZBUeGQx6ihlAvu9+y5xRv4tzNt/jP3kkeWs=;
 b=R/TSfGwNrbQ6ee4RHG0GK2bdcsHajc95qzlQdvbMC0cLaCj11pDkbx8brZAoEhFUNzEbMizfc
 ZZPs5oY2YSqCCbcPxUlH6sdhCGhbLw18ympvkg1/xb51IDgBusnq+Dv
X-Developer-Key: i=guangliu.ding@nxp.com; a=ed25519;
 pk=Da4RaEF1NcViZJ9TRJpon0zA2ZTO+pVjE9uhYDniLUI=
X-ClientProxiedBy: SI6PR03CA0014.apcprd03.prod.outlook.com
 (2603:1096:4:285::12) To PAXPR04MB8350.eurprd04.prod.outlook.com
 (2603:10a6:102:1ce::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB8350:EE_|AS1PR04MB9477:EE_
X-MS-PublicTrafficType: Email
client-request-id: 594462fe-ab06-4cf4-a051-b0cd7397169c
request-id: a9b27f34-6a64-4645-7384-08df56a21664
X-MS-Office365-Filtering-Correlation-Id: a9b27f34-6a64-4645-7384-08df56a21664
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|19092799006|18002099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|10067099003|261102123227099003|261028144727099003|261009223027099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: VvXJSJn9TTxg+7kjaOCnbFVStrkQH7bRwYVQ3TatVKxUl/Ku5q1JtIX3uJLfuQNVG783qjnnPZsITXAOxkYdS3BisfK4qSUKeiKGNb1XWyUIl86IDEHqQr8WHUq7chkL35IAlORTVV4trKvBehEFkmzX3f015co/Iy+j/nnO1ERBPufgAhc2VlsNo2X/s7djk+25CRs9vZLJ1C++GtRUATz+yVneTzGzyYDLFrO2ELNvAg3RkjUlQuDdDH0+plumHtP/qqfLvqhMdGrDnVIZmbfRG7mcWQjDikR1Tc6Mp9qEWu2v+MK6S++lUdH4+GteXXYnwp6hZaLGFlOg3qMqbA9/O9KHet2URLFckCPd8zzfYpou4vNY7x5QNMqEKdxvW2IwOmCaoJZaZg3sotdAlInBrXVYX042oRFKg39HnfwqS+N2Z2Ur+/7QZcRTzT4cHDTJ7/Iv1DK/lC3L2bNVA6pv6h2RzSkxpzPzdHsEWUyvbpbd+rGjfP+lnzJen2eQG6vJGCBMUEHYHJ8Od/L7IgMKGU7dh33axiR0CNJhsHLsLDUo48WpKLLafSSEYJLa5vwxNFzbuWYbgDCmYO/IAfy7nwK46uc/rMVrzStDrIu+vdTQrxyVYmMjOsgYPJZqDCCrXDdHLxLcPfb/p9jw8bpVjWFLEh8kka+cBJEvY4E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(10067099003)(261102123227099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDlUQ2FNNlppTExDc0Q5UG02NkVGeW80Sk9jRkRiVzVvcjRUUzk3VzJ2Q2Fk?=
 =?utf-8?B?RkFEN09zR2J3LzY0MkJTK1RleUo0VjNKUlN5TlFUOCtiZFRNdktSeEoxOFI3?=
 =?utf-8?B?TkRQc3BsZWdtVThuU2hTTkFtazE0ZjVFcEoyZ3U0NUVzQVQvRjk2RHhEeUQ3?=
 =?utf-8?B?R3o3SmF1RHZKa0Z3NEdUWUhLazlmSVMrZWhoSUpFQmJxdERMOVJlcGRiZWU2?=
 =?utf-8?B?TktzazhQVUFha2NVWktjNHpvNVh1QkNqZEZHT2dnb2t2cjRJTVFQanhzZnIz?=
 =?utf-8?B?VnlKVitRWjZsVHFmQTE4YTNQV2pSZXZDR1BzbUJrTHRDZUJIT2VtTmJRWHNr?=
 =?utf-8?B?VDBHME1mTThJQ3NKS0FkSklVUnBCMzN5cGNOdEVJRnkzckY4NlJQczdIMGNr?=
 =?utf-8?B?OExzYzVtZ3NNOUV3OFJpbkgwbjQxOGwxT3lRQmYrRE1tRFZvQXM5cHN3SVUr?=
 =?utf-8?B?SVVJSUFBK0dNRkQ5RWtOZ2lzYmZWZ0Rnd2hPaXk4eXB6ckIwaXpZTGFQallN?=
 =?utf-8?B?RXd0QVlNQXJJQkprbllUMk1DV1ZJSHYwSExLS2h1eTdHZjFPYVorQzhwdTcy?=
 =?utf-8?B?K2J4WnBxNVVqTXJmYVFuWXF1bldtMFdqTWhZakM1b0RTRTZVQVNLaExCNloy?=
 =?utf-8?B?NFdHQlpQalB0Yk1Ib3F5bGRHeThiZGluOUZFQkxlakR5eDRBS24yRWl4Wk1Z?=
 =?utf-8?B?UElzeGNwQ2xQd0trUmNvbm9OYWY0QjZXN3BDZVVtYXQvY0RqMWlUaU5uOEQx?=
 =?utf-8?B?OWN1NjNJdFdOTkVvRU1jSHdaaVZpWlNuNW1veFhtWUZTSEtEdFlmY3J3S2Vz?=
 =?utf-8?B?M0lQRzhzcDRKQmticFBWYlRuQTRxc3NOd1JsN3dhcDZ5YTh6Y255RU9zcEZh?=
 =?utf-8?B?cEZZNFkrZ3BLdzYwUEJZSmRZSzZvWHhrOWNrNmo3MXNPelJMTjhlenBzaFo4?=
 =?utf-8?B?SGJEOEswZ1RmWkNDNnZoU3d1cHZWM1p4SmpFbFpTUnE4SEFNZlN5L1BFNkMx?=
 =?utf-8?B?R2xZd280TXNSYVVXVFZ4MW1EZkVpYzM1MWl4QVB6ekw2dlZtMDY0QXViMC9G?=
 =?utf-8?B?Yjg5T0JwYjdtZDBlN3dxc05TS2RMdG5jcC9Kc0FqQUhueVNPVnFmSnM1VEto?=
 =?utf-8?B?anNhb2VReisvSFB6V2ZtMnVISjkxSU5zM2Q0Nk15RGFLY3JYRjVidjQ3WDNN?=
 =?utf-8?B?R2phMFo0cW9VemkxOGluSFlocGlmQ25IeERndENxYmtwbjFBVlBIazBKM2tI?=
 =?utf-8?B?SlJFN0QvelZRd2tTNkFOczg3endMK0o2bHJUOXV3Y24wVWdYRUNRZy83K056?=
 =?utf-8?B?Q3RmSHluckpJUHhtbEdrOHRqQm1FY25pOEZrcUlGYWswR1ZnY21BVWZpMUNL?=
 =?utf-8?B?ZngzckVBL05hL0d1Q2dQUWcwOCtCdFVPV2dvRTlzYVEvc2ZHV3VMQjg2bDc1?=
 =?utf-8?B?YXRNSUZKck9TUG93RS9RWll2OWh0TFJwQjk2ekhKVlVuQ2ZDQi95Wkl1R3JC?=
 =?utf-8?B?QjdncW5Vb1FXL1IyZlpjMHprV05RR3FEcTN0N0RTM0pabkVhcGgySDFLV1c5?=
 =?utf-8?B?R2FNb1Z4V216bFRKdElzbllnRlJJYUY1SzJ2cGEwM0NpSzlrV0tCZGVxVFQz?=
 =?utf-8?B?ek9BanE3VDkxYW9PWGpDL01FK3B5dVBNNzczWXFhYnVUTmJJamlFVnJMazBK?=
 =?utf-8?B?ZkxBc1k3UUdqbzBKVW42bWVZWlQ3WEZ5b3c5c01sSGpIODV1M2NYeVBhMWMr?=
 =?utf-8?B?L01kWXZiNGdZSCtlT1ZjK0dBY0F0bzMvMWxtVDRac204TzRJUk1DdXljSXlX?=
 =?utf-8?B?a3oyU095MU0wZ1FoY013U3dadzJWR2M0VkxtREdzcjFwVHNvN0pId0oyaUtT?=
 =?utf-8?B?cG5EUjFKOWNleW5iY3pHaHpGNFN1ZFlSeEU0TFhnM3pxcnE2T09tbGVWT2I4?=
 =?utf-8?B?a0h1S3lXMWVVd1k0dWJzUFg3azBWRVpuRFM1blFjNVZaZjdpU3FXNFZrZkgx?=
 =?utf-8?B?U0dUeWU1OHJjd1ZaeFJQU3N0ajdGY2ZPTWNXdzlLOU5raVlFc0tUcDJXUFdP?=
 =?utf-8?B?cDBrMXpWOUJHN0JXZlBjQ1l3NW5GTUM2UUpySUVOd3lPa3RKakNYOFZwdmhm?=
 =?utf-8?B?TnZhWTErMjdnVitQeWxGUnFpOHN1MkZpQ1NtbmEreTAzQjRwTzI4bXZHaDha?=
 =?utf-8?B?bUhGZlVsaEpKaXdTZCtIdnBLNVBZTjFyRy92djlIOGtVTHloZGNBdVk1Z1Rs?=
 =?utf-8?B?Yy9DdEVEM1AweG95Q09YSjdQbTcxdEJiSkhWVE11QVZzUkEyTThjZ2pMVGMy?=
 =?utf-8?B?QXVqTjhBNGpNaEhLdFM4eDBlMTlNYVAwanVRRjQyU1BnaGdwSUZEUT09?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9b27f34-6a64-4645-7384-08df56a21664
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8350.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:43:47.2461 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: orI8xBHDJVh5WDR8yKb7eZNP4AC88+s7SS583at3685QdF/uqyqrUKeEbjDRRIqgVBSQGDxGp4fSzWuChpND9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9477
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VM_BIND operations can execute while runtime suspend tears down the MMU
address spaces. Stopping VM_BIND schedulers across suspend is unsuitable:
bind requests do not acquire a runtime PM reference, so queued operations
can remain blocked until another user resumes the GPU. Scheduler control
also does not cover synchronous VM_BIND operations.

Add an MMU-wide read/write semaphore to serialize VM operations against
AS teardown. Take the read side around map/unmap execution, before the
per-VM operation mutex, and the write side during MMU suspend, before
the AS slots mutex.

Release the write side after the AS slots have been disabled and
released. This allows VM_BIND operations to continue updating software
page tables while the GPU is suspended, without requiring a resume.
Leave GPU reset scheduler handling unchanged.

Assisted-by: Github-Copilot:gpt-6.1-sol
Signed-off-by: Guangliu Ding <guangliu.ding@nxp.com>
Signed-off-by: Xianzhong Li <xianzhong.li@nxp.com>
---
Runtime suspend can tear down MMU address spaces while a synchronous or
asynchronous VM_BIND is updating page tables. This patch serializes
VM_BIND with address-space teardown without stopping the bind queues.
---
 drivers/gpu/drm/panthor/panthor_mmu.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
index 0e2ba526e57a..6485920aa546 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.c
+++ b/drivers/gpu/drm/panthor/panthor_mmu.c
@@ -102,6 +102,14 @@ struct panthor_mmu {
 		/** @vm.list: List containing all VMs. */
 		struct list_head list;
 
+		/**
+		 * @vm.op_sem: Serialize VM_BIND operations against AS teardown.
+		 *
+		 * Take the read side before the per-VM op_lock and the write
+		 * side before as.slots_lock in suspend.
+		 */
+		struct rw_semaphore op_sem;
+
 		/** @vm.reset_in_progress: True if a reset is in progress. */
 		bool reset_in_progress;
 
@@ -1930,10 +1938,15 @@ static irqreturn_t panthor_mmu_irq_threaded_handler(int irq, void *data)
  * get flushed to the main memory, and no further access to these VMs are
  * possible.
  *
+ * Serialize AS teardown with both synchronous and asynchronous VM_BIND
+ * operations. Once the slots are released, VM_BIND can update software page
+ * tables without waking the GPU.
+ *
  * We also suspend the MMU IRQ.
  */
 void panthor_mmu_suspend(struct panthor_device *ptdev)
 {
+	down_write(&ptdev->mmu->vm.op_sem);
 	mutex_lock(&ptdev->mmu->as.slots_lock);
 	for (u32 i = 0; i < ARRAY_SIZE(ptdev->mmu->as.slots); i++) {
 		struct panthor_vm *vm = ptdev->mmu->as.slots[i].vm;
@@ -1945,6 +1958,7 @@ void panthor_mmu_suspend(struct panthor_device *ptdev)
 		}
 	}
 	mutex_unlock(&ptdev->mmu->as.slots_lock);
+	up_write(&ptdev->mmu->vm.op_sem);
 
 	panthor_irq_suspend(&ptdev->mmu->irq);
 }
@@ -2759,6 +2773,7 @@ panthor_vm_exec_op(struct panthor_vm *vm, struct panthor_vm_op_ctx *op,
 	if (op_type == DRM_PANTHOR_VM_BIND_OP_TYPE_SYNC_ONLY)
 		return 0;
 
+	down_read(&vm->ptdev->mmu->vm.op_sem);
 	mutex_lock(&vm->op_lock);
 	vm->op_ctx = op;
 
@@ -2801,6 +2816,7 @@ panthor_vm_exec_op(struct panthor_vm *vm, struct panthor_vm_op_ctx *op,
 
 	vm->op_ctx = NULL;
 	mutex_unlock(&vm->op_lock);
+	up_read(&vm->ptdev->mmu->vm.op_sem);
 
 	return ret;
 }
@@ -3443,6 +3459,7 @@ int panthor_mmu_init(struct panthor_device *ptdev)
 		return ret;
 
 	INIT_LIST_HEAD(&mmu->vm.list);
+	init_rwsem(&mmu->vm.op_sem);
 	ret = drmm_mutex_init(&ptdev->base, &mmu->vm.lock);
 	if (ret)
 		return ret;

---
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
change-id: 20261210-master-f65626eaad3f

Best regards,
--  
Guangliu Ding <guangliu.ding@nxp.com>

