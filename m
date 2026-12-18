Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABD260A2620
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Kz+6b3MZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C431113673;
	Fri, 18 Dec 2026 12:38:16 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 081B7113671
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:38:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cB1T1EzXJR99now9ohl54Cto3u0T3jLVqeRmn/N1IfB9XaND7wuZ33JZaXaQgP092tQdAiDbuHVYq/ggbWQfO3UmQ2WYndy+kiTc09nlnIRzDHxxOCN0sy+AfTSt4ufn6ngnelKVmpjqzaKwyhuRYOG+gfZk1Sd0oBJiJUrDMBACyxleWjEhdhjRZ6+K8y5ukGwTE7+p69Jl873s0HfeB5koUDE7rvMjf4fH3bwnbjkK8mN+4UB1e7/OCwApSBvU3eJ+QX9DXpss/a6HHPpPnRUnZtNZZEJrj7Einn09axY1IQHMD/S2RGNkKWuhHUkA6GEUGtAd+WN36DdUqpLStA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/QDIZalSdtJU1ljTb2q0MpBvxPfhh98NI4iNdMpGMVg=;
 b=V2X4BAnrisod04Wim7KyfOji/vyD22KmrACB58FZpypVMgCnMCj9RwaEdzmF0Mkeisr2CKiwiKwjZXZhifzKaqiDFkp7+kG/Hwfr5VGQI4H8o/hYGJBFVsQw66lEOVqFtqQ9EjS/u4Mx9HiVMpXAefyNUvFljxdmCRPlHvtdbnr6U0a7S1bKgOYbx6ulhyxjWtKvgRHtiGD7uLDF72nb5Oz0ViTWWF712Ra4gU6mxUHtbSYNg4wFN0DXnG7GVLA/NoEBjoOTH4wpIgVcsF6sgh3n4Ywyth3NXR0gTDXCTQLh5F9RNSsByh6tfEsyNDPWQjr7VAwoSEKk7mht0W7sxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/QDIZalSdtJU1ljTb2q0MpBvxPfhh98NI4iNdMpGMVg=;
 b=Kz+6b3MZVjr/rzZzDm0Wf/kw6UQbX78OlnQq+LHp9CUYg/lSCvhzvGm4/38tnadbzuSiVEENeq4/WKiRRMYA4MY3kP2uJUy1M0rKk3u+rNFz+S9mz6zIuSFOmxdgmMKnr9XxYK67jlYOTiWSy2iQGirHkXAsDcDnlruHFx/vx6ASZIzcch4Uw6kzZF312J4REiZwOn4U0Yfz19qRNsWpCpb5Jf0fci2/vhbAJfraT3eVJPSVtckYHEOA8pH6j2icKP2IJDTSda7bvM4+D4iSNjgj7Yxzx6eRAuDmA4EvnGQAvzcweggizZjz+93L70CGlTHmECQ+75VI6zkv0QNiwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:37:56 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:37:56 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 18 Dec 2026 21:37:42 +0900
