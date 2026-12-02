Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAD6606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l9cE0Y34
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47C7510E8EC;
	Wed,  2 Dec 2026 05:27:53 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 368A610E8EC;
 Wed,  2 Dec 2026 05:27:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gUyV+hvegwC0sobL/tXBzbusm4C4PYSqQ1jxM2pQkuuljz7NI79371tKGWGdTlM/hHZDTq6R9DbfiIlsVrzY9RViJeNF8gAwYC85sm592BCzzCpCjWD3JsrLIDMgb3Ms4srF3AmG0N7xZJyhcT5dN/hVB9bQb+3tT6nsrfvH6u2cDWLpFtINBLGYiqkccRnzZ3S5BHPviHqNCQjOTYh8l3xz5wegguJR7/dhzLQfVstXQIBapAOgc8fewRZISeww5X0JlFmolytbxXTwR3UaZaWIExyN+yCvXn4ukMpK6Jdc7S7aShS03wqF+HStPU/UciWhd9ujNJj+/TbJ4QHTBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5UAv28PPN9qV76Ryw8JQorqqNJX576z/9y7pVZrOScg=;
 b=DO44+pY129aSJ/r1yFaM3gE56fX2lby3X4sjJyz7YQO4jB6DonsZl88b8WrNn7JbLKVgzd05n1zA8L2hoHUh0B/NLil+tX38YEbE4R/RERPVf/zLHTA+avZT9BVavAqGXflUihAPl0rW4OJVYS4F7HA5JQpE8p0edqw8/DIv48qLYXgCmKYKHqUXor4ABAFk+2YJeMIclMlrD0HlPC7eftSOzuiLqKOaZB2PePxZUdl8v2Jf4yjAfwnyyw9HrzSn3Wl51a4ajrD9jWqIrvJzzg/gJfF1OM/C1g+unDgqdVBpjtTt/FHzbOE3kLKRC2uY8FP5XEBKC/JaELSPeo8Vzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5UAv28PPN9qV76Ryw8JQorqqNJX576z/9y7pVZrOScg=;
 b=l9cE0Y34QDZO8gNymlLrj3rTG6XifWX46eCyull0T0LhaavyXdWXnZ57MGgg9B2ZIV3JqgcpzInnwfHTuBfm/kgMtUmYer4xtbE9NMrC+y7jwyF3D/vp7nlqlxO48cFbKMpc8cNUeNPoTH5cgLoMBHLbwD0bNjdjlw+t0L7/9nGeE7e/94V/9sZop8DcZKNvbWCxd9swoAKTmi85lHmqpMEqcyPt648tzvM11nNtN6YVpZppbGHiRZ52+KoIg2aZk16AHEzDz2dC44C+JB6V/sHglmb7iximcVyt/wbno7KIWCz1wYEit3RoBipesmpp4wliiwJHU5S8gUzpN5hdqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:27:24 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:24 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:29 +0900
