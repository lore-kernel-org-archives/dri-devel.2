Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A864606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gRbSonbX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B425610ED9E;
	Mon, 30 Nov 2026 08:43:14 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010069.outbound.protection.outlook.com
 [52.101.193.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FF3410EDB5
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:43:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uLTWbBxDkhl0oViAHssI0ff6Z2bgKhKjBXOWqhJlU7QjU84OhQ32q7CsTtHQFIcANJYsqHo3IqBCOINnRn4vB8KaFGqkDzZrXn9CLeAtsCNfiOVCP6nyo9ozBXpTuafbWKqYk7CuKoyCJxGB0gs7yAl+6IWxS9S5PWZ/AVjqBmQ4rJ56S+fCOHXmpqwu/BYPCCurN0nDZswSKXxPDeBbgodqmiEw9LgMteyuYfNav9ZGxvts7URjtUs8nnXJ7hvNLR5RnBd7aS6sRvrf53wBVUCl1vBz7h88jXyOi2ftVoFCAlkG8FqXYTj4Y7ZiyKfqfDaGSkw5fntcReIJM+14dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7/xLoHAWYaZQqeHZ4MVon08T4fQbzvMaCd/ghCzysas=;
 b=x3QUGT0KT0gkLwiBhz+ZZ646KYvMaZJPlMusjZKhcG0/TTncIijbXcGwNgGrlYbuzUdyPraPDBfwPObYSDo9hg9YODK6+w3nfHOLJ3nOHz9ykCYg6a8f6ZITD2A7c1t7UlotpVzm2gkcPpYLNk14hRnJfnimtbWP+D75i4v0laQEh4PZAvdzp9uKfRohuIQ84VyUMYsJwq4XdRgxa9UJgKUZ2xATYT8tUgKs8cPFbJeBCqppHfeNsPDmcR04RwqEk8fAc9caTWPP+zq5fioqWO5uZy+1hQBgwS+X+cErsabR7Lmbr6v/sR0wDkJro/ijD+X3pMW1S59b5UWYTug16A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7/xLoHAWYaZQqeHZ4MVon08T4fQbzvMaCd/ghCzysas=;
 b=gRbSonbX4VRleTy88HOR0VfR0Lv8PvzMWeoc5Id7xyamcydtb9HEmbjQVLUkP784Obqjz2xBOUBieDlJ6Cdd+gqBCUoXJAHLkCuklLv6ALBMCfhrEZDsTJVDqgOVZnFlNDCj7FXsyquVGmvgon2NFbwOUoHbvaO0F+VbGP6eBx7lSplcMy+Kb9riw8myl5lNK9ZD/guA5MTfXFz2klb1xNb6LD9Ej2ts7HEbGk+FTL5u4rKbkeG1m4zUE4gDofdVRR0SbleuKg6kfNQ8TN/2e3qRs2OjrIGpzWr6QSy/R2Og4pBzQsQ5S1X8pMo9PCqDreoNn+1UtagK1RVpzvi9+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:42:51 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:42:51 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:32 +0900
Subject: [PATCH v3 06/11] gpu: nova-core: gsp: logbuffer: make LogBuffer
 generic over its size
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-6-55aceca8e958@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0106.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37b::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: a85500f5-7caf-48be-d34a-08df4ebdeb31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: to8B/vES+EHCwIV33Bfi1UPhZkGkxrhO2ycHY1/79j2GT2bBj9P7Q27MQV0s2J1Ra0aw9koA0LGRzNNpqcQAjQjyiDgd1YboxzCveGxlO1feUROE4dbCxhoZc8cmTb5ZlXCNaa/PgJu9mQKt6wVHYd12SreyEe1cqUcgSNroWn23VBzWL1XJyKGW9CeR/5VZSC6iQMv/YwFVJeFWpzWKDwh32VOF1ZLpn+HSDQW1IcGkvi7u7BxmBjc6bsymrbcEkaHzxchlf4n0/K2zK/DY/zySug0cEHVXg63uOETAxfvS47jhE4TpESP8zvbmt4jAA+3IxMCbmyVCZWtURcA3O1Ojc745yzKWei8sHjBh7Hf7kZX1D0HcmoN2YPvj9tHrer4hnalC9+bv0N3QPUzTbLBKysDxu06dmarITq4dH/meRTzVPrusFFC16OE3ALL2aoX1TNpz75BUY6ayrZjEGCxbg9ogGmyfsnlz63vwIq639VXC68sXq/Iw9AFeuwj6zZ1jD76GmAqKmTgUpBnOwtExThKbgvs2LKVHGqa6dUf8y3iO56UJJvIpcTverUasvKPR9L8z8J/jg3d2odoAkZ1XKEzpbsl9/TXMFX93zfBINgiJ1i8nEx6O4ffVR8Alb1vjgXQHC4KrSuyEdzuqBgMcTKWzQZPgsJ6dFIYJ/NI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SkpKZDNUb3RqTGNWbmJXVjJWTjJpS3ZnVW9FNmJ0WGV2TGVpb3crcnF2d2Yr?=
 =?utf-8?B?N0I4ZFUza2EvczBSR3Z6MUdsN0lHSGRCTnoxRmNaOHVDbWtJTHZQM3l6Witr?=
 =?utf-8?B?NUJMcFhHWjR4WThmVjB0QUVlOHlDV3ZtWlpHQUR1RGdGUnBsMEI0NFpGc1Bo?=
 =?utf-8?B?NGxDZDZOd3NCVGRmZ0UvOW4zQWNUd0FZQjZjbitOMzZhTWlJUDB0SHFKbmhY?=
 =?utf-8?B?aHNIbTVKY2NhNU1NZmNHVlVKVUFYNnlDMVgxdGlGT0hvSDJGZy8wemc3eVdU?=
 =?utf-8?B?R213YU5ZcE1MNi9tVlhuS3JmZ1VJc0NRRjJlK0ZUSTJYMW1nWGxPVkF5TnAx?=
 =?utf-8?B?b2hRZWhsSno4djl6ejVVRXdiOXoranpqRURQTTRtVzNRWUNvYnpDTnRLNUJO?=
 =?utf-8?B?cjNHK1RORzVZaWZtMFh5K0N5OXZuR3VGb1VBMHVaQ09kbi9acko5dncwVnpY?=
 =?utf-8?B?L0lXZWY3TytMV1NlUGpkOHdmWklBUy9zKy9nWEVpa0xMSGVSQVB2OHk4cWRr?=
 =?utf-8?B?eDBtYWw4elNjNVdZRnJ0Q2NkRjNZZGRiTEhhNDVBbjZDVzFmS3I2UTJxS0Y3?=
 =?utf-8?B?ZkZmOThyZTBjMmwwMzZ5RXJ5eFJUMFhYQ3FuTVNObTJoMmQzejlGVzEwV2Vi?=
 =?utf-8?B?dWZ1OGxKR0N1SDQ1Um5BZms1eUJJVTFPZFhicUUzSnVaWjhNdTdqTmkvQ3ZJ?=
 =?utf-8?B?WldLcWk1c1NvbjVpanQ5RlFvSzJ3Zm91UjZIY2pqK1NsRlBYQzE5SzBrT0VW?=
 =?utf-8?B?MitQbmltNk4yTTBOUnVUMTZLcURya283bHNJTjZkZThJQ1BsZTVOYmwrUFd0?=
 =?utf-8?B?SklPK3o4NWNRbnlZaGtPM2hNWVNSVENTbmRwY1pzaVY2TFNxWGpDNlg0OTlK?=
 =?utf-8?B?eTFQanNxdHg0ZU1ETUVYeTJycFlsbnBGSXUwNGhPNTJUK2VHVGc1eFNONkZz?=
 =?utf-8?B?elJhcWd2ZWp5cUdZQnJxQnY0Szd1UUdXYXZoUUQzN0g2UmV6b1JyNmhLQVp2?=
 =?utf-8?B?UW9BQ2pmL0NXY2tEMjNXbS96QjQwTWYwaVlFekEvUGRkK0t5VGJ4ek4vSjRo?=
 =?utf-8?B?V3lTcXJ5dit6Q1FUMGRkWUxHRlNHL28rc1BXTHpSTWY0NVVTZnVSWWxlWEJ1?=
 =?utf-8?B?dTJFVCtLdm9vU2EyVWdXenp0UG8vZzJkdzA4SDNNOTErcU0vRTRDQnEwUUww?=
 =?utf-8?B?THRZSmN6Z25zV2lnMjNzcFNDQ29YMlVBb3BHSnMrMHRPbHJiMi9rdXdsRXRq?=
 =?utf-8?B?TkhKVDRjM3gwOURzV1pja05hMlpUc1A3TDcvSWJCQWtvTUNoUERjZW1tUXJU?=
 =?utf-8?B?MG41M0ZOUExmeHhWelRGNTlFcDRmdnJQVlY2OElLeTJEMnMrU0NZSkd1c0dO?=
 =?utf-8?B?ZnF5aVd4M21TSEZNQTJwc0J3bnVBVkx3S3JSTU1xMUFFYjJmVjJLUVBrRGE3?=
 =?utf-8?B?MHIvZWtSeXZ0blAvN3VXcjhkenNnQ3F2cUgvQ0FyeitXcElFTUpwdnpVMDBQ?=
 =?utf-8?B?aWtSNGhRcVhxaFRVWlJzak9vMk8zRGZweHdlYkJoMkRYaXBodC9KeEtBT1Vp?=
 =?utf-8?B?dXl0NGlGSkVYRU1jVlpjNm9KSEZkN3lPVkU3R2ZQRlZYbXlXOWFIMy8zc0Zt?=
 =?utf-8?B?YkVhL2Q1TkRrZDU3UjZ4OVZmS0owT0JncmRXcXRpZDAvV0NVand1RDZpMVJj?=
 =?utf-8?B?dVB0eldBYll0UFdKVnZ2MjFYNExON2F5Q0VCdHBRM2ljZklGcDJmVzJyRk16?=
 =?utf-8?B?Nmd6M203Ykp2MkFMWFNhNWVjNWNNaFE3MlExdTExaHhlTWVtZ3dnWGZhWjdk?=
 =?utf-8?B?a1dYVmNqVk5SWU9JNmxYZTIxOC9sR3p0ODIwTmdlMHhJZ2t5ekMrUno0aGpT?=
 =?utf-8?B?THNQZjA4cWVLbFdSRnlwNXJ6cU92em5zTXBLSytzOFE2MjRoNUVaVEQ1RnpC?=
 =?utf-8?B?TU9qSlFnWGZpSVQyejJER2FONFBWMG5vekgrSjdEU1VmdlVPRGlvbnFZeWVp?=
 =?utf-8?B?U3pJcnZzNk01YyswKzNQQnhvTldWdGxTczZPck11akYyMjRnV21Mc0FYK1Q2?=
 =?utf-8?B?OXVRdUt5UU56djJINklvT2tzY1JSQXJXb3BFOGFGV0VhZWp5cVc0ODBleTYw?=
 =?utf-8?B?QW8rN3FJcE9pd0Rnb2pDZEszQTRSdk9uNkplczloUXYwaE5SUGlyRFN2SHY5?=
 =?utf-8?B?M0tIR0hFejZiUThLaUNXOHd6SHdWUGU5aW52V0ZUcFllZGYrOFJvYlpNcHpB?=
 =?utf-8?B?cmJaWjlWQ0pxREZvRHlOaG5KOWdWRnhicjVrYWxoWGpuNEE4TiszZmxVK2xB?=
 =?utf-8?B?Y2NaeVJ5alZBblMwMVhiTTlNblp3Rm5DRnJDMHV0L2NqRTJjdVNJN0ZPOFVw?=
 =?utf-8?Q?cTHISW1PBtVfy1VjjJW9lR6oLQ7lO2xpyvyGJOEUl9/+3?=
X-MS-Exchange-AntiSpam-MessageData-1: kFshLSOdQvgSBQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a85500f5-7caf-48be-d34a-08df4ebdeb31
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:42:51.2807 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QK+ZEMeQ5eWGtitkT0Y0xfpsysVrH9LrDl22E4ERJwtabWiJL4RwUqgig86gKCC/SVou8I5n92gll1sizOdddg==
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