Subject: [PATCH v2 4/8] gpu: nova-core: gsp: match GSP RPC replies by
 sequence, not just function
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-r000-followups-v2-4-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0371.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::7) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: 257e80bd-0540-4eed-148a-08df5d03be06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: /bA8lbqAu/VjlEFkObe7x1lN93HiMvqUscGsuVTQ278jDPD5iiVIBzyKFeJUYVOeB7Sjfa2/xGyY8xU4wbP/a6L2oQpeF05qC5D0e59etZMIXy1fMtW1sU/KowwSZtprbZLwFW5DZPvPluLWmNyn+zt+aZO1gpPt1NmDxUIh9cKyoAQwuiRG4rdXWU3WG6SJaggV3IUhIvRmYk5gf/FvcS5EHwR3vJPwcxU7ztRfus5vqtnPwr/rF39XoD9Jizks34pWxwdzMf8Tbu8LMf2FOA3SinO8gV7pRmqu/gHwbJWhe7rAhcIS2d2dAU8nrDUTUAUf0bujFsNZoiut+jMNe9WNthc5LOl1ybGWEpkPLz8U5JOOiHW8D+83obILKVK+bgEjecEAuw13isNd5tVI007RucojNCkf2/Sm6yBDFs043TfLVjjsYCwRc6kxgUtRSjacoxCdBuAI7hjdjStz1SQdXpN7cj9La424mOtxzG99apJK36eMiny0tXkDTTAdYKSV/jFulScRon2DrR8jwfgXb/JCmISpZdGlz4qdhwuLBDwS7zq8zln01nx+WfegB0S+RhKWuYLW/c4l+Ah/driOOsLrJa9T+TZrThx9fEvhHLdY8Yc41Am975Df6hyEvdikQcIa/IJ6gPeh3xIuxOZo+igqWFLel0DbAambvgo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b29sNFZSYVVzdkVYaGRtbkJMNHZibDkyeVM1RmxRUmdBWHVIVlo3cTYreFBW?=
 =?utf-8?B?ekMvSnlyZkFKc2Qxa3BDR0pTSFJMWTd3WVBRczgxSVlGWUIyKzZiTEJ6QWt6?=
 =?utf-8?B?VmhKN1owUk1tQTEraUMyV1N2RkF2eXZudFNyL3c5WnJWT05tTlZNS1RoV0Ra?=
 =?utf-8?B?UURYRGJXZFVUck9ZdE8rMC9SajF6ZWFrYmpyZ2ltem9TV3g2TDlBZVYxaWlQ?=
 =?utf-8?B?ZGcyTlhFSGk3TmNNYkJZOTVEV2liZG1GMVRCRXF6Qi8rL0xFcEkzdzNoNzNB?=
 =?utf-8?B?TlpTMkxTODNzeUZPMXYybkN4NHVRTWFxSUlaL2gxeElidEhhcUlvdDFPbm1D?=
 =?utf-8?B?aW8wUUdoSm9PL3djczJ6QWN6V2NCZHdVNmYzQmZ2MXl3NlFGMHhncVE3eUV2?=
 =?utf-8?B?SDBZTWVYUk1RVkx0RVowR25rcVhUcXpCVy9jNzdsMmx1YVpHN3Q3RTN5c3dE?=
 =?utf-8?B?dERvcW10RUU1UDkrVG5QZEZ2b05ZdzRjNktjTnRUWFdiSlEyeVYvQmIxaXc0?=
 =?utf-8?B?SExjbGx2MzlhbEdBVU9tU3QrY1pCOU03Z3RFTGdQU1IvVkxsNWJUdWY2aDV2?=
 =?utf-8?B?MDRnT2E3UVJuZkJ6czA0U0NxbmNnRGVmeTMwc09FTWY5TlpwcEVpWkVEMWEr?=
 =?utf-8?B?OFoyOVdPb0UwemtPM1VaTFRrczJWRWJ0V0pLS1I4Q2Z4OUtkY2xmWWFzemNS?=
 =?utf-8?B?cUFCaisxdWxPWUp4YUN1dVcxeDNSSFFnVk1nVmgyelcvSDBZM0pPaXFrcmkw?=
 =?utf-8?B?SHNYZkRFUlFsUXRLb1oyMXRKSjFjemo2NDBBdGZqSVhHZkRIWEJyblBFU2tQ?=
 =?utf-8?B?bVc0RTJTcW92dDVSVjJYRnBkZ3RBVlkvUmhOby9rdWVodlZrZmg2c2h5eTFk?=
 =?utf-8?B?Q0F1MGw3VVZvdGdFUXZrY1E5a3N0d1ptM0xab1RVM3BHRmVJYXdsaTVjS3d4?=
 =?utf-8?B?Q1NQQTRRQWkwY3FaNlp1NGsyQUJxbGRWaG5hQ3paRkZJWXAxeVRBdVI5RFZk?=
 =?utf-8?B?Vm5zb2ZSdzl3LzBjTzdSOE9lZ1VSQnVSYmI4bFk1TzREdDFhZm1idjMyZXpx?=
 =?utf-8?B?VWI4b3h5bUVwSWpUVERGZTlia0dXQys5cGZwL1QrTy9kOUQ4Vmp4VVladDhy?=
 =?utf-8?B?Q3ZwRi8rb1pHOStoWmIzZDEybyttWDhaQnpRZUJ5TVB0NldDSXZqQkpLVFhU?=
 =?utf-8?B?WXFQYk9LTFg0YWhtVUhNVTk5Q2RxRExwS0FDRlQ1TFdpV2swR1ROc2x6aTZz?=
 =?utf-8?B?OUluNFE5UXhmeng3SWJ2SlZOZVo4Y0dtcXNXOVpEZmtUS093OHRIb2g0Yzcw?=
 =?utf-8?B?cWROOXU5Y0w4UlM3b0ZEYmpPUldua3VhMUxySTQwZW9ZSEJ0dEJOcEI0MEFu?=
 =?utf-8?B?bWNqaWF4ZlFPYy9YRkFkSE1LaDBTb0VWZ0hkUHBGd3VEWnRSVEdaeXJ5ZE5P?=
 =?utf-8?B?WUhxMU1WTFdHWFhRdWFtRFlGQnFLbEt6Zlg5ZmlTN01ka1ZkWlZRdDFXK1pH?=
 =?utf-8?B?QmxxbjBhUTlta0htRFZWRHdFT25tR0ROK0ZHRjI1NHJDK0wreTF6Q202MS90?=
 =?utf-8?B?NmJOSEJzNDMyTmlWRktJTGNUd3lVR3R5cVQyWnEzYWdFQklVNlZyNitmUFNY?=
 =?utf-8?B?TUxSSkpzTmxka2dMSjk1Z2pZRzl0MjZoOGdxVGlBUTk5Nm1hWkVzMmY4UmZV?=
 =?utf-8?B?Q1FDUmJ4VDNMSXBIbzRuNnoxOCtXL2xJbHhQK0VXZS9xRlN3VHdmM1pqdTR5?=
 =?utf-8?B?b2g0UEtJdGpDTnhRY2t0bU9WTGNUdzBNcE51ZlA2ZFVEZjNqWGx5WWlQK09J?=
 =?utf-8?B?YytGbHpiQzlwajRoQndmV1A2SDc3QVZVbHR1eVBYU2pHWjRYWVozRU9mWG1Y?=
 =?utf-8?B?cW5vU3IwWU8vaW5HVXJBUGZFdHczd0kvT0lMazdiVGEyM3lpTyswdWZmb3FF?=
 =?utf-8?B?V1pGVEZ0U0dDaDNBemJlU3VZbit2eDc2SHY0OWY4d3F0M1lOc3Vac2I4OE51?=
 =?utf-8?B?U1FLYUNqZ3dpVU5uS21MS3FZT3dtQ2tITzBRaTlvNEZSVnBScU9ONVJFUGhi?=
 =?utf-8?B?N2JYeXJlYUJvTHJ3S01rQWs2YWJvbkRmLzhPNCszalJaQS9oR0kyWGtmcjdK?=
 =?utf-8?B?Wm9CU3VDTDdScDNaQnkzMnlsQlNWb1R6MDdpTXhNU3o3N0RpZ05PanhRTlBK?=
 =?utf-8?B?OVA3UW1kRno5REJIRzlFSDg3MjlFcnJuV3d5R0dPRmh5S3NQbk5OamRzTkRI?=
 =?utf-8?B?Z1A4ZHRBejVOQ2tmemRvOWNwbXRUWXZBbzVXdHB6NndkSExPaTZGUW0yZHZi?=
 =?utf-8?B?cWNmV2p1ZGtOQmwrZVo3enA1QUE0MHFaQTFLZi9YcFQyNjQwTFpqbnptcExV?=
 =?utf-8?Q?bFbPMcDCCUSWvsmT1Pgh/D0KrEvx2XS1tnw3VcsrBn19E?=
