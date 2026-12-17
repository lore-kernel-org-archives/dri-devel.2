Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8645F606A6B7
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HT6WKjwa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8605112E0C;
	Thu, 17 Dec 2026 08:36:02 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36FAB112DFC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bHRRJ8dBrMpQI1LZbHo2OJUWdOZZIfm0yo2KcNgzKjK+ZoS1p9nPPPeVH1U1bU/4FTAu9GwLs0CFFlUS5QJHgGmBwUwejMe0zcl2Dp0jjG1vvOcLbCHhWXVNDyfhr2+QAnfBr3dBVjPXMNPBe5VEXZ4IDq3EosDRly+yjshxGmSSSdKIUadsi8Hdlz9+JvWg7cTMby5ZVx+jAyDbmt/yoOdSSc144bnSQ7oV7uu7MVKnqb5k/eUKpWpz0qIwNTcNk+ju8PlZ9czdLZlg4r3ofIyqTU1gkOzOemGb4Ep0oaSqQgdT6P5/M9kPzT977TLyRIKSXWpMhNV6A0qthSTxfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ev0w2zCzpLx80/8mPYYsZJG7vpYEhtbW8qiRTstDzKk=;
 b=TFlRIZq0wmniUd4ahhuinQ4xk7e3G1+Vy8B4TlZ/oZk+JPAWzivAgzi9dRQxFPZEmIfNFmkYaQPWFM7lfD9RjUllArQnm9h33aTPIC1/HeOmZjrTjD/PmMsI6ScszaB8Q1+AE0sKGkq/d7xKXCoONwdYR9/0IYD/Vq6kcw1Q/VhSvWELc0o29wDMh1nSGdPNB62arHw+RqaDssRMSWC83BDXLPAtBhumz57IlEZmqSwHJhp7/7DnhhLvH0UYdFScpcFc5BdFu1yw5nSQP+c9jumlDuy4XCMk0jTsvjEsBvX/Es+8JKwJmS/2RIGzhBkKpwzCel3wdWkZYQ1t6zeHPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ev0w2zCzpLx80/8mPYYsZJG7vpYEhtbW8qiRTstDzKk=;
 b=HT6WKjwa4OHNUHD34Chwl5sfC/m1L7nk5C7rQibzNheT5atzZAditvxn9Ja8FLUSKNQrgYGw5SJuyh49zSpT5CGd1Wtm4m+YwjSYmcos0VHXoW7fHOUbi5VhYtk+QTS23tVkUIoI0WlXJgyHNRjPGdKMm4sR+TQ7+N0Qh/CAFsJC82rOBlxlgyJRQ2QUJbUmX/1CF5eW/n2OVYx3eKeqEnKcrSRQeOzsGi8vcFLqS+ycCRI0Q9PjGO1KaketqKT9uYriUsCFLwIoU13cXJSKaWMZIdoLV1vnCJeTjMdtCCj7uek38X5IhBA6fUZY6MO7Vgc+l9EUMKDBDTvLcKYb+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB7247.namprd12.prod.outlook.com (2603:10b6:806:2bb::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:29 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:35:29 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:42 +0900
Subject: [PATCH v4 16/18] gpu: nova-core: gsp: delete the GSP sequencer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-16-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0177.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::20) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB7247:EE_
X-MS-Office365-Filtering-Correlation-Id: 80e13dc0-aab4-4ce8-07e6-08df5c18b4fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|1800799024|376014|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|3023799007|921020|22082099003|18002099003|261102123227099003|261102124527099003|261022075727099003|261022115727099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: YZ0nkEVMVD5vv3FUTpxeJhz59EOqGimO6wITIkYk/JOnTpn4DTToQ8lDCBtvMAx3iOgHkb2RVKCnculoxqcdIp131hrZfYULLFlYA1JVRz8IH/J/MHZqJ1wD+ibeWWkcGF+piAUwwwmIg76ywFew5RePTsRCRIEwzZXVbZdrieHD6AGUYPf07V5uZBC2zv92tcnHOG0NwK9tdBUt6qtvkIptGTBmX0I5xP4+lBeUNu31JEGIMh3oplXPyxokLJeECERuiaJDMU9SudeyxIeOzr72T6DYhBSYlLoKQMHItglcNpk/6e+8xUKiNLpUEdyJfW5pD95565QyhanY8dXQ62at9f7UImiTobMCzk28ToRb/84XJk1aF0J4CWCBw7yL5W/aeaB/T3sLXVpvgguw0B4Nh/8rBLShY4uSC4bk4d2lgqVoTRLQT2mguBXHcjcmQcpS94NnaH87Wu/SVvGn7OaFoYg2HtOwYZkTcY2Z+g7Cgf8iwpE8qJuf3o/UbnWmmuMk9yIxispgvO+zvMeY8aV6G1f8v/kH7+be8xDzVsf7Ga1tCOvLxJoDGugIFH5cDxh9UO3hfj/RBwdeGTJLcENjc/7Ol8bCDSForFdhrB383dU97/To7iAq1WEPppkqc7gyLJuSo9hGRTuxthykf37dR8OxbwEFbCF/9lnhJ1CG/TPZPKSNpokZ44Xb9WzGqQU1tdQaE91g+9aQCdQtBw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261102123227099003)(261102124527099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UWJjRDl6VU9LckgwVTFaTHhhcmE2Y2Nya0JDZGQ5bUhyeE1KbmFnSXg1T3lk?=
 =?utf-8?B?ZlUrWnI5NytJTkxOcXcwZUpZNVMvVVJnUFRGK2h3ZkRaV1JXQ09MSXJDUnQ2?=
 =?utf-8?B?cjZKa2kzSS9oS0N0OGVRNHZzYjliaisrMEduWHpHdE1xaU1HUGRZMEFXTWph?=
 =?utf-8?B?aXE0cTY1Qzd3bm1sQWFCQjNIZXc4OUxRMDFRTHFNUDYwWDhHWWl3dU9YTFla?=
 =?utf-8?B?eUM5V3E4K094alozT3BHd2lMKzdZQzBBb2FVc3NvUlRTclNwcW9PUVVPRTE0?=
 =?utf-8?B?S3Z4WG5DQnl6SkVyM1F1SkkyTlVMaWIwSnFjNkp3eU41cFhnOTJ5bk5hbTNB?=
 =?utf-8?B?djIwY05YQnk2TWRhbjZIbkJjc0U5UUIwQ2Jub3RFR010blJqdkxWc2h1bUgw?=
 =?utf-8?B?SWNtaXRNeTd4eUF6elEwR1lqRkZTNENPYVVKVmdBeDJranJrb29ON0FLaUc0?=
 =?utf-8?B?dlJVMDQ5dWl1eWY2R2pGYUNJMHNHMlFiNmFhaWpydTNMb3Y2eXBUL05kSHdP?=
 =?utf-8?B?RkxvY2FhcE1SOTZFNk1KVDdBUXgrcjhJSXh0M2ZMSjAvMEVRMkpCckNpTk9C?=
 =?utf-8?B?bTJ5bVAyQmZTNmthaHVGb2JGSTUxazBjNkJnVzgzL28xaTY5cC9heUtodkw3?=
 =?utf-8?B?azY1TVFJTjV6OUpyN2htYmZuRFpENjVBNzlPdDRGUzIyQnFNa3Z0NkdqVi9S?=
 =?utf-8?B?dU9ZQVBGdGZLQUdHWUt6ci9uWHFXcVFKSG1tcjRYSVRWWXU1Vmh1R2NuR0l1?=
 =?utf-8?B?RWtUWE4xakc2RU41NXpLclB5UTJrMEFZVUVVMGNqQVQ4cVh3RFhkV05OMmR2?=
 =?utf-8?B?Z0NhMmJoQW9iUnFOMU50bEQ1WFMzZjkxZ210WGwrc3ZiNTNyN3pWaE5GVnMy?=
 =?utf-8?B?am9YYlZQTkp5bXk0VnFrSmU1Nnk4RkxCMVppM3lUdU9ENHRnemhESFVCbkpw?=
 =?utf-8?B?V0dKNXB4Q3dVb2ZCYytseFpHNnNuNHcvMTd6anhWYitPaGpMOU8zNU5BdkZt?=
 =?utf-8?B?N2VCNE1rNlc0ZW55VTkvRkVQRkZRVUdxNEJpaXY1U3Z0cFBLOElzK1hxZ2lE?=
 =?utf-8?B?RkRqMkxvaGJpUEY2MkdLSmFuYmdjODB3Y0VLSlpUQnFWUXd3dHJJNkRyeGRD?=
 =?utf-8?B?cmVoSEJRUFBBWmV3Wmx4VnhjRGs1Mi9ONE4vSjNwYTByQ3dQRmNkbVdJUlph?=
 =?utf-8?B?TGdHamFiWkFYZDFJYlFIWlpPQXlKMDVSNUQ1YmJhQjU4bWYrSVBFa3NnUWhr?=
 =?utf-8?B?djVFT2hnYlB5MlRid3E5eERQa01SUUdkbkxYVmVOYmRvUlh1TFBWcEpKS0o3?=
 =?utf-8?B?SnJUUWJHNnZNRGhlVGxSUFYrclJuU1RqbWNETHRWdUQ1ZHczWFJvVGdnNTAz?=
 =?utf-8?B?bnhjZ2RZaFYwSzRLRnVFR1oyaXYvN1JhbWxuRHFhQm0wQlk3VjErUUtOWk51?=
 =?utf-8?B?RVUrNzNZNExzcVZObVdhVExabnNaZ3VLNFltUSs3cVUxaDNXL0M4eHZNejRK?=
 =?utf-8?B?MWJudWhhRHVSQktiL2NHbjc0dURXbVh6dzhVV0ZYdVlWd3BEaTRzZHBKMThW?=
 =?utf-8?B?UGxiVWdEYjZGbUJlSkQyT1NoUWZvWlN5L2xaYk03eUk5V1hVS1BHbVE4SmZ6?=
 =?utf-8?B?NWhlZzd4V2ZEcXU3N0dQSlBKRS9MZkhTdHcyRDF4NUNjSVljZlJkQzNnTEZW?=
 =?utf-8?B?S1ZMcDlNejBlMGNSQ1Bic3Z5SGRiL0dDUkY3T1Znc1pnbjNsajluRExMNWQ2?=
 =?utf-8?B?dEc5TytrdXQrUW9xU0Q5cndlU2lMRTlhZkZKYkdsNDFZNjI4V3pHNllRVE5L?=
 =?utf-8?B?RnVieEd0bUV0bXY0MiszbnhXQkxTOWFjUHNpWVJGMnk2MjI0Ui9pckVDS0Rs?=
 =?utf-8?B?TUhCNmdERUF3NFZnQktyUjNzQjAxOFJjRTV0cnJ2bFdrMEtpTmlsWFpsU3lZ?=
 =?utf-8?B?blJjUHdQbml1N0dQeVVwdmYyWU82RjZWUlNXZ1ZkQjFFK09PZHlXZkhlVUpo?=
 =?utf-8?B?UmVhWmg5aWdxaTBGMHU4ZFgrMXVYN1l5N1ZHZTFrMWZzZGhZVm0yczZyVXJw?=
 =?utf-8?B?L1J2dFNjZDB0elo4VnVUZG5LTDFVUkFqY0JlRDZQYzhmRElpWnpUb2xUbkVE?=
 =?utf-8?B?Zk5aU01jd1RiSUZmeUc0cUt2bXZsRUxDMUU5dmFENHl6OVhFMjRrWFgvNlFu?=
 =?utf-8?B?cUZBUGpTNmhnUmNMc2hRV1hyU0d3eTNWQkFqUnREUmg0RUNVZzZEWWdKcTd2?=
 =?utf-8?B?Yk1WbWN2KzZBZ1pFblBvb2d5V05BM09kOHJXQWJ1Y05VOU9ucitvR1hIYlNQ?=
 =?utf-8?B?QTQwbDMvdUNYMFlhajlLNzlhMXk1ZUQrSmZxVFF1U0oxVDBRSE44bkRoTGZi?=
 =?utf-8?Q?dq460kZewSguOPUPXNeVJsCZu4yT10EAEweBPxMKtXk44?=
X-MS-Exchange-AntiSpam-MessageData-1: 9GNNP7b5RAlL4Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80e13dc0-aab4-4ce8-07e6-08df5c18b4fe
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:29.7796 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: diZceCJrK0CGuKcX4YytzR35N1nJIl5rWjXGOEsSLjAbygFF2AFVmrBTFyZZmvW5/KXdgWOZV0o2E/b36IH1ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7247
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

From: John Hubbard <jhubbard@nvidia.com>

With the switch to the r000 GSP firmware, load-and-execute GMC events
replaced the command sequences that the r570 GSP-RM sent for the GSP
sequencer to run, leaving the sequencer module unused.

Delete the GSP sequencer module along with its firmware wrapper types,
RPC event variant, and the post_boot HAL hook. Also remove the
now-unused `SBufferIter::flush_into_kvec`, as we have `flush_into_kvvec`
which is a better alternative for future similar uses.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs        |   4 +-
 drivers/gpu/nova-core/gsp.rs           |   1 -
 drivers/gpu/nova-core/gsp/fw.rs        | 275 -------------------------
 drivers/gpu/nova-core/gsp/hal.rs       |  14 --
 drivers/gpu/nova-core/gsp/hal/tu102.rs |  13 --
 drivers/gpu/nova-core/gsp/load_exec.rs |   2 +-
 drivers/gpu/nova-core/gsp/sequencer.rs | 353 ---------------------------------
 drivers/gpu/nova-core/sbuffer.rs       |  16 --
 8 files changed, 3 insertions(+), 675 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index 79d87747423f..b2e74fa69c88 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -303,7 +303,7 @@ pub(crate) fn imem_size(&self) -> usize {
     }
 
     /// Resets DMA-related registers.
-    pub(crate) fn dma_reset(&self) {
+    fn dma_reset(&self) {
         self.pfalcon.update(regs::NV_PFALCON_FBIF_CTL, |v| {
             v.with_allow_phys_no_ctx(true)
         });
@@ -603,7 +603,7 @@ fn load(&self, image: &FalconImage<'_>) -> Result {
     }
 
     /// Wait until the falcon CPU is halted.
-    pub(crate) fn wait_till_halted(&self) -> Result<()> {
+    fn wait_till_halted(&self) -> Result<()> {
         // TIMEOUT: arbitrarily large value, firmwares should complete in less than 2 seconds.
         read_poll_timeout(
             || Ok(self.pfalcon.read(regs::NV_PFALCON_FALCON_CPUCTL)),
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index b96f1ffeac5a..e3cf675d013c 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -25,7 +25,6 @@
 mod logbuffer;
 mod nvkv;
 mod regs;
-mod sequencer;
 
 use logbuffer::LogBuffers;
 pub(crate) use logbuffer::RetainedLogs;
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 22f3dddf6401..6014ffa5ee2f 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -304,7 +304,6 @@ pub(crate) enum MsgFunction {
     GspInitDone = bindings::NV_VGPU_MSG_EVENT_GSP_INIT_DONE,
     GspLockdownNotice = bindings::NV_VGPU_MSG_EVENT_GSP_LOCKDOWN_NOTICE,
     GspPostNoCat = bindings::NV_VGPU_MSG_EVENT_GSP_POST_NOCAT_RECORD,
-    GspRunCpuSequencer = r570_144::NV_VGPU_MSG_EVENT_GSP_RUN_CPU_SEQUENCER,
     MmuFaultQueued = bindings::NV_VGPU_MSG_EVENT_MMU_FAULT_QUEUED,
     OsErrorLog = bindings::NV_VGPU_MSG_EVENT_OS_ERROR_LOG,
     PostEvent = bindings::NV_VGPU_MSG_EVENT_POST_EVENT,
@@ -351,9 +350,6 @@ fn try_from(value: u32) -> Result<MsgFunction> {
             bindings::NV_VGPU_MSG_EVENT_GSP_INIT_DONE => Ok(MsgFunction::GspInitDone),
             bindings::NV_VGPU_MSG_EVENT_GSP_LOCKDOWN_NOTICE => Ok(MsgFunction::GspLockdownNotice),
             bindings::NV_VGPU_MSG_EVENT_GSP_POST_NOCAT_RECORD => Ok(MsgFunction::GspPostNoCat),
-            r570_144::NV_VGPU_MSG_EVENT_GSP_RUN_CPU_SEQUENCER => {
-                Ok(MsgFunction::GspRunCpuSequencer)
-            }
             bindings::NV_VGPU_MSG_EVENT_MMU_FAULT_QUEUED => Ok(MsgFunction::MmuFaultQueued),
             bindings::NV_VGPU_MSG_EVENT_OS_ERROR_LOG => Ok(MsgFunction::OsErrorLog),
             bindings::NV_VGPU_MSG_EVENT_POST_EVENT => Ok(MsgFunction::PostEvent),
@@ -371,277 +367,6 @@ fn from(value: MsgFunction) -> Self {
     }
 }
 
-/// Sequencer buffer opcode for GSP sequencer commands.
-#[derive(Copy, Clone, Debug, PartialEq)]
-#[repr(u32)]
-pub(crate) enum SeqBufOpcode {
-    // Core operation opcodes
-    CoreReset = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_RESET,
-    CoreResume = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_RESUME,
-    CoreStart = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_START,
-    CoreWaitForHalt = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_WAIT_FOR_HALT,
-
-    // Delay opcode
-    DelayUs = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_DELAY_US,
-
-    // Register operation opcodes
-    RegModify = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_MODIFY,
-    RegPoll = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_POLL,
-    RegStore = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_STORE,
-    RegWrite = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_WRITE,
-}
-
-impl TryFrom<u32> for SeqBufOpcode {
-    type Error = kernel::error::Error;
-
-    fn try_from(value: u32) -> Result<SeqBufOpcode> {
-        match value {
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_RESET => {
-                Ok(SeqBufOpcode::CoreReset)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_RESUME => {
-                Ok(SeqBufOpcode::CoreResume)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_START => {
-                Ok(SeqBufOpcode::CoreStart)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_WAIT_FOR_HALT => {
-                Ok(SeqBufOpcode::CoreWaitForHalt)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_DELAY_US => Ok(SeqBufOpcode::DelayUs),
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_MODIFY => {
-                Ok(SeqBufOpcode::RegModify)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_POLL => Ok(SeqBufOpcode::RegPoll),
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_STORE => Ok(SeqBufOpcode::RegStore),
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_WRITE => Ok(SeqBufOpcode::RegWrite),
-            _ => Err(EINVAL),
-        }
-    }
-}
-
-impl From<SeqBufOpcode> for u32 {
-    fn from(value: SeqBufOpcode) -> Self {
-        // CAST: `SeqBufOpcode` is `repr(u32)` and can thus be cast losslessly.
-        value as u32
-    }
-}
-
-/// Wrapper for GSP sequencer register write payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct RegWritePayload(r570_144::GSP_SEQ_BUF_PAYLOAD_REG_WRITE);
-
-impl RegWritePayload {
-    /// Returns the register address.
-    pub(crate) fn addr(&self) -> u32 {
-        self.0.addr
-    }
-
-    /// Returns the value to write.
-    pub(crate) fn val(&self) -> u32 {
-        self.0.val
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RegWritePayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RegWritePayload {}
-
-/// Wrapper for GSP sequencer register modify payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct RegModifyPayload(r570_144::GSP_SEQ_BUF_PAYLOAD_REG_MODIFY);
-
-impl RegModifyPayload {
-    /// Returns the register address.
-    pub(crate) fn addr(&self) -> u32 {
-        self.0.addr
-    }
-
-    /// Returns the mask to apply.
-    pub(crate) fn mask(&self) -> u32 {
-        self.0.mask
-    }
-
-    /// Returns the value to write.
-    pub(crate) fn val(&self) -> u32 {
-        self.0.val
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RegModifyPayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RegModifyPayload {}
-
-/// Wrapper for GSP sequencer register poll payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct RegPollPayload(r570_144::GSP_SEQ_BUF_PAYLOAD_REG_POLL);
-
-impl RegPollPayload {
-    /// Returns the register address.
-    pub(crate) fn addr(&self) -> u32 {
-        self.0.addr
-    }
-
-    /// Returns the mask to apply.
-    pub(crate) fn mask(&self) -> u32 {
-        self.0.mask
-    }
-
-    /// Returns the expected value.
-    pub(crate) fn val(&self) -> u32 {
-        self.0.val
-    }
-
-    /// Returns the timeout in microseconds.
-    pub(crate) fn timeout(&self) -> u32 {
-        self.0.timeout
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RegPollPayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RegPollPayload {}
-
-/// Wrapper for GSP sequencer delay payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct DelayUsPayload(r570_144::GSP_SEQ_BUF_PAYLOAD_DELAY_US);
-
-impl DelayUsPayload {
-    /// Returns the delay value in microseconds.
-    pub(crate) fn val(&self) -> u32 {
-        self.0.val
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for DelayUsPayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for DelayUsPayload {}
-
-/// Wrapper for GSP sequencer register store payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct RegStorePayload(r570_144::GSP_SEQ_BUF_PAYLOAD_REG_STORE);
-
-impl RegStorePayload {
-    /// Returns the register address.
-    pub(crate) fn addr(&self) -> u32 {
-        self.0.addr
-    }
-
-    /// Returns the storage index.
-    #[allow(unused)]
-    pub(crate) fn index(&self) -> u32 {
-        self.0.index
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RegStorePayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RegStorePayload {}
-
-/// Wrapper for GSP sequencer buffer command.
-#[repr(transparent)]
-pub(crate) struct SequencerBufferCmd(r570_144::GSP_SEQUENCER_BUFFER_CMD);
-
-impl SequencerBufferCmd {
-    /// Returns the opcode as a `SeqBufOpcode` enum, or error if invalid.
-    pub(crate) fn opcode(&self) -> Result<SeqBufOpcode> {
-        self.0.opCode.try_into()
-    }
-
-    /// Returns the register write payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::RegWrite`.
-    pub(crate) fn reg_write_payload(&self) -> Result<RegWritePayload> {
-        if self.opcode()? != SeqBufOpcode::RegWrite {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `RegWrite`, so union contains valid `RegWritePayload`.
-        Ok(RegWritePayload(unsafe { self.0.payload.regWrite }))
-    }
-
-    /// Returns the register modify payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::RegModify`.
-    pub(crate) fn reg_modify_payload(&self) -> Result<RegModifyPayload> {
-        if self.opcode()? != SeqBufOpcode::RegModify {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `RegModify`, so union contains valid `RegModifyPayload`.
-        Ok(RegModifyPayload(unsafe { self.0.payload.regModify }))
-    }
-
-    /// Returns the register poll payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::RegPoll`.
-    pub(crate) fn reg_poll_payload(&self) -> Result<RegPollPayload> {
-        if self.opcode()? != SeqBufOpcode::RegPoll {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `RegPoll`, so union contains valid `RegPollPayload`.
-        Ok(RegPollPayload(unsafe { self.0.payload.regPoll }))
-    }
-
-    /// Returns the delay payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::DelayUs`.
-    pub(crate) fn delay_us_payload(&self) -> Result<DelayUsPayload> {
-        if self.opcode()? != SeqBufOpcode::DelayUs {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `DelayUs`, so union contains valid `DelayUsPayload`.
-        Ok(DelayUsPayload(unsafe { self.0.payload.delayUs }))
-    }
-
-    /// Returns the register store payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::RegStore`.
-    pub(crate) fn reg_store_payload(&self) -> Result<RegStorePayload> {
-        if self.opcode()? != SeqBufOpcode::RegStore {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `RegStore`, so union contains valid `RegStorePayload`.
-        Ok(RegStorePayload(unsafe { self.0.payload.regStore }))
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for SequencerBufferCmd {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for SequencerBufferCmd {}
-
-/// Wrapper for GSP run CPU sequencer RPC.
-#[repr(transparent)]
-pub(crate) struct RunCpuSequencer(r570_144::rpc_run_cpu_sequencer_v17_00);
-
-impl RunCpuSequencer {
-    /// Returns the command index.
-    pub(crate) fn cmd_index(&self) -> u32 {
-        self.0.cmdIndex
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RunCpuSequencer {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RunCpuSequencer {}
-
 /// Struct containing the arguments required to pass a memory buffer to the GSP
 /// for use during initialisation.
 ///
diff --git a/drivers/gpu/nova-core/gsp/hal.rs b/drivers/gpu/nova-core/gsp/hal.rs
index caf249f37445..49f5752cc71a 100644
--- a/drivers/gpu/nova-core/gsp/hal.rs
+++ b/drivers/gpu/nova-core/gsp/hal.rs
@@ -41,20 +41,6 @@ fn boot<'gpu>(
         ctx: &mut GspBootContext<'_, 'gpu>,
         gsp_fw: &GspFirmware<'gpu>,
     ) -> Result<Option<super::UnloadBundle<'gpu>>>;
-
-    /// Performs HAL-specific post-GSP boot tasks.
-    ///
-    /// This method is called by the GSP boot code after the GSP is confirmed to be running, and
-    /// after the initialization commands have been pushed onto its queue.
-    #[expect(dead_code)]
-    fn post_boot(
-        &self,
-        _gsp: &Gsp<'_>,
-        _ctx: &mut GspBootContext<'_, '_>,
-        _gsp_fw: &GspFirmware<'_>,
-    ) -> Result {
-        Ok(())
-    }
 }
 
 /// Returns the names of the firmware files required to boot the GSP of `chipset`, in addition to
diff --git a/drivers/gpu/nova-core/gsp/hal/tu102.rs b/drivers/gpu/nova-core/gsp/hal/tu102.rs
index 1bc577b2d6a4..8742910aa623 100644
--- a/drivers/gpu/nova-core/gsp/hal/tu102.rs
+++ b/drivers/gpu/nova-core/gsp/hal/tu102.rs
@@ -40,7 +40,6 @@
             UnloadBundle, //
         },
         regs,
-        sequencer::GspSequencer,
         Gsp,
         GspBootContext,
         GspFwWprMeta, //
@@ -313,18 +312,6 @@ fn boot<'gpu>(
 
         Ok(unload_guard.dismiss())
     }
-
-    #[allow(dead_code)]
-    fn post_boot(
-        &self,
-        gsp: &Gsp<'_>,
-        ctx: &mut GspBootContext<'_, '_>,
-        gsp_fw: &GspFirmware<'_>,
-    ) -> Result {
-        GspSequencer::run(&gsp.cmdq, ctx, &gsp.libos, gsp_fw.bootloader.app_version)?;
-
-        Ok(())
-    }
 }
 
 /// The TU102 HAL requires the use of the FWSEC bootloader.
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 7d379eb13e02..624f314af8f2 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -75,7 +75,7 @@
 ///   the GSP falcon is not active.
 ///
 /// Errors from the reset of the GSP falcon are propagated as-is.
-pub(super) fn resume_gsp_rm(
+fn resume_gsp_rm(
     dev: &device::Device,
     gsp_falcon: &Falcon<'_, Gsp>,
     sec2_falcon: &Falcon<'_, Sec2>,
diff --git a/drivers/gpu/nova-core/gsp/sequencer.rs b/drivers/gpu/nova-core/gsp/sequencer.rs
deleted file mode 100644
index 9f2d99739e62..000000000000
--- a/drivers/gpu/nova-core/gsp/sequencer.rs
+++ /dev/null
@@ -1,353 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-
-//! GSP Sequencer implementation for Pre-hopper GSP boot sequence.
-
-use core::array;
-
-use kernel::{
-    device,
-    dma::Coherent,
-    io::{
-        poll::read_poll_timeout,
-        Io, //
-    },
-    num::casts::FromSafeCast,
-    prelude::*,
-    time::{
-        delay::fsleep,
-        Delta, //
-    },
-    transmute::FromBytes, //
-};
-
-use crate::{
-    driver::Bar0,
-    falcon::{
-        gsp::Gsp,
-        sec2::Sec2,
-        Falcon, //
-    },
-    gsp::{
-        cmdq::{
-            rpc::MessageFromGsp,
-            Cmdq, //
-        },
-        fw,
-        load_exec,
-        GspBootContext,
-        LibosMemoryRegionInitArgument, //
-    },
-    sbuffer::SBufferIter,
-};
-
-/// GSP Sequencer information containing the command sequence and data.
-struct GspSequence {
-    /// Current command index for error reporting.
-    cmd_index: u32,
-    /// Command data buffer containing the sequence of commands.
-    cmd_data: KVec<u8>,
-}
-
-impl MessageFromGsp for GspSequence {
-    const FUNCTION: fw::MsgFunction = fw::MsgFunction::GspRunCpuSequencer;
-    type InitError = Error;
-    type Message = fw::RunCpuSequencer;
-
-    fn read(
-        msg: &Self::Message,
-        sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
-        let cmd_data = sbuffer.flush_into_kvec(GFP_KERNEL)?;
-        Ok(GspSequence {
-            cmd_index: msg.cmd_index(),
-            cmd_data,
-        })
-    }
-}
-
-const CMD_SIZE: usize = size_of::<fw::SequencerBufferCmd>();
-
-/// GSP Sequencer Command types with payload data.
-/// Commands have an opcode and an opcode-dependent struct.
-#[allow(clippy::enum_variant_names)]
-#[derive(Debug)]
-pub(crate) enum GspSeqCmd {
-    RegWrite(fw::RegWritePayload),
-    RegModify(fw::RegModifyPayload),
-    RegPoll(fw::RegPollPayload),
-    DelayUs(fw::DelayUsPayload),
-    RegStore(fw::RegStorePayload),
-    CoreReset,
-    CoreStart,
-    CoreWaitForHalt,
-    CoreResume,
-}
-
-impl GspSeqCmd {
-    /// Creates a new `GspSeqCmd` from raw data returning the command and its size in bytes.
-    pub(crate) fn new(data: &[u8], dev: &device::Device) -> Result<(Self, usize)> {
-        let fw_cmd = fw::SequencerBufferCmd::from_bytes(data).ok_or(EINVAL)?;
-        let opcode_size = core::mem::size_of::<u32>();
-
-        let (cmd, size) = match fw_cmd.opcode()? {
-            fw::SeqBufOpcode::RegWrite => {
-                let payload = fw_cmd.reg_write_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::RegWrite(payload), size)
-            }
-            fw::SeqBufOpcode::RegModify => {
-                let payload = fw_cmd.reg_modify_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::RegModify(payload), size)
-            }
-            fw::SeqBufOpcode::RegPoll => {
-                let payload = fw_cmd.reg_poll_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::RegPoll(payload), size)
-            }
-            fw::SeqBufOpcode::DelayUs => {
-                let payload = fw_cmd.delay_us_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::DelayUs(payload), size)
-            }
-            fw::SeqBufOpcode::RegStore => {
-                let payload = fw_cmd.reg_store_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::RegStore(payload), size)
-            }
-            fw::SeqBufOpcode::CoreReset => (GspSeqCmd::CoreReset, opcode_size),
-            fw::SeqBufOpcode::CoreStart => (GspSeqCmd::CoreStart, opcode_size),
-            fw::SeqBufOpcode::CoreWaitForHalt => (GspSeqCmd::CoreWaitForHalt, opcode_size),
-            fw::SeqBufOpcode::CoreResume => (GspSeqCmd::CoreResume, opcode_size),
-        };
-
-        if data.len() < size {
-            dev_err!(dev, "Data is not enough for command\n");
-            return Err(EINVAL);
-        }
-
-        Ok((cmd, size))
-    }
-}
-
-/// GSP Sequencer for executing firmware commands during boot.
-pub(crate) struct GspSequencer<'a> {
-    /// `Bar0` for register access.
-    bar: Bar0<'a>,
-    /// SEC2 falcon for core operations.
-    sec2_falcon: &'a Falcon<'a, Sec2>,
-    /// GSP falcon for core operations.
-    gsp_falcon: &'a Falcon<'a, Gsp>,
-    /// LibOS memory region init arguments.
-    libos: &'a Coherent<'a, [LibosMemoryRegionInitArgument]>,
-    /// Bootloader application version.
-    bootloader_app_version: u32,
-    /// Device for logging.
-    dev: &'a device::Device,
-}
-
-impl fw::RegWritePayload {
-    fn run(&self, sequencer: &GspSequencer<'_>) -> Result {
-        let addr = usize::from_safe_cast(self.addr());
-
-        sequencer.bar.try_write32(self.val(), addr)
-    }
-}
-
-impl fw::RegModifyPayload {
-    fn run(&self, sequencer: &GspSequencer<'_>) -> Result {
-        let addr = usize::from_safe_cast(self.addr());
-
-        sequencer.bar.try_read32(addr).and_then(|val| {
-            sequencer
-                .bar
-                .try_write32((val & !self.mask()) | self.val(), addr)
-        })
-    }
-}
-
-impl fw::RegPollPayload {
-    fn run(&self, sequencer: &GspSequencer<'_>) -> Result {
-        let addr = usize::from_safe_cast(self.addr());
-
-        // Default timeout to 4 seconds.
-        let timeout_us = if self.timeout() == 0 {
-            4_000_000
-        } else {
-            i64::from(self.timeout())
-        };
-
-        // First read.
-        sequencer.bar.try_read32(addr)?;
-
-        // Poll the requested register with requested timeout.
-        read_poll_timeout(
-            || sequencer.bar.try_read32(addr),
-            |current| (current & self.mask()) == self.val(),
-            Delta::ZERO,
-            Delta::from_micros(timeout_us),
-        )
-        .map(|_| ())
-    }
-}
-
-impl fw::DelayUsPayload {
-    fn run(&self, _sequencer: &GspSequencer<'_>) -> Result {
-        fsleep(Delta::from_micros(i64::from(self.val())));
-        Ok(())
-    }
-}
-
-impl fw::RegStorePayload {
-    fn run(&self, sequencer: &GspSequencer<'_>) -> Result {
-        let addr = usize::from_safe_cast(self.addr());
-
-        sequencer.bar.try_read32(addr).map(|_| ())
-    }
-}
-
-impl GspSeqCmd {
-    fn run(&self, seq: &GspSequencer<'_>) -> Result {
-        match self {
-            GspSeqCmd::RegWrite(cmd) => cmd.run(seq),
-            GspSeqCmd::RegModify(cmd) => cmd.run(seq),
-            GspSeqCmd::RegPoll(cmd) => cmd.run(seq),
-            GspSeqCmd::DelayUs(cmd) => cmd.run(seq),
-            GspSeqCmd::RegStore(cmd) => cmd.run(seq),
-            GspSeqCmd::CoreReset => {
-                seq.gsp_falcon.reset()?;
-                seq.gsp_falcon.dma_reset();
-                Ok(())
-            }
-            GspSeqCmd::CoreStart => {
-                seq.gsp_falcon.start()?;
-                Ok(())
-            }
-            GspSeqCmd::CoreWaitForHalt => {
-                seq.gsp_falcon.wait_till_halted()?;
-                Ok(())
-            }
-            GspSeqCmd::CoreResume => {
-                // At this point, 'SEC2-RTOS' has been loaded into SEC2 by the sequencer
-                // but neither SEC2-RTOS nor GSP-RM is running yet. This part of the
-                // sequencer will start both.
-                load_exec::resume_gsp_rm(
-                    seq.dev,
-                    seq.gsp_falcon,
-                    seq.sec2_falcon,
-                    seq.libos.dma_address(),
-                    seq.bootloader_app_version,
-                )
-            }
-        }
-    }
-}
-
-/// Iterator over GSP sequencer commands.
-struct GspSeqIter<'a> {
-    /// Command data buffer.
-    cmd_data: &'a [u8],
-    /// Current position in the buffer.
-    current_offset: usize,
-    /// Total number of commands to process.
-    total_cmds: u32,
-    /// Number of commands processed so far.
-    cmds_processed: u32,
-    /// Device for logging.
-    dev: &'a device::Device,
-}
-
-impl<'a> GspSeqIter<'a> {
-    fn new(seq: &'a GspSequence, dev: &'a device::Device) -> Self {
-        Self {
-            cmd_data: &seq.cmd_data,
-            current_offset: 0,
-            total_cmds: seq.cmd_index,
-            cmds_processed: 0,
-            dev,
-        }
-    }
-}
-
-impl<'a> Iterator for GspSeqIter<'a> {
-    type Item = Result<GspSeqCmd>;
-
-    fn next(&mut self) -> Option<Self::Item> {
-        // Stop if we've processed all commands or reached the end of data.
-        if self.cmds_processed >= self.total_cmds || self.current_offset >= self.cmd_data.len() {
-            return None;
-        }
-
-        // Check if we have enough data for opcode.
-        if self.current_offset + core::mem::size_of::<u32>() > self.cmd_data.len() {
-            return Some(Err(EIO));
-        }
-
-        let offset = self.current_offset;
-
-        // Handle command creation based on available data,
-        // zero-pad if necessary (since last command may not be full size).
-        let mut buffer = [0u8; CMD_SIZE];
-        let copy_len = if offset + CMD_SIZE <= self.cmd_data.len() {
-            CMD_SIZE
-        } else {
-            self.cmd_data.len() - offset
-        };
-        buffer[..copy_len].copy_from_slice(&self.cmd_data[offset..offset + copy_len]);
-        let cmd_result = GspSeqCmd::new(&buffer, self.dev);
-
-        cmd_result.map_or_else(
-            |_err| {
-                dev_err!(self.dev, "Error parsing command at offset {}\n", offset);
-                None
-            },
-            |(cmd, size)| {
-                self.current_offset += size;
-                self.cmds_processed += 1;
-                Some(Ok(cmd))
-            },
-        )
-    }
-}
-
-impl<'a> GspSequencer<'a> {
-    pub(crate) fn run(
-        cmdq: &Cmdq<'_>,
-        ctx: &'a GspBootContext<'_, '_>,
-        libos: &'a Coherent<'a, [LibosMemoryRegionInitArgument]>,
-        bootloader_app_version: u32,
-    ) -> Result {
-        let seq_info = cmdq.await_rpc_msg::<GspSequence>()?;
-
-        let sequencer = GspSequencer {
-            bar: ctx.bar,
-            sec2_falcon: ctx.sec2_falcon,
-            gsp_falcon: ctx.gsp_falcon,
-            libos,
-            bootloader_app_version,
-            dev: ctx.dev(),
-        };
-
-        dev_dbg!(sequencer.dev, "Running CPU Sequencer commands\n");
-
-        for cmd_result in GspSeqIter::new(&seq_info, sequencer.dev) {
-            match cmd_result {
-                Ok(cmd) => cmd.run(&sequencer)?,
-                Err(e) => {
-                    dev_err!(
-                        sequencer.dev,
-                        "Error running command at index {}\n",
-                        seq_info.cmd_index
-                    );
-                    return Err(e);
-                }
-            }
-        }
-
-        dev_dbg!(
-            sequencer.dev,
-            "CPU Sequencer commands completed successfully\n"
-        );
-        Ok(())
-    }
-}
diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index 3cc77d114a18..6fe6d548005f 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -160,22 +160,6 @@ pub(crate) fn read_exact(&mut self, mut dst: &mut [u8]) -> Result {
 
         Ok(())
     }
-
-    /// Read all the remaining data into a [`KVec`].
-    ///
-    /// `self` will be empty after this operation.
-    pub(crate) fn flush_into_kvec(&mut self, flags: kernel::alloc::Flags) -> Result<KVec<u8>> {
-        let mut buf = KVec::<u8>::new();
-
-        if let Some(slice) = core::mem::take(&mut self.cur_slice) {
-            buf.extend_from_slice(slice, flags)?;
-        }
-        for slice in &mut self.slices {
-            buf.extend_from_slice(slice, flags)?;
-        }
-
-        Ok(buf)
-    }
 }
 
 impl<'a, I> SBufferIter<I>

-- 
2.56.1

