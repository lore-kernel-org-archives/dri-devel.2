Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F837606A334
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nPXJ2x6l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB9EB10EBF3;
	Sun, 29 Nov 2026 15:12:00 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010020.outbound.protection.outlook.com
 [52.101.193.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8166510EBF3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:11:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aZ/p/f8w3E8cPhJ03F/0hEPjDErahzZhjuQt5+N84AoSzRMN/PN0eJbWW2lf88BxCOIpRKMmHRtzT2JoDnSfY3Rb/eIDy47Acp7VrtjDjZMNQlNf0jlrU9kXlAGFip+ibdwbFzPogKNkekpu/1nMtWswcvdqG2TZWSDDN7l29IU1+PITJIfVxaWFUKXXGKodka7Hw5VPU7FseelpP9uhn4SGnInF3mVWJ9J1foWxZZzTbMZ8gmd77TjVmhqj0u6/bSCV0p2nV9wkMrInl0mVGbzepx2lW8kChxMYJECWKthpzS2SuwlusorWJ6+T1JxvJySSUU242aXemCdK+OPmkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ly3kFmYPRoUhYHjFVxi5xeUT0cUWES1B0db+QKYw8oo=;
 b=bCuDRlhn80Gd0Iat/rKGaXHQtChT4RFFrn4pMQh2hsESdOK9wwHgSNmaWmKFdIG6t4tCKkdIyh5+RtG7aw24nlryhe9Pa3N/TtnMVa56pI9KJ2JnogCUace5NCWLNGGZiuiJ1NVUQlOTpCfdQTSwGXPbWRQUHi4PFU/6ug5Q4KtEMlkFKCBrhC61gd19l2Fc6+sibEv9PhgScNxVGlu3lNpkVlgkiqZPqFXS9yh2rASHrpbsgbzYQdEIU/xWfCeTFtPSBwkq7xh+3bp6g4vwA2lqnrVyQN8PqQusEBMnA6Nz7W43mwXpHUJikxCMFwV3KPGjkIXDgkK0ynsQP+yJtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ly3kFmYPRoUhYHjFVxi5xeUT0cUWES1B0db+QKYw8oo=;
 b=nPXJ2x6lRbnkEdIEB+atWSlQNKdjHCMdC2m89X1pR+nFY8R+xjV1183fqrm7vMLuswL3A4TpR+/FxaGqd+Z8Z95SaKcoMG/7eVTHoWhZ5XfN0VjvvNPfaY8t3cTtxQKyFtcP2yWRlA2vNs1Qc2HJFL9a1y3rZuxRKjOUQuEyqtXE2I2iGuQ16nYc4i4ZQ4EPdk1D8gXM4jkzHCxlpos2frBDWykMZjKd26Q/bK2oY+4/3UBvrkFLD89187t2mnhF5kh6fOvqUyw7/GU1YqCajvYBCgcsVmIYThKMMBDzrEXFFqfU67vxT5gEdH9IT67+GSCfmQhr5H6FO+aSNgcI+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:26 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:26 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:05 +0900
Subject: [PATCH v2 06/11] gpu: nova-core: gsp: logbuffer: make LogBuffer
 generic over its size
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-6-afd079026a61@nvidia.com>
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P286CA0046.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e4819b2-1e97-4796-2f09-08df4e2b09b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: B5lmSSrSYaI06G7cGgzdvIvmyukyl41v6FVBnCQzJTOkaH4+0sPDQWIYIpnl6puOcO/23T2XUI8yyyCmd9DZT17SyEa/XHPClfAKE7scF3az2e5eURW4mLlXMCuxPYPoxWqomnwc4ZJj2oW4xe5cyRniVwWnf3IB/0Ek/9hRU5IJzsmC4OMEwND0szRp7IuB5mN5BaC8ITKOwvTn94XsyIsLx/uk0j3Uktlyyd5OYlwg8GMoIEeJGz0jicK9mc+H947Y+KldCeyDd8YsGxXa7aajokkbkkbPb99mVcQ61bjNSLkcLqrYW3CSyzt9kHhSUBmMzaLK+LCOIF3ODrBNkZOgwyyieJLeDS3W18jkxTFPCaSW7V8N1r2LKku9MXZH7UPruv2hjY7yzbCNjL0jse6ZzvjNboUlyC9k3YXAz0OVPMp1qcPXtDypvug2f8+HNvpOC/T9TCIjG64YPf5ue1dG94GkfoHYTDdO3q6L/vM/mts9NGZXuGmsftJ88FQycCLxp0pye24qFUfEs3lg2vybRrloY61ieGaStOTjNu/DpxQhIWB7wIfVLr9Hb28RGwxblRjjIyFgGBAj32dlzt6hJG1uZdNnSdymsRiDfwLkR+6CyEElJCJiMMkdROel4FO/UU029MZivOqXX/AJcu6WhLSd6IZ8t6x0MVjrfOI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261021135927099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0d3SjM1bTg1SStuem4rRnRFNUZnd25QeFpocEZWMjN3RXY3RHc2U1lKOTNw?=
 =?utf-8?B?T29PVDJVL1VpSE1nalA1T0JUem5Ud09RZDg5YlE0eXo5cFFucHh3UkRWalJV?=
 =?utf-8?B?bjJVNDlhNU9uQ051YkNlcXZBaVlickh6bFFsL3MrSkxzaVE5N3VwNHoya1hS?=
 =?utf-8?B?QkxDbFo1eXM2dk50Y0lDOU9BNzFlWkw3eE5QSHptTVNZT1JLQVBraDBlU2Ro?=
 =?utf-8?B?SnFQYTlsVWdXQUo4VzVQZGVnUVNJVFNoM0FSYUR3bW9PNFJPRW5CZ0ZFQkZV?=
 =?utf-8?B?WWp6MDJGYUJOK25ld3QvN1U5U2FpOFVGWmNIOVp5cXpScmtld1U5SUU1ejZW?=
 =?utf-8?B?M0J5SUR4OUpjU3A4UTI4eWFkVHk0UGxMWjB0NGlTMzZPZjBBYmdCWGM3cjdt?=
 =?utf-8?B?cVBrZW4xZHBFR0dtaHMrYUJjMlpDQVh1YzdaVk5vZWJKVjNKSW14QkpPYjNF?=
 =?utf-8?B?MDVZVnJkMTlJQ29pK1FmZmVqY1BoRUM2UmJhc1ZKMlRqOEE2Tm0rcGRzZE5t?=
 =?utf-8?B?R0ZOdVdhd0hxRVBSaFd0ejFGbnJaV0IxQ2pvRktYNlFWenZObDlVa1JUdzZq?=
 =?utf-8?B?QUpqSldydUYraXJWY09HNi9FcG5iejJTR21DdWxaUHR4QmlKbEh6M0xkTHRm?=
 =?utf-8?B?T0UwTXBsVUNUVUpYbzZkY0l4WFhnVlA1OHVpL0tRY3EyRnRGZFVTSnBkL2hD?=
 =?utf-8?B?dWozeTkwRXZJdlM5ZHNYekxnZXc0VCtOK1AzeGZFZWhxdC9YdmpqdCtLZTV5?=
 =?utf-8?B?Y1NUSkNEWUV0NXJPOW1wK20rc3lMNFowUS91RmxWWm1XN0F3cmpLcEZ2K1Vq?=
 =?utf-8?B?ZmpVemdhS0xHMmVtVW4wczNXL0M5NjF3TEFvVWo1d0VESUhENThpd2NOeDNP?=
 =?utf-8?B?MWU5NFpqcWJQNTNkN1A4M05GejlNbFNCUy80SkY5SmpTaHl1UTdHSUlRYW5M?=
 =?utf-8?B?QjdpRHk4MEgxcnROTVBhbndpN3lZdmNxaHNQUnhqdERKOTUrVzRjWklXUDFI?=
 =?utf-8?B?TGFNK0FyVGlKT28rTXh2TERNQW1qK2hCSU1ybUFJZFBCRnFHOEtXbENldlZR?=
 =?utf-8?B?K01sdnFQMWVjN1ZOSHNDUWlNOG9xdUJJVFAxNUdNMm9velphczZsQWtQT0Qw?=
 =?utf-8?B?ViswM0tRdVo5TTBhaVdVMDcrMHhUR3dvdi9Fc2NNYWxOWEpJNUliZUZPYWpF?=
 =?utf-8?B?cjdDYU1FeVJmbHpieFBXVGV0eWMwTzRiSm5ZUmpIQWFKUHJUcHRISzRnbUE2?=
 =?utf-8?B?YkNqVFlrN0RzTm1BQmtGa3J3TkpVaDZ1bUdDR3RXZDd1SmluQzcybDRPRzh3?=
 =?utf-8?B?UXBWb08rRjgrVUtZTGx4ZmFSb3RVWjExNjZnSXdHUklHemxjOGM4VVc2TUt1?=
 =?utf-8?B?RWVJUTZlaXZMYWNoRUhmL1VsbmpRZWFEYlk5eXNmYkxvdzIzQVhjVDQxdWVV?=
 =?utf-8?B?ckV3c2g1c2tKL2dXWGphcE1VVWhFUVptOTF0Z0VNRU9QQ1VQRXl6ZXU1alpZ?=
 =?utf-8?B?OGMzd0d1UVhMczcxOE1HS2I1NjJBcVV1elhiSEJhZWExQ2xxcUU0KzNEaW9P?=
 =?utf-8?B?cVg4UWtML3V4Y0JkVmhkVW9HSVE3SG5kOEVRTlRuaTlTdW5LQnpjUWl3anBt?=
 =?utf-8?B?dUlRdG8yVU9IK2h5R1dlb0tTNUIvdlR4S3NEdVkvWDdEcEN6czBNSmQ5M1Bt?=
 =?utf-8?B?eGx4eUx3SG02NTBiL0tsNkF4WnVmTXNHb29Sb1k5YWw1dTNLdUJtUFlYRUR0?=
 =?utf-8?B?cUNyZDZZSWFvVE9UdEZzV2hLY3YwSUhUUEROdlpUajNJV2ltK0w4SGNldFll?=
 =?utf-8?B?T0UzbkxJQXE5WW9EaWpyQmtheWwyNFNlQ3FKVXV0Q0k4KzFxZHdsa0d1eWpu?=
 =?utf-8?B?MFdBdVlXcjBXRTJ1Vi9MbGZXZUFKWENwZVRpRWYxRXZBcE5waGRKRUFTQXFG?=
 =?utf-8?B?TWtxaHhmV2hLZmlXZkZvUmZEMTV5UjNNd2FKLytrVHF5MTJYTlZJWi9Bb1lm?=
 =?utf-8?B?ek84c0hCYnVFNlVMeHU4K09XemdPQmM1czNGcXR1Z0tzSkVXZGpRQzV2bC84?=
 =?utf-8?B?Z0ZaRVBja01ISlhTZXl4L3c5azlDcjBuNHN4bzdkR0V6QUV0YW9JSEtDWDlI?=
 =?utf-8?B?MGlXL0hxQ2E1VDlkc3hNaGN4elVLS0RMNDU4cXo0ck15TEhMZ2RFL1l0NURp?=
 =?utf-8?B?ZkJ3NWt2RU1XT2hvNVJPTUNyOHVpclFXVlZ0T1c1anVNU01sMHE3aGJvOXVI?=
 =?utf-8?B?V0c2UXB0WTA3azhkU0FDQ2NLOXkwNExTSEh5Z3lNQ0R6NHJvVU9iRWJSZVZh?=
 =?utf-8?B?T3FxaHF6Tyt5aEtJQ0k5dnMyZW5HbmJoenpPTEZTaVJDUXBjbjR5SHgwSjUx?=
 =?utf-8?Q?Eu2ond++qUIfMlc9vMJ2MMMF9OwRw6QDQF51esW0GQO5+?=
X-MS-Exchange-AntiSpam-MessageData-1: UVmEkYtNC4GEBA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e4819b2-1e97-4796-2f09-08df4e2b09b3
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:26.4366 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QFD3KvT1TQb4mVR4nrE2Ncbdtc0P6h6HwlEIeqqTBewdzsAc3MQv9lhDUZmUZRGUSFzhkdZ7cSSGJe7o0bErnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB524589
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

From: John Hubbard <jhubbard@nvidia.com>

The r000 firmware has more log buffers than r570, of two sizes.

Make `LogBuffer` generic over its number of pages. An array length
cannot be computed from a const parameter, so the buffer becomes an
array of pages instead of an array of bytes, and a snapshot is copied
page by page.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/logbuffer.rs | 38 +++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index a825cb57dba5..40fb6682d83d 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -32,7 +32,6 @@
 
 /// Number of GSP pages to use in a RM log buffer.
 const RM_LOG_BUFFER_NUM_PAGES: usize = 0x10;
-const LOG_BUFFER_SIZE: usize = RM_LOG_BUFFER_NUM_PAGES * GSP_PAGE_SIZE;
 
 /// The logging buffers are byte queues that contain encoded printf-like
 /// messages from GSP-RM.  They need to be decoded by a special application
@@ -48,9 +47,17 @@
 /// then pp points to index into the buffer where the next logging entry will
 /// be written. Therefore, the logging data is valid if:
 ///   1 <= pp < sizeof(buffer)/sizeof(u64)
-pub(super) struct LogBuffer<'a>(pub(super) Coherent<'a, [u8; LOG_BUFFER_SIZE]>);
+pub(super) struct LogBuffer<'a, const NUM_PAGES: usize>(
+    pub(super) Coherent<'a, [[u8; GSP_PAGE_SIZE]; NUM_PAGES]>,
+);
 
