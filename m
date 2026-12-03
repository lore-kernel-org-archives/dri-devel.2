Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD90606BE99
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lCUREbt4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC51011282A;
	Thu,  3 Dec 2026 12:09:58 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5363310E6E7
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:09:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qske8c58w1jaTsXYYlSPA2x/oXY3tt/aZrENxsPMDOHADz5J/v6qPTUW+vOy6wkYcs009gIItCGITLyG0/x9EZcpel/4l8kyCWg8idOejdRgmmSph6L/gMyL7UBlSSydg4Pzsf3F3i5l74E5/lmd9LNoza+xyCQU1kd3HCM8JT3PmwXqSsx3uAIizckPzNWBn55XTVGoRSGoettg+wz28IJiIUD64GkMtc5a8N4xA2RRF60qXHb1RhBhK8sdHZbG6ks6DNK0pdYfFOANGm+lv1lX28Rez4iei+n8QOg/gBCCMS1PV+G0E+MT+H6kvxgxDjtyERghFTqIQjEuaJqGaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XKd2YAcVKOThZe2nYwaUTDTifzbP8cuNCMxat+sUsv0=;
 b=DPweaB4aVNBnB3jBh/06tZlTvSVneXiRjKOH5WnsGBAs0koJSWsAYNDdgkV7HVnHb/hmuDzAkl6gCXTQSB8c/g+WiL2PF28cQuFeq9zmbvyA6R88x7DC3svX1+pM1yVOzN7WgRW0zOFkzKRT5RJIPdTykiOsntm2jZxOmrgjme0x7CMMtjJiCb0EcQ4wetjn/F/FUQ5akY8Kplzbi5fJFXOSQ5++nGs12EerNwrCKxd1abj/T8PsvuIL3s44Cdu9QFP7h0t1qCuicxZYh5X0yorx62PYqc0c8y4snxA3wURmTOQr4zFjQ/xGhg/DSDM+l807vuvhFimM81fPMvDCJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XKd2YAcVKOThZe2nYwaUTDTifzbP8cuNCMxat+sUsv0=;
 b=lCUREbt47aI7MQlSsrjGbZrvmiQeu4jNJ4f5juXipoVLVmSeteT0OKFI+0kOisZ1ppdpgdKnRLNctZ+O7YiIOOla9fa5wEWCTGuNAJ5g4RoW/k1YJhf8RKMBZ3MOVd1QxlT/vSOjvJ578LjhgZryELrF0H8v4l5uW+nO0kuqJFEs/t/rXs/lIDSSB2KzNGp40i2o1CMklvcGWx1ampv+eEQnZqr1Ur47zij7+tWZJpUAJPntA+p+H53D4SMI1LekzwfqeKGN06KaH+OOO6lswfbcsBo/k5EuuKdRLHApiUIJhL3U0lJtkAqx0TJfA9EMxDc2Q0ebwRZLY2iqPfwEGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 12:09:45 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:09:44 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:20 +0900
