Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1E8606A693
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UYrKBU6Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E017112DD5;
	Thu, 17 Dec 2026 08:34:53 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC6EF10E9A4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:34:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r07WwQMsDU4LUpTbmhYqVeSS+LQ9hKdYwkB8AkLrMTki9otLt2G3ro8XcZRSAr5+K4wj3txihvCC8KHd9fAqM0Nl+xBGWRpbTme+ZWb2fB5FqcmacbUQOlb34UDcRdxVbAM7HZXIvlgVKOaWyohsnRs13xbLGrNTYfoIKrjYLd+/XCE1ahUJVROMwCgiuD6DMY/dUTlSk0jNFgLGyXFdwD2240c8jyGZyp8azn2SSlRZGnEdP92J0QVfzvE/SU67C2fECJZ1ajOxu1l0M7l+O07vDXQlyrP+rFcSYJmt1taHkDLvjI8SvJ8+ulqHKlzOcocm9nvqariTneTYBLdI6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RCuWGph212BT2qpOLj5Kb49JDIh8WtFHbyTPu9PFqXc=;
 b=VLMjviaxVw8tv1QkAab/z5CUKa39mIEv7EplDYIUcwOmAzHBG1XBvFGAibf68DdDtuUzizBXGy7Ly5Zn8z47J4JpD29mU2TOOaL3H20SyOlAs56bI+dVwdo70MpLS5XcURmVFcmEUlB/JcUMuTX2AKxvSU2MerA0Ig9PDpLiSQH5v/e5Y1Ys1sPQ1z85ptBR+FSX3VutCYGs2Svh0c9RfVmTVYkr6kY14v8dQN4V0cy6EB1mr4rwv3BWAD9DNVNIm+3REgyy0jw9UyXTqgjg4+O9ypbAZh0NxRCxiTgRcJCN/yVeHRYvLBJeQ5Xh4nZT+LZ9+tkZ5bIHGiXNrvGlNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RCuWGph212BT2qpOLj5Kb49JDIh8WtFHbyTPu9PFqXc=;
 b=UYrKBU6QVT5ftku41VOMkARUV7M21PZCS0ksbs6dDTu7jh+l+POUEjszdv9uPBHRkZqUhsrwGSABVv+vENrVNRwKFPBccU6pC4+D7xh9gfOYh01bVTBuawQuq9sS5rZUmPGpWmi34V+EIOB2VHotnzxxZOuNUEcLyrYh4Yu3BO6MRJkevCccETT6IsZ5nm+3VPMpS53y6ioeQxI8GrEiSIWGkCgXOkqrBIcnW2xSaZT0dTtmvlvMER7pRXTY7+lUt5bCO5F0ysI9yZWFNV0ucyo6WpTVmlRFHa7OsInIuHE6Y51OHH3sSvqRA7niCharf+T7KQ4d/56TERGSZUJVpQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8234.namprd12.prod.outlook.com (2603:10b6:610:125::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:34:36 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:34:36 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:27 +0900
Subject: [PATCH v4 01/18] gpu: nova-core: resolve PCI resource index for
 all GPU BARs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-1-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0071.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:31a::15) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8234:EE_
