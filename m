Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208AA606A338
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BdgfnrZD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70C1C10E79F;
	Fri, 11 Dec 2026 06:11:06 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF38410E79F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oi59m3wUnrhwgXA0W5nm8aB9b6D3KMnWzY/wZiKrix5RibreQ+Ljj8ULTA5IRc/zq3U1B97FJDMCH8hl+PSLeiqeq6bwkHL0IBmtQnU69PdSaQTLXYX7+Cr4TJAZLQ2lPihqYR3sKwDtHLHEm0cqhU35SldAVYiHpAsyHmP+h8vKgnD2Uh34sVTlkMs9uILUrEQ2hfgr1O/33m6umluZZuKWBmt9TN9+IQTHJGIe8dBe03UjF5RXvBlzpBbczhCFFbARRhlqgY7oEVAAFeJo2PNh6uHXN5oG3aegZNZv8mC/xFFOlEKMJLwqHFZCZgnanehi/TxJPtuUvNyLQZfHTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fmg1UO8t/kjtS23FXZRnRfHDE4MRBDbuexXe0U1yoe4=;
 b=Pu/Yi95LvBpZkIb+22QiiZWj2bPsXR6w1Ekxb9qjxrrb9+Qfh8wMlANgWYhnqZ160OOqgd6jYc7uJ/ky7/GyZqf5kw3k0Hnp3MIEzC4wWSXhg//FqBddLw2Hosucpo6B4Wafe2AiDFARUWrssURUqI2ZnzyZj9zk1l9f4KEFqQSuKFyJ7+19sZLgHPHJlsJyoGOmxLv1pIc2FvkuRcSFNIRKIon6VZbxRCl14U2DBM7ICa3ncGnwKMK4l5w0h5vgjTjLxNJIUswDACh0itah0TNhGcqiLT9Vp1EsbFcVM7la0k+vPwq8H8WlqjFsGVKUmydTZcuYV40nZc9T0BO0tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fmg1UO8t/kjtS23FXZRnRfHDE4MRBDbuexXe0U1yoe4=;
 b=BdgfnrZDK2MaWQeKFFBRwF+XQ2UvW5AwfwdebJGBdJ48V1jaVohepVio5v+LeS16hah18xgvG9UP0CwIDVIElaI18t+fno3A14jjfPXZNbq+yBG6UvtKe7/WVJZ79kiEjunhDmQNRZY/YBIwPfob7B05x3adGYtlpdpeR9m3qXEelpLQ0raYMcEGiK4uyX07venon9TqR+WGwjvamZqGun/cE9TebMpB4g27yfpby4V34ieqaeHGUFcU7oJhU02LBP7PpSyi+4nAFXR7yWKz7YKs2y0PBgZhVFEld793Olgj0nnQDmxS7KPUsPGHd/wJY4RbA5kQ1WV/NYE6lCWTYQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS2PR12MB159464.namprd12.prod.outlook.com (2603:10b6:8:40d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 06:10:38 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:10:38 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:45 +0900
Subject: [PATCH v2 16/17] gpu: nova-core: gsp: delete the r570 RPC commands
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-16-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0005.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:26c::9) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS2PR12MB159464:EE_
X-MS-Office365-Filtering-Correlation-Id: 129f7336-36a2-4729-53d2-08df574d79f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|22082099003|18002099003|921020|10067099003|261022113327099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|56012099006|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: /sXWJ0VcHIM5NjMozbaIbq6jCwhxyNOTa6WCiWu56jsrGb87F43b2Fyswi/ZxoXML2J0c0nrsSEIOci5Tre6B95DCcTHuLC6Bo9qy2688hG+v2qaZK1THczs74QWP8q30FFqPmlnfDMKpBA4ghpbhhn2bthujv0xU9HDESFQdC9htVgu0xQ1KUDkNZIRnFwIc1yyErCiaRlRCNLXwdCqThrnYXGAwEwvsq5zD36YOr7EMZNjHxt9xh5JbzotP8+E3XdL8g+FxV50/BaVbqwyJ9Nb3oCFdCZ1j1oZMRpQThu8xVuM59IlpEym3Ms2wIvSC/+eaQbCiW3Z5iSvSqliwfumWD6jQcQkGQGxYvt6j9H+/BO3AWTKjnO9eZhY61toQ3PS6tQ3IPxwkxqhjC2Ej4ouNVQ7Coa1YTqKgU1G1FDSj6bRJP1NDUe29HY4/Hr2r3fMsdZvZznA1OaY1xhsQVjjpWQ9ebMAEqUtNI8NcmGq4TLDZoGUCwNv4A2qOsb4xyoKNFa7flPd5VopDqBOVGr3Sh3JlciaxQljPZEmoJDw8fQJ61jQ7PMKb+vVx9ZsBwuqsDffvBDWD4eyBvppVpT72JkCcmHypCi9lAQ/BFlGFFbCDpCUcT2NHsKknlEr6eZWevfUgBFVeLkQTCU3fRGtydb2MOkwsST7HJxwcjFYO5KRCoj+VIQIFe4AB7bcUjAQx77WkuuWava3AbWm/w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(261022113327099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(56012099006)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0l4MGdKU3loUHhJMjYySnYwOFNDcUZDbUJ2RXg4YThnQUNtNVgzTVJORG1m?=
 =?utf-8?B?Mm5QRFdtM2lwSnF5M0VobUxmMHRDOE9vYi95T1RMRU1IalpPOEk3bkFZVmJT?=
 =?utf-8?B?OElTYVc5T01aNTFJT0QxYndVMEEybGwvWlMyUVczRkV0MzhabVkyQkJ6Y0Nq?=
 =?utf-8?B?ZS94V1JLUEZHaW9Lb3g1dmN5Y0pQN0paR3ovRG5KbWVYRzJsa3R6OEI4TTNZ?=
 =?utf-8?B?bkFCRHhubG9Xby9XTlU2RDU5Q2pLTWcrQU1oRnpRY1NXNUh2UGt2Zm5zUXdj?=
 =?utf-8?B?ZzJqNVpESEVBZml3di9uekZ6NktaN2FBaDZKcEFvdG1JYkw5eVJpUURkTzhL?=
 =?utf-8?B?R3JyQWxDYUV0MmMrUXBtblpoYzVGRGRoUWJtODNmaEpobUpzVkloVjBoVi9u?=
 =?utf-8?B?b3JxMmRheGFhODlwbVFlT0RtVXdZaDdQRktGTGZteVpDWjNKbmwvb054NWtB?=
 =?utf-8?B?YVRaeDdLWjJ3cVpwclJKVTJ3N0x1NkJqakxWeFZodCtHbkRUTWRsSTljNWVl?=
 =?utf-8?B?L3hJMGRZeTJ6bWFGOTRUb1FrRTlnZ0xUWHVvKzdzenFHSFJTMG5tbHpWYkFr?=
 =?utf-8?B?THlWOFFlNG1Oa1h6U3o0QnlDOGJBNXd0bURGMzF5aGNTUyt4TTNZUEFocUxp?=
 =?utf-8?B?cEtKbzJ1VitSN3l1VVZyNWtHRXJ6L0JzTWE5Mm5KN2VieFdXcVp3MnJrSTNN?=
 =?utf-8?B?Nmxrc3FGRjJFSWJ3ZktqOVJJR2N5Ymk1Zk5vSkdDaStFUXh3ODZrbk1RM3N3?=
 =?utf-8?B?QjYwcjlLdktaL1dxdXR1WlJMcGVid3NUeWlJSUhlOEZyOGxyR1BXLzFjbFNP?=
 =?utf-8?B?dVVHL21oRnRDTDdRSGN0b0N4NVRHaFNhOTU1L3NiNXBQTXhHL3FyRGEyQ2J1?=
 =?utf-8?B?ZVVFejlzQVdVak5iOHBrZGQ0cTNBUWtyTkNtTjBSMEg5ZzRvSC9lSTdYcFhG?=
 =?utf-8?B?dmhDaSs1d3dIMGlObGlKMEpldDNac0NpM3hHV2d4dHZzM044ME1GdmpSUG1m?=
 =?utf-8?B?R1JGZVJlYjVPSUI3cldHZ05xWnV5aVNpdFpPNUxlTUhiQlZpM3JSc2Q3Sllr?=
 =?utf-8?B?TzZYNElPeW04NkxyZTJNRDhGdUN3MU4wSlFPZnZGTEVCaGt6YlVTVnZVV1hx?=
 =?utf-8?B?REh2QVVYTXEzNnpoMlZ4N1YrWjZlSFpONHdWRThQL3RjbjdFTGZPZkRFUlhD?=
 =?utf-8?B?YXl5QUxCVzVFUy93N0x5SFB4cG0zcUpKaHJwaXc4Ym0wZ1FoRGZzSVRBVVVn?=
 =?utf-8?B?c3RneFVZbEpIVVE0NFFjZ09LV3N0UmI5Tm1wSThuSmRWK2c4blBibUR0OHlN?=
 =?utf-8?B?NXpKSU5TYmhXRXNsMityN0ozMUNyTWI4Tkw2emZxN3Yyakx2eUh5VXlGVHVz?=
 =?utf-8?B?dHdKdEx2Rkl4NXNrQ1gxRjhDczNvU1pFeVgraWlpRmlvU0NucFRkeEt6TVBT?=
 =?utf-8?B?K09JTSs3MldrM2tzWEhJZFhWOUZnaW1NMHhPd2VsOHZLMXExRldsT2wrVlNO?=
 =?utf-8?B?b0FhcDdHcWpNT0NmV010Zkd1N1B1SnhQUUZTR3VSSDV0NENxQlBuYUVnOXR2?=
 =?utf-8?B?Vk5RVklqTmhnYk15UVQ1L281TzNoVUNVVE9FTytac3pkdktoR1FJNGx4VUts?=
 =?utf-8?B?ZHB1Q2tnWGVNZXU4RS9OMHdFZEhuWlZLM01sUWlKK2F6dGYzL3FRTWdpaHNv?=
 =?utf-8?B?YlRWcEtPQUNLR0tBNmIvdWs5cSs5ZUwwaUdSbVpJaUJaUWNVSk5qNXJ6aDhq?=
 =?utf-8?B?TUNPaC9MdkRmRVNneEdERHJQYmRFNU5BcllHUFh0Zk9EUWl2V0RzcDdkRTgr?=
 =?utf-8?B?RzYwRmxyanV3MHhYYnVsb0pZcWlib2RxZXhWc080RHEzV3Vzb3hKNDZoWER3?=
 =?utf-8?B?eERoK2hvbTNJS2VWUnNsUUFva1Vab2FFTlFaZS92Y2NIcVVFemI3bkx1aTFL?=
 =?utf-8?B?bjhUdHdpQnpKTTJOWndDenBEWi9vVEI5aEVkSU1XSEdNZlcwOVlib3h4NnY3?=
 =?utf-8?B?VUdGY1NYWkI1R0NHNkFlK293NWNudGtjS0V2SFhXZkliblRFQXlmZy8wMGdq?=
 =?utf-8?B?RHdyblg0Z0pTWEM3Q3U5VkxxUzV6T2kyZGtTTWRPNkQySzhpekt3QlNXL0Nw?=
 =?utf-8?B?TkhPZWpPZ0s3ZXVhYmtEaWFUd1EvNVcwVE9teE1qamtsczhvdUhpdXBHRHZn?=
 =?utf-8?B?cjRpLzRQdkJEU0d1Yk40bzFSSC9COTBSTEhKME1XeXFVNGNhc0lyWFN1WXhF?=
 =?utf-8?B?ZEhaTFFNWjlCcnF6cFJoTFJ6V1FnaXpCMXIzeDJVbGRzT3VoN3V4VW0yN0JZ?=
 =?utf-8?B?OXcrSW5XWWd2c1RGb1VaczFpOGkxU1JXTFc4TzIzb3liQWJnS0pzYW54aVJa?=
 =?utf-8?Q?q/3mHqEEc8a41Svn5V6E/naH1MZSwub0FBjykcl7coqZ3?=
X-MS-Exchange-AntiSpam-MessageData-1: 1xtcghyJXw5bDw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 129f7336-36a2-4729-53d2-08df574d79f9
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:10:38.1611 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TJSl3gdv7nrlrKvZYr/PCTRhNDFUa48o0CfREfEsXssbFl6RxZD+aDZnzOfU/Ps136Q6fO1Ngf+UIzUXdey+zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB159464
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

With the switch to the r000 GSP firmware, the GSP_INIT and GSP_SUSPEND
GMC commands replaced the four RPC commands that the r570 boot and
shutdown paths sent (SetSystemInfo, SetRegistry, GetGspStaticInfo and
UnloadingGuestDriver), and the reply to GSP_INIT replaced the init-done
event.

Delete the unused r570 RPC commands module and its firmware payload
wrappers.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands.rs     |   2 -
 drivers/gpu/nova-core/gsp/commands/rpc.rs | 285 ------------------------------
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 252 +-------------------------
 3 files changed, 3 insertions(+), 536 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index df920e3d8322..cf522a90eae4 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -2,8 +2,6 @@
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
 pub(crate) mod gmc;
-#[expect(dead_code)]
-pub(crate) mod rpc;
 
 use core::{
     ffi::FromBytesUntilNulError,
diff --git a/drivers/gpu/nova-core/gsp/commands/rpc.rs b/drivers/gpu/nova-core/gsp/commands/rpc.rs
deleted file mode 100644
index 084214d69f1f..000000000000
--- a/drivers/gpu/nova-core/gsp/commands/rpc.rs
+++ /dev/null
@@ -1,285 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-// SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
-
-use core::{
-    array,
-    convert::Infallible, //
-};
-
-use kernel::{
-    device,
-    pci,
-    prelude::*,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    }, //
-};
-
-use crate::{
-    gpu::Chipset,
-    gsp::{
-        cmdq::{
-            rpc::{
-                CommandToGsp,
-                MessageFromGsp, //
-            },
-            Cmdq,
-            NoReply, //
-        },
-        commands::{
-            GspStaticInfo,
-            PowerStateLevel, //
-        },
-        fw::{
-            self,
-            MsgFunction, //
-        },
-    },
-    sbuffer::SBufferIter,
-    vgpu::VgpuState, //
-};
-
-/// The `GspSetSystemInfo` command.
-pub(crate) struct SetSystemInfo<'a> {
-    pdev: &'a pci::Device<device::Bound>,
-    chipset: Chipset,
-    vgpu_state: VgpuState,
-}
-
-impl<'a> SetSystemInfo<'a> {
-    /// Creates a new `GspSetSystemInfo` command using the parameters of `pdev`.
-    pub(crate) fn new(
-        pdev: &'a pci::Device<device::Bound>,
-        chipset: Chipset,
-        vgpu_state: VgpuState,
-    ) -> Self {
-        Self {
-            pdev,
-            chipset,
-            vgpu_state,
-        }
-    }
-}
-
-impl<'a> CommandToGsp for SetSystemInfo<'a> {
-    const FUNCTION: MsgFunction = MsgFunction::GspSetSystemInfo;
-    type Command = fw::commands::GspSetSystemInfo;
-    type Reply = NoReply;
-    type InitError = Error;
-
-    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
-        Self::Command::init(self.pdev, self.chipset, self.vgpu_state)
-    }
-}
-
-struct RegistryEntry {
-    key: &'static str,
-    value: u32,
-}
-
-/// The `SetRegistry` command.
-pub(crate) struct SetRegistry {
-    entries: KVec<RegistryEntry>,
-}
-
-impl SetRegistry {
-    /// Creates a new `SetRegistry` command, using a set of hardcoded entries.
-    pub(crate) fn new(vgpu_state: VgpuState) -> Result<Self> {
-        let mut entries = KVec::new();
-
-        // RMSecBusResetEnable - enables PCI secondary bus reset
-        entries.push(
-            RegistryEntry {
-                key: "RMSecBusResetEnable",
-                value: 1,
-            },
-            GFP_KERNEL,
-        )?;
-
-        // RMForcePcieConfigSave - forces GSP-RM to preserve PCI configuration registers on
-        // any PCI reset.
-        entries.push(
-            RegistryEntry {
-                key: "RMForcePcieConfigSave",
-                value: 1,
-            },
-            GFP_KERNEL,
-        )?;
-
-        // RMDevidCheckIgnore - allows GSP-RM to boot even if the PCI dev ID is not found
-        // in the internal product name database.
-        entries.push(
-            RegistryEntry {
-                key: "RMDevidCheckIgnore",
-                value: 1,
-            },
-            GFP_KERNEL,
-        )?;
-
-        if matches!(vgpu_state, VgpuState::Enabled { .. }) {
-            // RMSetSriovMode - required when vGPU is enabled.
-            entries.push(
-                RegistryEntry {
-                    key: "RMSetSriovMode",
-                    value: 1,
-                },
-                GFP_KERNEL,
-            )?;
-        }
-
-        Ok(Self { entries })
-    }
-}
-
-impl CommandToGsp for SetRegistry {
-    const FUNCTION: MsgFunction = MsgFunction::SetRegistry;
-    type Command = fw::commands::PackedRegistryTable;
-    type Reply = NoReply;
-    type InitError = Infallible;
-
-    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
-        Self::Command::init(self.entries.len() as u32, self.size() as u32)
-    }
-
-    fn variable_payload_len(&self) -> usize {
-        let mut key_size = 0;
-        for entry in self.entries.iter() {
-            key_size += entry.key.len() + 1; // +1 for NULL terminator
-        }
-        self.entries.len() * size_of::<fw::commands::PackedRegistryEntry>() + key_size
-    }
-
-    fn init_variable_payload(
-        &self,
-        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
-    ) -> Result {
-        let string_data_start_offset = size_of::<Self::Command>()
-            + self.entries.len() * size_of::<fw::commands::PackedRegistryEntry>();
-
-        // Array for string data.
-        let mut string_data = KVec::new();
-
-        for entry in self.entries.iter() {
-            dst.write_all(
-                fw::commands::PackedRegistryEntry::new(
-                    (string_data_start_offset + string_data.len()) as u32,
-                    entry.value,
-                )
-                .as_bytes(),
-            )?;
-
-            let key_bytes = entry.key.as_bytes();
-            string_data.extend_from_slice(key_bytes, GFP_KERNEL)?;
-            string_data.push(0, GFP_KERNEL)?;
-        }
-
-        dst.write_all(string_data.as_slice())
-    }
-}
-
-/// Message type for GSP initialization done notification.
-struct GspInitDone;
-
-// SAFETY: `GspInitDone` is a zero-sized type with no bytes, therefore it
-// trivially has no uninitialized bytes.
-unsafe impl FromBytes for GspInitDone {}
-
-impl MessageFromGsp for GspInitDone {
-    const FUNCTION: MsgFunction = MsgFunction::GspInitDone;
-    type InitError = Infallible;
-    type Message = ();
-
-    fn read(
-        _msg: &Self::Message,
-        _sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
-        Ok(GspInitDone)
-    }
-}
-
-/// Waits for GSP initialization to complete.
-pub(crate) fn wait_gsp_init_done(cmdq: &Cmdq<'_>) -> Result {
-    cmdq.await_rpc_msg::<GspInitDone>().map(|_| ())
-}
-
-/// The `GetGspStaticInfo` command.
-pub(crate) struct GetGspStaticInfo;
-
-impl CommandToGsp for GetGspStaticInfo {
-    const FUNCTION: MsgFunction = MsgFunction::GetGspStaticInfo;
-    type Command = fw::commands::GspStaticConfigInfo;
-    type Reply = GspStaticInfo;
-    type InitError = Infallible;
-
-    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
-        Self::Command::init_zeroed()
-    }
-}
-
-impl MessageFromGsp for GspStaticInfo {
-    const FUNCTION: MsgFunction = MsgFunction::GetGspStaticInfo;
-    type Message = fw::commands::GspStaticConfigInfo;
-    type InitError = Error;
-
-    fn read(
-        msg: &Self::Message,
-        _sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
-        let mut usable_fb_regions = KVec::new();
-        for region in msg.usable_fb_regions() {
-            usable_fb_regions.push(region, GFP_KERNEL)?;
-        }
-        let total_fb_end = msg.total_fb_end().ok_or(EINVAL)?;
-
-        Ok(GspStaticInfo {
-            gpu_name: msg.gpu_name_str(),
-            gpu_short_name: msg.gpu_short_name_str(),
-            gpu_gid: msg.gpu_gid(),
-            bar1_pde_base: msg.bar1_pde_base(),
-            usable_fb_regions,
-            total_fb_end,
-        })
-    }
-}
-
-/// The `UnloadingGuestDriver` command, used to shut down the GSP.
-///
-/// Only used within the `gsp` module.
-pub(crate) struct UnloadingGuestDriver {
-    level: PowerStateLevel,
-}
-
-impl UnloadingGuestDriver {
-    /// Creates a new `UnloadingGuestDriver` command for the given [`PowerStateLevel`].
-    pub(crate) fn new(level: PowerStateLevel) -> Self {
-        Self { level }
-    }
-}
-
-impl CommandToGsp for UnloadingGuestDriver {
-    const FUNCTION: MsgFunction = MsgFunction::UnloadingGuestDriver;
-    type Command = fw::commands::UnloadingGuestDriver;
-    type Reply = UnloadingGuestDriverReply;
-    type InitError = Infallible;
-
-    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
-        fw::commands::UnloadingGuestDriver::new(self.level)
-    }
-}
-
-/// The reply from the GSP to the [`UnloadingGuestDriver`] command.
-pub(crate) struct UnloadingGuestDriverReply;
-
-impl MessageFromGsp for UnloadingGuestDriverReply {
-    const FUNCTION: MsgFunction = MsgFunction::UnloadingGuestDriver;
-    type InitError = Infallible;
-    type Message = ();
-
-    fn read(
-        _msg: &Self::Message,
-        _sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
-        Ok(UnloadingGuestDriverReply)
-    }
-}
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 0b188d5beb01..270ec88f9c9c 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -10,14 +10,9 @@
     alloc::ArrayVec,
     bitfield,
     device,
