Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3B6606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Nse23eec
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEE0F10F034;
	Wed,  2 Dec 2026 05:27:47 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B0DB10EA34;
 Wed,  2 Dec 2026 05:27:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gJ8bvYvMv1c7VzAvmWuTxj3Ko16eSQx4SEFRTdfeZtsqXEWeDogTzXEyaGvN+Y/Rvfo00DcaQAWCqYHFQXBKbnvatG6brLj79cUBJ5SwKdk86MazU5cn9c4zIDyiO8a07JMjvxX5cVCwEorsy5ij6Uj2a5EDlb74K7KjhMPODsdQ2xRqw8h0fyawiMXrcrOyNhFNTR+Aa+sPWAVg3no5v5/AAA7SxkoDR0wZweZa5ZLpjTSfYaTvY949MuSS3J5ZnEFShRT948vnxKqkH1UrrX5UDi5Z52o9Q/1Hb6HmnyujLCCHMmncgpzEanRNFcSBZ1sN0/rsogNW1ZEHnLyeCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=48l7OJBRYwAhcEzf5c8ExtVbeLrhxtsOIDupeCxdF+w=;
 b=MLhCAp+UE0GSLqIN6YT0bQURniwVatab9YJtZPYIZG7hb7DQaUky+6EbBMyxSNbyDiK8nipnqZ6iB8wOh+YPMfoSOcpJClCuH98a0bAWk7mu6G8ot/p3nEugzrUmXyEDhD8atLhlF7DFjFH6wbmsKT881svU359O7ZO7m1/Aby3Til1fCxAQWftQclf1AtYlBCsLnt7UHYD5xcN4assSB5U92Wr2m6Va/9B7VmK+Xvxro2HDM/hGiG7X6qBAMtz4RjfyWKRgMnl6Mbc8HZ07qrqcY1XMkaICaWUJ32m5mkt/bM5Bt036yIgPRLws6/ljZtYeU7I8/H5LCtRu1/mZ7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=48l7OJBRYwAhcEzf5c8ExtVbeLrhxtsOIDupeCxdF+w=;
 b=Nse23eecnb+PoZThOJDGQvkTezBUNi3Z4nVmhe1rSW0ZZ9oF1/y5QiSrAZd+fv9FHC/BcM4Hj6j5W41J+TE39zbupXL+31Y6rpser4utfj3nvX1H2Kcyb9WJH12P6ojMPnAqkBhHba4wharzA7P8MazMXGfNbuTJo+5V9oQNXtPEJ0f7WfIjadMYlpZ8Onq3uwM5pGiuEJIm2p9N3lZXqnmP4ToCIile0C4te/vN5iGJA/NAFadNGLY9wUnROKIrw3ISNF5SavSX06aM1dQt5basBmiUdnRAlivUga1SaXPgmWPLfL5dsUuf1SZk9r2zProbWlOkUTtahiRoLhxOTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM4PR12MB5819.namprd12.prod.outlook.com (2603:10b6:8:63::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:27:34 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:34 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:32 +0900
Subject: [PATCH 14/19] drm/nouveau: Add GV11B chipset/MMU/devfreq
 configuration data
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-14-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TY4PR01CA0023.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::16) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM4PR12MB5819:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a2389a2-1fd3-42b5-234a-08df5034f82e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|10070799003|22082099003|10067099003|56012099006|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: 5+H3AMcXI6uT9/gQHCLTuxRV4Ut43nGjuODV9YGVuhZk1MCfGXniVeMnXrhdsxF9nD7YrAs0wj4DJBR3BKt5bVMukFFEg0GMO9xvgRxpenZFojiS/7VawdWNxLWTxAWpCIHEEpATLRwvuNFBKDtO9DF0uBCMyc0YM0Je5oPEo7qnURgOHqstk1ENwuErNW4Hk8a+mHzexyb9zBhdyefGTGOmSm8jL7O+y0qlnEQdbgLQFZZpeDBZd8MmE8UiakZxUEZaUtG6STtB+nJLecEGzV1VfcaaLMjn9h7rIXtPWdzhZ/1VHC2vmU9U7yun7qnGj1UwELjjjkGidvKbZS64y/xrpUi6ngB7lJWu0F5asYyYVFvw8JjEuUyoPd0GQdcDy4vKG+wfzhZ8jTnSQn+aaqoDDM3Tmf7+xnhRmyLZTkQ7h46eW5m6SPr/y2k9jdU9sNlrJ2KKAxnKFKJ/wx70UdeZ4nBNmElRgIdM75ikNFmVwcQGWoYQD05+eG7RY2T1vsBdffsTBYH9QzFELKtKZknPEYMBSOm2p5F7fiXCrpEu5hORsx9CJaM2ED+dGUnqMQPWPxKG4qTWNkQTwXAnElxZNE9JdjFZfg+wrUtH2vuYtdWfTbNOrSH9M8nY3SU/1oCoLmhAzwoUrhdtdsYPtxa7xEqFA6f5jq4hXPJc644=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?emF4eWZOWXFPaEN2TFhaYjY4U0xFbk9kdnhjZ2ovTmVxM0wvUVhZUlpqMTNl?=
 =?utf-8?B?Ti9MLzFOd1l2a3U5ODA5WFlXSmtHTDFwY2VuVG9mRG0yMGgyYzc1L1cycjRW?=
 =?utf-8?B?TEI1WDdPTXp4Z0p1M3UxV0hlRkNvTzJDc0c0ZTJJMVV5bWhuUW01KytXKzY5?=
 =?utf-8?B?aXRuN0R2TmNaOXFsVERhR1ZKK1RYbklJT3IrSk8rN2JGOTdBdFZwMlEyMFBh?=
 =?utf-8?B?UURFMFgwcTh6YjFoOU5PdUZweC9IYXBzbjcvZ0pQSUkrcW5rRnhvR2VoZHJr?=
 =?utf-8?B?b2hsYzUvZVhLNWh5L25kd1NCR2FaQlVHV3lsOTR0WGk1UjMzTzVDdnJpV3dk?=
 =?utf-8?B?c1RTUXpjd3laQm5TV2VlWllKOFNDTWhDci8xNXJVdHByZitZdWt2ZTE0YW5B?=
 =?utf-8?B?OEtpUHdIRWVzNjZQak0rOWt4aDFRVk9qYVB2c2JZMUtzTTh0aUdGSXJieUxa?=
 =?utf-8?B?TzVnRno4TnM4cFpxY0JyWGd2NG0xTENsYTRTVFRMdFpyUHFETUpYVmhFWTlG?=
 =?utf-8?B?REp2b1RKaFhFR0dTNmRsRjFpeThiL2pLQTdWWXkwKzUyK1lFdm1RK2tSMU5n?=
 =?utf-8?B?S3c5UUYrZTlyNVVLTGpwbjl1d2lFcncxQTJRLzh1a3AwSHJqSnFpZVpHRzJY?=
 =?utf-8?B?VDNuSTBWWGpSVjVjbFlkSkRldjNnVEFVMHZqTmkzZVhCc0g2YnVtVU1sMm13?=
 =?utf-8?B?WkxJa3ZPS0JYSnVEZlBWVUdrTVFtL1JWZzZHcFpLeDNSQ1RxNmpTVGVvWWtF?=
 =?utf-8?B?SUkxTmtrWXQ5R2ZxbHgwZ2JLKzdFRjEreHpHSkF3U1MycXY0bXFZZFFscVRm?=
 =?utf-8?B?Z0trV3BCWm5yVG02T1VMc0ZEWFRKZGRSU2dHd0hSNXA2Q0d1U2FYNTRnUHh0?=
 =?utf-8?B?VkQxT0ovalB2bGVDWHlUN01DRjNiNmU5eEk3UXhPV0x1RDd6eW4zTGRxYTVN?=
 =?utf-8?B?U3JrN1ZDVG9UT2lDUElyUUxXM1NqOExrZHdlazBoNnI2WSs4YjBsUGcvdytV?=
 =?utf-8?B?TnNvUmNxUVJSaUtrYUE4Ly9CeERkdXdyemV3TjlFeWNUbEd6d2tvWkY1c2xj?=
 =?utf-8?B?QWZpSW5nMkRSMElVVTZ3QXpkRjB6MWV5RTBMcUYrdElPMGVXa0FsSFBtRUQ0?=
 =?utf-8?B?a3pXVUE0eHR5Y3o0eWhZMVdxYlNoWmx1bTg5cHVuMkNoUkFrazRHbEhPUUx0?=
 =?utf-8?B?bG9BOVAxT1NnNTRldXlkVzNkd3dVSFdzT2ZPS0JaQmlrcDd3ZDZDbkJWMVBp?=
 =?utf-8?B?UDViaXUrajNtQm5NaTVIVXFEbkNMTzRVeFdVN1piOUo4dWtwK3RpUWpaZy9y?=
 =?utf-8?B?ViszWnlDQ09HSEwzZzNEY0hyUHhBOGxEK3o4SjkxS3Q3cy95Unl3eTEwU1pr?=
 =?utf-8?B?MERjSVZaSnB2NlBUb2VvMnFWc1IxZ2IzekFyOFpFMHcvckRGSkVaQkk0ZGFt?=
 =?utf-8?B?YVlEQWxQeGlQaVBtS3VQUDBJNnZyOEp1bWQ3TEVEN3gwSEJPV202dGZrVk1o?=
 =?utf-8?B?UjN4NGlpWmhpeFpFOVBIcFVVbXJGWVFqbVNLYXB3L3JlZThEVnhvVnJxcS9h?=
 =?utf-8?B?MjU1MnorTXhtREsreFphWGF3eFFrSnppRnRuSzArOHhidlhpbitFRXUyRk9p?=
 =?utf-8?B?T1pkZC9rZXdiYXZPczN3QlJWN2huVWIvNjBIT09UbWsrUHBTQUFOdlNmQUpO?=
 =?utf-8?B?V2N1WlVhSG5KQmVBdVFLTzJSN0NwaWpQU0ZXT2hFM2Nza2liZWhRZVdUbXR1?=
 =?utf-8?B?RDZMd01MZTdxTjJuVUkvU1NuVEFmanU3RzdiOUM3Z2RTVnVUdVdEV1ljNzhx?=
 =?utf-8?B?YzJxZXM2VTRZQ0JHbHdGMUl1OHpna3VBWlBHR3hyQkhRSUxHMXNDam13NWxC?=
 =?utf-8?B?NEc4eWYwWDNjZjhFNjB0RlErYzFPWmsrNTV4OFdrZm9UUnpDRU5aVzM5ZUgr?=
 =?utf-8?B?ZkJSY1hpKzdweU5VWTd3Szk0YnNZT2V2WXdmRmZUR0RZUm5iY3BaRDhtaWEv?=
 =?utf-8?B?VVZuYnpOOE5YOSs0UjZ0ZmFTMVZoR042b2FSZFZjcHRrTVdLSnUvRzJQaDVT?=
 =?utf-8?B?UVNSTGlsTmM4OXdtRy90cG1qbG9rUWh2ZEFFR3hzclhXSk5rdG8rdkwzR21l?=
 =?utf-8?B?VUNUZklaYTlldHlsRjd1T2U4YUNTOEJwcFlCTE9sNmRDWDh3cmFoVWhTUStS?=
 =?utf-8?B?MmROVzViY1o2NWRUeTNEb2h5Q29XNzNveUJGMUg2MG9CY0lzY0hkYVROLzda?=
 =?utf-8?B?U2Z6L2VhWDYxV2NNMnZFdytiRVQ0U3JqRmdhNmN6Y0ZYVnlLejBQTDBiVzRj?=
 =?utf-8?B?RFNvbXYzTnBhREs2b0hXa2VSc3hSVFh4N0dtMURxbWo5VmJBZ2pRY0pPQktk?=
 =?utf-8?Q?JBycAvS++tP8CPiOI9cSUF++chaT/ELhCQqT+A2Kp52cU?=
