Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EB3606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LxWv3cxI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2C0610E0A8;
	Fri,  4 Dec 2026 04:06:55 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010014.outbound.protection.outlook.com [52.101.85.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7340C10E0A8
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:06:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f8OQ5i+1JO5EfGiOZpcCFFdqU57rDYFWS2GKhqOdHI1QmIng9ZNxuNz5PTxh8tVQMIW9KMlHp+1o4+og+erCXfP2wyvzg9PHNPkGmCr4vppZh9z2nJCBsnymx1a7IR8of0C7/Dz+Vor7BnnSkgh05XSujuKBaLS7afAYb+k2Jzqn1x8m1kf6MNCACGbL4QMOkz96ROVCGJX4dG/mowQAzyh592zrOaRni52/ENPPRKIrhJ5bGuZ6zeeFDRdST4anEZ6Lgk0buyf0MDHoazDL0tQ91Ix7qwRYCQqTcVn0dglk2Rx9gQETGf7M9PCLmyL9eQhIB3uY4i+Pa8a2xGy8eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HDmE9QV2jzwEO4rPRbjlXVFW/atxq1LeV8hcy3I8daw=;
 b=Srr23qL9U2x2eAohLOkIIXl137qEmelykhUwqPtyeaQgxf0e1swFYQNUcyZCNAof4pFRkmA47m7MtKocsyQO9uGWdOt21SoLNSzxIIViisvVoswy2AAFzCvKVpKBZtOublGwM7YmxPEtdbvVgMEmDpQVvr+r8W/8fPBLnrHqkqFObwY30CdNGs3NHVOfeGLsQ7nSmRV+MkcKi5zb5BtiGdKFZvOsk5VSRcAYC23IkvtBMWtBjCguBZfwXml3FCDFa4XHEtNFqSFfTQwXUdfFUIfPQatr3dJQxRbUEHF0OjpMT10lxrOXxLIH+5u2603NEifjDB10YwszAF4aHtxp5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HDmE9QV2jzwEO4rPRbjlXVFW/atxq1LeV8hcy3I8daw=;
 b=LxWv3cxIYLBVG0GW00Gv3wVivO5EPSkn+GYi7/Xv4v+E5QGx2qD+ikfcuiuJhgSwT8yd5JH75S0LTQ0ipuDUHa1GIK0v7Ydzhp0NCPS9JHmFBwzT/P8OtaphOXx/Y0VRMpo1F3cHhKPoddEfC9iQ0HyWOoIt7xstA069Bh2w5pTfNPTxi1EbLcO1v1MTm/JgQBv1XrjudyluwR0q9WkZkhpMMNnMoXUMxTRJHzgxKJyq53Cg2gL1BAdQRSQHLXxM9xA0QQti1VMTrFHabvJ9VKMawDfbM6zGUKf/xjY3sRYjJOlpiny3WT8zJn10ChHL4kM3aucp0DICTgQnwaOjrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH7PR12MB5926.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:06:46 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:06:45 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 04 Dec 2026 15:06:14 +1100
Subject: [PATCH 2/2] drm: nova: Report compute properties in GPU info
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-nova_gpu_static_info_v2-v1-2-162bc6bf0a4a@nvidia.com>
References: <20261204-nova_gpu_static_info_v2-v1-0-162bc6bf0a4a@nvidia.com>
In-Reply-To: <20261204-nova_gpu_static_info_v2-v1-0-162bc6bf0a4a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>
Cc: John Hubbard <jhubbard@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796357190; l=2647;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=pcPozqSP3XZShfmzT72tFfYl7Z/JVRLfoy+nwm0WkMI=;
 b=njz1BxLhU8GE0qiZ3MVxyHIDaTeUmukM08PwcoX5cr8snwrAkGtBIlMebU9/bh0KdYIaBb8Rr
 jqBlqQb+hKQCBC6Wp3A/1sRZt7P/F8lVmPu6e8o4GQEGKVBGCLtU1qm
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0127.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:209::20) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH7PR12MB5926:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a5e9652-e333-4d3a-ce9e-08df51bc0304
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: HyLvayROc9z8dmLOJdQ2Wb0Rjy0+fvkJymL19nDAILggCvoZ4ZPTXqHpyhtiWC41qZiEYebjsLyToqegwYxTvlUYIkmLlwXeKAaKSsl5/EN62ZL1TiIFBG25PrUADLDJQxbVKoAJWgafRIc0WGQ1xCB59SydJhGsTL5nfI8u0UVcKk4bOJMA9bNXrOgK3Yt7Z+gfR2zF6pStzdNxv5Uy+Kkgcpem/CObrremhCxYrpauxXCLkH8m7fvEu9U3vd1g/Hb16bVKRRfTfGMlu0+g/ZFgUwet/PF7OgiYoIHsLs4gkKrqB7U9Y5NowD51QBpfE2PlHfnRsJ8RzWitdyL8jsC+XP0HJElm4pS82LXeggnIawzNVZ4w4ctuPNmHCRUN/1FmR+te5bxXrjY7iRwyypAKZFAcjJXJwuCaF1h+kM1j9qLfkZ/IOV0k+duUjARIuLAIOQvI7DfJ/oYlvoTZYCRyOThTtiytNU5d/MEANBLZvV9UnACoceFCAi3oQ2w0RwVRJy1F1wJ8AY1FkxiODh573eBHmnw1YWZlaIkHYJIxCzSL/SZC269WgrXG68q7JYVBmxwafeM2IrEUOWdeClR4P+1J1bA7Zsu3QRX+SQHDOR43r9ysdDeaIe4gXEt2c/SZouyBlCMdlknTXw3HBEYUAudpO1S3h/dpL6olkWo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dk85T2U1VEV0Y1RpZVZKZjhiekZWTGdUNG1kdm8rT3RLMXAvN0c5VnAydWhk?=
 =?utf-8?B?akVpVkdjRm84UEQzNXN4RVRONzVSb2tLR0NFeFRTVGF5eEJJbURpeGxWcFJH?=
 =?utf-8?B?Ynp6WlpuVlFMTFRjazhJclNQbnN0TnFRZFdKVHExL0gzNzVhemloTVRUOTlY?=
 =?utf-8?B?NStoUUpIUlFIOXVicm5DaXhWeFBFa2M0d0VpZjlkZ3NmYU5VMUJRS01sVXY2?=
 =?utf-8?B?bG81U0MwdVVESWkxNWQvSHBwdnFJZTFoRUhhU0VaZ1ZhRktUWExIb3ZleUNy?=
 =?utf-8?B?dWN2KzlXMks0UjgrbkdOUGxsNFVNQkxZZ282YXU0VVB1SE1oSnpyTGttN2t2?=
 =?utf-8?B?dWx2T0J2eGsxQ242QkppVWliaVJmbnZMNVBRVkVlb2FzMjJncXJOMGlYMVY5?=
 =?utf-8?B?c0VmUjZ0UG5rWGIxQk1BT0FsU3NpSjV3NVd5cmZHRFNzcjNPZjFlOWJwTERD?=
 =?utf-8?B?OUx5MFRIVVIzTHRvVGYxcGRGWW1rQUtDWFdhbE1ES3J1aHhOcGQxbjVIeVBK?=
 =?utf-8?B?dU1VWkQ4bis5czBScEJTSUFIQkJhbEk5SUN5dmJ3UHBxUXRSeERISDdleitM?=
 =?utf-8?B?SEFoYjdOMVVpeUorN1NHOFVUeE43b1l1K1F2cGVWajdrRkFkenRjand6aVZx?=
 =?utf-8?B?d1I1YzJXZk04czNHUUV5Rlg3eDA3T1NKeU1RM1lZOFZvWVQrSTJqeFNCQ1I1?=
 =?utf-8?B?cVZyakVaKzdlR1FBQm9YbjFaQ0NyM3BDRVRxTExKajBxV0ozOWhsVWJJclM5?=
 =?utf-8?B?TzhTUFh2ZHIzSmphRmdwWU1EckRNWVc1ci9EMDRtSG5aZG5JdjhjdGZtTSs0?=
 =?utf-8?B?elBKcWw3SkxDSnJWQnFHZFFaaVRjay81M2VvT1FTZG4vV2gzb0hGeGh3QlUz?=
 =?utf-8?B?RFRYMkh1b2JyYSs3TmVKNC96aVhPVW8renVYVE5oNkVwWjJMWVhMdGwvbjBm?=
 =?utf-8?B?YVkvc25LTWsvVlB0V29JVjlpVTVXbFNwWVN1OXFhK2lYbW83QllmdWRxRy9V?=
 =?utf-8?B?MkVvR3hXd291ZjlkUS9ZWkVoNGV4Q0tWSXFuTXpGa09XQ3pLMGorY3RJTWdH?=
 =?utf-8?B?Z1N2UlV0RXZka1AzOXlRZkt1djl0cGZSZW1RRHJ3UDREcmJmdDYxSmNETHNW?=
 =?utf-8?B?eTNuaC9Vc0swbzJCa1lEK3VEQ1NLMk9RSFFkSHZLTEloL2JGTGR6VDdheDNl?=
 =?utf-8?B?QWF5SlM3WWJRdkQyWHBiUUl2SlpvZS9aWnN0a2pvaldrV3gvYVlROHlsWnVh?=
 =?utf-8?B?TmxrOGpKZDRzMXBocWo1UURUbDBJZXo5WXJOeVRuYTcrQjNzVWk4c0hXRit5?=
 =?utf-8?B?UTFZdEhBTTdDTzRndDlFZ3hLNGFBdnloeGpnTWx3NGE1QmhSMUFVbWEwMHBr?=
 =?utf-8?B?WmRyUVBrdUFyUEdmUGNDa1RrMzA5cXYvNTJKWFhvZXgreWoxTUZXQmVEbmVP?=
 =?utf-8?B?WGNpS1F5U1lPKzRtSVladkhvQ2M3NWJjVFQrajJKS0hLbmhpVUt6RXV1RmpR?=
 =?utf-8?B?a3lIRUtkc0JSVUNyQklFeWNUZmZleERRVXR6QnNrM0oxd1lOMWNEK01JYmtD?=
 =?utf-8?B?R2dQK1g3YTlpWXRneG5kNklxL29zaHZNUlA0SG40UHRvZWt1Z3RjK0RFQXNU?=
 =?utf-8?B?Nm5UTlVsTHI5cEd2ZnZQTlFuejhNMWxkbmg5cFNQb05kL2ZpSzFLdE8vSGdM?=
 =?utf-8?B?aWF6ckN3QXZxZ01MeXYxRlc4dGRHYkFlYlQvOEdNTHdadXBzU2p3ZEhQT2My?=
 =?utf-8?B?eFB5Wm9hUDV2WklMSUxhSnppdkdiVXpUV1JqZUd2MXUrazUwb0VrbXJGZlRO?=
 =?utf-8?B?cFJkVEN1bHlXVDNidWRxbW91ZVZHSFM3ZzMwVTJTTFZ5VHNMVTJKMWttbUNk?=
 =?utf-8?B?MW54NVhIK1BoOEVOUEFoQkJLaTZ2MG9LQXByWm0wU0RiNGtQM1FKZ0J0MUNF?=
 =?utf-8?B?V2U4TERjYzM4UU5PTmJEMXFQREFydXZKVUwrdlpPZHVIQmtPdjJsK3FnQm1S?=
 =?utf-8?B?eG9wb0twZFU5ZUUrdmJwODdUdnlWWkFJcllUUjYyY21NRHlWTmR1SFoyQlRS?=
 =?utf-8?B?TVcrd3VxVG9xdUFCSXJySHlyLzRiQ0hyc2RUTzU4Z2hOeVNEYmljdGRLTmdi?=
 =?utf-8?B?MWVEdHI2aS92U3IyaTRLTk9Jc3lPd2JvR1U2TktNZ29xQlZaR0tVYmFjalBL?=
 =?utf-8?B?MnJkaU5FT1ZqbUF1c21HRlBvSjFWUktsV3I5bEZEZjltOHBaR3BvRWhlSXVV?=
 =?utf-8?B?MUtoZUlLUDUyUU5ncHEyeUt5QWVhQlJGNyt3Y0RGYjBha0lteUpZMFQ1WmtN?=
 =?utf-8?B?TjEvRktXLzJvZm1TQ0dPeGxlemtlejBRK0tnTjJCbXNKbVdESTlpQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a5e9652-e333-4d3a-ce9e-08df51bc0304
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:06:45.8574 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gc84LjcxxB0SLwX5AjqLw+mActkFenPOlSJUKnALbA3DZu7zgDAbASzyiK9ZiGems+pDwivCBdCFCN4HBFJc5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5926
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DRM_NOVA_INFO_GPU reports static properties of the GPU such as its
architecture, names and VRAM size.

