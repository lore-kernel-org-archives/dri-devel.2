Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCDB606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SeRwxKS/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7925C10EAF4;
	Wed,  2 Dec 2026 05:27:43 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B0A010EAF4;
 Wed,  2 Dec 2026 05:27:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pD7JYesJbQTjNjSFZsfrqa0vaq5rw38vupjLS6G5UphoiCR3XauYr9j4JrUL01Fo5/Iu69OSpQMB8SPctZjznZMCJYdk4jJTx5lkxPfl+L5u5d2yWJaXTvARVMY8g6pLT4Qxem98d6x7Uncq00nXdGofvnwRL4n9npCKxttlBWxwcE6YUanIaX5TKpi4NBxQmKhWF1vnszaGHRBi8iqd2lklGQuQ0XWJhMX8Ogb7cfOeJUdsT23fn92UZElddZzy4xDeIsnO25FQfbgE+rSii6/s+EJ7AEJEl5DbiTAmsN9AknQ94VOayzMRM5UCUNcPdvp6Ycvz3BBWBfGJ6xOgKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DzwZkha+iZ+vFUY4QJwKt/WbTTx7+moSyCZXMsHprzU=;
 b=UfLrb9Gwv3oFsgW482r+fQsWRftfLMCcTvV7XnP3TiZ/iZ0KG5xXn9riJDjErFNi/f3gvyUgwvdPZ5dUBpp0GNKC6afyKkkVncR18F51x+w9SaW1nq+lz8G0/KKwtFZTpMZwoLrWzJjnVfcBFLtBoIh4FeDNYPAsLz3kVl74MFeZ/xQc93+eyTLPLjLRAgpj1E9dPCryByhvgj1ZgUSdCZJN8ArAQ5WzWJcyw1Bv32hFQUUy3Due4qbxu3bU1/UH4fUsG2pxPReclmWFi+YJqinY5lPoTAsHFv/98fguTTfUlg+bYQHYfZVp7871jzq0joCTc0+kQfLEomnKNr6pbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DzwZkha+iZ+vFUY4QJwKt/WbTTx7+moSyCZXMsHprzU=;
 b=SeRwxKS/LW8jaQX7m2FmfJiedh5+i7Cb37vR6RWCp7AL0SASKJMYyV7FrnK0FRn8O872d3FO6aQ8o/DAVx3uIIEmHAxNMXq38ZgUdWBHYAJITs4tIXFyX06qo1iznJOWFqeKRXHXYohgn0S8mAlpWq91iTqsUJcQ34TNOdtxjvi6O4PlfmMUlLe0krKNCTB0p6Jkv2m5gog6tstaxxD2XTY9rBPM0KbaWiliHB4X7g70rzbt++3xeOBwtiflmDpwTy/po1ZpCZBFi7Hj8tWQIxroJANlWnmcZrVr/RPf7yKndfFdaQTzvsSFvWg4ciNsv7pW+tzn5J9ne4rkyap6HQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM4PR12MB5819.namprd12.prod.outlook.com (2603:10b6:8:63::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:27:31 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:30 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:31 +0900
Subject: [PATCH 13/19] drm/nouveau/fault: Support physical addresses for
 GV100 fault buffers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-13-758af3553ef6@nvidia.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYWPR01CA0009.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::14) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM4PR12MB5819:EE_
