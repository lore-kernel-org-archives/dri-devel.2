Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBAA606A33F
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cKunwCyu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F71410F5FE;
	Tue,  1 Dec 2026 08:16:36 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83C8D10F5FE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:16:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LxK8EvjCNdF4NKIb+aVnw7B9DYLvMz7553AgPgk21WExcP6WIxjNpZE3xQBVVwCwkh0AzaDmYm4A3UDCNda4xwBCeuHs4G+xr0FpJJcw1JWp0FmpnLsHZL2zu5DXm9Pzl+7qdHvJdYyktM9BH9RBLk2Kz17wN+hmGgdUss9jR/yH/cEfN1Gc9B2SSPFH4jbW38G0RFOy/l4lmmBLyKilUB6RMUPUFgN2FfIe9GNTps23o2R5KdNwVghKGxkxKxrWDkckYyp44r8YQ5x7bXHQjFqwP7hv2nP+62jHRCN5eMzJHpzo5oCaJJQvJgEt6YEAgEhXWUF+prPEcO+7Ty07/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gH4Iu7tanam4kX64Wm/s8h25bevOk/4m/Y44kB2GJ2U=;
 b=cQb9XEoisTOzJAYPS+C15zNjvPZLWK5cq/aY1UCXGMAf17+vGiWwOk5j6414G3jyFTqLx17jHZq4if6wCcV24YBZ4sbVOylfe67KCiE1z1NAlVAKzDUMDG/gpkq87WpZ+mbKKyiUsX5RHXZmWyCj4iMDp7MtO7gdfTMib0J3Fb11uSZySpw3egfsJJUfM3tsiCbcH9z9uYM6/vyt8e0olFB+aFb06xUzzTxHv2XfYuzoaKb+6nFh1mlxsj/rCVSaj7AGVe1Vw/EouB7Z4XSB1sShwrFIZRfwjD0Llw0mVPTdy8Ofvw2a3553dMrrbHUBbLffAILUA22lGwIQgUKjNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gH4Iu7tanam4kX64Wm/s8h25bevOk/4m/Y44kB2GJ2U=;
 b=cKunwCyuBEoJXrSfGys9JjNpxzoNCpIhX0wbnlkAezWtAca44HpJgx3uVuc7oqsV9tTWyqbkeeUxmneRZGhOAr1cdQGBkcuj4DVTHsknnxu8BPo2Yx0WzDFWi89eVgWuvg/G/IFLomXBe7yyEGfL4SqAIlrHao6zmPkP4fuwl3RIRdctE2Gn4CBJGWbZCD98kOg9yahKzloMam1WyoIiqKHESrpIgtQIGwrEOTSmSliiUNCVueOEOpzPRzbB43QGX4LUMx6b/2E6KE56kO7JkSSFh4gN5qaLZ6aRPzjoa/eD3kH2AMLO453U8Jns7CfL/vDw+qcXm8BcDpBXrsYreQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY3PR12MB9606.namprd12.prod.outlook.com (2603:10b6:930:102::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:16:12 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 08:16:12 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 17:15:52 +0900
Subject: [PATCH v4 6/6] gpu: nova-core: gsp: logbuffer: add LIBOS3 log
 buffers and state monitor buffer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-r000-staging-v4-6-de45770a47a1@nvidia.com>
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
X-ClientProxiedBy: TY4P286CA0001.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:26d::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY3PR12MB9606:EE_
X-MS-Office365-Filtering-Correlation-Id: f95d40e2-003e-427e-eebd-08df4f835c94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 0bIfZTd9ESHUG5FMfYUJ4v+koVEERnYl0nEW0O/DIw5lB2TM+W54syLS6nwuTNoNdmjaJ/5jCkToavRSCkkjY5OrcKjDuespTd5pWOLDio/4J1/GuN5Nl+UsCkSX71qZsXKz0pCsdiCRkX0AouJ9Hq/vH9848QaE+l9kxq5kmn8drWdec8hhbdx1TKMBmHqyOCuuJ67f1s+3GdB5CI/tGH5aAjlrqNoDp6XS+IJcIUoI3KH/b/pJuBosp+UrKuIdvBpX+6ldyCoVZGMWG+VRiGYOeo1yxsxxwkVeZrSiZ+O+Wr145lj9nTpr7f9CirM5PouqC8teC2pMvTGO5q6phZaYlJsD09iQKxUaNXrHIQ9Qwk+wMMa/PvPfsWLgkv37A1oHHFt+h3hlY0EcNDCsFepWN7EQKqG367E+7PpvZzMFhOBWFfOXBQVP0YpFJmlSMkjOe+IJD/FxXYRfbttcsvH6a1lStbUPKwUd1kH412O19I55ifmrfjH41G996ZRLWKBZau5+leMImKQT0tmPRxY/hfGtHy6iDRRzpUihULvI0GJQntXI2Ju28D7qYlF4r/gDjJAASTuseYHDo8mtZZbNvz/QouvOO2xTV+/DJosMaVD8Pb9AA2RN+aCpoAzri7g7DmQsYPj7nZGPJSTO6YpLfsOkQscGXXqPWxwqYSk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VDlrYUNHcnV1bWMwMERqZDU0cXM5VWgwcnlhSFZ4UGZiVm95bGtPWm9nOFhm?=
 =?utf-8?B?eWh6SU83VUNjSEdIeGZrdUxvdHdTS1U1MDFpYlZxZ3Vkc3dVNC9DMk5ZSktK?=
 =?utf-8?B?dGsyTEgwMXg4Ym9Xd1RhenM1UmhnTEVQMlhucmxFUmJDeE4vZjQ3WU5BZDJu?=
 =?utf-8?B?QU1Ed3VCa2R4aGYxTkwvbnhrc3BJWU0zMTQxLzJ5eVFMNnlRdW82VGJ5a0FX?=
 =?utf-8?B?dVVNSjc0T2NmZlBCWTYvNXdpRFVaNGdNL0NVVmpmeVN1Q2lPaFlQZHpJYktC?=
 =?utf-8?B?NFRoeEN4Q3hzdWU1a3JDMmhTWVdobVFNaWkvZ2hna0tUUjl5Q2xUQzdZMlFj?=
 =?utf-8?B?RHJ2Y05QYUVWNVBjL3ZyanlHeit5OXRYZzI5aXJGV0VWcld1VWdkamRWcUdn?=
 =?utf-8?B?bWNKdXA4Z1BsUkFuQncvYm42SVNEYXRZOXp4eGgxeUdGQzR5UkpQMXpaUExm?=
 =?utf-8?B?WEpEclhjb0Fpb0I5d3Jza0RlYVh3Qi9GakUvdnZHaWRUSisrQVI0QW5Kei85?=
 =?utf-8?B?ZjFRTVREM2R2cFF5MzM3MDdidUlnS3crcjNZNDJDazBIU0dKT29qVXcwRkMw?=
 =?utf-8?B?VHZzeExXOWNRR1RkaTlveTdHQmRHdU9iSHVVRXdicjZtMFRCSlN3S2tyN0hT?=
 =?utf-8?B?Tmlpc0NCK3U3eHZxb2ltOENpZ2QwSkZWamVnM1BqT0dVeGJoRXNuS013clZX?=
 =?utf-8?B?M1Q5ckN4am1jQ2NHdXhybnNuU0hOM2VxbDZmSnpYODUvS3lCMytxaUV5ZEcz?=
 =?utf-8?B?UExmQ2JyTFdGWCs2eENaN2lwRXhtQm5ubkR1NkUzcnJuYlB0L2k0Um5xWFkv?=
 =?utf-8?B?SHVLNTY1Y1F6dGpQd1N2UGFTL3MrRGZ4U1VLU3oydjlkK1hKQjFjbStkdE9J?=
 =?utf-8?B?cXppb213U1hCSDdvc2VtUUpCczlTdVFiZndGeVR6bzI3d2xGbnA3NGd4T0JH?=
 =?utf-8?B?VHJoRForUUdNYWdDN0k3MVduUHdNdVhBa3VkU3hBS2NtcTF6eFVtYktPb0V6?=
 =?utf-8?B?OTdhZ3R1ZkVvNU9SSXN5WmtOc2F1Nmw2VW54WFFqV1VXVm5aQjRBT2ozQ29k?=
 =?utf-8?B?L21YaXZTdU04cFJmdVRBeWVrRm4yNmp5K2dtRUUyakx2am9ZeElsWUpaR3B5?=
 =?utf-8?B?azZWb0c5YS9KVWlORXV2S1RIeGE2aVNyU3hJNkhIcEFIdHpURjBHZTRscXM4?=
 =?utf-8?B?S2J5dUZ0STVSSk5PMUhkck14cDdWUFNmY2JhQ3paQlIzb0ViQmJWdDU5Vk5D?=
 =?utf-8?B?T0tmNlJtdFd0M3Y2OVJkc2xVNkNIbjNqcWt2K2pEaER6WVhaenVoT0d5NEtC?=
 =?utf-8?B?T1YwL016MlV1WDlHaEd2Q1hGNVNTdWxRalpkVGtmUU5wZVVuRjB0Ky9YbnNm?=
 =?utf-8?B?MUxUemV3RFJJRkltY0E0NVZ0R2Q2RENCRUQ1dWZ3Z0NPais0YTN4d3JtTVBB?=
 =?utf-8?B?emh5ZVVjNDR0Z0Q4TG1PdHRCa1drK0pWSGFaYkxiQ3UyL05oSmZOSUhIckh1?=
 =?utf-8?B?WkVTUXplc3RZK3RuZW1QY0NnbGxpd1lIdDVnRjYwWmdNWDhQK0tOc2pJNUJw?=
 =?utf-8?B?eGFPdEEzZ3pobm1HSnFTY3RldGpjaWFtanJIUEdoVHdlVDRZZTZndVI3M2JU?=
 =?utf-8?B?N3BqblJxb1JsNmEvaGg2VmlXYVFjbkZIYUhmb0FqaXI3cVBHM3JwaG1jNjQ4?=
 =?utf-8?B?Z3E4Q3lLdGpvbGhlcjRBMnR5dEc1Q2hjdUVCYVA3L0ZGaWlxbmVPNFY4UGxL?=
 =?utf-8?B?eW9DUythNFFhY3RZNytpeXRRR0ZrTGNabjBvVUMrSU85ZklVSUU4R1lqSVBC?=
 =?utf-8?B?cXJrM3U0Q3BpanQ4dVlZMStqQ3Zxdnlland6TEV0YUNaTjdSdS83Q3JhelFv?=
 =?utf-8?B?bHVpZ3plUVNmc0pSTkxzL0kzOElDaWRmS0NYektSUzgvdi9makZ5UVdxZWww?=
 =?utf-8?B?WXQxZGdNUmlIUmJnRG5UVUhub005WU1DYU9KazNlbWN3K3ZaSmpQd0E5cEVq?=
 =?utf-8?B?M2h2OHJxeVFxZXMzSW0zZCtKVTB0eHJ4MnYvMGptVlhBOW1BbHJTZjRvZi92?=
 =?utf-8?B?a1h0YVVIZHNqYllUeFNPYWpFQnpOcExuN25OVjIxQmJ4NW5PeUNqTmd2UC9L?=
 =?utf-8?B?Tmk0T09mTUFPd0I0cit3dlhiTytLcEFOWVkyZUpVSjZUSUh4U3RjRG5WYm9v?=
 =?utf-8?B?TFdFZlBvRDBteEZiKzc1d01iS2JSQ2Q5a2R1b3ZqWGc5MzhRYWFGVWxTd2JY?=
 =?utf-8?B?dCs4MDdhZ1o5bXA2TkcxNDFkUi9lNXFmNmd4bmEzQjJYYk9BclRaODFybTE0?=
 =?utf-8?B?TjV3bTZzUi8xUVpBNlhIOU1HVWVvdjJhOGdmMENTRGdKcS93bFk0WTE0aytU?=
 =?utf-8?Q?KvYP/1s0JXsNwOibsM2vTJ1FrfmmcbLAeXqcivsABWTml?=
X-MS-Exchange-AntiSpam-MessageData-1: aoWugpqhGq+r9g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f95d40e2-003e-427e-eebd-08df4f835c94
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:16:12.3650 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: do2ob2FlSIKwSd9MCug6/OfWrNKZXx7VMykA90sChbKq4PwutYwZYr/wF7RkrTJyKUauzxGWuKVJzna2NXViCQ==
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

GSP-RM runs on LibOS, and each LibOS task logs into a buffer that the
driver provides and names in the init argument array. On GA102 and
later, the r000 firmware runs LIBOS3, version 3 of LibOS, which has six
logging tasks. LIBOS3 also expects one more page, the state monitor
buffer, in which GSP-RM reports its own state. On Turing and GA100 the
r000 firmware runs LIBOS2, which maps only the init and RM log buffers
and skips the names that it does not have.

Nova-core allocates log buffers for three of the six tasks, and no state
monitor buffer.

Allocate the three missing log buffers and the state monitor buffer, and
name every log buffer in the init argument array. Give each new log a
debugfs file next to the existing ones, and retain it after unbind under
the same module parameter as the existing ones.

This is part of the r000 support. As it comes before the switch, the
r570 firmware is passed the three new log buffers too, and nothing uses
the state monitor buffer until the switch.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs           |  3 ++
 drivers/gpu/nova-core/gsp/logbuffer.rs | 64 ++++++++++++++++++++++++++++++++--
 2 files changed, 64 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 28bd76626cf6..27ff2e8b7f5e 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -143,6 +143,8 @@ pub(crate) struct Gsp<'gsp> {
     pub(crate) cmdq: Cmdq<'gsp>,
     /// RM arguments.
     rmargs: Coherent<'gsp, GspArgumentsPadded>,
+    /// Buffer in which GSP-RM reports its own state.
+    rm_state_monitor: Coherent<'gsp, [u8; GSP_PAGE_SIZE]>,
 }
 
 impl<'gsp> Gsp<'gsp> {
@@ -162,6 +164,7 @@ pub(crate) fn new(
             Ok(try_pin_init!(Self {
                 cmdq <- Cmdq::new(dev, bar),
                 rmargs: Coherent::init(dev, GFP_KERNEL, GspArgumentsPadded::new(&cmdq))?,
+                rm_state_monitor: Coherent::zeroed(dev, GFP_KERNEL)?,
                 libos: {
                     let mut libos = LibosInitArgs::new(dev)?;
                     log_buffers.init_arguments(&mut libos)?;
diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index 124e6aee2c63..5a9d5bd9992f 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -51,10 +51,14 @@ pub(super) struct LogBuffer<'a, const NUM_PAGES: usize>(
 
 /// A log buffer at the default size, [`RM_LOG_BUFFER_NUM_PAGES`] pages.
 ///
-/// Matches the registry defaults for the init, interrupt and RM tasks
+/// Matches the registry defaults for the init, interrupt, RM and MNOC tasks
 /// (`NV_REG_STR_RM_GSP_LOG_BUFFER_SIZE_TASK_*_DEFAULT`).
 type TaskLogBuffer<'a> = LogBuffer<'a, RM_LOG_BUFFER_NUM_PAGES>;
 
+/// A single-page log buffer, the size of the logs of the root task and of the RM state monitor
+/// task.
+type SmallLogBuffer<'a> = LogBuffer<'a, 1>;
+
 impl<'a, const NUM_PAGES: usize> LogBuffer<'a, NUM_PAGES> {
     /// Creates a new `LogBuffer` mapped on `dev`.
     fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
@@ -98,6 +102,10 @@ fn snapshot(&self) -> Result<VVec<u8>> {
     }
 }
 
+/// The log buffers to which GSP-RM writes its debug output, one per LIBOS3 task.
+///
+/// The r000 firmware runs LIBOS3 on GA102 and later, and LIBOS2 on Turing and GA100. LIBOS2 maps
+/// only the init and RM log buffers, and skips the names that it does not have.
 pub(super) struct LogBuffers<'a> {
     /// Device the buffers belong to.
     dev: &'a device::Device<device::Bound>,
@@ -107,6 +115,12 @@ pub(super) struct LogBuffers<'a> {
     logintr: TaskLogBuffer<'a>,
     /// RM log buffer.
     logrm: TaskLogBuffer<'a>,
+    /// MNOC log buffer.
+    logmnoc: TaskLogBuffer<'a>,
+    /// Root task log buffer.
+    logroot: SmallLogBuffer<'a>,
+    /// RM state monitor task log buffer.
+    logrmon: SmallLogBuffer<'a>,
 }
 
 impl<'a> LogBuffers<'a> {
@@ -117,6 +131,9 @@ pub(super) fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
             loginit: TaskLogBuffer::new(dev)?,
             logintr: TaskLogBuffer::new(dev)?,
             logrm: TaskLogBuffer::new(dev)?,
+            logmnoc: TaskLogBuffer::new(dev)?,
+            logroot: SmallLogBuffer::new(dev)?,
+            logrmon: SmallLogBuffer::new(dev)?,
         })
     }
 
@@ -130,7 +147,19 @@ pub(super) fn init_arguments(&self, libos: &mut LibosInitArgs<'_>) -> Result {
             "LOGINTR",
             &self.logintr.0,
         ))?;
-        libos.push(LibosMemoryRegionInitArgument::new("LOGRM", &self.logrm.0))
+        libos.push(LibosMemoryRegionInitArgument::new("LOGRM", &self.logrm.0))?;
+        libos.push(LibosMemoryRegionInitArgument::new(
+            "LOGMNOC",
+            &self.logmnoc.0,
+        ))?;
+        libos.push(LibosMemoryRegionInitArgument::new(
+            "LOGROOT",
+            &self.logroot.0,
+        ))?;
+        libos.push(LibosMemoryRegionInitArgument::new(
+            "LOGRMON",
+            &self.logrmon.0,
+        ))
     }
 
     /// Exposes the buffers in debugfs, in a directory named after their device.
@@ -145,6 +174,9 @@ pub(super) fn into_debugfs_scope(self) -> impl PinInit<debugfs::Scope<Self>> + '
             dir.read_binary_file(c"loginit", &logs.loginit.0);
             dir.read_binary_file(c"logintr", &logs.logintr.0);
             dir.read_binary_file(c"logrm", &logs.logrm.0);
+            dir.read_binary_file(c"logmnoc", &logs.logmnoc.0);
+            dir.read_binary_file(c"logroot", &logs.logroot.0);
+            dir.read_binary_file(c"logrmon", &logs.logrmon.0);
         })
     }
 