Subject: [PATCH 11/19] drm/nouveau/bar: Add a GPU-only BAR2 address space
 for GV11B
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-11-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYWP286CA0029.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::17) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a26298c-578e-4459-b8fd-08df5034f1fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|6133799003|22082099003|261009223027099003|261021121427099003|261022105027099003|56012099006|261026140227099003|11063799006|261021123027099003|261026121527099003|261022075727099003|261028144727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: VvItCUwBx46W3LUAtnPj/7Y5gHHsYfjXwb9LA9VG0emeipn/jnzF7IWwtkUXM57o+i3J1t90LdLWfPS3Q+FoGqKI9yaFzpQuz9DTNeOooXqOnKrZfQRHO8wfCFPnOgPOTDMagPItopaCuH2ssM5LCjrFNEQiGTiKrlfz+XwvvJTX6IsNOTjDkiDUicYOUZ6I65GU4oiDxKWwxolSj+Ej4zK4VKPTVWzPL83sETNRq5hitl2sSjq16FdasNQFNgm/pWhtE0zzS1A2DUJR38GoZn9dX0OXBCtmCZfb/omfVq/LTFcCKX4JVEke6X3yHbyMOjrq1tWg6vzugpX2NmNj2HS0dBM9sWxyb2UCiarAHGO2+LKAnMukaYLepAKMKpQaI3JIyXS1iS56MhxkDY3u6fc7g2W8dIcv2nUU9gGlJy8wErQkH7wko0Ivqrbzzm2QYVAQJeTQfsgHjaNCy3mSxYfwlZezD46QXliCvtFf8GXK4efTMscbaJPMxCMwyrwKQX5d+phSJLseNQ3aXj2LS7ncLtPR4djwccw1p/DIfYtkFlBoISZei8WUlnSMTLGYB7tj2tNAJhB6vZtfz3VzzwFtm3VDOB716mOLDaMNt66lFmxjyk4M6g9TqsL2e6bCDAGmQMn6sykkkJM7vfVD7QLS1oqRbVWbTq6BbzREZ/o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(6133799003)(22082099003)(261009223027099003)(261021121427099003)(261022105027099003)(56012099006)(261026140227099003)(11063799006)(261021123027099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bm1QQnNLKzZpV2F3clFvaFl5RW9WK2lpRElNcEp2VDJMdFZlMFNiWktLZkJL?=
 =?utf-8?B?NUtqeEJUVzVZelgvMFVKd24wbHluNEUyaVk1U01mWFJ2ZGU0MHNqWVNzTGJY?=
 =?utf-8?B?bitoYzJ3Z1BkQ3p6YVVMZEdFaHVzUzdlY3Y3UUwzMVhHdEw1UnpmcmIzSmo4?=
 =?utf-8?B?VnE2TlA2Sk9wcUpFc0ZXSTZ5V1FiVTNDdzJoMUhhK3RldW9xR3MxQ2RQUjZv?=
 =?utf-8?B?QzA4ZEtKTzdtRDFKQ0F4eHlXZGRYVHNkeHZsaU56WS82TkIyc1paWDVVTyti?=
 =?utf-8?B?YzQwaTRtc0pwUXVwa0Z0c3Bjd1JhcUFXcWV2eElvSzdsZWVHUzJ6MjlVM05j?=
 =?utf-8?B?ZURzY2VGTTlmZWM1b1puaFZldm1GcFl0bHk3akE5dGpmZHdkMWlmOG53M0RE?=
 =?utf-8?B?RklHRGs4bFFkOTlDbHljak90RndyaHNLRkxEZzE2WHY0dXhnOE5BalhBaG9r?=
 =?utf-8?B?dHl3bEsxWVh1SWNReXJuZlpCd3NNQllkQ29VUmd1Ynd2enZuY21GZy9NNWJm?=
 =?utf-8?B?SS9BMDlRd3ZBRkdmRjV0QTFGby9hMjMvUG9JbGFHTFJ0bUQyYnZNcmE2THhN?=
 =?utf-8?B?Tm52dzM5SGl2VGhhUmdhTmx3a2NubmFhUWU1TGQ0a1F4YUR4ay92d1Z5S0l6?=
 =?utf-8?B?K1BiSXVuM0ZFaUZJc09VOHgxZzg1bTRLOGVqemV5eXNkS0tBcHFkY2owVlhk?=
 =?utf-8?B?UW9xRTNzTi9YZy9uc0hpSGlMODMwRmZZS2pHVWVVZEpUekJHellQOUJDOU5S?=
 =?utf-8?B?dkUvR1cxakd3dmljNHJ6TG9tM3F5T2pLMzV0clI0TXRvR1JRNWlGRDd5Z2s3?=
 =?utf-8?B?UitoTnJ1c1Q4NFp4OVJFbmpEb2ZoRVBSS0pCcVBGeG56a0VvSmxvbUNDMUN3?=
 =?utf-8?B?Mm5zS0tBMitBS3pmNDdvRExBU3JSRlVWd0hteHY2SGszZm5QdHN2ZHVaaVNs?=
 =?utf-8?B?WWd1QmtEL2NiUDBFV3BnR0hlejBRSHFVSGVVdkQ4NzVuUDFIcWZzK3VWdFpx?=
 =?utf-8?B?RmJjd3BnNGU4bmF2N2taUHFaUkhBUmQxbFk2QVBEcGg1WUhrQTRmT2lHeWsv?=
 =?utf-8?B?SStCZWVLMjUyWFdsRVZrOUtCUTk4dVV0MnVwMU1scjAvNXFWa2lnVUxVdEVi?=
 =?utf-8?B?bXc2eUNRZUdkSkk3NWNmamhzKzhDZldKb2lOTG5OV2pna2U3OXI3Uk9zdDNk?=
 =?utf-8?B?NG1FR2pGM0JGM0s4TEQ0SGhDMUJVZzdjblJPZWNpZE5aSzVhYWIrRXhBUzdM?=
 =?utf-8?B?R0xXRThpbCt4YUlrTnRSb3VEZHc4Z3FSOXNqejRrTThBdzRseno5WWhzVEgr?=
 =?utf-8?B?cG9TajBNUVZwQ2dVUEM2cDJVRm1RNHNucWNpRXk4UUVlbFdtNStJOUZzTjY0?=
 =?utf-8?B?T1A3K3kya2puckVHRDBUK21uYkRsWmVIc0dZUTdNNk5udUZkZWpoZlF0ODRU?=
 =?utf-8?B?eHI2eG5RYlBaQjE5aFc5MUo3THA3cnQrMWlWL0RLb3JDS0lZM01KdVBpMEhL?=
 =?utf-8?B?TFUzQ00xenZMY3pUUnBuRnVJWTMrcUhlbHJwejNrZmU3K3lmVHZidnh3UUI5?=
 =?utf-8?B?eEwzOGFra3BhZGxXYUxFekJybkNodVQ5RjNkVHFoYzJUVlNwZFE4eTFjVEJY?=
 =?utf-8?B?LzE5Nk9Ma0RscVNEb2xack5NeE5HMmdiLzFCU3AzNGxObnlXTG9KbDd4SWtW?=
 =?utf-8?B?MVY4S0ZNTnJBQ0pGaEhzempZRm5SRjc0eXhSTjdUeVpZK2JjU2V2U1hOT3FR?=
 =?utf-8?B?dGpLSjFzREJvd3E5VW5BeVdXRFo3UDA2c1EzWU9OVVpqUXlmODk4NTRKeVVU?=
 =?utf-8?B?OHRnQ2RjRnYrMGFWVkcyNTl2T1p6RVhwZ2ZuTjBncDhTWllYb2N6VkdzOVVW?=
 =?utf-8?B?MHo2TkFZLzFiNkp1dWN2b0l3SG5sMGorS2NYVGdldmJITG1MRmVQZ0wrTlli?=
 =?utf-8?B?YkxQdFR2UkFRVndhcWZtTGNWTFlINFprTXVkVmJCd2JObXhrblVPdWM1NXZE?=
 =?utf-8?B?WElMYnBTWE82ZXhtTElvd2hSZTIyM213UE1oRWlyMFJWODBiU1VJaTFIOFVF?=
 =?utf-8?B?UE9KbXNiVzBqd29tTVJQL0RLTm44alZza0FGSzFKOVAxTW9IY2xvTXJkZlZp?=
 =?utf-8?B?ZjVjZGpUY1RkYXVGL3lrTUFBZWNnZnVBbjhaTFBYMTVOdXlvL0xaUnpGVXRC?=
 =?utf-8?B?d2x2WVNkVmc5VDdoTis1Q01talNnSGE4NzFKVFVlTGJUZG5QenYwZ2V3Uzg3?=
 =?utf-8?B?cVI4ckdOOWlNcGtUcDloM2N2NjU0V2JXSytwdVNGR2Fxbm50akpFZE11eldt?=
 =?utf-8?B?R1paTllUY0hwemh0UnV5cEQrWFVGd09hMFlQekFreHJOekcwTFlQb3Z0eUdV?=
 =?utf-8?Q?TMKhikou7NHGZ7ZxEP7DHjLJT8EguNk8FZtmOOQT8RjfL?=
X-MS-Exchange-AntiSpam-MessageData-1: of9gvG1wxhur4Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a26298c-578e-4459-b8fd-08df5034f1fa
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:24.0371 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IzsRRThE8XHW3YM+47gjaF9H4HJzoGYtoLQokVupgNhbTZKfXKabhUxp39Cc5u/FwrbQUn4VmIQkQUb7Yy9n+w==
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

GV11B copy engines address their method buffers through BAR2, but the
SoC has no CPU-visible BAR2 resource. Give the GPU a 32 MiB BAR2 VMM
and skip the page-table bootstrap used for CPU access to PCI BAR2.

On PCI, nvkm_vmm_dtor drains the MMU's page-table cache before releasing
BAR2 page tables. GV11B doesn't need the bootstrap flow and doesn't run
the bootstrap teardown, so have nvkm_mmu_dtor also drain the cache.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h |  1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c   |  7 ++++--
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.h   |  2 ++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm107.c   |  2 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm20b.c   | 28 +++++++++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c    |  1 +
 7 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
index 874a5080ba06..089cbd506f20 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
@@ -33,5 +33,6 @@ int gf100_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct
 int gk20a_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int gm107_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int gm20b_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
+int gv11b_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int tu102_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c
index 1e353e9ad57e..1ad49bf674db 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c
@@ -97,7 +97,10 @@ gf100_bar_oneinit_bar(struct gf100_bar *bar, struct gf100_barN *bar_vm,
 	if (ret)
 		return ret;
 
-	bar_len = device->func->resource_size(device, bar_id);
+	if (bar_id == NVKM_BAR2_INST && bar->virtual_bar2_size)
+		bar_len = bar->virtual_bar2_size;
+	else
+		bar_len = device->func->resource_size(device, bar_id);
 	if (!bar_len)
 		return -ENOMEM;
 	if (bar_id == NVKM_BAR2_INST && bar->bar2_halve)
@@ -114,7 +117,7 @@ gf100_bar_oneinit_bar(struct gf100_bar *bar, struct gf100_barN *bar_vm,
 	/*
 	 * Bootstrap page table lookup.
 	 */
-	if (bar_id == NVKM_BAR2_INST) {
+	if (bar_id == NVKM_BAR2_INST && !bar->virtual_bar2_size) {
 		ret = nvkm_vmm_boot(bar_vm->vmm);
 		if (ret)
 			return ret;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.h b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.h
index 328a68b418d9..2d738a20fe4b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.h
@@ -12,6 +12,8 @@ struct gf100_barN {
 struct gf100_bar {
 	struct nvkm_bar base;
 	bool bar2_halve;
+	/* GPU-only BAR2 size in bytes. Zero selects the PCI resource. */
+	u64 virtual_bar2_size;
 	struct gf100_barN bar[2];
 };
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm107.c b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm107.c
index da95307a7912..c575a6185412 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm107.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm107.c
@@ -33,7 +33,7 @@ gm107_bar_bar1_wait(struct nvkm_bar *bar)
 	);
 }
 
-static void
+void
 gm107_bar_bar2_wait(struct nvkm_bar *bar)
 {
 	struct nvkm_device *device = bar->subdev.device;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm20b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm20b.c
index 4acdb4fb0107..60c188f480ab 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm20b.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm20b.c
@@ -40,3 +40,31 @@ gm20b_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
 		(*pbar)->iomap_uncached = true;
 	return ret;
 }
+
+static const struct nvkm_bar_func
+gv11b_bar_func = {
+	.dtor = gf100_bar_dtor,
+	.oneinit = gf100_bar_oneinit,
+	.bar1.init = gf100_bar_bar1_init,
+	.bar1.fini = gf100_bar_bar1_fini,
+	.bar1.wait = gm107_bar_bar1_wait,
+	.bar1.vmm = gf100_bar_bar1_vmm,
+	.bar2.init = gf100_bar_bar2_init,
+	.bar2.fini = gf100_bar_bar2_fini,
+	.bar2.wait = gm107_bar_bar2_wait,
+	.bar2.vmm = gf100_bar_bar2_vmm,
+	.flush = g84_bar_flush,
+};
+
+int
+gv11b_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_bar **pbar)
+{
+	int ret = gf100_bar_new_(&gv11b_bar_func, device, type, inst, pbar);
+
+	if (!ret) {
+		gf100_bar(*pbar)->virtual_bar2_size = SZ_32M;
+		(*pbar)->iomap_uncached = true;
+	}
+	return ret;
+}
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
index 5774bfa8d96d..cb898a4d61df 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
@@ -35,4 +35,5 @@ void gf100_bar_bar1_fini(struct nvkm_bar *);
 void gf100_bar_bar2_fini(struct nvkm_bar *);
 
 void gm107_bar_bar1_wait(struct nvkm_bar *);
+void gm107_bar_bar2_wait(struct nvkm_bar *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c
index 7c45efdf3952..ba858d91abec 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c
@@ -401,6 +401,7 @@ nvkm_mmu_dtor(struct nvkm_subdev *subdev)
 
 	nvkm_vmm_unref(&mmu->vmm);
 
+	nvkm_mmu_ptc_dump(mmu);
 	nvkm_mmu_ptc_fini(mmu);
 	mutex_destroy(&mmu->mutex);
 

-- 
2.56.1

