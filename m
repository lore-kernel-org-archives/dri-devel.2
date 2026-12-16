Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0DD606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jWaWHMgz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E27810F3E6;
	Wed, 16 Dec 2026 02:29:26 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87B7D10F37A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RyhL3lMvFD9BL9xxUu+sm5Lqzv4c6iLODAAxl3/jeFo4vfhKxHXBLYUvNRKjcaDhBFKKmYV/w3lRLOcrG3tFyv7JXhwxwIHlpfkHPXC1N+vZ7mbiCUp71DlEMYu9Tr9fLmLANi2Ld7NI7q50VMngEKfxWTM+RJsY5Qf+nlkbV1g6tdYuG7Ff2UrR5+BTfc/SeBmACn9eCm3YMeV/lWWooYj43ldg4g9gceS5g5I9l150ykm3VDB5bCbQ0FMXt/OiSHR+GWWW8rbeD8i6L0zEPLB1kcHIpjbNOecPzj9Mdxy8NCGC55r3FCfMmIGb6Rp4HYNI+Ed7j0H0pLr7szi8yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y7BC1oP7xvIMY/nNQcHSop2R82ClQEL4xRbUzWy4r+Y=;
 b=U53cAkeBE8WpcQbgNOxnKMRuizKNIz12I2Xka8v0RHDKXwKPoP77GKcWO9WLyI+WwJf4cBIwzei1+8O1/TlDkd31ABsZlKn9vGuoGJqrFSF2VfFGkM4DXw9EoC5/phc0nc6FSq2KKP/FqNdP88dglFF611FqUk3scJGpwRZGJDDbkZlAmphu3ucsoSuoBVDBTkdzBTQuV9vPcWR7sziJM6PqjrZF1W4Nm3bDsWmMDgucHduKIvqVIelaGqguoLw8Q/AEj9YqLNQ1j1kfjsVxJZBp/K5aXxwvTuRZzAVGjWxTCisM3WwT1Kf2sjFWqJgoYjZ4f+7NeSDLYjrmYFJe3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y7BC1oP7xvIMY/nNQcHSop2R82ClQEL4xRbUzWy4r+Y=;
 b=jWaWHMgz0Ffa3rf/l/ZEV9xu6KLi78xV1LJxZPDZnPQLu2Qfx71rroAJI7O1IADKe6Ydj/Rm/JrRmj4SZZmX3rc1MpLGaoUPXpga3RM9aAn5pDBZlEtyQaa5HBMSdJkOaZrvvHWwFr8y+uWJ2zQSUnOPDjWpk92uqmmg8+eNoQ/g3h9t/0UKDsMUTNClHb/dhjVzRFOWSjyijdHB0vVLutBnloKTaz44tJOVkgwg7llpL7A6lr3mthnUPWdSIpAvPY2B2c/+9QH5W2jyT5NI7FvkjMBP0SDs8KtpWewRczpdHLEbWf49/5V0y+zhHdTNtPJxuOFWYOtfXr/MCNQozA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:28:58 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:28:58 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:41 +0900
