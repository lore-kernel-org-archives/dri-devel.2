Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A93B606A693
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Io1Xdix1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C804710EA51;
	Thu, 17 Dec 2026 08:34:48 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9314B10E9A4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:34:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rhs+Uwumevu35wZYrZ1JKUZnt6uMxonJ1ddgAIDkjugU0sdueFCNlg2ZV9AMKtykqGNTO2QlmqKVTh7PA8RPwkn7AWVhC8BEZL2Ufycw/xG6+203l+L2DYSlJED2jG9BInD5DE2O+Dmqju4UuJxlF3+h8js5tTiWi5kwxiXvFfyR+pC41ZRpHc9XiBG1doqfr5NGEAxj0+qWF9b1VLBvuIslUD4LKB+GSCd/cp9gQViXMb/PIeOjJUSRvPHPyG5+FOn/J19jUkn/H2Pi8wL56L7V5s3WGyWhbp52wFrXyLsROJmjFHR7GURaFKRHB+3FJx8i/XnKaNoDAeYZZS9wdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2hTlX6g+jz0pzCbM4QswNkLTgmJHc8yhUWnxQanboGo=;
 b=y/6cMlox4KFQXtwyvuQ1KY/yU5hEjp6pyhHJWnqIHbE6qvMHpEtlDktidI5kzwOhVgBahFClnrTznqYY/tc901SZSjsBOD/WpKplJbZDA4AGn68TjLI/lKftp20Pf7qylhJNa4Jqu8CrMdv7CSH6x3I+gclJP6PDdmKS9QUkclP1UuNQGR7FELQ/4mYMOv6IS+pGaoufCzHqWsCvyurvEJW8W0ul85pNbCYk9S+MYnlTR7aF6Fgh8/ypTqZGSRtB3KYKFR3HwrxR+5cyuMKe5ZWW5HfMHsoh1/fkkql8Ox2oM7QjZOEKPBoAQ827Es8TkCGbgsAoFS0JBxt4BOOauA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2hTlX6g+jz0pzCbM4QswNkLTgmJHc8yhUWnxQanboGo=;
 b=Io1Xdix1/4FNFEX9vu8X7VLBggwOU/kxCVeuIEbxtmtOe+YED7UIp+jn8TKOUk+FSTHQV2siurz1YhghqFP6g/SN1IjcDIV+XCfGg8R87S6FU23OXa4Vfdp3dRyldBdpDOgvR8EuDgadBxNiNPqyWKsW5pyzrtTfXRWLj10AI9pNfXdnDO/L+twQF8EFQ17bL9Z7M9t8KIQLl8Z1hUUZ68hpQmr0pJ0vPQhsqnri1tJzCL+4lF6XNgH86UYJ2yrAN6Zs5/pG8+6jWYORd7IuQAjTQ4lIGXXgGQXK4inj4YM53NAOp9kYGr4B7k9pNH2WKfeid1CGjSQYgbDuhVVEPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8234.namprd12.prod.outlook.com (2603:10b6:610:125::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:34:33 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:34:33 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v4 00/18] gpu: nova-core: switch to the r000 GSP firmware
Date: Thu, 17 Dec 2026 17:34:26 +0900
Message-Id: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XNTQrCMBCG4atI1kby08bWlfcQF81kakewlaRGp
 fTuphVB7SbwwTxvBhbQEwa2Ww3MY6RAXZtGtl4xaKr2hJxc2kwJZWR6uM24F0LwcKceGg4laHC
 myK0oWUJXjzU95uDh+N7hZs8I/VSZLhoKfeef849RTnefuP6PR8kFtzIzGsG4CtW+jeSo2kB3Y
 VM9qi8v5cKr5IUtTOnAYo2w8Prbm4XXyRup662tcwRR/PhxHF/c4dtVPwEAAA==
X-Change-ID: 20261202-b4-r000-switch-c9c3cd685b09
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
X-ClientProxiedBy: TY4PR01CA0089.jpnprd01.prod.outlook.com
 (2603:1096:405:37d::16) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8234:EE_