X-MS-Exchange-AntiSpam-MessageData-1: /NHDaLGakzQczQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a2389a2-1fd3-42b5-234a-08df5034f82e
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:34.3362 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QuQ0ygwHYuFyrNGgEnvLXssYVOxwT9rCU0tcgXMyEzbTuviXC9jsQ5oK9cpOFcCX6zneDIxc8mIk0RRCzeRF5w==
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

Register chipset 0x15b as GV11B and set up configuration for the chipset
and MMU. GV11B doesn't yet have devfreq support, so make
dev_to_gk20a_devfreq return NULL for it.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h  |  1 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c  | 25 +++++++++++++++++++++-
 .../drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c    | 12 +++++++----
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/gv100.c    | 17 +++++++++++++++
 4 files changed, 50 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
index abcb0dbcde70..dd0047e3881c 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h
@@ -165,6 +165,7 @@ int gm20b_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct
 int gp100_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_mmu **);
 int gp10b_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_mmu **);
 int gv100_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_mmu **);
+int gv11b_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_mmu **);
 int tu102_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_mmu **);
 int gh100_mmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_mmu **);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index a2ed8c4fe52a..c6ea6d415fe9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2334,6 +2334,27 @@ nv140_chipset = {
 	.sec2     = { 0x00000001, gp108_sec2_new },
 };
 
