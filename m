Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B32606A6A6
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZcLXy4H4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCA7F10ED2E;
	Wed, 16 Dec 2026 02:29:02 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A05810E24C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:28:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fR/FDK0+c3HnsgrO7JHmAv+TDQhAgSkoGAQzC8tUnlPm1ep08f8dIGJgCYUwqFHkj4zTq9ZaadFVkz+Cbx8wbIV4hh8e+ywLtK0nraDv1gWpi0HOIXKHRvGEoPRQtOtlf6AF+dgpPt864T7tEHMhNywisFyIsTacpfNC3gPWKMYUEgYG6twEUEMolrfh9iqxiL50gJsEvNPuEJ/hzuR0ijInFVZRR9B4VOo+NdivRvT4ls+80XhmatDDcQQ02qoX0+d20T268asbbrJmT7+kOdW0gcUJFszlqLablVyB1zegyEwcmQxZOaPsPGBiK9/Mgiw0t8kcBAR1b+l7L5gWEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RCuWGph212BT2qpOLj5Kb49JDIh8WtFHbyTPu9PFqXc=;
 b=UqQasfErNBshIgi3j/m83v4L1gnoNlSKH7z9y9FRDsXqLNMoDyNx0/cOQ71h386P1bjYnq8/69IRXWtR2LouV3+1NIswiGJO/5f0zn9uBBAqZKCUgWqAJOtm5e3BCPo8Lqx5hHHD1GAVseJrNlqX60FrHGOuTf+V12Jw7Ox1aovtVUfmiPsUQ/PnFp+aoJTgj9akfKTX9oEx/5ZqpdJcaJS3WtzGsC1QXAsqK0CmYFhukzkrDtNaC7W55cLtyrXoBvxKCJKR757FpB6I7rn/AURxwYzktxqFk+NlwfppB0eHUByUs1uTVfqFsHLdTyvVzA2zpgbZ1A3vM9IVHFWkgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RCuWGph212BT2qpOLj5Kb49JDIh8WtFHbyTPu9PFqXc=;
 b=ZcLXy4H4HqQPKPhVqRU5oO58e6Ph8SGamQNnaPJPJjWBxWtXoVD1JIl5+xXzNCB01rJrMgrWHtfvHr2OmsiFhB0AGjRECmZC5LvYuq31wE6DF7CZL0mlVHmY7xIJGaVhHiYFWOcC4ja9fU/njl8bPUpn6yPXpzKpZRqvcSGPGnBmwRPPLyAONhJkpaXkWNvnqrh36iTwGp6BrO9sd7f4SMRd1ZJfRN23hY5tA/RpFzGGrpXm721+0lBULTFXDtTKgu7gu8+VJZk+bFA6ZBM2DlDTrNLDIMKQR/k0NxIskuvaso0+RoS1hbUIn4KdFunTfT2sSu1rOiW96syrdF7kUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB8069.namprd12.prod.outlook.com (2603:10b6:8:f0::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 02:28:44 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:28:44 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:36 +0900
Subject: [PATCH v3 01/18] gpu: nova-core: resolve PCI resource index for
 all GPU BARs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-1-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0072.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7d::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB8069:EE_
X-MS-Office365-Filtering-Correlation-Id: 4459da3f-b5dc-4f33-e0ac-08df5b1c4e5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|3023799007|921020|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: sNF4pI2h4IR7AfDYKg8FEklH4r3YK+w23OORTBPVyEVLp6rMTdoUdpufemZv8bGEqRw5YaTd7OCjK+r9zK80ylBTpWtpcX1zLhDrNEk8AlI/FJUPTWSrTCS7/YML8buwVthowMXxp9s39n/Bjfp3Bpr6rYPjD+Jsr30D6oaNzVFDTkH/Lag6NAZ5/KVmzdkuGcfb7p6pHsEJ2NfvZzbTA1zz9oR/Zsayc0w87jkiboGtS6IowMNg1C1NClZLwseIagV9Ox+X1vxtidOyAwtpLZwbQUOQvehx/lX+/Wev4hVYKHY8qAzZOHXSWPVxLY2PV419ibQxKKmMwbKfGq/8jo8jEWLkkr0gEhRZKY5vUdKgNxis7aDYH+PD4S5eKXsU7cNHyXkqnJR0cNZw6520OBtRD6/FlEoONmViBxyoutgSGmV8KBk/YTHcW7cs60itpiRXeCIWINteadT2Jp6oy6wP0cuAT3lcCQKWxWYG1ZJiSe7VUkHoSFqOx7aVYWuJVZ7uwi0YRzYMv7p7wIY4WfJCZamTWbz8tzBqkw7TSZnw/wQWy3abzvyDkoWsMOGFeV0LG/B4ThIJzqWTEj6V4YqOfo49Fa9H+c/zDAFef/mPdmbG4qD7R0hM4hgH8m5SbJiZxIUyaaGqYgJ8T4hl8FZ+Ok1mI0G3axWHjwvhKWmjq+2w5FSYSpteG7VnAnyHc3rPZa2okEXvFvy88ey/pA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(3023799007)(921020)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVNZZkU3QlBkbzhkUFY5R3cwRmRSSWRKeVhBTnVXcUM5M1VhbUNZRlE4Szcw?=
 =?utf-8?B?Q0ZMNkxQT0p1RHdCbHdQZExKWHh6VjUwSi90YXo0RTI3alNqdnBmSVdZbTho?=
 =?utf-8?B?SHhpVlNIaVpZYWNORXdZSFptRGp6S3FISmwrcUY1YW5GaHNJZUNuVmpyOStK?=
 =?utf-8?B?d05OOXg0Kzhoam1kQStYWGMwOU1DVWcyMzBidHZsV3VTeEhOdk1oUk54NjhT?=
 =?utf-8?B?VWp0WXhkZnFjeTl3bFlUT05BbmVTU3RMenJTQm0rNDl6Q0N3NWRxaUxJZnhM?=
 =?utf-8?B?UkkxQlZJWWJObmw0amhaRTlSZEJZbzhabjVjQkkyN1k1MjZ2V1pmcUhKVTcw?=
 =?utf-8?B?eXltbjlVVmNVZ3BXdmRaZGIrcEdac0pUbDVySDk2aDZLV3Azc3I2OGNldURh?=
 =?utf-8?B?K1ZySlZBdXJqZG53RXlVb3MwbEFLdFE0aFJhQzArellKVGF6SExUanNNaHZS?=
 =?utf-8?B?OEpObEVEaXd2YnpNOEtmUUVnaGhnK2hnMlFzM01QcDFsM01ja0xXMTdWWnZU?=
 =?utf-8?B?RUNEQlFzd2NoR2RPTU16bzR2WTdndkRqeFFTRTZWdHZFRnVtVi9xVm5BNXNh?=
 =?utf-8?B?VFB2RXlGN2M3MWZyNTNINUxRQW9XMjRXajdHS2RnTnRiTUYvN3NDTU9teGI0?=
 =?utf-8?B?Yk80SEV4OU92SWhKQlBVd2lXSWx1VTk0S21ybmF0ZzdtV0NBMmVzTVZvdXJL?=
 =?utf-8?B?blBzUU9ndG5xcDI1NFJjNGk2NzJGeG80U203N3BNRlM2SVBSOTQ4Q1BSZDRi?=
 =?utf-8?B?Uy91VHNBdWJUODYyakhEL05BTWk0SlZxd1MzenlGWmtkVSswM3hoQ1VrbXl1?=
 =?utf-8?B?UnkwdFVYK3E3ZUtwQm03VUNYeDRKOGgxV2ZOanhDanFoNy9EU3E5ZHVMSkdQ?=
 =?utf-8?B?aFBpRCtXVUVrdWdWWisraER3NnQxLzBac0YzelhiMGViZzZVdWZ2T0dLaUdV?=
 =?utf-8?B?MFk2Ym9zc05Ba2VQT0JiK0lBT25BNW1BMFIvbTlZYVZ0UnRRbW9Ib09TbHgx?=
 =?utf-8?B?QWlUSWNhY0QzRXNRYWkxaENvSCtQdUF6Y1Nac1hFOG81RFllUEpWa29mT1JR?=
 =?utf-8?B?R0VxN1laSTdjY2s1c3FXcXlsU3BvMlB4cnNMQnE5VjZENWxPckJxNjgzeWpV?=
 =?utf-8?B?NHk4NWw5eGZRUU4vT1hqRWFJNk5hUzhCdlhXTDJRM0NuMllWVG1VTFlDdHZK?=
 =?utf-8?B?WjVHODUza3Z3cE9yaU51NC8zTG93ejBXYm5LRURGYkFHblQyK2dxRnRzTHpK?=
 =?utf-8?B?UFE3OE9NOWN1eFFVM1ptYm9VZWNDZ005WVZNTWRsZlUrS0FvMTdpOFhIdEV5?=
 =?utf-8?B?N0s1a3BUTjVKUVFPN0FzMlFDSW9mbExndjlpbHZLK3lyOG9VbTVKcFVsYzJ6?=
 =?utf-8?B?Rk1FbGN2VGxIbmZySSs4SWMrMW5mWURkaWZzamY5VkRVUitCbm5GbFFFajNL?=
 =?utf-8?B?S0FXaldHSzdkNFNoV1NMd3FJWnhneHp6enVvTEFJWkREdG5CUWZiRjBXRm0r?=
 =?utf-8?B?MFczVUE5WTEveXBwNWZmNFFNVDVqN0kvUE1aMktreTJjQ0NqV0M0dHZLeUVS?=
 =?utf-8?B?RnVuRDI2K1lEaDVNalllM1FrK0xxMWZrN2hnbFIySmVuUTQ0bk9Oem9DZ2Z3?=
 =?utf-8?B?WElENWJ0K3RtcGxmR1YxZGp6UGVXRWtTaWU4N0c4UDA0bUdLcUQzb3BPZFE4?=
 =?utf-8?B?N096NFl2Z20weHViaHhaSkhhNkh4dzM0OGhQRnA4UWIyNkZZbEVtZ2xoS0VJ?=
 =?utf-8?B?cWVKZVlxTEVXdVpVU0J2elZlUk9xNlJvV3FpQ3lOQ1J1b2UzYXNoRVJYYjZs?=
 =?utf-8?B?QzJoYVJUTUFqYTlmUjU4U2ZhdTJkQkRlckIxdzZhdmpyUTI3eExiNFFSRUU5?=
 =?utf-8?B?bXZwRStHYUhLVFBlWmNDSGFqYytDRXczR0libiszQUpEVGxmcUlobmxPRnR3?=
 =?utf-8?B?cHRzaXNwWjNwc0F5R3ROUDBTUkRMRnNXVVNkYTRmWi80aEJuUm5tS01UaHBT?=
 =?utf-8?B?TlVvZHdJWjNPUmg4VG1SMjF2NUVrd0pIZzNYU0JLTkQxQUFMbzJDWS93VlpW?=
 =?utf-8?B?cW5rNkhxR2ZXSW03UEJIUDFYS3cva3NPWVphN3c1NTlxNjlqdnB3QVk2ZlhW?=
 =?utf-8?B?Q1piWXFxQ0dNYkV1Q1pPcTFKcFNqVDhxRlp5d1VWK0ZXc2hMcEdrMWZMQzhq?=
 =?utf-8?B?UlRRcndZRUoycWdzb21MdmxncVJsMUpMNnRIdm84UWc0QUhqSTg1NHFiNVhw?=
 =?utf-8?B?OFV1SDU5R3ZZUmlNWXFGS0NsS2VrUG5zVE95VGY2QnluN2t0U0xueTRGSjlt?=
 =?utf-8?B?U0xtaWcySHVlZGc2UXRnOUZpWEpWT0RQTGpZZjBCeGdSaElpbHo3aVlVd3NP?=
 =?utf-8?Q?3TI7kaImCjHqXFqWMOoM24oF4rDL6ODXcuvWkWDpD/yu+?=
X-MS-Exchange-AntiSpam-MessageData-1: HQBQPlxwH93Egg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4459da3f-b5dc-4f33-e0ac-08df5b1c4e5c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:28:44.3325 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rFWhNsTXq9dJKvv4F3CJeBt2lT3Klo2Xkn0rwQlpoEiPjgg2Q70dIv+ThS48RUdb22q4xaGIxvXckfDBtTRKLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8069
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eliot Courtney <ecourtney@nvidia.com>

Add a `GpuBar` enum plus a function that maps each BAR to its PCI
resource index. Currently, there's only `bar1_resource_index` which does
this for BAR 1, while `GspSetSystemInfo::init` hardcodes indices 0, 1,
and 3. On GPUs with a 64-bit BAR 0, indices 1 and 3 are the empty second
slots of BAR 0 and BAR 1, so GSP receives 0 for `gpuPhysFbAddr` and
`gpuPhysInstAddr`.

Resolve the resource index for BAR 0, 1, and 2 with `GpuBar` and use it
for all BAR lookups in nova-core.

Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
[acourbot: use u32 representation for GpuBar.]
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/api.rs             |  2 +-
 drivers/gpu/nova-core/driver.rs          | 66 +++++++++++++++++++++-----------
 drivers/gpu/nova-core/gpu.rs             |  2 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs |  7 ++--
 4 files changed, 50 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/nova-core/api.rs b/drivers/gpu/nova-core/api.rs
index a665eabc44c2..7203e31d1c08 100644
--- a/drivers/gpu/nova-core/api.rs
+++ b/drivers/gpu/nova-core/api.rs
@@ -52,7 +52,7 @@ pub fn spec(&self) -> &Spec {
     /// Returns the size of the PCIe BAR used for accessing VRAM, typically
     /// BAR1.
     pub fn bar1_size(&self) -> Result<u64> {
-        let bar1 = driver::bar1_resource_index(self.pdev)?;
+        let bar1 = driver::GpuBar::Bar1.resource_index(self.pdev)?;
 
         self.pdev.resource_len(bar1)
     }
diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index 89f53944597c..bc32f7c48fd6 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -2,10 +2,7 @@
 
 use kernel::{
     auxiliary,
-    device::{
-        Bound,
-        Core, //
-    },
+    device::Core,
     io::resource,
     pci,
     pci::{
@@ -50,22 +47,44 @@ pub(crate) struct NovaCore<'bound> {
 pub(crate) type NovaRegisters = kernel::io::Region<BAR0_SIZE>;
 pub(crate) type Bar1<'a> = &'a pci::Bar<'a>;
 
-/// Returns the Linux PCI resource index that holds BAR1 for an NVIDIA GPU.
-///
-/// On Maxwell through Ada, BAR0 is a 32-bit memory BAR occupying a single
-/// Linux PCI resource slot, so BAR1 lives at index 1. Starting with Blackwell
-/// (and on some Ampere GA100 / Hopper SKUs) BAR0 is a 64-bit memory BAR that
-/// consumes two consecutive resource slots: index 0 holds the low 32 bits and
-/// index 1 holds the high 32 bits (with no `flags` / or size of its own),
-/// shifting BAR1 to index 2.
-pub(crate) fn bar1_resource_index(pdev: &pci::Device<Bound>) -> Result<u32> {
-    // Probe the `IORESOURCE_MEM_64` flag of BAR0 as a robust way of exposing
-    // if BAR0 and hence BAR1 is 64-bit.
-    let flags0 = pdev.resource_flags(0)?;
-    if flags0.contains(resource::Flags::IORESOURCE_MEM_64) {
-        Ok(2)
-    } else {
-        Ok(1)
+/// Logical PCI BAR of the GPU.
+#[derive(Clone, Copy)]
+#[repr(u32)]
+pub(crate) enum GpuBar {
+    /// MMIO register aperture (BAR0).
+    Bar0 = 0,
+    /// Virtual memory aperture for CPU/user access to GPU memory (BAR1).
+    Bar1 = 1,
+    /// Virtual memory aperture for driver-internal related usage (BAR2).
+    Bar2 = 2,
+}
+
+impl GpuBar {
+    /// Returns the Linux PCI resource index that holds this BAR.
+    ///
+    /// A 32-bit memory BAR occupies a single Linux PCI resource slot, while a 64-bit
+    /// memory BAR consumes two consecutive slots (the first holds the full BAR and
+    /// the second is empty), shifting the indices of subsequent BARs.
+    ///
+    /// Preceding BARs must be implemented and assigned so the `IORESOURCE_MEM_64`
+    /// flags are valid and can be used to work out the width.
+    pub(crate) fn resource_index(self, pdev: &pci::Device) -> Result<u32> {
+        // CAST: `GpuBar` is backed by a `u32`.
+        let steps = self as u32;
+
+        let mut idx = 0u32;
+        for _ in 0..steps {
+            if pdev
+                .resource_flags(idx)?
+                .contains(resource::Flags::IORESOURCE_MEM_64)
+            {
+                idx += 2;
+            } else {
+                idx += 1;
+            }
+        }
+
+        Ok(idx)
     }
 }
 
@@ -115,10 +134,13 @@ fn probe<'bound>(
                 pdev.set_master();
             },
 
-            bar: pdev.iomap_region_sized::<BAR0_SIZE>(0, c"nova-core/bar0")?,
+            bar: {
+                let bar0_idx = GpuBar::Bar0.resource_index(pdev)?;
+                pdev.iomap_region_sized::<BAR0_SIZE>(bar0_idx, c"nova-core/bar0")?
+            },
 
             bar1: {
-                let bar1_idx = bar1_resource_index(pdev)?;
+                let bar1_idx = GpuBar::Bar1.resource_index(pdev)?;
                 pdev.iomap_region(bar1_idx, c"nova-core/bar1")?
             },
 
diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index ee7ee97b0009..0184c43b67f5 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -580,7 +580,7 @@ pub(crate) fn new<'a>(
             bar_user <- {
                 let info = &gsp_resources.boot_result.static_info;
                 let pdb_addr = VramAddress::from_raw(info.bar1_pde_base);
-                let bar1_idx = crate::driver::bar1_resource_index(pdev)?;
+                let bar1_idx = crate::driver::GpuBar::Bar1.resource_index(pdev)?;
                 let bar1_size = pdev.resource_len(bar1_idx)?;
 
                 BarUser::new(
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 7938ad45e39f..af1a03a893ab 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -17,6 +17,7 @@
 };
 
 use crate::{
+    driver::GpuBar,
     gpu::Chipset,
     gsp::{
         commands::GspStaticInfo,
@@ -88,9 +89,9 @@ pub(crate) fn init<'a>(
             .pci_config_mirror_range()
             .map_or((0, 0), |range| (range.start, range.end - range.start));
         let init_inner = try_init!(InnerGspSystemInfo {
-            gpuPhysAddr: dev.resource_start(0)?,
-            gpuPhysFbAddr: dev.resource_start(1)?,
-            gpuPhysInstAddr: dev.resource_start(3)?,
+            gpuPhysAddr: dev.resource_start(GpuBar::Bar0.resource_index(dev)?)?,
+            gpuPhysFbAddr: dev.resource_start(GpuBar::Bar1.resource_index(dev)?)?,
+            gpuPhysInstAddr: dev.resource_start(GpuBar::Bar2.resource_index(dev)?)?,
             nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
 
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because

-- 
2.56.1