X-MS-Office365-Filtering-Correlation-Id: f73ee890-e17c-4898-7281-08df5c18931f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|7416014|10070799003|11063799006|6133799003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|3023799007|261021121427099003|261021123027099003|921020|18002099003|56012099006|261102123227099003|261009223027099003|261028144727099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info: tYi6BoHrJLovAm9ornjalhpGevJlpJKHmFp2qpTeOjqFbiBbLOAoAYnVQgGIwdQxBJSLVwI4ZzI3nkc2hsE2DAWB5i4es0dex+OnuP281kD+x2HIc2eGK42a9lmEvuzOsj0Ui+bpkBu02gedtfAP4i4Q/3xIKfSwNKLXjmZBjrOj3WDFSMQ+RaZ1+RwiAlu7VQsmgQsi4cczSV1FVu5J6P30w/I2PSFAOTC0iKsdD7zGrYTRXiMoeUtFJ/EB397SJYwibQMN12kr/igB6MhKyuAd63AcOk1S69tkmciCSJzDtvxu/4JzlF3nqqk84K9CaPLc0bHhZneGIVT3Jech82mDcpf+kXd9gpPdqz8HC7v2U2u8Icf52BLLXpmDFktLRb6wN6pHQLcPlIOd3AQibEX7GgYNS0VHKeW4+ahXmxOp1IsSfq2FpLB24VxjLxF7GRLqlHOq1sgqHep4M0ZZd2dRlnbKInsk0ffNlHmm+IqeEgM03JmY75N1Uq5VxU0lKuVlJE7Uhr3TtUhgtLQt5pMlUrO5jfiHU0oOmZAoAehbUdqpMl5DXsCmO0BGI/oC0h3StV3qTLZ1Wn4Z7jOMThEcasCNNXcYflmaaEAq4MnVkyvdL+MtMhiRM6rx+VfO87FPWGJUxp5usht0aqo3F9HfAQEtIVibjFxp2SlNFSE6tWDs+KOS92NuuSBWi9jz/9hD7H4XABU8I/WzpfWhPA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10070799003)(11063799006)(6133799003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(3023799007)(261021121427099003)(261021123027099003)(921020)(18002099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(261102130727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wm94KzdnTWRoTFpXdk1ZM0pRSTdvUC9UdCtmOFNSUFhDajVqVFNxNVZsWkZC?=
 =?utf-8?B?RTVhMnVaMHR4T3hFdytpdnVOUE1peTNLSXRRMHE0QnN2WEVDMUlGcUxRRWM0?=
 =?utf-8?B?aHIzQU5iVlZUL2tWbWFyL3NxRzZVNzJoRVowdUhSNDdvZ3VFOTRmbFRzSUgr?=
 =?utf-8?B?QnRldVNyWUlXTzZyYVJLYm5oQm9iM245eG8xeTNFZkc4UTJFZHc0MWZNaXJl?=
 =?utf-8?B?SWN0Y1Q0YW9qNE00KzcwNDZCeEdncnY2OTZ6cXl4aHZIMjZOQTFOYUFnT2dO?=
 =?utf-8?B?ck9JZVBVTG5ZQnN0NDQ3S0U5VEJ6ZTV0emh5ZG50MjVCeWhzNm4wbFVqSXRY?=
 =?utf-8?B?cnY5VUdyK0RpWDRkckpTNlppTDRiQWtsRVcrWGxlbnBRZlo0K090K251M0p4?=
 =?utf-8?B?OUNJT0xSRTUvU2NnVUlEU0h1M1lXRU4rWW95UFVvTUtqWkhmVk5YRHhEbWFZ?=
 =?utf-8?B?V2N6NlJVN3JSa0Z1L1JDb0h5aUVIUGszLzhFMGFPTUdCaS8xZVBYLzFldE1a?=
 =?utf-8?B?bE9URE1qWHNNWVB4SFg4SFlTSFYyaGcyNVZrSW0zdnB1MXBRM1p3bnYzbUNy?=
 =?utf-8?B?ODlpZi9oM2x2SURkUkdGbHpvMC9NVXNmd1d0MUg4blNmZElVOGhCNmc5NDBm?=
 =?utf-8?B?cXR3a0FnREFwYitzRTUvODRXQWtoSzlhQ3BDeUZmOXVzOEp2cG9FTlNzeS91?=
 =?utf-8?B?Wi95dmVPN2w4MTcrK0dWbU5adU95bkdBWFVyekNWU0loMDlvdld6QkZWZStX?=
 =?utf-8?B?REtpTkt5T0NMMThPT2xHVzNoTElBc3hjNDk3N2RTalhqSXhMVWpMaTBtVytT?=
 =?utf-8?B?aTllR0gycmt3dXlTSk0xZHZYTjhtU1BESjM0bWp2QXFqT0orY2czM0ZabVJF?=
 =?utf-8?B?U21RQVlyYUEwZ012WTJUK2gzamg4ZFlnM2tEdDVXMitpYkR6SFYzWndtc1JQ?=
 =?utf-8?B?SHQ0TDROL2JSZXFWK04yc0Q1RDBRdzZCUHAwN0p1U3lyTnVpRXZvVUNpOS9Y?=
 =?utf-8?B?Vlp6YnE2dU5QYThGc2tQaGVGcTlnTmt3c0dQWVYzMXF4TE03enFZcjJ0QjhL?=
 =?utf-8?B?NThVY2dhNmcyZ3hrdlBZbXpqd2VPZzR4RjY4YkZreDVUQzRYOHQ5VTI2a0ZG?=
 =?utf-8?B?akZMZjlnUms3d01FeTFwS21ReGdqVGF1V0pTUjlTRHVEZ2I3M1hvUFk4NWhM?=
 =?utf-8?B?OTVPQ1dBQlRSak9Za0xacXpHd01RR2lwUEVjdHdad1Raemw2VTNOdzh6NXRO?=
 =?utf-8?B?TSs0d2N0V2tubFUrWEdpTVBRTHgvRHRsVHEwRzVtTG03RnI4YXQ2Q1hqcTFw?=
 =?utf-8?B?UlMyc3czNGwybHNQdUNxdlZWSmlHSGxVaHUxNHYrQTF4Ym02U2RaTHVRV01L?=
 =?utf-8?B?cGJsWmpHZldIUTZhN1BiNlVncjNtcnMxUDBHTzN1Q2pFeE0ra00yNTFhcUQr?=
 =?utf-8?B?MVY5eGlId2k2SWZxWUY2Q1U2aXVNSHJrSEVhd2gzUGJOYjMyczJvYU9MQk9D?=
 =?utf-8?B?Mndyc0Nhd3JxRFJtUlBoN1ZXeGxWNkpXUXBGK3MvTjY0VDZBNTRONHZpckdC?=
 =?utf-8?B?aHlKOWMxNDJBeWdQa1NaOHlhaGRCektpK3l4aytOU2lVZEYzSDZ1YXNaaW1S?=
 =?utf-8?B?ZEsrVGNUSklhWS84Q3AwcW1VTU9SYVhxa2p5VENtQ2RXbUE0MjIrM1ozUUNX?=
 =?utf-8?B?Y3dSQTZDTVl0VmVXbDJzTk41b0V6LzlIbWVaeUtRUlg4a09wRTJPNlo5eGRY?=
 =?utf-8?B?MTQwV25jTjNZVUJzMlpJNHFGbi9MYlYwVG5LS1p3QlA2UjRTVWtXNzFkT3dh?=
 =?utf-8?B?K2g1VkpaTXN4Wm04ckFWN09UZzZKNHA4VHV0Z0hyMEppbGY1RmtwQ1NxaFlQ?=
 =?utf-8?B?ZjZSUHJSOGNvSzhURy9DLzI1L0gvRTIyS2h2TFRYMkszS0ZPelBkS0FRNjF6?=
 =?utf-8?B?dm83d2w4MGIwd2pDLzFyd2FEZVBrczU4S0ZYTDBGZ1Z3NVNWMFEyYlU1Vlgy?=
 =?utf-8?B?RFY3V1RBMS93cnY3VndYZitIaEpBK0MvL2srMFduem0wamxiMnlOZzQxV1Br?=
 =?utf-8?B?ZW9hNkRhcmNVcWNPUjcrV3BIaFNsdXNkVGFCL2ZMSlBpSC9LckpGSjZEd3Y4?=
 =?utf-8?B?MkNiazRudzFycXJvQU83UytEL3RUcEczMmdLNFJPZktLa3FuM2cwNlBQcDZa?=
 =?utf-8?B?OGVmbVBPRDMxSC9XK1hiQVVPZnkxbk1pVWtTZkdqcE9CODZ5OFlIWWFMR1JD?=
 =?utf-8?B?REEvdmdhbm5QOVphZzBSZEh0TnBZUWx3dDZqR3RseXhrekhVRGppYStwV3BU?=
 =?utf-8?B?N1VmM2YrYUVkNzF4ajBydG96T3NRZFYrcmY4Mm9HYTZhZ0tlcjRMMCtCZjZu?=
 =?utf-8?Q?QpGtRAKvOJP26pACoqB/HR8Wai3oGuxktDx47bxcXXiAP?=
X-MS-Exchange-AntiSpam-MessageData-1: UEORyJI3P3qFbQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f73ee890-e17c-4898-7281-08df5c18931f
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:34:32.8786 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TvRUdeIREVhwsGRBRuoEOay+4jj7Fn0NndkIabruSsSEWm27vhRNV6X6Qk4qUH2RtFpzRnU2NedqNE+GsVhqMw==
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

This series completes the work started in John's r000 series [1] and
switches nova-core from the r570 GSP firmware to the ABI-stable r000
firmware interface (used by OpenRM 6xx and later).

Because the driver boots a single firmware format, the incompatible
parts of the protocol (queue pointers in BAR0 registers, MCTP/NVDM
element headers, GSP_INIT/GSP_SUSPEND GMC commands, load-and-execute
events, ucodes and state monitor buffers) must switch together. To keep
that switch commit as small and reviewable as possible, everything that
can either run on r570 or be compiled ahead of time is landed first, and
the removal of r570-only code is performed in follow-up patches:

- Patch 1 is Eliot's fix for the PCI resource indices of the GPU BARs
  [2], which GSP_INIT needs to report the correct BAR addresses.
- Patches 2-9 add the remaining r000 building blocks (GSP_INIT with
  SR-IOV VF info, GSP_SUSPEND, and the ucodes loader).
- Patches 10-14 perform the parts of the switch that can be done
  non-atomically while remaining compatible with r570.
- Patch 15 performs the atomic switch to the r000 GSP firmware.
- Patches 16-18 delete the now-unused r570 code (GSP sequencer, r570 RPC
  commands, and r570 bindings).

The tree right before patch 15 has been tested to boot on r570, and
patch 15 onwards has been tested to boot on r615 across Turing, Ampere,
and Blackwell.

Based on drm-rust-next.

[1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com
[2] https://lore.kernel.org/20261214-b4-r000-preqs-v1-1-0083b9985784@nvidia.com

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Changes in v4:
- Improve readability of comments. (Eliot)
- Document errors propagated by GspInit::new. (Sashiko)
- Allow dead_code on TU102's post_boot. (Eliot)
- Check that driver write area hasn't shrunk after poll loop. (Sashiko)
- Link to v3: https://patch.msgid.link/20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com

Changes in v3:
- Include patch resolving the PCI resource index of all GPU BARs. (Eliot)
- Use `allow` instead of `expect` for rustc 1.85. (Eliot)
- Add TODO to use TASK_SIZE_MAX or TASK_SIZE_64. (Eliot)
- Guarantee NUL termination on returned GPU name. (Eliot)
- Use GpuBar to compute the correct resource indices. (Eliot)
- Log drain errors during GSP shutdown. (Eliot)
- Check element_len against the cmdq readable area length. (Sashiko)
- Fix build breakage in the GSP sequencer removal patch.
- Make Falcon::dma_reset and Falcon::wait_till_halted private. (Eliot)
- Rebase onto latest drm-rust-next.
- Link to v2: https://patch.msgid.link/20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com

Changes in v2:
- Also use Self::new in Default implementation of Key. (Eliot)
- Use zerocopy::IntoBytes for GspInit payload. (Eliot)
- Use GMC_MAX_PAYLOAD_SIZE for GspInit::MAX_REPLY_SIZE. (Eliot)
- Use bitfield for PCI device and subdevice IDs. (Eliot)
- Send GPU BAR physical addresses and max user VA in GspInitRequest. (Eliot)
- Send host OS type, page size, and sys timer offset in GspInitRequest. (Eliot)
- Add SBufferIter::len and flush_into_kvvec, and use it in GspStaticInfo::read. (Eliot)
- Include patch setting GPU timeout defaults in GSP_INIT. (Eliot)
- Import GspSuspendFlags directly. (Eliot)
- Move the FSP alignment comment update to the r000 switch patch.
- Update obsolete comment. (Eliot)
- Make resume_gsp_rm private after deleting sequencer. (Eliot)
- Keep waiting for GSP suspend even if cmdq drain fails. (Sashiko)
- Use mb(Full) instead of dma_mb(Full) for BAR0 MMIO ordering. (Sashiko)
- Link to v1: https://patch.msgid.link/20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com

---
Alexandre Courbot (4):
      gpu: nova-core: gsp: nvkv: add const constructor for Key
      gpu: nova-core: sbuffer: add len and flush_into_kvvec
      gpu: nova-core: gsp: re-export PowerStateLevel from gsp::commands
      gpu: nova-core: gsp: zero-initialize FMC boot parameter structs

Alok Kumar (1):
      gpu: nova-core: send GPU timeout defaults in GSP_INIT

Eliot Courtney (1):
      gpu: nova-core: resolve PCI resource index for all GPU BARs

John Hubbard (11):
      gpu: nova-core: gsp: add the GSP_INIT command and its reply
      gpu: nova-core: gsp: add the GSP_SUSPEND request
      gpu: nova-core: firmware: add the ucodes firmware loader
      gpu: nova-core: gsp: define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
      gpu: nova-core: fb: increase Blackwell reserved memory sizes for r000
      gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend
      gpu: nova-core: firmware: add r000 GSP bindings
      gpu: nova-core: switch to the r000 GSP firmware
      gpu: nova-core: gsp: delete the GSP sequencer
      gpu: nova-core: gsp: delete the r570 RPC commands
      gpu: nova-core: firmware: delete the r570 bindings

Zhi Wang (1):
      gpu: nova-core: gsp: populate VF information in GSP_INIT

 Documentation/gpu/nova/core/falcon.rst             |    2 +-
 Documentation/gpu/nova/core/interrupts.rst         |   30 +-
 drivers/gpu/nova-core/api.rs                       |    2 +-
 drivers/gpu/nova-core/driver.rs                    |   66 +-
 drivers/gpu/nova-core/falcon.rs                    |    4 +-
 drivers/gpu/nova-core/fb/hal/gb100.rs              |   23 +-
 drivers/gpu/nova-core/fb/hal/gb202.rs              |    4 +-
 drivers/gpu/nova-core/firmware.rs                  |    6 +-
 drivers/gpu/nova-core/firmware/ucodes.rs           |   65 ++
 drivers/gpu/nova-core/fsp.rs                       |    3 +-
 drivers/gpu/nova-core/gpu.rs                       |    4 +-
 drivers/gpu/nova-core/gsp.rs                       |   11 +-
 drivers/gpu/nova-core/gsp/boot.rs                  |   90 +-
 drivers/gpu/nova-core/gsp/cmdq.rs                  |  385 +++----
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs              |   26 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs              |   42 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs |   10 +-
 drivers/gpu/nova-core/gsp/commands.rs              |    7 +-
 drivers/gpu/nova-core/gsp/commands/gmc.rs          |  171 ++++
 drivers/gpu/nova-core/gsp/commands/rpc.rs          |  284 ------
 drivers/gpu/nova-core/gsp/fw.rs                    |  530 ++--------
 drivers/gpu/nova-core/gsp/fw/commands.rs           |  550 +++++-----
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs   |  385 +++++++
 drivers/gpu/nova-core/gsp/fw/r570_144.rs           |   31 -
 drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs  | 1060 --------------------
 drivers/gpu/nova-core/gsp/hal.rs                   |   13 -
 drivers/gpu/nova-core/gsp/hal/tu102.rs             |   12 -
 drivers/gpu/nova-core/gsp/load_exec.rs             |    3 +-
 drivers/gpu/nova-core/gsp/nvkv.rs                  |   11 +-
 drivers/gpu/nova-core/gsp/sequencer.rs             |  353 -------
 drivers/gpu/nova-core/sbuffer.rs                   |   36 +-
 drivers/gpu/nova-core/timer.rs                     |    1 -
 32 files changed, 1457 insertions(+), 2763 deletions(-)
---
base-commit: 82eec08ca036053c2d28562a47a2dd51fa8d0720
change-id: 20261202-b4-r000-switch-c9c3cd685b09

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

