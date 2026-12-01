Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61049606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bU1LPz3p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B51E410F60D;
	Tue,  1 Dec 2026 08:16:25 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0889610F5FE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:16:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hAa5WTI5uoOfcmB98/Xg5YwK8ESn2Wuf012I79R0+nrAXnZo3cLwY+taUsFE/xPVElYvhOw26sUSixwl6r5viF6ZaB5cfQIebhyu5NRZU788fM96Z5zJwd+HpiZoeYATalNMByNtgN+JNCrb1iyL+k57c95eDSZuGn9Xl3nm2bwKQwT0nGDrB5RrQu6CxbBZHBEbricwEg+Qr5aMaWXWFsKpTrcvNYIWgR8SgRgHMrXHTJ7a0zJ2JtjEu/ES9EOkG77TstuWdIANUo98O/YIoAUFzGKM5f5worWvT84Kpkfq0YXYgJ3em0QoNe4BtaVSAzrcOy/xVEFfD+5p53dryw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7/xLoHAWYaZQqeHZ4MVon08T4fQbzvMaCd/ghCzysas=;
 b=e6HEeskJvuOv8qckdF5gVgHwtNUH0IZlh0eWW/UK/scUwRWj8Hq3YWkO/nlRxjkZ3CPQLLSFf4Pym64DrevvgnCPOXg+Tbc7HosFaivtSTjJIEKL8OZrTtxxoHocbh4QTbuzhleBKKqAZH3bVVhy+Y2bdn/SKwE6vSJMrKhVmxAh/A7FzSwlct+ctp0Qr3r63S6ov0dFyM0mWDbcNmj8KcOunFcYBhZmiSowDEByTLSVMpCO7VYTpu4rt8uD4IBPwYQG3XPh9LeYI2jjLVIZo+JLbb94RVgAEKdwGbf2WjdI9HpNeuA94F9vn/DTMBILve3pWD9FQ8tVYOjar4y1PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7/xLoHAWYaZQqeHZ4MVon08T4fQbzvMaCd/ghCzysas=;
 b=bU1LPz3pBrhv+KEyVrsX02LgBDHpXrOd13pJNXosJufW54nt7Zyz0DmXeX60yVrp4fPfgDEZIhgoiW/iiXOYi7duA6vqAuiL1+7jDYRh69C3diMkVHKOgmLTnbzgxRHLlbt9LXPi8FeZqWPA8n89wPAVTBIB8eVeGiELwSJvClIW0dWTV2C5QFahBCWpzQWeqAs/w28vEJxLYC+msEgk+HUGs9CGXwKmNniJh8h/PKCjF0CeS4MzW3NlaD2WMi4ycKgLQByp59KOrW9Gs2oEvoGmpt5VEVgUWPgWiB/dXe8g9+xRHuOy8nIqG1JKnodv1SbXIE5LnicSeKWH6MUhCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY3PR12MB9606.namprd12.prod.outlook.com (2603:10b6:930:102::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:16:06 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 08:16:05 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 17:15:50 +0900
Subject: [PATCH v4 4/6] gpu: nova-core: gsp: logbuffer: make LogBuffer
 generic over its size
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-r000-staging-v4-4-de45770a47a1@nvidia.com>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
In-Reply-To: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP301CA0065.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7d::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY3PR12MB9606:EE_
X-MS-Office365-Filtering-Correlation-Id: 78e81584-dfec-4457-7e1d-08df4f8358a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: ug2nwvT2UlVnsfdZY64+l84Z8sL++T/8LXMfMgqzECJ+dK3zweve5xYhsTtWT5UCeNYB1vZOmYQtQnqGTvZXwHwzlr5BCXcJVV8kLrOPkRB8bUMooL+BfJw39Nb+sMHhv+BdwkbuOgycmgN/xqkLX25B4R/q/gBOAGOoR00Qu7RRS3s4ziOD81ma7rmNTtkl/TKuKOxCys2PNrrnlmCDQr2ZZMbxC2LIYGW1Xa1Cb6bBqxq/zkouj5P0dGrMCZdjSNhEEAJpTVsmBHv3SFZuX+6desJwVdgGtqQ27RpQZ1Ytn6VORZfrAKnZZto/oE8ak385/0LVOamNY6UBVajybdyS5P8q9Jqx06FN+tPgqYhdnlhnjBewHp6OMf4yuiwb5EyTaaNQhAeFNy5MTcI/Ia6ziLGm5Ai90gobsNYPJpxlu3nRzp7WLA7cBadLVXbqNIOPbmp3tZafQ3IcTuRUl9ZgNlA2fxD4Hx9slJeiJvvuTUWNDAuFt1GfUMtB2QlAXxkHHrfvW7M0uAs30BMjZtE+dH+GDXkCoYJSFJ66ps1fuF1876IogDb4tR0iUu4SceMB/7DYJMn/66/HzgTCT2GELlFezLKWniJstiEHvW5llpxq5sR4onZcBtdtomZq4/zB2jVMiDYzbmERBF/qt67+AedF8fSZsi2xUBzPPBY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021135927099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T2NQSXFFMjlmTjBzV3F6alpvNmljeWdXWUV2VVUxek5QUW5sUHUwNGxmcEJ5?=
 =?utf-8?B?czBYclJkY1ZaKzRNSDdJb0UyQ3c5WGZIeWFweFI3U2pWVWdZRHhiTWd1NlFQ?=
 =?utf-8?B?OGF0ZHFteDIzK0ZhcmJYSDVqMDJWVFQ4V1BFd0F4VFJYM1JGNnNXVU5lU1lL?=
 =?utf-8?B?RmhJL0lRK0pocmxHYUNjVXdLT0VxNFZDTTBmWElDanM5cVVLcStpVUpLOFk5?=
 =?utf-8?B?Z0VSWHRQdHFKMUlHWFBXWmhwcFRoRE9uUVpzZUo4cWZQczZmOEllc0RFYkVi?=
 =?utf-8?B?c2VPSzQrMjJPSUtaejFaZzdSTVFwalNHYUdrYUg2K1hvaUJNbUdOSmN1UFZ2?=
 =?utf-8?B?MjdzTmRtZVRiSGZHbHkzWllza1JubmczNDl4TWtCUVlaMGNCZkZjTEYrZnVi?=
 =?utf-8?B?WXNDUVJSQ1N3VTF0aXRQZ2N1cVdYNjBtSmROMWpJSEJ4cUhQT1BBeGs5NkJZ?=
 =?utf-8?B?b254aEtWZDhYckk0VmRVWXNFaGxpNzBmaHJYWFpzL1FaOS85bnIwQWd5S3ZD?=
 =?utf-8?B?STc0cmVYaTFsSHp6WkpIcTE2WlhvVEVNTmsvZmRSNDdweGd2KzZvdzV6b0dt?=
 =?utf-8?B?Vm1BSFJZWU8zV0FLcUFlQndmVEVRdVFsdGRYaTQwck1YOGJmbGhOT05uUHYx?=
 =?utf-8?B?YmRiTVhOOFpiWktsME5LV0pabHZ5WDZ2MXRiRVZGWFNUTDQzT0VNaUtsVm5D?=
 =?utf-8?B?TzFCKzZITVlCTXNiVURTTndmTXRXc2sxWHlqQ2M4bmxZY1BjRE9mNWNYaU80?=
 =?utf-8?B?V3gxdHJTNkZiQ1RHdUJOVWQ3RTVjNlRiaVFHZXV5ZVRmbU93SFMrWjZLb1B5?=
 =?utf-8?B?OU51eW1DS24wbFlxOXI0UXMrZVdiMVZ0UVBpWVdIT1U3VHRkM2R3Y2xXMEMy?=
 =?utf-8?B?L0ZYanl3cUdqZnAySXVnTFkzemFMQWpwelU5MFppZ2paVjVFS3hZMnA2NURE?=
 =?utf-8?B?Qk9PRDdJa3JIZDV2USsyOGNPMStHanF4R1B1bUh2TElSeEsrMHkxeDRyM0ZP?=
 =?utf-8?B?UHc2cmtqU2JoS0tjWDEyNGYzbGRrN3BzY2pRbWVCVGx4Z1JYNmtueEwyT1Ey?=
 =?utf-8?B?K1M3NTA5MDRDdUNQVkdvUlIyZ2ZZeVJLemFZU05teTJmeklSd3JGQWtCMVRS?=
 =?utf-8?B?NU1Ua0F2U3JRS2xXUEI0MzQydGhxMTZ3UWxDdUw0WFhhYlZDZnE3RENudnc4?=
 =?utf-8?B?dWIxdXhMS1p0b2pYd0hwZjA0VnlBTWJCZ1ExS3dJNUpSWDltcWtxUXBIQjcx?=
 =?utf-8?B?VDdhOE96OUFSbStnU1VOTko5ZURtK0NQMGk3VFlWaXIzVG12eXU5WDRsak9z?=
 =?utf-8?B?VnlJVDBLQW5XRThJenlRaysrMHRTQTQ5SFllNjQyM0U2WWVhV1k0dVNwUFZs?=
 =?utf-8?B?WHM3ME5uc093TGZIa3krMWZ1bFQ4RTV1YTVGbjVMUy80WEx0Z1NjK1AzZXRX?=
 =?utf-8?B?WTJMVEtVL1h5RmJLSUdQcnBYTjR5YkVKSzY2ZURjb0JpSis2VEprWnpJWjB2?=
 =?utf-8?B?dkFxeDJxeHdCbDJxckhvbWE2T1E3WFltOWx4enAvSmdqQU9Zb2NmVFJZL2Fu?=
 =?utf-8?B?eTRBenR3VG9KUW45cXBvc0tRc1lIK0l2cUE5U2pEQ2FiRXV0TkVlVHZKaUpp?=
 =?utf-8?B?dlVZNWd3TktoM1dyVWF0WVNIbHZwSVRYbUY2VHNMTEUwaUVZWlRIK0hmOFZh?=
 =?utf-8?B?bW91MlpjSS8rVkQ2RDlOUzI2cGV3eGZhQWk4K29LMTRUeVVORjdvYk9lMDZk?=
 =?utf-8?B?RlBuNHUvdnFBSEJNU1lFR2ZPblVGY1lvdmFDTWRhYnVjMnNEOGsyTHdhVXBM?=
 =?utf-8?B?ZSs0RGtkSVE0WTVhbjhhYXkraEF3ZnlkU0FZU0lldU1iWnBEQ21rRjNlU1FY?=
 =?utf-8?B?SjFHVy9iOTUrOU01ejk1YmYvWk5KMU9zb3h2M0FGcnFlajJ3NnZpQ0l0d0Fq?=
 =?utf-8?B?SVpubHFlZnd6eVVIc2tDU3g0VkhrMndNY0t1Sk51aHNTeXY1c1RnVER0Wk1p?=
 =?utf-8?B?QXNyS2JiNzhIYnJ6VnZxZmtMLzdJOFd3TmZidmppaWRUbnR6NURmWFp1YXMv?=
 =?utf-8?B?aEJwR2pPZWw0Qjc5VlRtWTNhcWdUZUljNFdRMmQxMWFYcEk4bHBIcjlCUXlI?=
 =?utf-8?B?K0Y4VlRvc3pXTjVCRkoySUx4dlhIaStWTGIrM3Q0d0RCUXNITC9aT29CUXJ3?=
 =?utf-8?B?Nm1PeXBOTFlIMXFRRVNEQy92Si9XcE8rQ24vMlQ2ZE9BOXhMWktkOEJINmFS?=
 =?utf-8?B?VStMZnNPMzRGV2U2T0V6bmphV0ZHNUJZSE5UbDhDKzRvc3VlR3RYS3hFbVlX?=
 =?utf-8?B?TzR5UFZwY3h2ZUttMHNEcXF3U0pTL1NiODl4SEhaM284Y3UyblkwaWQ0TFQw?=
 =?utf-8?Q?63raOotAS03FmsQMk7LbAVASQFrh48D1EwxsdjyGtC+Av?=
X-MS-Exchange-AntiSpam-MessageData-1: DuSzN0gsglp5jA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78e81584-dfec-4457-7e1d-08df4f8358a1
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:16:05.8678 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xXHa9nLuVkDjI5FjNmrJXNv2Xy5nGgPc4ulT8DomNzPwZAeGXRSsJtQV80Sji1f9iO7keHZC6KUq/QJMVUNJ9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9606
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
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/logbuffer.rs | 38 +++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index 8ae80fa682a3..4aba4919d110 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -30,7 +30,6 @@
 
 /// Number of GSP pages to use in a RM log buffer.
 const RM_LOG_BUFFER_NUM_PAGES: usize = 0x10;
-const LOG_BUFFER_SIZE: usize = RM_LOG_BUFFER_NUM_PAGES * GSP_PAGE_SIZE;
 
 /// The logging buffers are byte queues that contain encoded printf-like
 /// messages from GSP-RM.  They need to be decoded by a special application
@@ -46,9 +45,17 @@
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
@@ -57,9 +64,9 @@ fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
 
         let pte_view = io_project!(
             obj.0,
-            [build: size_of::<u64>()..][build: ..RM_LOG_BUFFER_NUM_PAGES * size_of::<u64>()]
+            [build: 0][build: size_of::<u64>()..][build: ..NUM_PAGES * size_of::<u64>()]
         )
-        .try_cast::<PteArray<RM_LOG_BUFFER_NUM_PAGES>>()?;
+        .try_cast::<PteArray<NUM_PAGES>>()?;
         PteArray::init(pte_view, start_addr)?;
 
         Ok(obj)
@@ -67,7 +74,7 @@ fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
 
     /// Copies the buffer, or returns an empty vector if the GSP never wrote to it.
     fn snapshot(&self) -> Result<VVec<u8>> {
-        let put = io_project!(self.0, [build: ..size_of::<u64>()])
+        let put = io_project!(self.0, [build: 0][build: ..size_of::<u64>()])
             .try_cast::<u64>()?
             .read_val();
         if put == 0 {
@@ -78,8 +85,11 @@ fn snapshot(&self) -> Result<VVec<u8>> {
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
@@ -92,11 +102,11 @@ pub(super) struct LogBuffers<'a> {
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
@@ -104,9 +114,9 @@ impl<'a> LogBuffers<'a> {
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