nova-core now also provides the number of streaming multiprocessors
(SMs), the VRAM bus width, the L2 cache size and the maximum graphics
and memory clock frequencies in GspStaticInfo. Add them to struct
drm_nova_info_gpu. On older GSP firmware versions that don't report
these fields initialise them to zero.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/gpu/drm/nova/file.rs             |  6 ++++++
 drivers/gpu/drm/nova/nova_drm_unstable.h | 27 +++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/nova/file.rs b/drivers/gpu/drm/nova/file.rs
index 8b800f821e2c..e4e6acd39d1c 100644
--- a/drivers/gpu/drm/nova/file.rs
+++ b/drivers/gpu/drm/nova/file.rs
@@ -61,6 +61,12 @@ fn new(reg_data: &DrmRegData<'_>) -> Result<Self> {
             vram_size: gsp_static_info.vram_size(),
             vram_bar_size: reg_data.api.with(|api| api.bar1_size())?,
             gpu_gid: gsp_static_info.gpu_gid,
+            // The uAPI reports a value which the GSP does not provide as zero.
+            sm_count: gsp_static_info.sm_count.unwrap_or(0),
+            vram_bus_width: gsp_static_info.fb_bus_width.unwrap_or(0),
+            l2_cache_size: gsp_static_info.l2_cache_size.unwrap_or(0).into(),
+            max_graphics_clock: gsp_static_info.max_gpc_clk_hz.unwrap_or(0),
+            max_memory_clock: gsp_static_info.max_mem_clk_hz.unwrap_or(0),
             ..pin_init::zeroed()
         };
 