X-MS-Exchange-AntiSpam-MessageData-1: ruzL5iqnBzIF2A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 257e80bd-0540-4eed-148a-08df5d03be06
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:37:56.7035 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rSVYXf3vjLgEr5NxBYdTDmHnoq1efpu8XXMzro04Zamrk0lb7unJROJmMiP+gWStOfJRZB7ZpcLmUP0YYXMVRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB028288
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

Since r000, GSP-RM copies a command's RPC sequence number into its
reply, alongside the function code. r570 was leaving that field at zero,
meaning nova-core matches a reply on the function code alone and never
sets the sequence in a command, so a reply to a command that has already
timed out can satisfy a later command with the same function code.

Write the sequence number into every RPC command, and require both the
function code and the sequence to match before accepting a reply. A
message with the expected function code and a stale sequence is a late
reply rather than an event, so it is logged and dropped.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 Documentation/gpu/nova/core/interrupts.rst |  3 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs      | 46 ++++++++++++++++++++----------
 drivers/gpu/nova-core/gsp/fw.rs            |  8 +++++-
 3 files changed, 40 insertions(+), 17 deletions(-)

diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/gpu/nova/core/interrupts.rst
index 27fa21f4b10f..505a51cdf6a1 100644
--- a/Documentation/gpu/nova/core/interrupts.rst
+++ b/Documentation/gpu/nova/core/interrupts.rst
@@ -583,7 +583,8 @@ GMC replies match on command ID and sequence number, and GMC events arriving
 during a wait go to the caller's handler; unclaimed replies and unknown command
 IDs are logged at warning level, and other GMC events are dropped.
 
