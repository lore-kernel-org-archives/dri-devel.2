Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D19606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TDsb6j7m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18E8910E392;
	Wed,  2 Dec 2026 05:26:59 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFC0F8911A;
 Wed,  2 Dec 2026 05:26:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Egm7PlV6CIkGd+B5aJMsYleCBn6cUu8YiPZBPKEr27purt2+BQgYri92PgB9fWQt0tl60F9cyS7CBuZnd2sOF6k/VEqJcYEWwMwDm6jMyfaN0BJSWKZwCzBhrpOZDn93uHDxr691H6y2gzMzz1x60iU3/lvXhR+NWPY0fFGbq+L1MawEOGOMwLMVN2yqbERMMMndqbK7zx+WmBTKZxCR5/XSgeQ2PRudejd6Bocmxd5B7ycU9n/IV7G80or2rBT3uI19OmHvtyWcS3JJG2HTyoB5tOO9Ccc8HeRjF97qXec2dVUgFpupdea8ZPTGRwFq/XCIN7jO5JitY9DPiQqknw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lHemgyV4UZwP9rOvg/GWNWycih6iAIEBwuWFbEB9smM=;
 b=NNTagbSI7SNnwzix4lSXayfNfAU0PuDm9h7C9fQrNmhNWa6aihdqTPyyvD/ocv9a/IDSnOTGQbszjv4DAPRUyK/+or2c3C9iSvgNM5BhA24q+xUBBV42N8wcV3YsIK1Z3XPYLfFWij+zPAdVXKIZQYcJD+3TWqn/YOPrt2yatKEveK72+5ynFsLRY29/z5GhLB0YZDIXTLSYDrVtZrNL16NPHRCopzgKS9mndWSetxnnNtq9gw4SUuithVJ2RDVQaMOrnaf3BgkxRrsxLqQLv/1MFbfA4hWN5qVOGnYFaSwwyEk0rDAR2IRUmC/gaYwrOU243Y6lE6R6wKzFLPnH1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lHemgyV4UZwP9rOvg/GWNWycih6iAIEBwuWFbEB9smM=;
 b=TDsb6j7mDn2WwnqkirOoS1G2OmtU/gs1Kb+zEvx4mDaisG1+exnBWVt9eIK2NVwcXOXRnAtI9qrDgJn37GaVjVSZWJMWKqk3c3lPuziS5N7OG0b2618Dg1kg2/L90HTyvbNsx3SjavFifXehPx8N/cnhe+mHcq2BKoJTJP7GkSI9trh0GiB2IL09bLVZ4/qCg8f2EinzA/RyGt68Cn076HnjAV2aZ2AnXMfoylBng3aEszapcTy4ic9NZZ1kB7l15JYaAn/69dCzaP7XgFTMz9lMjWDmRV5vPis5VhkyAIu5Q7j0tk9Hni2fN13p5OZGLVmndtrcFqBYtoQ79ZE5PQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:26:46 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:26:46 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:19 +0900