diff --git a/drivers/gpu/drm/nova/nova_drm_unstable.h b/drivers/gpu/drm/nova/nova_drm_unstable.h
index 3577dede15a6..23273ee596e0 100644
--- a/drivers/gpu/drm/nova/nova_drm_unstable.h
+++ b/drivers/gpu/drm/nova/nova_drm_unstable.h
@@ -189,6 +189,33 @@ struct drm_nova_info_gpu {
 	 * @gpu_gid: 16-byte SHA-1 GPU identifier supplied by GSP-RM.
 	 */
 	__u8 gpu_gid[16];
+
+	/**
+	 * @sm_count: Number of streaming multiprocessors (SMs), or 0 if unknown.
+	 */
+	__u32 sm_count;
+
+	/**
+	 * @vram_bus_width: Width of the VRAM memory bus in bits, or 0 if unknown.
+	 */
+	__u32 vram_bus_width;
+
+	/**
+	 * @l2_cache_size: Size of the GPU L2 cache in bytes, or 0 if unknown.
+	 */
+	__u64 l2_cache_size;
+
+	/**
+	 * @max_graphics_clock: Maximum frequency of the graphics clock in Hz, or
+	 * 0 if unknown.
+	 */
+	__u64 max_graphics_clock;
+
+	/**
+	 * @max_memory_clock: Maximum frequency of the memory clock in Hz, or 0 if
+	 * unknown.
+	 */
+	__u64 max_memory_clock;
 };
 
 #define DRM_NOVA_INFO			0x00

-- 
2.54.0