-The RPC sequence number takes no part in the match.
+RPC replies match on function code and sequence number, whereas unsolicited
+events match on function code alone.
 
 The read pointer advances past every valid element, whether it matched or was
 an event. An element that fails framing or message-header validation, or
diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
index ffe8b950c1d9..af8de8a02ab5 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
@@ -127,7 +127,7 @@ fn write(&self, dev: &device::Device, seq: u32, dst: &mut GspCommand<'_>) -> Res
         let (rpc_header, contents) =
             RpcMessageHeader::from_bytes_mut_prefix(dst.contents.0).ok_or(EIO)?;
         let (cmd, payload_1) = M::Command::from_bytes_mut_prefix(contents).ok_or(EIO)?;
-        let rpc_header_init = RpcMessageHeader::init(size_in_bytes, M::FUNCTION);
+        let rpc_header_init = RpcMessageHeader::init(seq, size_in_bytes, M::FUNCTION);
         // SAFETY: `rpc_header` is a valid reference, and is not touched if the initializer fails.
         unsafe {
             pin_init::raw_try_init(core::ptr::from_mut(rpc_header), rpc_header_init)?;
@@ -278,9 +278,9 @@ pub(crate) fn send_rpc_command<M>(&self, command: M) -> Result<M::Reply>
         Error: From<<M::Reply as MessageFromGsp>::InitError>,
     {
         self.with_inner_locked(|inner| {
-            inner.send_rpc_command(command)?;
+            let seq = inner.send_rpc_command(command)?;
 
-            inner.await_rpc_msg()
+            inner.await_rpc_msg(Some(seq))
         })
     }
 
@@ -298,12 +298,14 @@ pub(crate) fn send_rpc_command_no_wait<M>(&self, command: M) -> Result
         M: CommandToGsp<Reply = NoReply>,
         Error: From<M::InitError>,
     {
-        self.with_inner_locked(|inner| inner.send_rpc_command(command))
+        self.with_inner_locked(|inner| inner.send_rpc_command(command).map(|_| ()))
     }
 
     /// Waits for an unsolicited GSP event of type `M`. Events that arrive before it are logged and
     /// consumed.
     ///
+    /// Events match on function code alone.
+    ///
     /// The queue mutex is held for the whole wait, up to [`Self::RECEIVE_TIMEOUT`], so no other
     /// caller can send a command or consume an event meanwhile.
     ///
@@ -319,14 +321,15 @@ pub(crate) fn await_rpc_msg<M: MessageFromGsp>(&self) -> Result<M>
         // This allows all error types, including `Infallible`, to be used for `M::InitError`.
         Error: From<M::InitError>,
     {
-        self.with_inner_locked(|inner| inner.await_rpc_msg())
+        self.with_inner_locked(|inner| inner.await_rpc_msg(None))
     }
 }
 
 impl CmdqInner<'_> {
-    /// Sends `command` to the GSP.
+    /// Sends `command` to the GSP and returns the sequence number of its first element.
     ///
-    /// The command may be split into multiple messages if it is large.
+    /// The command may be split into multiple messages if it is large. Each message carries its
+    /// own sequence number, and GSP-RM copies the first message's sequence number into its reply.
     ///
     /// # Errors
     ///
@@ -335,29 +338,29 @@ impl CmdqInner<'_> {
     ///   written to by its [`CommandToGsp::init_variable_payload`] method.
     ///
     /// Error codes returned by the command initializers are propagated as-is.
-    fn send_rpc_command<M>(&mut self, command: M) -> Result
+    fn send_rpc_command<M>(&mut self, command: M) -> Result<u32>
     where
         M: CommandToGsp,
         Error: From<M::InitError>,
     {
         match SplitState::new(command)? {
-            SplitState::Single(command) => self
-                .send_command_element(RpcCommandElement(command))
-                .map(|_| ()),
+            SplitState::Single(command) => self.send_command_element(RpcCommandElement(command)),
             SplitState::Split(command, mut continuations) => {
-                self.send_command_element(RpcCommandElement(command))?;
+                let seq = self.send_command_element(RpcCommandElement(command))?;
 
                 while let Some(continuation) = continuations.next() {
                     self.send_command_element(RpcCommandElement(continuation))?;
                 }
 
-                Ok(())
+                Ok(seq)
             }
         }
     }
 
     /// Receives a message of type `M`, waiting up to [`Cmdq::RECEIVE_TIMEOUT`] from the call.
     ///
+    /// If `expected_seq` is `Some`, the message must carry that sequence number.
+    ///
     /// Any other message that arrives first is logged as an event and does not extend the
     /// deadline.
     ///
@@ -368,7 +371,7 @@ fn send_rpc_command<M>(&mut self, command: M) -> Result
     /// - `EIO` if a message fails framing validation.
     ///
     /// Error codes returned by [`MessageFromGsp::read`] are propagated as-is.
-    fn await_rpc_msg<M: MessageFromGsp>(&mut self) -> Result<M>
+    fn await_rpc_msg<M: MessageFromGsp>(&mut self, expected_seq: Option<u32>) -> Result<M>
     where
         // This allows all error types, including `Infallible`, to be used for `M::InitError`.
         Error: From<M::InitError>,
@@ -382,7 +385,10 @@ fn await_rpc_msg<M: MessageFromGsp>(&mut self) -> Result<M>
                 }
             };
             let function = rpc_message.header.function();