Subject: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in GSP_INIT
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0320.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::16) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: f4d53070-21d9-4de4-1ba5-08df5136511a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|7416014|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261022113327099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: h7c7xv5kaBzxTPZfZMeOhFVOFeW2XvfJh8D/0ZIwEFHpzHomX8slmfBrnXIzAFubDzO2vdrrB7HBzYx73LgzKhLAsc3ptwhJZXSJEdu6c939vjLD/ocm3hPkLsQWzXZWPbGnsG/WE624jQX2G22bayYtY5T9I1rej11eD8bHoWObQptBH49tR3avi4vsc6MgOPo0dbtvHFjlDhmLHCtodd8Yfwwo5PUbLeD3++TNzRDWirvMPepjwh9Zfc2yn5iySZJZntUy+kadoWSMLZjvxsE6urQysXP6/AalK4JSinUN43u2iTRgqGNDxKalyzyZDU6AQv2SOhln67JfppfHeEJAky7n6vFDKFtc+hlXEcmaazHMrcpAfQ3TGdJkPZLZjqhZD6JYpkxua8RDbS/ban6EEeHs0Hl/m0XDIRGy4cdZyNPQ9dq3gvfDTQbl1lq0zS1mix0IE+nCMoHxKcd804RBAv6XM33Ls9LTzfrvi0tmHNhl3vQB9d9i+2b/xLJenIndhezNsl2/8wtHOhJEkrFPp/RrPa29crm0raUfxVzZrRrQYBjPna5xTqOKnfzptktKyBbNPwh5W9zGv94s/tq8+zsvvtbfpz0xZuElOazk3+C/yaB+7yNevdXSzH5x6JHBBCas/qU/C6hUvFu/j5NtuLEDTooZAsCuDNJeLfDsO3P0FnV8ZNWe1h/qWaC29F92e0/Aaft69A8/PEMuvA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261022113327099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a09uZWZld1BRUUhLSUEwa0VkNjQ0QjlCQzJ4djl5N1U1QjZpM0RMd1hPeU9J?=
 =?utf-8?B?VHlVZmdRNXFkbDJNZVh6Rzh3NjVYUWl5ek02ZnhJZWhSeGdIMTBKZyt0WEts?=
 =?utf-8?B?dTZrb0xvc2VBMVhWajlXQVB6dTB6M2QwdXpWbngySHo3b3hLVmtKcUc2THRp?=
 =?utf-8?B?K1BQYmhiMGFLQUp2SDA3cFUwNzM5eXgrdEVhYVNPRmg1N3ppSkVQazlabDhh?=
 =?utf-8?B?UVdxcnRLaU5rZzdKOUp2Q3lCK3JBSFlXVlBvT3creU1UQjNwUHJPSldrVEdv?=
 =?utf-8?B?UmtYcnoxZTdUWXhScjUzekg4T2c1aytzcG80SUFUNkR3RDRLN29Zam5ISHNn?=
 =?utf-8?B?Vkkwa3hPWjFiOExWYjVwRll4ZkZkdElNNDhnbjg4S0N1UjlyVmZid2FHZVNp?=
 =?utf-8?B?ejVNUVk3UUs1VkZTYVJoTFJMdEl0bGZTbDBEQ05mU0ltdWl1cVE5UkJCUHFw?=
 =?utf-8?B?V2lhNzd3QU81NW1FNHVsaFpiZHk1VlRiVXBIMStuTkRGM0o3ejRpT2R4S04y?=
 =?utf-8?B?ZmtMUWJjRDBpdkYyV0ZhTmx5VUVpVVNDeDEwdkNJVGtHQ09TTXJsM20zYWpZ?=
 =?utf-8?B?ZVhsN0hPd3k5bEYvUEVOU1BRWVhzUldLVHNpQnc0QVFna3ZvOVl2R0lDMWVF?=
 =?utf-8?B?V2JLcUU1cmM2M1VzS1lkS0ZHR2xWQUk0bGdHYnk3T21DWXVYMGJ6ZVFaSmlJ?=
 =?utf-8?B?QWMrcTNIZVZDMXpiNDdZejhLc0YvNHNkTk5zSWNvNW95cXdVaS9Ia1MxYU1j?=
 =?utf-8?B?cDdtaWl5TnFJZ0J6WEIwMlB6WWY2Q3A0ODZCNTJJYWJlYndwYVlWd00wZDBw?=
 =?utf-8?B?K1lBVW1YK2NKTjlXMkZTemVOU0JIL1AvTnVOZWM4dXkrbTQraldad0tHK0pW?=
 =?utf-8?B?a3lidmZmRGR3SEpLYjRTMUJtOGxGV3FhQmVqblovSmExc1dzaERSVitTdFdR?=
 =?utf-8?B?em1zZHdHYWVnV0pJMVIvMllrN2ZtalU5S253RmFyVWRkUXM0NUU4L0RZZzhE?=
 =?utf-8?B?aWJvdkxHL3BOc2dtcW01ME5EamVBSWt6V2N2ZyswWHUwcjRMSVFqZzNKemw3?=
 =?utf-8?B?TTdXVXF1QTFtTGtHdGRaMDdGYWdiWEg0N1AwVnhpb3JEcmxpWTNSVTZsbVNa?=
 =?utf-8?B?RTYzSDJYaThWZHlwK1dKVEcwVlpvTm5oSitlS0hIMUR6UHAzU3kzaWlkdU1D?=
 =?utf-8?B?enU4ZnZkc0tSRHU1b3o5SkVGZlpiRytYSWFwRmQwTWZIM1hPbzdoaSs1amZp?=
 =?utf-8?B?UGcyeVo3QWNBbHJOZHdSNkZYSkxlN1NxVUtDNUVkaitObWpuNFRQQ0lxdmRh?=
 =?utf-8?B?clFUUnJuZUJVSC82MXRZVkFNbmJxUGd5RVdIUmEyTVM4QitVRExqNmZsbmxK?=
 =?utf-8?B?cmVSQXM3RlZKTVdOSVlTQUJCMUw0MmVSOGU1WjZ2d1dLcHRCVXlCZWNnZlVk?=
 =?utf-8?B?a1pCb0w1Nmk2T2MwOWZtdDcwM0E4dWNWL1Q0TXBGcGhZbUhYYXgrQWdtYnJz?=
 =?utf-8?B?bXVJdjVCUXBlZ014bk5zVjlObVRTcU5QY1F0TjFCV1RDNlMwcTRVOVJhODJR?=
 =?utf-8?B?elRLOWxYSGI2VmFZNDBMbXArUU9vbDJwSTI3TlZyMlN4Y2ZtemExZStEYWVp?=
 =?utf-8?B?RWVxMFVyN01aNk1aeUNydlBHcDRWOGlHdzFncVRZbnVQMHE2TnkwcW9DUmNE?=
 =?utf-8?B?bUNtTEM5VkVBZFlqdHo4Y2pyZ2Y4a2VKbWxWUEJ0NGwxVitBWG43Yk5FRmFG?=
 =?utf-8?B?V3FuUUNFd3ZFUlBISGNSSXFHNTQxL1ZHb3BRMzYzV1RtUms0UHpwTmpsVUd0?=
 =?utf-8?B?bzd4THpONUFCc0l5SFJYNVlSNURpNndwbWxIdzFyajlVWmM3RG9jL0FpYTV5?=
 =?utf-8?B?K3Exck9FNTA4dGExdUl1WndOcVlpYzFPeTdrejkvamtqUUNqRW1XeVNxQk5R?=
 =?utf-8?B?MHNCeXBFengrTEwzZGg4dDdrTElSY2ZHdmJqNmkrQk9QTHN4eC9NMGJEWHNh?=
 =?utf-8?B?VEdsOCs3TVQ0OXFqQ2JCR0RGRnM3M0VaYmx2eDRoV25CMUdTZGlqdGRLZkYr?=
 =?utf-8?B?cnlJK2pPOVZ6S2U3MmhIUzU5KzJmeXVYQno2QjR0L0hMQitvQWV6R2tITzFG?=
 =?utf-8?B?UWc5UjZCZTJ6YXgrY1ZGeTF5SFVJWEtWKzIzOXZBblcxcE1ZeEJ0Q2EyeU1U?=
 =?utf-8?B?U2Q1bnhUSG1VeXF5ejBRRGZ3UHdCUEdqdG5BbSs4bzNKbUltcld5c0VZWng3?=
 =?utf-8?B?VzFhOU1ZamsrV05UenhwajRGSjk1STBrUHJCRmR3WjU3and5dlBkMHUyV1Uw?=
 =?utf-8?B?M045eVlQb3lnY1F0NkRORlhXYndiYzNhSzRQczVKUjNBVGpPNEo3L2hFQTZl?=
 =?utf-8?Q?Xf5xCCTIWpucv8rlTKPQFh/CE4IhyZ4QCLqgk3PibAmSY?=