Subject: [PATCH 01/19] drm/nouveau/fault: Widen engine field
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-1-758af3553ef6@nvidia.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>, 
 Thierry Reding <treding@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYWPR01CA0012.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::17) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b440ae3-7f80-4a9e-a864-08df5034dbab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|56012099006|11063799006|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: PXRVUHcXiNKWq/DMc2yOlaHoxah6M7GvkjRaMTQJS98qf8NqUmnVboWmKQ4y/7bsFuoF5H62AnDfJLCPP6Ulv8rvyWqSXp2QhSNSLQznBIl3A+Hxs0rq+ovTOueuvQ8n8+zWbNLCeaQOMBwNpkzkfeccSJcz6WfdhRkBfUXZe4eFZNRzMYS9qOdWBUHF98Ku19jdV+WmstKiYMlHlvq1W3kv4WPX1VcJZkZSZfFsdAHlOstDNnzRUmF78FtsVRAd6toVNwHJldboI5aTk8hxuV/OOAvRDUR87XZDsgThMQv+cDqIk+ioG63a3G76P1qj9nLDLmfDCNX20aBHAsWzAw20x/0BIStWNOXO42pt+r2E9XSuwebJvdvn3J49v4ceSi+saBTdmjy33578SYYR+etluyW1FapAARYUos/CEwPuU2UsysarBxoXCcf7Om3uy54JUpmr2q7XNsSq3NfLOnr1+sfbPH7zw2IveQxP6tV6OT/4ClUfjgzL2Af8pZZDRnVgxJm55bwNQn+a6y9fz0irFWXsNt0bTTSyT4as9qxhImSHo2QJiBRIFdprCsaJmScXA6oNn1vmbgSM7zQKC2yPAVAd5N02ahU9Kqc0+N6G5bLeINpCwGmtpj3gWFlWRXc9PeT/+hl/kO1RAx23QXVWxHqyz90XXbf5RPgL/2I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVF5SVdRc3pVdGZTQ2MvZnNzcGxsU3plc3MraURpUHRsVGQ1U3lBVnpsK1dY?=
 =?utf-8?B?T0hPOFZkNzBMbDlGclJ4bktoQ0I1c0F4ZmpjVFZYZm1HZW5pbTJ0WW9ZekNV?=
 =?utf-8?B?YWR2Zk1TSG95cDN4S0FXQjFFUHBBZlZ3a3JvMXNDTDViZDlZQXdnU0d3U3gw?=
 =?utf-8?B?WVJuZnpPbStJY0hLWHBSM2ZMTStINmVWMXhsSGllQ1hxTG5WTkRCQWY5ZzBP?=
 =?utf-8?B?WDdOb1I4dWYzbXpNRlhjakFHOXRmdFRVaXBSbkVnQnhSSkZVWk1icFVzV2Iy?=
 =?utf-8?B?c3BRZElYNnVnUkVDMldYMk81WlJyZU5Wdko5dk55bFhERWc0S0hPbGUrNnpT?=
 =?utf-8?B?ZHRpeDgrVW9iaFAzSSs3c3Z6ZXdmZ0d6L2hMY1ZrYWdGWHRvcE9jQ1g0ekRL?=
 =?utf-8?B?bGVieVMrZXl6ZkVUMkUwblMvYWJuNXBGVEVwUHBwbHA0NHNuTXdQUGIrVllK?=
 =?utf-8?B?ZzVuSVdRdmxBZTF4bW0waHFicXp2Y2ZtaWVtMndDVW1hb2J1Vkl2OGx1YVR2?=
 =?utf-8?B?SS9VZzRkbTFsM2tYREtJVnNub3JLdTh5aFBzelR1S1p2N0lkK2dZekhjSFRW?=
 =?utf-8?B?RVJmbTFtUFAzMG9wYTdPcmxDNmljaGJwbVk5cFc3ek5zZWZza3gwcWQxcXhy?=
 =?utf-8?B?Wk8zcUorZVg1eVdXZWlNV3RDVTZsemxPTUZZcFdxYU42aVl0OFBhRFo5SThJ?=
 =?utf-8?B?VkxLT3Q4cXZQcDBKeWgrb3ZkaU9qQjJKQTJvbTRJYXUxUEVNcXQxV2VsT01s?=
 =?utf-8?B?WjM1aUFLaFFSYWU0MW1EU0JSN3lOZDV1VzJkMVlPT1RBTmw1bjdUalFLaGNH?=
 =?utf-8?B?M29LVGlnM2F5WXlxOTA2bFpiVXVaVWlIaGFTaVlyL2VBclhXMWRtbC9peHdJ?=
 =?utf-8?B?aCtUWHRQWU1oMDROQ0RTTHNKQkNlS21ZUFBrTUVmUE56SXB3em9TMjVFTnZH?=
 =?utf-8?B?VmpnUmlGOHB6dXBrakdPRG9UUlU3Szc1cHZhSUJMVVRRNWFSUG92ZjRYN00y?=
 =?utf-8?B?c3hGWHZPa05hYm1kYnpqU2tsL0h6TW1DT1BmUEVNMzVRL2pPaVdBY2JIRW5C?=
 =?utf-8?B?cEs5TkpTYkhBc0l1YXRyZExmYmtydGhSQXlPS1hoengwZTUxejM4RnR0bk9l?=
 =?utf-8?B?R3FsL3pNSW0vT2Y0Z01qUklzOHBaQmZKVElCVnBzYlpoUjVVWkVMS21QeC9I?=
 =?utf-8?B?S2hoNWRKRGV2VVIrYlJhVm5rcVJIN2dSWEk1Y29pNko0SHZ1YU5aQ3FCNnpy?=
 =?utf-8?B?N2tyOW4rc2o1RWE2T1BCWnZTSUxXemhPOVBrbmdpREdDbGRDZXVhWjhkeDla?=
 =?utf-8?B?T2htZ3V0SFl6ZVhGdExKeWdKSWNBT2lZOVd3SjF3U2VQQlBEYVMreTlRWTgw?=
 =?utf-8?B?N0NLQnlDbGRqQXhZTzFESjdvOFhOV0NuT05FR2tlOG03cHVEOWpwbTVneWV2?=
 =?utf-8?B?N1pibitnOUswWlJ0UG5UUjFYTnlzbmJKOFNEUUt3Z3R6dnl3SVRHUy9rYnBS?=
 =?utf-8?B?QlBpbERBbHlOeXpUb1phQVFURmc2RkFvQkhKT2F6M3FNcEx3WHV4cjBuQU5C?=
 =?utf-8?B?bWd3RXlRNk9TbWtZQ0VGL0VudUdLdGwvZm5JOS8yM1NlN3FESmhDb0RBMDhK?=
 =?utf-8?B?TE9EcFZtTUJaTVI3QTVyMDd2WUZuc3AyV2hNWGtTUWJKRnFLam96ODYwcEVz?=
 =?utf-8?B?c1c2SkxGU056Qkx4cEtFRzY1R3dUKzA2ODdUVFpKMFNhQ2lNaHlBcXNJdG9J?=
 =?utf-8?B?YUVpUHJ5TnBwa2ZyUnl0MnhPZ0YyWThRWWdwUXJEQWMvVjN5T0NZbnN0M1U5?=
 =?utf-8?B?b2ZMank0RmxDREJPK3FPTUxCMG1hQm15ZG94SHlEcnZBMktlbWcyZWIzNVlF?=
 =?utf-8?B?aDAzYWIzZXJiemE5ckpSRUVYaVcrYXpha1QvVWFicisvQyt4cGVUM1d3QTl2?=
 =?utf-8?B?TWJQK2tLZnduQ0phUjNIdmEvbTNhUys2V01TS1JHSkViemZKM0luc3M4N0N0?=
 =?utf-8?B?ZUFUNk1ERFdoMnJhMTMzUXpXUTFDdnlQc2R6VWhyaTE5QktWcGEyKzJMRWk1?=
 =?utf-8?B?K0d4d1ZodHNkTCtmUHh6OVJYSnpqWTQwSVk3VVF2b0NpbGRjcnhvL0VIVFFh?=
 =?utf-8?B?SVVwZ3RuWkFVVmZnYTczbXFlSFoxZWJkNENKV2FhZy9qaHlybFh3T05Fa0Rz?=
 =?utf-8?B?VDAvY21HMEVoRzI4TktNY3FRZ3ZhbFIyZVQzUWxQUlQ1THVJVVlhQk4xeEFG?=
 =?utf-8?B?TVl6YzA3elJlOHg3YThadlVmc2ZWZlovQ0hrQ0hvaXZrM1JrcDByODMvSDdv?=
 =?utf-8?B?dnB2Y2g5KzJGOEpZNWFiSEVWUkRnaVRvYXdsZnZlL1hBbVVQNVlJTk5YbzUz?=
 =?utf-8?Q?g9wm+GhZ//Kuupsub8tfYkDC+YYF0VpB1oHB3J7+h0gRi?=