-impl<'a> LogBuffer<'a> {
+/// A log buffer at the default size, [`RM_LOG_BUFFER_NUM_PAGES`] pages.
+///
+/// Matches the registry defaults for the init, interrupt and RM tasks
+/// (`NV_REG_STR_RM_GSP_LOG_BUFFER_SIZE_TASK_*_DEFAULT`).
+type TaskLogBuffer<'a> = LogBuffer<'a, RM_LOG_BUFFER_NUM_PAGES>;
+
+impl<'a, const NUM_PAGES: usize> LogBuffer<'a, NUM_PAGES> {
     /// Creates a new `LogBuffer` mapped on `dev`.
     fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
         let obj = Self(Coherent::zeroed(dev, GFP_KERNEL)?);
@@ -59,9 +66,9 @@ fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
 
         let pte_view = io_project!(
             obj.0,
-            [build: size_of::<u64>()..][build: ..RM_LOG_BUFFER_NUM_PAGES * size_of::<u64>()]
+            [build: 0][build: size_of::<u64>()..][build: ..NUM_PAGES * size_of::<u64>()]
         )
-        .try_cast::<PteArray<RM_LOG_BUFFER_NUM_PAGES>>()?;
+        .try_cast::<PteArray<NUM_PAGES>>()?;
         PteArray::init(pte_view, start_addr)?;
 
         Ok(obj)
@@ -69,7 +76,7 @@ fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
 
     /// Copies the buffer, or returns an empty vector if the GSP never wrote to it.
     fn snapshot(&self) -> Result<VVec<u8>> {
-        let put = io_project!(self.0, [build: ..size_of::<u64>()])
+        let put = io_project!(self.0, [build: 0][build: ..size_of::<u64>()])
             .try_cast::<u64>()?
             .read_val();
         if put == 0 {
@@ -80,8 +87,11 @@ fn snapshot(&self) -> Result<VVec<u8>> {
         // GSP that failed to boot may still be writing.
         dma_mb(Read);
 
-        let mut snapshot = VVec::zeroed(LOG_BUFFER_SIZE, GFP_KERNEL)?;
-        io_project!(self.0, [build: ..]).copy_to_slice(&mut snapshot);
+        let mut snapshot = VVec::zeroed(NUM_PAGES * GSP_PAGE_SIZE, GFP_KERNEL)?;
+        for (i, page) in snapshot.chunks_exact_mut(GSP_PAGE_SIZE).enumerate() {
+            // PANIC: `snapshot` holds `NUM_PAGES` pages, so `i` is below `NUM_PAGES`.
+            io_project!(self.0, [panic: i][build: ..]).copy_to_slice(page);
+        }
 
         // The copy reads "put" again, unordered against the data, so keep the value read above.
         snapshot[..size_of::<u64>()].copy_from_slice(&put.to_ne_bytes());
@@ -94,11 +104,11 @@ pub(super) struct LogBuffers<'a> {
     /// Device the buffers belong to.
     dev: &'a device::Device<device::Bound>,
     /// Init log buffer.
-    loginit: LogBuffer<'a>,
+    loginit: TaskLogBuffer<'a>,
     /// Interrupts log buffer.
-    logintr: LogBuffer<'a>,
+    logintr: TaskLogBuffer<'a>,
     /// RM log buffer.
-    logrm: LogBuffer<'a>,
+    logrm: TaskLogBuffer<'a>,
 }
 
 impl<'a> LogBuffers<'a> {
@@ -109,9 +119,9 @@ impl<'a> LogBuffers<'a> {
     pub(super) fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
         Ok(Self {
             dev,
-            loginit: LogBuffer::new(dev)?,
-            logintr: LogBuffer::new(dev)?,
-            logrm: LogBuffer::new(dev)?,
+            loginit: TaskLogBuffer::new(dev)?,
+            logintr: TaskLogBuffer::new(dev)?,
+            logrm: TaskLogBuffer::new(dev)?,
         })
     }
 

-- 
2.56.1