X-MS-Office365-Filtering-Correlation-Id: f9d363ae-5751-4169-2c66-08df5034f612
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|10070799003|22082099003|10067099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: jY1LbOmmqNA8Lanl9+IkVI8rSFs/iDxkBzH7Ax5utQ3xUyYbN6LTIesX/54IZ0F9/V7fFNIQjE/J4SjTcpBbvDMHW7RK2ppB9FB/AXz5HjLo7XKEcy2AOwKNL/2JpO+JjoKmiYixwLTL0WSAfBI+SiAyu8qAx68Nf9NZdOmMTAzn7ue6/sJ8Xsk5rJMeYU78eoC4WGhCiOWXuaWStL5yraiHUemp//9BT1BdWx4wxeReAzzsYUN5xXwOJ3+quw96Vo4BhpvDtCD+ZvNAvcL3ZMjBtzCCuPQujhgeWLRjaVhd8XEfPlVRYFH7rbler3TturRUlFCKXC6LbwQcIFqxFH/s1Q/m/P6BoKeNb0jZVe2Wr47tuL7VU2/19X2ZJf7C/hLegHrnUAb85IKr2JNkUqjtGpeJy1sqF8m5JAHXuKXLs9FpJO0FAHrJDAbpFjM2JQPZFF9+P2I3gArbPqLYbD8mBGBBdL9Wabwq2dmVVACZQ8n2szvApNPSyMeMwCei6vuexVaLzEdAI5pZMqA1MX00K3ysEbhw58bQ57de/7lMh6vVKu1LgFYXinM/0mNZLhOkibg1+boD48ZCNCuqsEe1pBzpVMWOjKoHuLu/0RFjf6H6tfRj7izlLDozJBzSPOnoCWY0XiDN+yqQ8senRKkLWNhMTyKx+aKHtCkBRH8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TjJUMDFOcE4rUHVsRzVob3BzQlVBdFZKY0ErbWJlSmVqK2IvdnIrTXQ2aGF5?=
 =?utf-8?B?UUgvell5ei9McTB1cTY3L0c3SGFBK2pNeURYeTk5MnREekdaTW56aE9XRkR3?=
 =?utf-8?B?ZWRCRHRvdFBZb0VRS1VrY3dLK3ZQZjh3WU9GRitLa3FpRXE0L3htZWNEWC9E?=
 =?utf-8?B?dDhLL0cyVTdudHVFZ1J6RlhiZjJoSXE4SmxIVCtRUGk4Y2MzR3V6UTd6YUpJ?=
 =?utf-8?B?R3lSSUhjbzVBeXR1OUhVeFF2Q1k3NXVSK3BXSTJod3ZDTTVwRlVsd0RtSXMx?=
 =?utf-8?B?T1hVcG9CZkRYOGRuazU0WWNSRUFTcTMwbm45V1BkWFdOaWdRK3hiMkhZNTJX?=
 =?utf-8?B?cHU3YXJaYmZsRDNJMVZSMmtFT2hjdmd1a2xyTGZ5M0lobG9XYUNaUDVCMWFw?=
 =?utf-8?B?N091TVJGK1ZMcHZlM3NFRFZJTlhnOEdZTzZ0QlhtV0R5S1l0SnZMTVExRXM3?=
 =?utf-8?B?bmdHaGRlQ1dFVzNLMnNmNkZXbVlxeEVhVU9hQWIzb1o0RVJpYzFPcWdVdkNX?=
 =?utf-8?B?eVl4eHF5ejFJTEJlemc3eW8xa2xqb2FVWnlwbkZMblp6NHcxdDRuRVhxdWdF?=
 =?utf-8?B?Z0labG54VCtLL2ptQ2lNaG96NC9FcXZtdmFJUDIreVZ4c3l2c0xLcGFnMlMz?=
 =?utf-8?B?c0NDb1RwaDFVWEZ5T0tZYzZ4b1hBbG00QXdzOXpTTTRRV0xyTFRLYlJLRlZU?=
 =?utf-8?B?TXhuckF5Qi93U1QvMlNhSTNYbmVpWS9JYitOYSt1VHkzc291LzRmb05BaTcz?=
 =?utf-8?B?L2t1WCtSSHQvRkxxTGM4cDVTZTAzSVFTTlpaUnF5dUdoU0FtOXM0cVdUQ1U3?=
 =?utf-8?B?TzVxVUsvZ2JSQVhqbHZxb2dBVFFoMkxVZWJiVGtZQ081UC81d3pxT1pvdGFD?=
 =?utf-8?B?dzM4UWFDQkNpM21NWnRVUVNISldFN2w5V21Jd2tBV2xENFQrb2dMSUZ1K05u?=
 =?utf-8?B?MGFxNmlOaTdzMWdCYjFEUTdhSHhSdUtoUU1VUXFpelJKeUdKbit6cFZmd2dI?=
 =?utf-8?B?Y0N3ZVprRUIxbHcwNTdLN3FrUEt3a2tsWUNrNWdXemF0MVZqM01sUzZFaWQw?=
 =?utf-8?B?SFVnVGlobFNzb0RjOER5QUZSMnRpVjBMSWtWZTQvN1dHaCtYQXBaUDM1QjVL?=
 =?utf-8?B?bERMbjZDcW42MDR0LzVvVEdlTFp0Zko4VHZHaHgrLzFiUnlUblRXeDhRSGw1?=
 =?utf-8?B?NVJmZWY5R3ZZUzQyVmk0akJzWFlld1V3eXdwZmR3SFlFWW5yMkFuaVhQZnZl?=
 =?utf-8?B?Mmd1c3lyaStWVDgxcFprZlFKUlBqK3VISks5K2hrL1ZIY2pNZi80cXhjQXJm?=
 =?utf-8?B?YThpaEdrRE51bSsxd1RoamV2dVZtbDdGQXo3Q1ZDSnc4Y0JQVkw5cHZvWEJu?=
 =?utf-8?B?cHNCUkpnYWxET3JveDlBNEFoNm1pUzhMNmdBR1dHQWk1TXFEMk1IYUpjVXR4?=
 =?utf-8?B?K1JyekxJTm5sK3BxNVowK0lYdzhGdWNUdTR3NjJKUHVUSFZtTk1WTXZOaUVu?=
 =?utf-8?B?V3RNaVJqQ1l4N3hYK0oyWVBGMVBKdnJTdGFteVlkek5PTTdzQnkzYTZCRDZr?=
 =?utf-8?B?WFJPSWlXazlkYUZNSkR6V2lnZzlIdUJhRC8vYlhXUWVuYUU2WGRUMWdQbklq?=
 =?utf-8?B?by9QMVpyL1lZYXFuT1pwR0hLNld0MTlkZXEyYXRiV0E3aG56bXhLYWpSZXFy?=
 =?utf-8?B?Z2dDMXJETHdFTDl6L0I5MjJOOFFuYmhyZWhNT0VYdWlhazVTWDdBTkJQeVBQ?=
 =?utf-8?B?RE5YWmQ2STVFaHkrdFlZYThGcFNwenJncEFYVWh5M2lYcVhneXZVU241MG9C?=
 =?utf-8?B?cWxZRmQ1OWRhM2Y1RlpzUEpHMjVxZklrdGhjYWowRU93eDNCT01YcTRLd0E0?=
 =?utf-8?B?eWdQQ0RnYkoyQytQR0F2Nmw5ME5Ubkg3aktxRWFsRWEzcVRaM0d5UVpXVHJo?=
 =?utf-8?B?T2J2cE1TcTVqOTUyWnk5QkM5T0orZDdaRWNoNlJ2eUJHd1JYMFgxSjl1VEMx?=
 =?utf-8?B?akJ2UWhEaEhvdE8vN21HUnV5dTlmWkV3Wi91eEVqTGUxUkx2OTdDL1oxaEZv?=
 =?utf-8?B?L0VJUDJRdWI2UittcTl0c2FMb0xpcHk3dXRxckVvd3lLOHZhd1IxRmMrZGd6?=
 =?utf-8?B?TUZmYlo5c1ZYY0RySUtnWGkzaE0zbHRLaGRDYmdXQWwvRWRmeGUxTkp1ZWcz?=
 =?utf-8?B?MDVGRGFMWUJ4Rm82d0VXbWZ4akZFY0JTSCsyczYxcDJRRnh2ckx2NHR4U2Vn?=
 =?utf-8?B?MHFjbDd4Q0dXNHdFb2xRUWE1bnB4dVdYa1gwYWoyTHpxUnROdzdjTmVBbHRI?=
 =?utf-8?B?Q3FxSFFqSWpyWE1KVXV6QTZ1Y0RvcGYvc2d6NFJmREpJbk9QVHk2NFZYL252?=
 =?utf-8?Q?xK91SBQls291kvDnNbUmopu8X36WmUgIOwuhbllY8S5ae?=