X-MS-Exchange-AntiSpam-MessageData-1: e3tyeOmd7vYVWA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b440ae3-7f80-4a9e-a864-08df5034dbab
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:26:46.5093 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AF674Mi8vzPKRZxIfHM83Izcyhh/suBsN4AaYBoIhngRYM8eGzhsN7JKLfXLCG3gqFCm9ECh+8ZFYblg+fjbuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN3PR12MB9595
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

From: Thierry Reding <treding@nvidia.com>

The engine field in the FIFO fault information registers is actually 9
bits wide.

Fixes: 8b811951c604 ("drm/nouveau/fault/gv100: initial support")
Link: https://lists.freedesktop.org/archives/nouveau/2019-September/033796.html
Signed-off-by: Thierry Reding <treding@nvidia.com>
Co-developed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/subdev/fault.h | 2 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/fault.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/fault.h
index e40bbf378a8d..263e7cedee33 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/fault.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/fault.h
@@ -25,7 +25,7 @@ struct nvkm_fault_data {
 	u64  addr;
 	u64  inst;
 	u64  time;
-	u8 engine;
+	u16 engine;
 	u8  valid;
 	u8    gpc;
 	u8    hub;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
index 8e34d40e7649..47e34943b77f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
@@ -59,7 +59,7 @@ gv100_fault_buffer_process(struct work_struct *work)
 		info.addr   = ((u64)addrhi << 32) | addrlo;
 		info.inst   = ((u64)insthi << 32) | instlo;
 		info.time   = ((u64)timehi << 32) | timelo;
-		info.engine = (info0 & 0x000000ff);
+		info.engine = (info0 & 0x000001ff);
 		info.valid  = (info1 & 0x80000000) >> 31;
 		info.gpc    = (info1 & 0x1f000000) >> 24;
 		info.hub    = (info1 & 0x00100000) >> 20;
@@ -140,7 +140,7 @@ gv100_fault_intr_fault(struct nvkm_fault *fault)
 	info.addr = ((u64)addrhi << 32) | addrlo;
 	info.inst = ((u64)insthi << 32) | (info0 & 0xfffff000);
 	info.time = 0;
-	info.engine = (info0 & 0x000000ff);
+	info.engine = (info0 & 0x000001ff);
 	info.valid  = (info1 & 0x80000000) >> 31;
 	info.gpc    = (info1 & 0x1f000000) >> 24;
 	info.hub    = (info1 & 0x00100000) >> 20;

-- 
2.56.1