-    num::casts::IntoSafeCast,
     page,
     pci,
-    prelude::*,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    }, //
+    prelude::*, //
 };
 
 use crate::{
@@ -34,231 +29,13 @@
             Required,
             TruncatingArray, //
         },
-        GSP_PAGE_SIZE, //
     },
     vgpu::VgpuState, //
 };
 
-use super::r570_144 as bindings;
+use super::bindings;
 
-/// Payload of the `GspSetSystemInfo` command.
-#[repr(transparent)]
-pub(crate) struct GspSetSystemInfo {
-    inner: bindings::GspSystemInfo,
-}
-static_assert!(size_of::<GspSetSystemInfo>() < GSP_PAGE_SIZE);
-
-impl GspSetSystemInfo {
-    /// Builds the VF topology passed to GSP-RM as part of the system information.
-    fn build_vf_info(
-        dev: &pci::Device<device::Bound>,
-        vgpu_state: VgpuState,
-    ) -> Result<bindings::GSP_VF_INFO> {
-        let VgpuState::Enabled { total_vfs } = vgpu_state else {
-            return Ok(Zeroable::zeroed());
-        };
-
-        let sriov = dev
-            .config_space_extended()?
-            .find_ext_capability::<pci::ExtSriovRegs>()?
-            .ok_or(ENODEV)?;
-
-        let mut vf_bars = sriov.vf_bars()?;
-        let bar0 = vf_bars.next().ok_or(EINVAL)?;
-        let bar1 = vf_bars.next().ok_or(EINVAL)?;
-        let bar2 = vf_bars.next().ok_or(EINVAL)?;
-
-        Ok(bindings::GSP_VF_INFO {
-            totalVFs: u32::from(total_vfs.get()),
-            firstVFOffset: u32::from(sriov.first_vf_offset()),
-            FirstVFBar0Address: bar0.address,
-            FirstVFBar1Address: bar1.address,
-            FirstVFBar2Address: bar2.address,
-            b64bitBar0: u8::from(bar0.is_64bit),
-            b64bitBar1: u8::from(bar1.is_64bit),
-            b64bitBar2: u8::from(bar2.is_64bit),
-            ..Zeroable::zeroed()
-        })
-    }
-
-    /// Returns an in-place initializer for the `GspSetSystemInfo` command.
-    pub(crate) fn init<'a>(
-        dev: &'a pci::Device<device::Bound>,
-        chipset: Chipset,
-        vgpu_state: VgpuState,
-    ) -> impl Init<Self, Error> + 'a {
-        type InnerGspSystemInfo = bindings::GspSystemInfo;
-        let (pci_config_mirror_base, pci_config_mirror_size) = chipset
-            .pci_config_mirror_range()
-            .map_or((0, 0), |range| (range.start, range.end - range.start));
-        let init_inner = try_init!(InnerGspSystemInfo {
-            gpuPhysAddr: dev.resource_start(0)?,
-            gpuPhysFbAddr: dev.resource_start(1)?,
-            gpuPhysInstAddr: dev.resource_start(3)?,
-            nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
-
-            // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
-            // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
-            maxUserVa: (1 << 47) - 4096,
-            pciConfigMirrorBase: pci_config_mirror_base,
-            pciConfigMirrorSize: pci_config_mirror_size,
-
-            PCIDeviceID: (u32::from(dev.device_id()) << 16) | u32::from(dev.vendor_id().as_raw()),
-            PCISubDeviceID: (u32::from(dev.subsystem_device_id()) << 16)
-                | u32::from(dev.subsystem_vendor_id()),
-            PCIRevisionID: u32::from(dev.revision_id()),
-            bIsPrimary: 0,
-            bPreserveVideoMemoryAllocations: 0,
-            gspVFInfo: Self::build_vf_info(dev, vgpu_state)?,
-            ..Zeroable::init_zeroed()
-        });
-
-        try_init!(GspSetSystemInfo {
-            inner <- init_inner,
-        })
-    }
-}
-
-// SAFETY: These structs don't meet the no-padding requirements of AsBytes but
-//         that is not a problem because they are not used outside the kernel.
-unsafe impl AsBytes for GspSetSystemInfo {}
-
-// SAFETY: These structs don't meet the no-padding requirements of FromBytes but
-//         that is not a problem because they are not used outside the kernel.
-unsafe impl FromBytes for GspSetSystemInfo {}
-
-#[repr(transparent)]
-pub(crate) struct PackedRegistryEntry(bindings::PACKED_REGISTRY_ENTRY);
-
-impl PackedRegistryEntry {
-    pub(crate) fn new(offset: u32, value: u32) -> Self {
-        Self({
-            bindings::PACKED_REGISTRY_ENTRY {
-                nameOffset: offset,
-
-                // We only support DWORD types for now. Support for other types
-                // will come later if required.
-                type_: cv!(bindings::REGISTRY_TABLE_ENTRY_TYPE_DWORD),
-                __bindgen_padding_0: Default::default(),
-                data: value,
-                length: 0,
-            }
-        })
-    }
-}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for PackedRegistryEntry {}
-
-/// Payload of the `SetRegistry` command.
-#[repr(transparent)]
-pub(crate) struct PackedRegistryTable {
-    inner: bindings::PACKED_REGISTRY_TABLE,
-}
-
-impl PackedRegistryTable {
-    pub(crate) fn init(num_entries: u32, size: u32) -> impl Init<Self> {
-        type InnerPackedRegistryTable = bindings::PACKED_REGISTRY_TABLE;
-        let init_inner = init!(InnerPackedRegistryTable {
-            numEntries: num_entries,
-            size,
-            entries: Default::default()
-        });
-
-        init!(PackedRegistryTable { inner <- init_inner })
-    }
-}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for PackedRegistryTable {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for PackedRegistryTable {}
-
-/// Payload of the `GetGspStaticInfo` command and message.
-#[repr(transparent)]
-#[derive(Zeroable)]
-pub(crate) struct GspStaticConfigInfo(bindings::GspStaticConfigInfo_t);
-
-impl GspStaticConfigInfo {
-    /// Returns a bytes array containing the (hopefully) zero-terminated name of this GPU.
-    pub(crate) fn gpu_name_str(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
-        self.0.gpuNameString
-    }
-
-    /// Returns a bytes array containing the (hopefully) zero-terminated short name of this GPU.
-    pub(crate) fn gpu_short_name_str(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
-        self.0.gpuShortNameString
-    }
-
-    /// Returns the 16-byte SHA-1 GPU identifier supplied by GSP-RM.
-    ///
-    /// GSP-RM reports the GID in binary SHA-1 form, which occupies the first 16 bytes of the
-    /// GID info payload.
-    pub(crate) fn gpu_gid(&self) -> [u8; GspStaticInfo::GID_LEN] {
-        let mut gid = [0u8; GspStaticInfo::GID_LEN];
-        gid.copy_from_slice(&self.0.gidInfo.data[..GspStaticInfo::GID_LEN]);
-        gid
-    }
-
-    /// Returns the BAR1 Page Directory Entry base address.
-    ///
-    /// This is the root page table address for BAR1 virtual memory,
-    /// set up by GSP-RM firmware.
-    pub(crate) fn bar1_pde_base(&self) -> u64 {
-        self.0.bar1PdeBase
-    }
-
-    /// Returns an iterator over valid FB regions from GSP firmware data.
-    fn fb_regions(
-        &self,
-    ) -> impl Iterator<Item = &bindings::NV2080_CTRL_CMD_FB_GET_FB_REGION_FB_REGION_INFO> {
-        let fb_info = &self.0.fbRegionInfoParams;
-        fb_info
-            .fbRegion
-            .iter()
-            .take(fb_info.numFBRegions.into_safe_cast())
-            .filter(|reg| reg.limit >= reg.base)
-    }
-
-    /// Iterates over usable FB regions from GSP firmware data.
-    ///
-    /// Each yielded region is a [`Range<u64>`] suitable for driver memory allocation.
-    /// Usable regions are those that satisfy all the following properties:
-    /// - Are not reserved for firmware internal use.
-    /// - Are not protected (hardware-enforced access restrictions).
-    /// - Support compression (can use GPU memory compression for bandwidth).
-    /// - Support ISO (isochronous memory for display requiring guaranteed bandwidth).
-    pub(crate) fn usable_fb_regions(&self) -> impl Iterator<Item = Range<u64>> + '_ {
-        self.fb_regions().filter_map(|reg| {
-            // Filter: not reserved, not protected, supports compression and ISO.
-            if reg.reserved == 0
-                && reg.bProtected == 0
-                && reg.supportCompressed != 0
-                && reg.supportISO != 0
-            {
-                reg.limit.checked_add(1).map(|end| reg.base..end)
-            } else {
-                None
-            }
-        })
-    }
-
-    /// Computes the exclusive end of the FB physical address space.
-    pub(crate) fn total_fb_end(&self) -> Option<u64> {
-        self.fb_regions().map(|reg| reg.limit).max()?.checked_add(1)
-    }
-}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for GspStaticConfigInfo {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for GspStaticConfigInfo {}
-
-/// Power level requested to the [`UnloadingGuestDriver`] command.
+/// Power level that a `GSP_SUSPEND` request names.
 #[derive(Clone, Copy, Debug, PartialEq, Eq)]
 #[repr(u32)]
 #[expect(unused)]
@@ -298,29 +75,6 @@ fn from(level: PowerStateLevel) -> Self {
     }
 }
 
-/// Payload of the `UnloadingGuestDriver` command and message.
-#[repr(transparent)]
-#[derive(Clone, Copy, Debug, Zeroable)]
-pub(crate) struct UnloadingGuestDriver(bindings::rpc_unloading_guest_driver_v1F_07);
-
-impl UnloadingGuestDriver {
-    pub(crate) fn new(level: PowerStateLevel) -> Self {
-        Self(bindings::rpc_unloading_guest_driver_v1F_07 {
-            bInPMTransition: u8::from(level.is_power_transition()),
-            bGc6Entering: 0,
-            newLevel: level as u32,
-            ..Zeroable::zeroed()
-        })
-    }
-}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for UnloadingGuestDriver {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for UnloadingGuestDriver {}
-
 /// The host CPU architecture.
 #[derive(Clone, Copy)]
 enum HostArch {

-- 
2.56.1