X-MS-Exchange-AntiSpam-MessageData-1: wfJ/tbtqVTHwhg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4d53070-21d9-4de4-1ba5-08df5136511a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:09:44.3589 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XPpsInI2iycZnSxMo1gHWFykj1srhvP0tCjJjUJoRGfFTfyk6xdDR+iM4xtvOMrHxtOutOS+OkAoWTL8jSjhnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8984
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

From: Zhi Wang <zhiw@nvidia.com>

GSP firmware requires the VF BAR layout to route interrupts and doorbell
events to individual virtual functions.

When vGPU mode is enabled, read the VF topology from the typed PCI
SR-IOV extended capability and populate the existing NVKV VF information
schema in GSP_INIT.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
[acourbot: also add `RMSetSriovMode` regkey here.]
[acourbot: avoid double-match of `VgpuState`.]
[acourbot: use `bitfield!` for `VfInfo::flags`.]
[acourbot: document more returned errors.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 13 +++++--
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 65 ++++++++++++++++++++++++++++---
 2 files changed, 70 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index f74ada78f7ac..f0a0a6798d6b 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -37,6 +37,7 @@
         },
     },
     sbuffer::SBufferIter,
+    vgpu::VgpuState, //
 };
 
 /// The `GSP_INIT` command, which carries the system information and registry keys to GSP-RM.
