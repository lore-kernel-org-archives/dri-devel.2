Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F52606A33F
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C5XjJWnW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4F1010EDA6;
	Mon, 30 Nov 2026 08:43:28 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010069.outbound.protection.outlook.com
 [52.101.193.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3E8710EDAD
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:43:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VnqQJQngUkI5skZnWfl5o8LQiP+3KYP9w/l5fQwV49xOoJpTxYzNl/YtLUIzmgLwegJUPozI/FigMOoXlpaWEKmI7+IN6tk3R6we1lImdAPn4tomORaiz8JH0FR1KuOXHNTMNkeVgoi1MPjd0yuegPsOe4GUcd2dD38cjPqDzDWmUIt8zDTK0+1zMbQZXgb5LUcjbjGGFQCWwm2lNsGJJ9C8/WkJnd2j+I10p9X5Cx3BtArvSAr1iYtep7r2kCop5O7UCjV0UfBdgIx5XJ+rxLNKeM3sGnAzV6QdPERgMPUH09NwRnrfDZJk/KrEA6awuLHqttUxYDbxjLe2tzpxXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GSM5/qS3o+YEAN0CEJJFxkpnuWW/kkvqVIYIgBBHPqo=;
 b=Uu8HvQcRkHkCun6pw5JMPt2cF77jnHHsq6F5X0un65IDYGi33PBwyclfHCYxqIvx9ke9M2tMrCQK4yS9XRdlQWoKcyKHTjYvtlL1iHxWCIGrUPjfngjv8NyRKG2s/h3vCP/2K1Jy6fGRF9Mo1G7gUSdDxBz8mQcSPnIWGivm//sADJAjQdHHg2UrsN0RK/dXhLHftE5rRr0tnopiK6pm5IctxJNNI8vre0jBCwPvRnMYA3ZCY/ZgpTzaUgwiDY3FoP9U1G15WIG9IEgbHydPHyBq24RrbXLq2ZiltGsYdnaEZ/DBeAT6ud/G4GqQjR0qbUlDdyvGs9AqwhOCae42hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GSM5/qS3o+YEAN0CEJJFxkpnuWW/kkvqVIYIgBBHPqo=;
 b=C5XjJWnWdVo7dBGTQKhqpyw/YeXVn/c+6iY3u/z1lQlI2lxGVpHLfIke3495vPShNo1z/RZkEfEYKQ2PmA/5z/o1f2MQqnHhiJErKok2Lky6irBL1xlTz8LONouTQQrZ+Q57PXEpG4NtN/PAMgw9nX/ojoJjKcv80MMw0wXGSzCpb53OVxgodN50yUbcIlUkTQXPn/pKCi2YD0WQPAmCiBvqPXaLF2eaS5VHrBPHJY7DhJmGm9Q9vFnNyfq/uKZxohFKVoqPmyyukLamdvy8ht2BiDRsaZzx+kgsz2jYtORCuWSbVI4KqWryS0Eeqs0LHQVue8AfCEOlL0BbVlbPhg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:42:56 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:42:56 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:34 +0900
Subject: [PATCH v3 08/11] gpu: nova-core: gsp: cmdq: reduce visibility of
 gsp-level constants
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-8-55aceca8e958@nvidia.com>
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0331.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38e::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: cabcfd5b-266d-4230-51e8-08df4ebdee39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: 3DhaY0O951L007KyCxkstt1iBzdKUAPGk/qkpWauVFfNiJLQ7NHOSsTcfog5GIkXWT7dGkg+cSoWGOTyefMf+Z/BtJwhqdU53OC5hfjnHU3Quth+tRSr9H1I2ttd+JwSr3MeTPyD4wGcqcpQiYX6xGQRxqott/nWJhIBpECiSdEpL0qy01+c4y8LDYEVxa1KJRtthVC/smn27wNmPjXMN1CYw3LbGmxCfrjA5ZGywOLLlycyy9K3f7/ymYofIrv7YBU5mJjS+NsvRjBfYtr1qAfh9pJQX5CxKgCnxfn8p+a1cJjwR0y+O7spiokfq4QdQ3VxhgPDneW4rufQjtjvNxQb5esHxGjpGqwTi+SUcBMq3O2+wOFxIyq87lpt3JxNjTQWNNJdppHrJUxtyqMYKqdhDe14leGkdjOW0qiUiKMmfQO6p/SDGCcEXPc9/KfnZ5ChL07AEZC8bLhVl+Rzxc2UnRWZltDVwDzgfWZDrXiwE+tEtNqpv6fhkIXk+U3c4iL/2KcNuSGsqFrvBkYDJGlOJlfkV41lxcdJOCDJUXpeLj5xZ4aZpXk7Be9z9PJzSds9pgKPJgzUwtWF++lroHqjfDFtOEIdvGu0i16AKpJoXurKTPbjq9C9lxioR/ZuCRD5bx7yqAa8c2YccHOuRq3KxxQGhXRxXMEQFY6i54w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L2JCbkZOazZYMjhQVFZpVDdaWVYxbmpEa3V3WnhxNHNIRGJnZWhOa0g1ell3?=
 =?utf-8?B?ZFNYaGpQNkJXem15dG1Nd052d2p4dkx1N3BKUzdDVmV4YzZ5V1ptY3paMWFY?=
 =?utf-8?B?RkdEb2owczBOSlNqVVBvd2N1K3dhNDB3dENPZmZpbTFvZjJhcTVXaUhhakhx?=
 =?utf-8?B?QXY5OGN4Z3FPVTlPeVpnNGEzbzlNYVBWWVFtYTd3TFRkY3pmQWhJOUxjejUz?=
 =?utf-8?B?cnlKNVlwVWZ2cnlOaTBnY2l4Y2R6YmdidzlmVjBTNW8xRm8yeFJXVEttRG1Y?=
 =?utf-8?B?Q1pmTzRoVi9vaXN2bnVKMkw1clFtRXpreXg2cTZ4WW8wVjM5WXoyRnBSN0R1?=
 =?utf-8?B?d2hyb0g3MjExL0dHY1pSd3pvQmN4dG1lN2RVRi9TQkNFbzUzNXYxRUZRYTV6?=
 =?utf-8?B?NVBIbTJwTTNOU29EUWd6U2lRZnl0SXBmbHl6VkZGWFUyVU55bHk5bVZqMm85?=
 =?utf-8?B?eGxJelFsQjBYVU9VUFl0U3JQQWk5aTJWUmdVVWJDUVNhR29tZk5kM3ZydUI1?=
 =?utf-8?B?YTZlbytYeWVGWmxEODR3L0lLMjh0MjA5eUVRZ1dtZWREbm04dGlHaTg1amNR?=
 =?utf-8?B?TDlnKy8xMkxGZ2NaZndPUFdGaVp5U1JLTTd0ekRjR3ZYbWo4cVlaSkh0YVc4?=
 =?utf-8?B?UTNMTjZCaWZ5Sm1PRTF3RVhPU1pWUG9zWW93amRMOUNTemxJQUt1cTA1MG5I?=
 =?utf-8?B?dEs5SlZadzVkYWFRbXBXNlB1WC9KUndaVzdXdjNEeG92OXM0WUdobU1TelJE?=
 =?utf-8?B?YnA1RWE3T3MvdUtUWnJqMGtMQTBaeXIzRHFmV2FFWWk4SkFhZ2hkY3NBOEJk?=
 =?utf-8?B?c0tyZlV0akcrdUlxSW1Ub2toMjJDSUxzVkdweC93bWovTTNtZU1rWlpNZDFN?=
 =?utf-8?B?ZmlkSGlrR01iZncwTm5IZnNGTFhLMXVsbDgxckZjWkpaZjdTTmQ3bEh4Sjhk?=
 =?utf-8?B?ZEo2c3ZIUk9qZGNmZjBUdHU3bHpMMlBRQW5QU0oxRUFpUUZuOFoxeFk5L1Fy?=
 =?utf-8?B?cCt0TW9HeGg2REh1QzJCL3dlSTZBZE43WFd3QmNUQ3J4c0JLS1dOaVlUZGRV?=
 =?utf-8?B?WllUaFpjTGRXSk9CZUkzK0tzWlIrSFk1eVp1Ly9jakw0N0pENkI4RU9PL3l2?=
 =?utf-8?B?Z0Q0b2w4TDMxTGVpRVBNc0cwcWxwSnJEVDdKeXBiWkJOVitscFlHbEFTZCs5?=
 =?utf-8?B?S0xDMDVYT0RjVE9PMGdXck01Z0ZtTzdPUUU1OHRpOExldWc0S0pNWkpxODJY?=
 =?utf-8?B?azlaYTRnN1cwVEZReWVjZ2dsRDlYY1FMVEV3V1gwS2dGRTRZUGNsZmcxVmw0?=
 =?utf-8?B?bXNtMHQ2K2ZETUxKbjJRT0Q4NEk3RW4xa0lybjdkMFZMOHZTSldZR2lheWVO?=
 =?utf-8?B?d25Qb0owMTNGQWUwZ3ZYd0lyQ1RqMm5FUk5mdG1rUEFaUTNaMHkva0ZNaUNo?=
 =?utf-8?B?cTMxRGpxUE5WWm9OQkpGNlEzVnkrMlhweUVCNjlxZXZnNTZsTXF3dGIwZlp0?=
 =?utf-8?B?bXpvNmU1YlBTYVFLK25kRTNGQmI1eVFmSmZ6WXhqTHBDOERqem80QlM2aDh0?=
 =?utf-8?B?elV2eS9JRWtLZFYwRlpRQk1qQlRVblVtbzVFeDVpNmE5Sjh4L0J4S0hQZXBy?=
 =?utf-8?B?RFpQa3NHaXcvZFdIRW9INVF6Z2tyNXE0Qk4yNlJzWDl0RjNSZzZ0MTRSbDJz?=
 =?utf-8?B?ZVRzQ1V5cGhOZEY1UG51TGcwMnk2SVlLWVU1T1RpV2dwd1lmTnNmL0tVT1Ju?=
 =?utf-8?B?V2RmRG1OT0NmTDBtM2RRWmhpcmpZL1cxMUxCSTdKUHBoNnRqRGtHS1FQdWlY?=
 =?utf-8?B?WTV5S2xTYzk4TDVuendGMFRrRkNnUzh4ZGt1LzI1cVZNc0owU3dPSm5GbFJ1?=
 =?utf-8?B?dUNrYUJIKytKQWFGbmdRbEVxR1BhN2JjZDg0SWxDNGN0UlBWZFpIQlNlcTNX?=
 =?utf-8?B?aEEwMUFSYjdhZnlsS2tWVThTQWFISnhMSTcxS2UrV2tyMDNZYmFyTFlBbzU4?=
 =?utf-8?B?cTBPVGtldEc0NjgyZGs2MkF0MkNobUJPUGlBbjVpZ0JUWmZVUFgwOGlzNkd4?=
 =?utf-8?B?TzZvZEVtNHUyVXI2RHk3cmVMTmxwZ1NkNmowS3BaSlc1aG9mWTRwbmZDajNI?=
 =?utf-8?B?NE1qZGY5azlQYU5oaGZudFNJYzVDVXBRekwyWjk3R3M2UzBRR1JpdW1oaUNB?=
 =?utf-8?B?eTB0UXJOTmZsRE5INzUyWE9PYnRsUjJQRm1pbkN5Tm5TNkROM0RDa29XN21W?=
 =?utf-8?B?WEJhekpKaDJRVTVwR3RleklJRElkeldjQ0dJZDBrQUFkQU1HMjUyOE9lcmtR?=
 =?utf-8?B?U2Q3ajFFdEplZ2JLZW1YZFRVS2dkM1JkZm1LWFNXalgwWGhYVXR1YzRCUXJl?=
 =?utf-8?Q?4APe8M9rSk9QBUP19YuUxPu+8lzdST8BsOPbM/lxyIvYz?=
X-MS-Exchange-AntiSpam-MessageData-1: lOpjL6H7Tr8J5w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cabcfd5b-266d-4230-51e8-08df4ebdee39
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:42:56.3298 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hu8xVGuCx2RSmXkkKmDj1Q9KaQ4jjf11vZoOYgc2ne4AlWd0Qzjjdg/mwugE7JhEHmz1lEl6M6pXJqTcvyn8Aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821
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

These constants are defined for sibling modules, not the whole crate.

No functional change.

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index e2b9a5383a66..2cdf8c1f7189 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -84,7 +84,7 @@ trait CommandElement {
 }
 
 /// Number of GSP pages making the [`Msgq`].
-pub(crate) const MSGQ_NUM_PAGES: u32 = 64;
+pub(super) const MSGQ_NUM_PAGES: u32 = 64;
 
 // The queue pointers are wrapping `u32` counters, and the slot is
 // `counter % MSGQ_NUM_PAGES`. For slots to remain contiguous when a counter
@@ -474,17 +474,17 @@ impl<'cmdq> Cmdq<'cmdq> {
     const POST_PTE_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq);
 
     /// Offset of command queue ring buffer.
-    pub(crate) const CMDQ_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq)
+    pub(super) const CMDQ_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq)
         + core::mem::offset_of!(Msgq, msgq)
         - Self::POST_PTE_OFFSET;
 
     /// Offset of message queue ring buffer.
-    pub(crate) const STATQ_OFFSET: usize = core::mem::offset_of!(GspMem, gspq)
+    pub(super) const STATQ_OFFSET: usize = core::mem::offset_of!(GspMem, gspq)
         + core::mem::offset_of!(Msgq, msgq)
         - Self::POST_PTE_OFFSET;
 
     /// Number of page table entries for the GSP shared region.
-    pub(crate) const NUM_PTES: usize = size_of::<GspMem>() >> GSP_PAGE_SHIFT;
+    pub(super) const NUM_PTES: usize = size_of::<GspMem>() >> GSP_PAGE_SHIFT;
 
     /// Default timeout for receiving a message from the GSP.
     pub(super) const RECEIVE_TIMEOUT: Delta = Delta::from_secs(5);

-- 
2.56.1

