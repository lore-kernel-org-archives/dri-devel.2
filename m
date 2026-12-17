Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8697606A6A7
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nGD2oDMD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23E6B112DFE;
	Thu, 17 Dec 2026 08:35:21 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C15DD10EAB0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ftSMyeDEVNnlTePExorCAhBav2ifbBwn99u1xRlse+voY34wzCA/lvyHgyoGA8xUHIQD99tI4iiBSCY3QyyLE+bPhUtr/CKY2kDrNizsC0ZQ/GfLMYf6eLteIhqz0fbk6Jyw0xucG1+6VlmBg8RjCs/k8xmEkhoQ337ZU3eIs/1iljGQ+iJCK6Ed1Iz/mxOm17sQsFyojT6sOJjdWwIACjGbnVhEw8hrbwDvo9s/WpvgPMinzaFTK2KhtwOZrHq1VB49yOXMezYb5F3JUBkGqo1x02chmstKMFp43zcqPtYFTWK3ApwzkNkRfCF0DY2RYROXrC1Mh6tfD/a18nEypQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4XlnsMxqCOv3LtvR2IlHOvGo/2nGGLmKkLM8lTA+kIY=;
 b=X4astVPYeHnKpjRdmHXNavCobaGqpfV7P7aKnZTCvbGD8FAwNpyZkkFBVs8dbm0fBNT9uY688ufMY4wEbf8rfPjB1KpGDbsIUTIngJlN+i+5I+IlP3r/ranuNdV8o7vmZh2vUhZ+YlgUOOj7U40jWUIgCePLFXgz8bM3AF81HBQfl1TOLvZjxqEvczNwRrbqwkUjh6mHyfRG66XposII6Vl6fhkxNeCpbmkCZtSalOkFdRZztWNOvCpXNQm3gevkfz+UfHWrJUenZNV24NFwSBqhoz+FPkwGl6vTYFmfdpa8Wkx+DGgtW4ZiFSGgB80H7IYFFah9oUGiTrvGTXTUIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4XlnsMxqCOv3LtvR2IlHOvGo/2nGGLmKkLM8lTA+kIY=;
 b=nGD2oDMDVyzhpHIuWws3sBrhyb6ls6lmMKvOHXYkzH3bPbDLvhyzVR5ajbmlo2jklzod1s3myn7FRxJrbksYh2DCO+alH9MyzKIhDQ6eTjypXytYi3zwTMEpzRo1gPoE6EghzAggiMN/QAAZQz9pletIAEZZLS6w3gl4wu9MGmhzx7b7+dzN4MyNakfVW3L2a6ZCZ2pdAyQBskbTo9oMQz4DShaxIrZx919CBFs1nN+mZA8bfjt2kra+ML/Asl881z7Nxx5VyrS4B6UhIkIf+/b1aZ5Ri8dTVG+XowbIWCOS9mcdCp+vNo1JqbKR6zvd6OWZ4AibcdI6fC4QldII2w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8234.namprd12.prod.outlook.com (2603:10b6:610:125::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:34:54 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:34:53 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:32 +0900
Subject: [PATCH v4 06/18] gpu: nova-core: send GPU timeout defaults in GSP_INIT
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-6-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0101.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37b::8) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8234:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a379e8f-0c44-4264-3833-08df5c189f93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|7416014|10070799003|11063799006|261022105027099003|261026121527099003|261026140227099003|3023799007|261021121427099003|921020|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3UsL6URjQ4mH21jRzpC/j1hikn53JsyP7TbFa/aU+5ZiVSCB0Ov3Zot15y2G9oKx4RH9XySdscuzTVfRL3zJgRUFh5Uss/cWzULSrNHky/kYwUfb2ehz4C9GavdUSmVhDzDxBVEQWG4Q8vjrO80XE4R2EMkQ+mXN6yZLog1c+210Jb8LXbNBgwGv+3LfIJ14acSYAmFMRlbKfn+7pMY0lvvQMlUEf8lXT1LN8cgxQi7d3tygCxnbk0qcpHoy+6LrexjWHYzdxWT8Ksl1xSDJ/0U2mMeG309fYSN2jwgW2KfWCZRJml1ZqpliyeT8G4OSO7wCQ4lr02Fr3+5PQTCEYdCtRQKciqEU2Iw/ZQQHKNihcDHwpjNMc/1xH0ih76qOETZ3vMQRBhbz4egg9GRndc5CD+KKyJlwI6PCLgs5HY3heAbZqascCVVaprbF8FNETyGwGOx7Y2D69ZWNrUajR9+mcICoT809XcB+UpSAIrNGH1calru3u3/qST9osZaYR8U3DQAKD221CLhObBVCDyfJe43fDy8pTaE8lBFhgMG4AjmU8iQs0MpJc4Y66k3YjXlyGfQSrjvcVTf605GnPnwTmk03Y+tW5vD8ib3nWddlBm6j+tMZsnrXBpT/YMgoIncwfJTvtcnn8k+c6hLOD8iGiXejqrciKwCACCngewEIYa/6qt94IqL1d8y1ivKNCO/6CECg2uGgeVwkffImIQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10070799003)(11063799006)(261022105027099003)(261026121527099003)(261026140227099003)(3023799007)(261021121427099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RkRsMmZjK0FCWTd2QkYvZi9ZaDIxM3NzTUFSUmluU0FSS0tPbHo1c2FRc0c3?=
 =?utf-8?B?TzZReng4VzZHY2xiWkZTSk5tdEd5MHlvUU1tdFY0R2Zmd2dGaUlDbzhqNmRq?=
 =?utf-8?B?dmV4Q3lLazM5T1lQOEZUUnkyYU8vMis0VHpncFBmTXFpUGE0VmRDUDJMMXRa?=
 =?utf-8?B?aTRkVmo3MUlPM2wwSTlaRGRPUHl1bkpZejJPUi8zL1JIMGxjOVh5aGhGenRx?=
 =?utf-8?B?ZDRvQ2lyRFNHZEIyeXZUVjhnMkozb3RsTkxlQ3AvWDV3TFlCVXg2SE95dEFp?=
 =?utf-8?B?cVJVcG5EemhMRTB0MUVMMjgzNmRjekIycVJFbEllVDlLVU8vSVE0c2dWWmNw?=
 =?utf-8?B?MVpEZ2pFTkd5ci9hcTNmSFJVS3VMZTIwTVZaSGxoZHNDdlJaaVVqKzBDRDd1?=
 =?utf-8?B?aXpLZTZkQStlQlFhRHdQZW9jNDlSbVVudG5kR2xDK3hwdDY4SDNzRDlwRm9D?=
 =?utf-8?B?ZWtreEcwMzM1Q1YwUCtIbDRtQ3FzWEdxb1RSRC9nak5BTDdodkQxZHlPWlpv?=
 =?utf-8?B?STNxeVpYenU1YTJNaEZ1Z05aOEpIK21LVWY3TWg5cDQyRkJ0RzdzVkszdDRZ?=
 =?utf-8?B?Z1hOby9JY0JuZFF2S0NkMytDdXRHRVBCenE3SWdudkh0am13RE5ha3duR3B2?=
 =?utf-8?B?YjBmVWQycS9jTzFlSENxT2hZZUF2NWxTc3NYRElGa0cydGNmQnBqRGhLRUNr?=
 =?utf-8?B?UVkvbTdEVW96QThIYVBrRkIwbWpCeTdmRG5DRXIxUWtqY1BzZElBVHBLUE0v?=
 =?utf-8?B?WVB4UFRVRFdyNHdodklvY0ZZMS9NcmdWSVErUndPd2EvTFJXVVM3MWdoOE5F?=
 =?utf-8?B?L2FicVlKS3JzTzRCNDBkeCtWVkpTNDhRSWxKY0lhWUZ0ZFJTSkx4bGJtTHVO?=
 =?utf-8?B?UGxjRnA0U2srb1FLYlI0WWJHeTUzeG1Md2xlZUVjYi9vWTdvMktuQnQybVRP?=
 =?utf-8?B?M2pPL2pLRHRNNXhhOXNVQlkvcUkvUWNBTnRGTlU4bTREeWZsbmpwSVV4dUsx?=
 =?utf-8?B?RE84MVFWSzBsSE0wT1Z2UENaY204b3pmNFBOREhPVnQyQ3lTSHJUQzNSd0tl?=
 =?utf-8?B?a1JJdmJRczVmNDZPbjdqZG54aHY0Y0ZVYUdMQUtmdzA2aUZFZmtTZHFUbUU0?=
 =?utf-8?B?REI3Y1U5dzNzaWQwZWtiSWgwY0pGSHA0Vm8vK09oZi9Dd0NVVGN3TkRxRXdn?=
 =?utf-8?B?Nk1Eek0wZjk1OVdTVUw2QTFmQ3NnbDduMllPWEpFNDI5bTRWaUhsTE42VTgx?=
 =?utf-8?B?endXMWdabW45WnhHV3IyME1KeUVZMDQzM2o1WE0xYjZGc2FuczN1Z21HM1Fn?=
 =?utf-8?B?QUxZLzRMbnNISVRKc28xb2kyeEtodmlzVjN0RUs5WERtNFppS2FJSVl0WnZT?=
 =?utf-8?B?RVd0MjhmbTlzOXlvTWdLczczanZXcTUvcWNkb1VTUjFBM3NXelpzN2wzbU10?=
 =?utf-8?B?a291WGhrYmY1cVVYVmJNZTdQeHJZM0s0Smxwb2d3bmlUZ2UzL2dPc1JkdVhu?=
 =?utf-8?B?WW1TekNvckhEZFFlSm1HMmMwVlFwUHFDaU03ODh6QjF3OEc3enFhTUdUd0tq?=
 =?utf-8?B?bXM4T1JIRStaamdiOFJVOGdEZnBjOTQweEVhQnJFQkFPZUpMY0V3SWY5Qklp?=
 =?utf-8?B?TlVLd0RkVXpFVk9TS0pIdXFZREx5SmgyN2ovQTZWMTFRN1RhSHhSSDdTOU05?=
 =?utf-8?B?N25TY0tzcWxEK0ZvdUExNGZMeld5NWtyNk9vQ2hYWXdJZ2JSaHFzS05sTnN2?=
 =?utf-8?B?cTA3dHlFK2o3c0ZCc0R0ZkxMVWdQZ1RhM2EvcXZjbjJMRmxQWVNMTDVWOHhv?=
 =?utf-8?B?Sk1rT1BYeS9sZDJtS0JJbXkwUzdLWnBFOGxKUXRLaVkrUzRQeEN4T0VBTkxB?=
 =?utf-8?B?Y0VCSUNJdlFnT1BIMldYZjZoVDRzY3cxL20zVFRHUWNDT1NIZVU0dVMxZ2k3?=
 =?utf-8?B?ZjBCcG1tSDNJcU5LTXMxYkpkNjNsTEVUTkpiTkY0c05FamFpbFBRaTZOS0xK?=
 =?utf-8?B?b01seitSTWxLSGk4cVphWXZkK0VhRndSQU1ZMi9pR242QnVrMElHSis3K1Bw?=
 =?utf-8?B?bnBpaVBBOWhPa2xoeElNSmJLazlwN1Q0MG93T3JORFNhN3ViOTM4ZWhwakFO?=
 =?utf-8?B?ekZnQncyTXNjc25EeHBRelpuamNDVWJRMTY3MVNtY3VhTmg0U2hOdytxREtH?=
 =?utf-8?B?aDdLSk5sVlV4c2xuSHlmVVNad3VHU3psZ21ualMyc00yV0RmNEpxK3BkaUxO?=
 =?utf-8?B?SEhudjhrNkRnazVjdDFFRUcyNnRCTUZtSVovYmpGQ2lNZ2ZwaUFwZ2lxY1l4?=
 =?utf-8?B?SG9XM0E3cC9FYnk5cHBVMEhvNllsUE5VcU9wUXl4RFNuR0RvRE9WQnFZSmRn?=
 =?utf-8?Q?1g0t3wWEoKeD9VYGGkjTiHImW/CtdE9dfDwbTEXRxqR0z?=
X-MS-Exchange-AntiSpam-MessageData-1: n+mN9koS4d9Geg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a379e8f-0c44-4264-3833-08df5c189f93
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:34:53.8261 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2RMQLCwQHIuyfxv4jTvoWW4N1W5B1NJdRQLwB1ic9i+2MW4w1iJWPskD5zceeIuHwevcqP07RdzdUmIgNWxtxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8234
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 1f89cee48747..209098dc4f6b 100644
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
@@ -576,6 +584,9 @@ pub(crate) fn new(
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