+static const struct nvkm_device_chip
+nv15b_chipset = {
+	.name = "GV11B",
+	.bar      = { 0x00000001, gv11b_bar_new },
+	.bus      = { 0x00000001, gf100_bus_new },
+	.fault    = { 0x00000001, gv100_fault_new },
+	.fb       = { 0x00000001, gp10b_fb_new },
+	.fuse     = { 0x00000001, gm107_fuse_new },
+	.imem     = { 0x00000001, gk20a_instmem_new },
+	.ltc      = { 0x00000001, gp102_ltc_new },
+	.mc       = { 0x00000001, gp10b_mc_new },
+	.mmu      = { 0x00000001, gv11b_mmu_new },
+	.privring = { 0x00000001, gp10b_privring_new },
+	.timer    = { 0x00000001, gk20a_timer_new },
+	.top      = { 0x00000001, gk104_top_new },
+	.vfn      = { 0x00000001, gv100_vfn_new },
+	.ce       = { 0x00000007, gv100_ce_new },
+	.dma      = { 0x00000001, gv100_dma_new },
+	.fifo     = { 0x00000001, gv100_fifo_new },
+};
+
 static const struct nvkm_device_chip
 nv162_chipset = {
 	.name = "TU102",
@@ -3238,7 +3259,8 @@ nvkm_device_ctor(const struct nvkm_device_func *func,
 		case 0x110:
 		case 0x120: device->card_type = GM100; break;
 		case 0x130: device->card_type = GP100; break;
-		case 0x140: device->card_type = GV100; break;
+		case 0x140:
+		case 0x150: device->card_type = GV100; break;
 		case 0x160: device->card_type = TU100; break;
 		case 0x170: device->card_type = GA100; break;
 		case 0x180: device->card_type = GH100; break;
@@ -3337,6 +3359,7 @@ nvkm_device_ctor(const struct nvkm_device_func *func,
 	case 0x138: device->chip = &nv138_chipset; break;
 	case 0x13b: device->chip = &nv13b_chipset; break;
 	case 0x140: device->chip = &nv140_chipset; break;
+	case 0x15b: device->chip = &nv15b_chipset; break;
 	case 0x162: device->chip = &nv162_chipset; break;
 	case 0x164: device->chip = &nv164_chipset; break;
 	case 0x166: device->chip = &nv166_chipset; break;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c
index 41003cbcdbfa..94deb699bedc 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c
@@ -75,12 +75,16 @@ struct gk20a_devfreq {
 static struct gk20a_devfreq *dev_to_gk20a_devfreq(struct device *dev)
 {
 	struct nouveau_drm *drm = dev_get_drvdata(dev);
-	struct nvkm_subdev *subdev = nvkm_device_subdev(drm->nvkm, NVKM_SUBDEV_CLK, 0);
-	struct nvkm_clk *base = nvkm_clk(subdev);
+	struct nvkm_clk *clk = drm->nvkm->clk;
 
 	switch (drm->nvkm->chipset) {
-	case 0x13b: return gp10b_clk(base)->devfreq; break;
-	default: return gk20a_clk(base)->devfreq; break;
+	case 0x0ea: /* GK20A */
+	case 0x12b: /* GM20B */
+		return gk20a_clk(clk)->devfreq;
+	case 0x13b: /* GP10B */
+		return gp10b_clk(clk)->devfreq;
+	default:
+		return NULL;
 	}
 }
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/gv100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/gv100.c
index fb8bdc88d566..9982e0fb3414 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/gv100.c
@@ -42,3 +42,20 @@ gv100_mmu_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
 {
 	return nvkm_mmu_new_(&gv100_mmu, device, type, inst, pmmu);
 }
+
+static const struct nvkm_mmu_func
+gv11b_mmu = {
+	.dma_bits = 38,
+	.mmu = {{ -1, -1, NVIF_CLASS_MMU_GF100}},
+	.mem = {{ -1, -1, NVIF_CLASS_MEM_GF100}, .umap = gf100_mem_map },
+	.vmm = {{ -1,  0, NVIF_CLASS_VMM_GP100}, gv100_vmm_new },
+	.kind = gm200_mmu_kind,
+	.kind_sys = true,
+};
+
+int
+gv11b_mmu_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_mmu **pmmu)
+{
+	return nvkm_mmu_new_(&gv11b_mmu, device, type, inst, pmmu);
+}

-- 
2.56.1