X-MS-Exchange-AntiSpam-MessageData-1: 5+fyl4f83HZ9/A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9d363ae-5751-4169-2c66-08df5034f612
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:30.7916 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MGSPQ8NTJS5P/2+6KRLOobEuHL5GkvOYtRg+iWURHSBY3n58B/aJSrFP6HdC/zGmUqyHFpzQQvyFE3l9SxswdA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5819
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GV100 fault unit takes either a BAR2 virtual address or a physical
address for its fault buffer. The current pin callback always uses BAR2,
but GV11B does not have a CPU-visible BAR2, so in such cases use a
physical address instead.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/base.c  |  1 -
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c | 13 ++++++++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fault/base.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fault/base.c
index 92e38755c218..b6b7e3bb616b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fault/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fault/base.c
@@ -91,7 +91,6 @@ nvkm_fault_oneinit_buffer(struct nvkm_fault *fault, int id)
 	if (ret)
 		return ret;
 
-	/* Pin fault buffer in BAR2. */
 	buffer->addr = fault->func->buffer.pin(buffer);
 	if (buffer->addr == ~0ULL)
 		return -EFAULT;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
index 1acf402a5735..9fcc1d6fe5ad 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
@@ -211,6 +211,17 @@ gv100_fault_oneinit(struct nvkm_fault *fault)
 	return 0;
 }
 
+static u64
+gv100_fault_buffer_pin(struct nvkm_fault_buffer *buffer)
+{
+	struct nvkm_memory *mem = buffer->mem;
+
+	if (mem->func->bar2)
+		return nvkm_memory_bar2(mem);
+
+	return nvkm_memory_addr(mem) | (nvkm_memory_aperture(mem) << 1) | 1;
+}
+
 static const struct nvkm_fault_func
 gv100_fault = {
 	.oneinit = gv100_fault_oneinit,
@@ -220,7 +231,7 @@ gv100_fault = {
 	.buffer.nr = 2,
 	.buffer.entry_size = 32,
 	.buffer.info = gv100_fault_buffer_info,
-	.buffer.pin = gp100_fault_buffer_pin,
+	.buffer.pin = gv100_fault_buffer_pin,
 	.buffer.init = gv100_fault_buffer_init,
 	.buffer.fini = gv100_fault_buffer_fini,
 	.buffer.intr = gv100_fault_buffer_intr,

-- 
2.56.1