@@ -52,10 +53,16 @@ impl GspInit {
     ///
     /// # Errors
     ///
-    /// - `ENOMEM` if the request or the encoder buffer cannot be allocated.
-    pub(crate) fn new(pdev: &pci::Device<device::Bound>, chipset: Chipset) -> Result<Self> {
+    /// - `ENOMEM` if the encoder buffer cannot be allocated.
+    ///
+    /// Errors from [`GspInitRequest::new`] are propagated as-is.
+    pub(crate) fn new(
+        pdev: &pci::Device<device::Bound>,
+        chipset: Chipset,
+        vgpu_state: VgpuState,
+    ) -> Result<Self> {
         let mut encoder = Encoder::new();
-        GspInitRequest::new(pdev, chipset)?.encode(&mut encoder)?;
+        GspInitRequest::new(pdev, chipset, vgpu_state)?.encode(&mut encoder)?;
 
         Ok(Self {
             payload: encoder.finish(),
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index c7f544775ce9..791a336bce16 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -1,7 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use core::ops::Range;
+use core::{
+    num::NonZero,
+    ops::Range, //
+};
 
 use kernel::{
     alloc::ArrayVec,
@@ -379,12 +382,24 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+bitfield! {
+    /// SR-IOV virtual function BAR capability flags.
+    struct VfFlags(u64) {
+        /// VF BAR0 uses 64-bit addressing.
+        0:0 bar0_is_64bit => bool;
+        /// VF BAR1 uses 64-bit addressing.
+        1:1 bar1_is_64bit => bool;
+        /// VF BAR2 uses 64-bit addressing.
+        2:2 bar2_is_64bit => bool;
+    }
+}
+
 nvkv_encode! {
     /// SR-IOV virtual function information.
     struct VfInfo {
         total_vfs: Key<u32, 0x0080>,
         first_vf_offset: Key<u32, 0x0081>,
-        flags: Key<u64, 0x1003>,
+        flags: Key<VfFlags, 0x1003, u64>,
         first_bar0_address: Key<u64, 0x1050>,
         first_bar1_address: Key<u64, 0x1051>,
         first_bar2_address: Key<u64, 0x1052>,
@@ -445,18 +460,58 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
 ];
 
 impl GspInitRequest {
+    fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> Result<VfInfo> {
+        let sriov = dev
+            .config_space_extended()?
+            .find_ext_capability::<pci::ExtSriovRegs>()?
+            .ok_or(ENODEV)?;
+
+        let mut vf_bars = sriov.vf_bars()?;
+        let bar0 = vf_bars.next().ok_or(EINVAL)?;
+        let bar1 = vf_bars.next().ok_or(EINVAL)?;
+        let bar2 = vf_bars.next().ok_or(EINVAL)?;
+        let flags = VfFlags::zeroed()
+            .with_bar0_is_64bit(bar0.is_64bit)
+            .with_bar1_is_64bit(bar1.is_64bit)
+            .with_bar2_is_64bit(bar2.is_64bit);
+
+        Ok(VfInfo {
+            total_vfs: u32::from(total_vfs.get()).into(),
+            first_vf_offset: u32::from(sriov.first_vf_offset()).into(),
+            flags: flags.into(),
+            first_bar0_address: bar0.address.into(),
+            first_bar1_address: bar1.address.into(),
+            first_bar2_address: bar2.address.into(),
+        })
+    }
+
     /// Creates the request for `dev`.
     ///
-    /// The registry keys are [`REGISTRY_ENTRIES`].
+    /// The registry keys are [`REGISTRY_ENTRIES`], plus `RMSetSriovMode` when `vgpu_state` reports
+    /// that vGPU is enabled.
     ///
     /// # Errors
     ///
     /// - `ENOMEM` if the registry list cannot be allocated.
-    pub(crate) fn new(dev: &pci::Device<device::Bound>, chipset: Chipset) -> Result<Self> {
+    /// - `ENODEV` if vGPU is enabled and the PCI SR-IOV capability is missing.
+    /// - `EINVAL` if vGPU is enabled and the extended configuration space, SR-IOV capability, or
+    ///   VF BAR layout is invalid.
+    pub(crate) fn new(
+        dev: &pci::Device<device::Bound>,
+        chipset: Chipset,
+        vgpu_state: VgpuState,
+    ) -> Result<Self> {
         let mut regkeys = KVVec::new();
         for entry in REGISTRY_ENTRIES {
             regkeys.push(entry, GFP_KERNEL)?;
         }
+        let vf_info = match vgpu_state {
+            VgpuState::Enabled { total_vfs } => {
+                regkeys.push(RegKey::new(c"RMSetSriovMode", 1), GFP_KERNEL)?;
+                Some(Self::build_vf_info(dev, total_vfs)?)
+            }
+            VgpuState::Disabled => None,
+        };
 
         let mirror = chipset.pci_config_mirror_range();
         let device_id = (u32::from(dev.device_id()) << 16) | u32::from(dev.vendor_id().as_raw());
@@ -472,7 +527,7 @@ pub(crate) fn new(dev: &pci::Device<device::Bound>, chipset: Chipset) -> Result<
             host_arch: HostArch::host().into(),
             bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
             regkeys,
-            vf_info: None,
+            vf_info,
         })
     }
 }

-- 
2.56.1