@@ -159,6 +191,9 @@ fn retain(&self) -> Result {
             loginit: self.loginit.snapshot()?,
             logintr: self.logintr.snapshot()?,
             logrm: self.logrm.snapshot()?,
+            logmnoc: self.logmnoc.snapshot()?,
+            logroot: self.logroot.snapshot()?,
+            logrmon: self.logrmon.snapshot()?,
         };
 
         if logs.is_empty() {
@@ -181,6 +216,15 @@ fn retain(&self) -> Result {
             if !logs.logrm.is_empty() {
                 dir.read_binary_file(c"logrm", &logs.logrm);
             }
+            if !logs.logmnoc.is_empty() {
+                dir.read_binary_file(c"logmnoc", &logs.logmnoc);
+            }
+            if !logs.logroot.is_empty() {
+                dir.read_binary_file(c"logroot", &logs.logroot);
+            }
+            if !logs.logrmon.is_empty() {
+                dir.read_binary_file(c"logrmon", &logs.logrmon);
+            }
         }))?;
 
         retained.push(scope)
@@ -205,6 +249,12 @@ struct RetainedLogBuffers {
     logintr: VVec<u8>,
     /// RM log buffer, empty if never written to.
     logrm: VVec<u8>,
+    /// MNOC log buffer, empty if never written to.
+    logmnoc: VVec<u8>,
+    /// Root task log buffer, empty if never written to.
+    logroot: VVec<u8>,
+    /// RM state monitor task log buffer, empty if never written to.
+    logrmon: VVec<u8>,
 }
 
 impl RetainedLogBuffers {
@@ -215,9 +265,17 @@ fn is_empty(&self) -> bool {
             loginit,
             logintr,
             logrm,
+            logmnoc,
+            logroot,
+            logrmon,
         } = self;
 
-        loginit.is_empty() && logintr.is_empty() && logrm.is_empty()
+        loginit.is_empty()
+            && logintr.is_empty()
+            && logrm.is_empty()
+            && logmnoc.is_empty()
+            && logroot.is_empty()
+            && logrmon.is_empty()
     }
 }
 

-- 
2.56.1