-            if matches!(function, Ok(f) if f == M::FUNCTION) {
+            let seq = rpc_message.header.sequence();
+            let func_matches = matches!(function, Ok(f) if f == M::FUNCTION);
+            let seq_matches = expected_seq.is_none_or(|expected| seq == expected);
+            if func_matches && seq_matches {
                 let (cmd, contents_1) =
                     M::Message::from_bytes_prefix(rpc_message.contents.0).ok_or(EIO)?;
                 let mut sbuffer = SBufferIter::new_reader([contents_1, rpc_message.contents.1]);
@@ -399,6 +405,16 @@ fn await_rpc_msg<M: MessageFromGsp>(&mut self) -> Result<M>
                         }
                     })
                     .map(Some)
+            } else if func_matches {
+                dev_warn!(
+                    self.dev,
+                    "GSP RPC: dropping stale {:?} reply (seq {}, awaiting {:?})\n",
+                    M::FUNCTION,
+                    seq,
+                    expected_seq,
+                );
+
+                Ok(None)
             } else {
                 rpc_message.log(self.dev);
 
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 3a70f45090b1..2d8b99695b6e 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -431,13 +431,19 @@ pub(crate) struct RpcMessageHeader {
 impl RpcMessageHeader {
     /// Creates a new RPC header.
     ///
+    /// `sequence` is the sequence number of the message, which GSP-RM copies into its reply.
     /// `cmd_size` is the size in bytes of the payload. `function` is the RPC function of the
     /// message.
-    pub(crate) fn init(cmd_size: usize, function: MsgFunction) -> impl Init<Self, Error> {
+    pub(crate) fn init(
+        sequence: u32,
+        cmd_size: usize,
+        function: MsgFunction,
+    ) -> impl Init<Self, Error> {
         let init_inner = try_init!(bindings::rpc_message_header_v {
             header_version: MsgHeaderVersion::new().into(),
             signature: bindings::NV_VGPU_MSG_SIGNATURE_VALID,
             function: function.into(),
+            sequence,
             length: size_of::<Self>()
                 .checked_add(cmd_size)
                 .ok_or(EOVERFLOW)

-- 
2.56.1