X-MS-Office365-Filtering-Correlation-Id: 89548711-0d80-44ab-091c-08df5c1894e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|7416014|10070799003|11063799006|261022105027099003|261026121527099003|261026140227099003|3023799007|261021121427099003|261021123027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6GKdU1zSSfd4dccMg8FScJfqAaXcNrID9x5kGngNtihi2ZSGMt3RbXb4iOHys7Js7ZWHomTG0jsi7vBEd0fWxZP+Hm+004WE96v1Zt7vSQUDb/wkifFGsbklzGCCTrQsfzGKMMKBwoDJ3Im4qBlEDPno8Zlfklx2/NT2d5KXI3jY1kY7/xoy/wCXnYW4uP+Jx6DlObPtiVMzF1dS0yLNsrb73tZ9p/HA+OtJxCqQI8+bVlzvhfPHTFOPCoJIiA3sq+76sdkhkIGRuMhKCM3Dp24zuIZHutHzklFAkXNuTvghhdMi6auSLFe/99HZIbq2TbPFKa44VJAjfAgkh01opzBuyhi+hQU8dngnpWz4v8kzi4dqZXG5s3UXDbIZRtWvJmcGqUaflVxhy3UaTeq8gh2BDBOA9jJjiNOIlWjd6gG7YH0PML0WMaH/tu2HhAQM1HN4XjnwKPz4oZNBnVGzy6ieesmaQfkGAeVLkLw60sXija/sFncRNf2HEp/ecSi/b8J3hfMr3cTNzqgsLbQ6/LcKtB8GF984PnIwjGZdsQ2kCBDrrqp8tt5GJsPUNNg8MjZZpOdRw6uTxEeoHqlKoyuoWIURgBn4zZuehPSLyo7e34XS+qJGn9+K9quOFue1/ALOGcs72JbjLZXSwPqoDWhBg07ZNPq5TlvWkjGIdFp+lx540aSc7j6w2jSFLWhd5pTKtQ+A0HHAH6gQLxgy6Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10070799003)(11063799006)(261022105027099003)(261026121527099003)(261026140227099003)(3023799007)(261021121427099003)(261021123027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TnNSYkxTbndLY2JpdVd6bVFYdUlaZU9abGtCeFJYMzlSczhTVHdLbHZvWVYw?=
 =?utf-8?B?TzBQZHd0UnoyZko2MkJiZUJIL2ZmZDdxYzlhL1daaloxU0huZW9INVE0eGVz?=
 =?utf-8?B?YXh5dExRbFluNGhzampobFhTeEFoT3BYazZWQ1lFdWk2dXFTTHpsUGR5eVpa?=
 =?utf-8?B?VEQxMlRzRHFxdVd1QUljZnpsZ00zVHNHR2NFckduN1hLS0pJVmdlbGlDczhH?=
 =?utf-8?B?VklYcHV4bDNBZXdaL1ZYYXRqZGZJRDB1QUxGemYrSktaTWxOYnZTUS8zNWdE?=
 =?utf-8?B?VjA4OHJiV0htQWNUVUpWRXBTN2d3Umt4VWloV0k0Z2FjM3dSYVNvZVBJc0pC?=
 =?utf-8?B?SW1ybGk4aFRpZmtzUUUvK2phcEgrUXBmRFhUWmpPU2ZjNDlmNDhUVDRILzI3?=
 =?utf-8?B?UEVvSzVqU0F4L1Q3eUxRUGhGbGNCNllrNVBPTHhIdXJUcHhNTjMzd25RbVJi?=
 =?utf-8?B?SUlURk9RaGs3QnJHWVgzaCsyOSttVXBEMzg5MG5hM09BVFpGUDVuVnQyUE4y?=
 =?utf-8?B?QnRhN0R2QzY4dHRMNHh6bmhFdFhHQ2NXOXFucW5iR0xpOWVYZFlMb2llWnZN?=
 =?utf-8?B?MVFWb2lXcXBnOEd4bW94ZDNid24yNEFvZXhJUlMrdUJVQnRpaG9OOHRPdGF4?=
 =?utf-8?B?eGxRRE9jdEhkWWdVZFJnazl6dEhNQ1NDd0pRMExOMzlKdHI4QnFPZ1VOZkZ4?=
 =?utf-8?B?aGhWU0huQTVManVwQ0JqR2lsNVRnZWtBTnIvM2w1OC9TSExLMHoyUUQvYUpR?=
 =?utf-8?B?QlRQdE40OVVjenh6bmJyZFpaSHpyMjkwYmVVcSszTU52TkVNK3c2b3hmTm44?=
 =?utf-8?B?eTFkRmc0Y1pVRzRXeGdqUUUyME84eTg1L01WWG9xblFCcHZzY1pJL0N5S0Zt?=
 =?utf-8?B?L21BWnd0UmFyTW1vUjFTbXFSQmpWQkNJNGFDdUY4UGw3dWxEUXhyUnFYcG02?=
 =?utf-8?B?U1YzdzUwdUZQVnBWaHRITGJBcnBodUR0L3d0M3lSaytSb0RBdndmU25meDRs?=
 =?utf-8?B?dVpsTjdEeU1ZTGZmM3Z6NmVuTGcyUFhaWEFjNTE2MVl6RWxSdnpWNDhvV092?=
 =?utf-8?B?YWpmdFBwVFhNMXo0R1lyWWlGYzZsR1BIY0J5STZURFVrQ1p4eCtMQ2Iwdlor?=
 =?utf-8?B?MXQ0Y2d5M1c5L3JTS0RZUGEzQTY5NFpZNHliaXZKR25Bc1BxRmVDdlhkd1JS?=
 =?utf-8?B?dFJWL3ptOUhTMXVtaTN6TDNGNGVFenZEdndwN2Z4aXRoU1JsZWJHMXEySmM4?=
 =?utf-8?B?NGJ2QXNiWHhmSWk1aHlDeE9RK1BkdXBrblkzQUR2OVRhT1VoWGxkNDBoNENC?=
 =?utf-8?B?djVMVzgwQk1BSWhYMmRtWklmSVdoK3hWT1hFeXNvd0lZYzVNMkFtZ0Qwa2Zy?=
 =?utf-8?B?TzJ4T0V6aHVvYVBpVTZxSjhvR2FCWnJodnJYdjdzeG1CQ3B0S1p6SmNUQVcz?=
 =?utf-8?B?bGtFTVFxRU9kVjlld0pteGdxZEhhMVpvZUFmQ1hPN054YWpGZ1dOcWdNcmV1?=
 =?utf-8?B?c0JZSXV3R3E3clF2SWIrNkM0UWxaRmRWaGNpYnV6WE85L0o5RUlwVllPMlBY?=
 =?utf-8?B?MVdRMDExemN1c29KVWdpTklKMWZhamZJbHYyYzZxS1BObVlkOWt0enR1RjhZ?=
 =?utf-8?B?aHFPRmxSRnJOakxCMlN3aFJrMTZpTHJjelV4MVRadmlnN0t1S2tvL2ZYOHZt?=
 =?utf-8?B?d1pDOHRzU0VZOHFkWFNWZS9RcS9XTzd4SWJUTzZjM0F2WWluSU9HTzdTMU9r?=
 =?utf-8?B?Znd6dGdwazhiSkpjc0RjdDJXYTVWa25CeG1HNlNqWDZiaWFkM2dUd0RLVFJO?=
 =?utf-8?B?WWpmV0FtQm0rQkdRODErU0t2VndvcUdMVURZc3l5OHhka3VxeElFVkQvZjdY?=
 =?utf-8?B?NFhqODB0czRmOTQrVkFTdkxsQ1dtTzErUzAyVWFsUDZJREU5ZmtWWURIbXlx?=
 =?utf-8?B?WnIrSERBRUNkM2QyMERuV0pGUmlsWGU1R3gvKzFwODdQcmJJb20wWUpFczVh?=
 =?utf-8?B?NmZnK2FIVFJMYytCd3BHUUFQZ3FCc3hURzBUSDd0d0JadFR0VUFiK2RuWHdD?=
 =?utf-8?B?enFVMHpoN0NVZld0SGdXVkM0aEhrSzNYdWRoWVRYSUdZYTYvaTZoTFhnamw5?=
 =?utf-8?B?UG9LbXJJY1VXSWxaUEZ4c000ek43dFkwRzVsZHpSZWJtNC9YWWV0R3hyN3pk?=
 =?utf-8?B?eUl2V3lDc3QremtGaHJBYlpMVmM4N3E5UUtOYW9OZW9lb0VkNjNpV0o1NWMw?=
 =?utf-8?B?MmxJN1ZLS1Y2NE8xeXZSelBlMmdLUVRIbjlucmplalhHRXJzWkZMVXRWRUNx?=
 =?utf-8?B?WGQ1cStqYXVCQWR4S1FVV0NJZXRNUWNBN0E1eHh2VTEyb0plbkVBSzJyYTNj?=
 =?utf-8?Q?UqXcvcLz8Ju7uwV1fpb924seD7WSXOEWbPIylJt5tY5Fw?=
X-MS-Exchange-AntiSpam-MessageData-1: LmCScfIu0TmaEg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89548711-0d80-44ab-091c-08df5c1894e9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:34:35.8429 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dTgrv4GPc2k4Byr5RWQCxnH9/ae1uUUAiOGEiXdugF/xCsxFY3EBydfzBvDddwn8W26h69FzP2p1kAH2Thrd2Q==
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

From: Eliot Courtney <ecourtney@nvidia.com>

Add a `GpuBar` enum plus a function that maps each BAR to its PCI
resource index. Currently, there's only `bar1_resource_index` which does
this for BAR 1, while `GspSetSystemInfo::init` hardcodes indices 0, 1,
and 3. On GPUs with a 64-bit BAR 0, indices 1 and 3 are the empty second
slots of BAR 0 and BAR 1, so GSP receives 0 for `gpuPhysFbAddr` and
`gpuPhysInstAddr`.

Resolve the resource index for BAR 0, 1, and 2 with `GpuBar` and use it
for all BAR lookups in nova-core.

Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
[acourbot: use u32 representation for GpuBar.]
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/api.rs             |  2 +-
 drivers/gpu/nova-core/driver.rs          | 66 +++++++++++++++++++++-----------
 drivers/gpu/nova-core/gpu.rs             |  2 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs |  7 ++--
 4 files changed, 50 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/nova-core/api.rs b/drivers/gpu/nova-core/api.rs
index a665eabc44c2..7203e31d1c08 100644
--- a/drivers/gpu/nova-core/api.rs
+++ b/drivers/gpu/nova-core/api.rs
@@ -52,7 +52,7 @@ pub fn spec(&self) -> &Spec {
     /// Returns the size of the PCIe BAR used for accessing VRAM, typically
     /// BAR1.
     pub fn bar1_size(&self) -> Result<u64> {
-        let bar1 = driver::bar1_resource_index(self.pdev)?;
+        let bar1 = driver::GpuBar::Bar1.resource_index(self.pdev)?;
 
         self.pdev.resource_len(bar1)
     }
diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index 89f53944597c..bc32f7c48fd6 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -2,10 +2,7 @@
 
 use kernel::{
     auxiliary,
-    device::{
-        Bound,
-        Core, //
-    },
+    device::Core,
     io::resource,
     pci,
     pci::{
@@ -50,22 +47,44 @@ pub(crate) struct NovaCore<'bound> {
 pub(crate) type NovaRegisters = kernel::io::Region<BAR0_SIZE>;
 pub(crate) type Bar1<'a> = &'a pci::Bar<'a>;
 
-/// Returns the Linux PCI resource index that holds BAR1 for an NVIDIA GPU.
-///
-/// On Maxwell through Ada, BAR0 is a 32-bit memory BAR occupying a single
-/// Linux PCI resource slot, so BAR1 lives at index 1. Starting with Blackwell
-/// (and on some Ampere GA100 / Hopper SKUs) BAR0 is a 64-bit memory BAR that
-/// consumes two consecutive resource slots: index 0 holds the low 32 bits and
-/// index 1 holds the high 32 bits (with no `flags` / or size of its own),
-/// shifting BAR1 to index 2.
-pub(crate) fn bar1_resource_index(pdev: &pci::Device<Bound>) -> Result<u32> {
-    // Probe the `IORESOURCE_MEM_64` flag of BAR0 as a robust way of exposing
-    // if BAR0 and hence BAR1 is 64-bit.
-    let flags0 = pdev.resource_flags(0)?;
-    if flags0.contains(resource::Flags::IORESOURCE_MEM_64) {
-        Ok(2)
-    } else {
-        Ok(1)
+/// Logical PCI BAR of the GPU.
+#[derive(Clone, Copy)]
+#[repr(u32)]
+pub(crate) enum GpuBar {
+    /// MMIO register aperture (BAR0).
+    Bar0 = 0,
+    /// Virtual memory aperture for CPU/user access to GPU memory (BAR1).
+    Bar1 = 1,
+    /// Virtual memory aperture for driver-internal related usage (BAR2).
+    Bar2 = 2,
+}
+
+impl GpuBar {
+    /// Returns the Linux PCI resource index that holds this BAR.
+    ///
+    /// A 32-bit memory BAR occupies a single Linux PCI resource slot, while a 64-bit
+    /// memory BAR consumes two consecutive slots (the first holds the full BAR and
+    /// the second is empty), shifting the indices of subsequent BARs.
+    ///
+    /// Preceding BARs must be implemented and assigned so the `IORESOURCE_MEM_64`
+    /// flags are valid and can be used to work out the width.
+    pub(crate) fn resource_index(self, pdev: &pci::Device) -> Result<u32> {
+        // CAST: `GpuBar` is backed by a `u32`.
+        let steps = self as u32;
+
+        let mut idx = 0u32;
+        for _ in 0..steps {
+            if pdev
+                .resource_flags(idx)?
+                .contains(resource::Flags::IORESOURCE_MEM_64)
+            {
+                idx += 2;
+            } else {
+                idx += 1;
+            }
+        }
+
+        Ok(idx)
     }
 }
 
@@ -115,10 +134,13 @@ fn probe<'bound>(
                 pdev.set_master();
             },
 
-            bar: pdev.iomap_region_sized::<BAR0_SIZE>(0, c"nova-core/bar0")?,
+            bar: {
+                let bar0_idx = GpuBar::Bar0.resource_index(pdev)?;
+                pdev.iomap_region_sized::<BAR0_SIZE>(bar0_idx, c"nova-core/bar0")?
+            },
 
             bar1: {
-                let bar1_idx = bar1_resource_index(pdev)?;
+                let bar1_idx = GpuBar::Bar1.resource_index(pdev)?;
                 pdev.iomap_region(bar1_idx, c"nova-core/bar1")?
             },
 
diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index ee7ee97b0009..0184c43b67f5 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -580,7 +580,7 @@ pub(crate) fn new<'a>(
             bar_user <- {
                 let info = &gsp_resources.boot_result.static_info;
                 let pdb_addr = VramAddress::from_raw(info.bar1_pde_base);
-                let bar1_idx = crate::driver::bar1_resource_index(pdev)?;
+                let bar1_idx = crate::driver::GpuBar::Bar1.resource_index(pdev)?;
                 let bar1_size = pdev.resource_len(bar1_idx)?;
 
                 BarUser::new(
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 7938ad45e39f..af1a03a893ab 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -17,6 +17,7 @@
 };
 
 use crate::{
+    driver::GpuBar,
     gpu::Chipset,
     gsp::{
         commands::GspStaticInfo,
@@ -88,9 +89,9 @@ pub(crate) fn init<'a>(
             .pci_config_mirror_range()
             .map_or((0, 0), |range| (range.start, range.end - range.start));
         let init_inner = try_init!(InnerGspSystemInfo {
-            gpuPhysAddr: dev.resource_start(0)?,
-            gpuPhysFbAddr: dev.resource_start(1)?,
-            gpuPhysInstAddr: dev.resource_start(3)?,
+            gpuPhysAddr: dev.resource_start(GpuBar::Bar0.resource_index(dev)?)?,
+            gpuPhysFbAddr: dev.resource_start(GpuBar::Bar1.resource_index(dev)?)?,
+            gpuPhysInstAddr: dev.resource_start(GpuBar::Bar2.resource_index(dev)?)?,
             nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
 
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because

-- 
2.56.1