Subject: [PATCH v3 06/18] gpu: nova-core: send GPU timeout defaults in GSP_INIT
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-6-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY6PR01CA0015.jpnprd01.prod.outlook.com
 (2603:1096:405:3bb::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c073b10-b1ab-4ca9-beea-08df5b1c56e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|3023799007|921020|18002099003|22082099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7GPu+9u/w6NXy2RXlnWVuquFiitYQEdiHVWusblHtLcRpZusOCWEh2Q5PHKwPeyYH11gByKkx7tKnE3lqx78LzGm6b2F7/u2ENCH2HouteNrnFFYY93uvx+OekAwPb6zEtwpDMObWwSIsC1A9VRiXCUxmhrA92RJzHQ84fvT7pOEuZR1wFIoAgn7laiSI7vLnRWAn/FLR8m5njSarj2FupSftfyipciZGgCICvxohESm07jX95k1SCTc7cm4dmIItBLpVlRvcZChHuO091d3f3pVHO/buKIoZw5aJYvJQCr96HakRNCyAF3ls0PJlD5d2aDJXMLrAkiGKaP33rs+GQKh51LMJoXEF3uZTZBUMmrOwi9zUVOipPM6Zb4JTqzrLP4m4m/ZePmfGjkUGVfAjgR7/cvOB6zKadhJzkN7WEmpUZAu9PPo2HfnihYGxbkLKJR4W4glDWY1X+bvuJ5mL5xhVgfboU841M8c1wGcGzOUrWWDKz7Wb83UMZnTg/B8PTPortRzd9xl2Gdfab4bPyb1IkPHygaeXtOjySZatGO77R2G4lavIBPIMwnJJAB+95sRmJjo8C2BF5IjvrsiVUDVNBRIpnJXsfj5y4l5R1dw+Ayxq+VV3/VWFwhp4XWm1d7fjQtU+FWukuRCWfnGu6k3ovxbxlaCSnVGPCYVbg6BtVai7zTNQvqY4rSb8LXAfohHkyE5bIrNQRtYOduVew==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(3023799007)(921020)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dWluc2ZKenVwZ2U1OUJNSytYZVg2S3gxQlA2d1BNSlUvTVRGdXdjWDR6QzVy?=
 =?utf-8?B?T0VSdjVZbDlDNTg5RWlZTlBNdjVSbUIrbGd0U09qTWVVVjdHZURybmQ5NzRD?=
 =?utf-8?B?d0xWbFZLSmNxSmJhUlkxd3FMS0JCN1lVeG0yOGduUXovc1JYRDk1TDJzREtq?=
 =?utf-8?B?Sm9nV3JHU0g4VVNCM3JIOWZueEtUWkxQeXYrRmYzWXpXN2lKSzRaQzM4akx4?=
 =?utf-8?B?VkxqN2VPVFFpemdncjJZTHRiUUxWT2dsSVJZOGMvUjBMbkxIL3hiQ0pTMy9M?=
 =?utf-8?B?UVF3WEFDdEo0OUdFc1lod1c3SzhjOW1mNmkxTzdINEZiZFFQaEVZNEJUVUwy?=
 =?utf-8?B?WGhBdFpmWVlBYXEvYVVOcjdwSVVJbzk4bE5wbjJ3anNYZ2I2KzlHSTBpTGhF?=
 =?utf-8?B?bndjcFBBWUZ3T0JZdlEwb1llY0xiSnJVaEpPblNnVm1EZ3JRMHZ5TnNoMzVC?=
 =?utf-8?B?TjA4dDcxVnhRbmNZRXNRYjk3dndOTU9OMkNwSjF2MFFSUnNVV1d1U0drekVw?=
 =?utf-8?B?VnAycmFYUHNhTlFGQUt0dzR3dkNnbDl0aGEwYmhxcS95cHlnbWJVTVIzcXlZ?=
 =?utf-8?B?Y1BvT0t6cThHVUZ0Y2FLUVZXbE9jQ2tmdDRLZmV3c0wrYmNTalRvTjZXcnBZ?=
 =?utf-8?B?ZUJxSHJpdTdnNnVMQ05zYWxIQXE5NmoxNVFnWWQrdTNhaThFdEhKWkR1QjZr?=
 =?utf-8?B?RDF5OEM2UDd1a3Q3M0lydVhHc1J0YUp0RHNkamZjNlVZTEc4aXR2VENicU9s?=
 =?utf-8?B?VXB0ZHl5NlROaGs1QXgxc282SXoxbCtpbUtMNTdIQ0QxdXNIMTBZMjhmOXVq?=
 =?utf-8?B?MVJ5MS9nUURPTXpUcmZpWVBFOU1ieFNqMXlxcytvOHkwRzFBT1UwUDJ3MXdW?=
 =?utf-8?B?YnhSek54cUhNczJmNzY1S0JqckR2UnNvVVBPRnoyd1hEcmx3aHJxeWg3b0kw?=
 =?utf-8?B?Ym5CYkJCQmo2UStTbFhSSTBTc2NDUWhPNEdIdk5PR200VkRDQ0JJZ2dEM0FO?=
 =?utf-8?B?UWJvQVQxZG9DdHU5cDhOcUhlVm9VdlNoUnpRZVdOY0hwQ1FrNTBLZTVuclJr?=
 =?utf-8?B?YTdURWR6aS9YcSszMmRkMXBXVUZCZkQrQjRUR2E4TjJJY0VPa09TMWlEWDZv?=
 =?utf-8?B?aS9kZGN3RHFERUxLZEVHdnhDSWFVSVlGNjNOZTFEaVljOEh1cDJ3VmZMTGg0?=
 =?utf-8?B?Vk85N2ROaGI0UWZqUDRZbG9WZnVZQmdmSWVkK1Q2RzZFTmNGQVdGYnBRdUZl?=
 =?utf-8?B?WXY0eVdYQnRBRERySUo0NDI4RVJyRExsdEVZZlB5azFoNThoSFdublRpN3hs?=
 =?utf-8?B?d3FRSEdvekZaNWlZOGtCWHVxQzl3d2hUMlVTcjRrV290T0tFN2loS1ladms5?=
 =?utf-8?B?a2YvMVpDZHVpMUdtWmN2MUszK21xKzRBMm4yM3FGRWxzelo4Rm1HY2d6Y1Bt?=
 =?utf-8?B?cFk4Mm8rN0dndHRRSk1PdVprcFYwbFBGRG9zUVo3S203eW1PNFRvQldoWE1F?=
 =?utf-8?B?SlhHR2lobXpBU1ZjSEdVZ083cHR0OEUrdEcwbUdLcGEybEl6K25aRGxrREVr?=
 =?utf-8?B?Y2QxRm1GVGc1SURiSTNpUjBpMmtaR0NKQlAyZk5qdTRlNGtEdDc3L0NHbmwz?=
 =?utf-8?B?Wkd2OHE4VVBvRDkyTWREWmxRemJ1YkJnUGJSK2psV0ZxSUwxcmRxK3BzMFdl?=
 =?utf-8?B?VXB5TlhRQ1BOeU5mSjJZb2E3ampQU24ydHdITWpvbUVWdEREQlo4VzVxbnl6?=
 =?utf-8?B?bHEyeVI3UmZMREFKOUlZMHFqVUpQZFZ5eGdqNkt3MHFyNDl4MFhwbm9HU2RP?=
 =?utf-8?B?RkZDc2tqd3M0QW5QUGxIODVwUmpOVG1SRVFHQng3WmNhdCtlNGI1MmRiMHpp?=
 =?utf-8?B?OWNIcTg5U0V5aHhCTDYraEtCOUVYS0s0bVFkOXV3WXpkZWtTNXNYOERLbVA0?=
 =?utf-8?B?dExPak9CT2RPSmVHRGUySzdqYm1NazhicnlNVkwySCtBWUk3SFBzcnVjV01h?=
 =?utf-8?B?Smlpajl3VlNCOVhxdWRud0NheDhWQnljaE9Ec2pKVXI3NTJ5RG5WODRJUlhQ?=
 =?utf-8?B?S0c5ZWFaQnZaWW1Za0N0T0p1aEtGV2hZVGV4RW4vM05aTE54WkVkY0ZVMy8y?=
 =?utf-8?B?R2phUyt1TThoYlBtTldTYUZkeWJUT1I2WVphN1Nka0kwTGJET3FVanJxYUVK?=
 =?utf-8?B?NWhxdHVlYVN6VkhnUkoxYVhpRkphN2hxbU1RaDlrdlhsL0dZOTFTRFh3ZzEx?=
 =?utf-8?B?QlJjN3AxN1d1aVd2MjV0akpKR25xbmZialVoanF4OVFiUjVPcm9rRUJ1TXc5?=
 =?utf-8?B?UHB5RHZJTVJDWFU1dUM1VWU4cnZRUzRJTUNKaDV0RlAwbUdVVkFvWGlLVWIv?=
 =?utf-8?Q?DqHfYYavGwCZchVXKmSoK671TtZThIZq+DamLH28fhHss?=
X-MS-Exchange-AntiSpam-MessageData-1: bzmXwoePYu8YRg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c073b10-b1ab-4ca9-beea-08df5b1c56e4
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:28:58.5916 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vN723I+gjDKYsin8jSTtRetMEgE7sdV1wvY+l9RcWH76TPO9L+qmlzz6tzvv0Pj5hxQulPintVF7B8xnXdZhSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8073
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alok Kumar <alkumar@nvidia.com>

GSP firmware requires a nonzero vGPU timeout in GSP_INIT.

Populate the NVKV keys as u32 values:

  0xA0: vGPU timeout,          1,800,000 us
  0xA1: graphics-mode timeout, 4,000,000 us
  0xA2: compute-mode timeout,  30,000,000 us

Signed-off-by: Alok Kumar <alkumar@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Tested-by: Alistair Popple <apopple@nvidia.com>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/commands.rs | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index d728b3737af3..d2ca6437f19a 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -450,6 +450,9 @@ pub(crate) struct GspInitRequest {
         gpu_phys_addr: Key<u64, 0x1010>,
         gpu_phys_fb_addr: Key<u64, 0x1011>,
         gpu_phys_inst_addr: Key<u64, 0x1012>,
+        default_timeout_us_vgpu: Key<u32, 0x00a0>,
+        default_timeout_us_graphics_mode: Key<u32, 0x00a1>,
+        default_timeout_us_compute_mode: Key<u32, 0x00a2>,
         bus_device_func: Key<u64, 0x1020>,
         max_user_va: Key<u64, 0x1032>,
         sys_timer_offset_ns: Key<u64, 0x1040>,
@@ -500,6 +503,11 @@ impl GspInitRequest {
     /// Host OS type value identifying Unix/Linux systems.
     const HOST_OS_TYPE_UNIX: u32 = 1;
 
+    // GPU timeout defaults in microseconds. All three values must be nonzero in GSP_INIT.
+    const DEFAULT_TIMEOUT_US_VGPU: u32 = 1_800_000;
+    const DEFAULT_TIMEOUT_US_GRAPHICS_MODE: u32 = 4_000_000;
+    const DEFAULT_TIMEOUT_US_COMPUTE_MODE: u32 = 30_000_000;
+
     fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> Result<VfInfo> {
         let sriov = dev
             .config_space_extended()?
@@ -577,6 +585,9 @@ pub(crate) fn new(
             gpu_phys_inst_addr: dev
                 .resource_start(GpuBar::Bar2.resource_index(dev)?)?
                 .into(),
+            default_timeout_us_vgpu: Self::DEFAULT_TIMEOUT_US_VGPU.into(),
+            default_timeout_us_graphics_mode: Self::DEFAULT_TIMEOUT_US_GRAPHICS_MODE.into(),
+            default_timeout_us_compute_mode: Self::DEFAULT_TIMEOUT_US_COMPUTE_MODE.into(),
             bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
             // TODO: use `TASK_SIZE_MAX` on x64, `TASK_SIZE_64` on ARM.
             max_user_va: ((1u64 << 47) - 4096).into(),

-- 
2.56.1

