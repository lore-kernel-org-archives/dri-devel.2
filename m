Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805CF606A680
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=adA6N2fY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1FE7112182;
	Wed,  2 Dec 2026 12:08:10 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87F70112182
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:08:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RLDg01DM2C/FkgyrsmFgXALPLoTNqMzg34b4SvuByELWabSEbWE9zQgJH2CZcVBIkxHJ8sdMOzEpgFcMzZ+SLbhCCYPx0e5OJcxNHztfS7Y83H71on8MBIR/TFJG4ALgEEWIV9yWUURppeRZ3S6SRFuuWuyk4lRqvijNEUKxlxtHYIFngpPqed5vXCJQEwxicbJzqe/hOwaX/nZsibWdbVcep5NAyAEfDgRowoa5ESjPDSg1ADC2ICtN6dSOxWnNU3PmEsTTzHDm3Igdo91+HrvRE90yPDz2ZxQIkhHswoGMbMDeWKlsIHl+kOaN9SML9IPvkY2IZnu8jdMTmOtxqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KC9yRP6EdvHlRiswMSAH2Qc1fAQW+i11VmhFHKlU9ps=;
 b=p3bo8yjp+tXHKx0n1fE5Hl9eAktsOkN/AcXONbrIW7ssXy2DLdujWshBbPfytrgEOmwyYGjLnjXjtJkX3INkwBBGHF5+GzaW7r2StsWH43x0SYFoWsTSHV45GLH/bjParUGB2rxa5pBGQN16IUpa3IxKcXxa8vgnOrTbtZ6GdeYSekDUJBLDkhK1CJH0pxvvWi/3Eqm3kJ1eiD3E7RR0SiCqBznBAGtgWjYL+oqmPfsBZHyKxBB3xJxihyI+PaaTfo864CdIJhy+EPCw/hkn6JtDoUeufLvuP4mFrybg8Olmll3exo2KgLFT2ShafJcSa9nLlcZa5gokDpofyf+maA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KC9yRP6EdvHlRiswMSAH2Qc1fAQW+i11VmhFHKlU9ps=;
 b=adA6N2fYF/r6bMcM54qdSbDY9rOnd11lw25sB+QI0RUWBZbgZFHxRzBRJKuQxjGvDJ6dBmKCQShQ/V1jCTVSjmOoYvZOhiAVmcT3wOcRYwSfdWDE8kt+/RzFexvxG2zwkqpSjmoUtiq6LhT543eJm5iF4geWvcU7zVEjuxL4R7zuCDhU06G3iuFmwzqAChyVxHlIMwvBmDT52ajjKOgB7qHdNuWhFzmb8oDwtSxqJoJf/gSgZlDXEIRQynfjVNiNKWIUPo1H58SqAK2cYvXGB8YV1wd9CHKSjOLFSp7oxSEYmEbR5vGzaBGoqI8FdGjfSEc/Zc603oCjf/sTrlWmQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:58 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:07:58 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Wed, 02 Dec 2026 21:06:38 +0900
Subject: [PATCH v2 6/7] gpu: nova-core: gsp: add the r000 load-and-execute
 bootloader handler
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-falcon-v2-6-33ed73a20796@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: JK2P305CA0021.IDNP305.PROD.OUTLOOK.COM
 (2603:1096:180:11::6) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: 30f58c64-0545-4c39-6969-08df506ce77f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|23010399003|1800799024|261102123227099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261009221227099003|261022105027099003|261022075727099003|261022115727099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: 9hgMJryFeb47MwRnF4fmQLdRIVKUn7EFkd2zacg+sG8R7OPVOVJZ8fTeEkywjo8X+PhFLtTG1+wJZrnJJ291SKK0+v59qlnsOE6DNLf7L0iWtzNpqn3Nyr8xv/05V+Q3R+iBO0UOObDmFE01dCb8MnHueZkUcKBITopqQ3Qdc/vd+zPuOMo1Kwc7XHR8vOEO6NVqPsdhB7ekKVCjDwNPdUJFkzt/dd8WXarIHv/7b8zBzcqkYD8E/PlhzAPaMuK61Buu5dspfaTxIjrmbjaWVo4izvkegJPA4eiZIbf4EfTRnpHlB8GSMrBCbwnoLljxEF4iEVNrheXYhpf1OjVidg/9yazA2wiZp/CaGmXrmKutNL6cTRHMpMwhqJNkCKXJLZxouAKa6cqbqWZ+bLiTVDQW/q9ico1L2yUNPpcYwGkWYxKk3osh9lJ4C1Uzn4BEpz4jfG3//5jo+xNb48oBpJdk3kFA4v/RSWoDaaFVCI+CgKmgyHYzIm3QxMH1tToiBW8813YJOII9A08Y3LDeCaMI5vxpZDwOYBvXLYrXPXll0sSwe2Uso3hhtuqcFafBNF/iuJ5iuxq3uVQMn6QnzutBo9BlMGSLngi+SCCb9NteT0IRnzdDRpkSZhgfGx/9162njLkZECqY1TbF0fUCTTseLyKFmdGMHx5ih3Uumzo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261009221227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MzNybzhsd2F3YmNtc0NlUFl5aGQxZE02Qzc5OUhWSzZSa0JZbFp2bnhRanQz?=
 =?utf-8?B?WlF3Qm5rRXRvbUxoamhZRzBTNHo5Y21HdzhsTUFhOWNpd1VaT2VHNU1UYTJw?=
 =?utf-8?B?S1dvd1RTQ0swMHF4M1hEbFZsSTlaR2xrL2ltUUVrUUh0SFI5amlOcDNqRVlU?=
 =?utf-8?B?bmZsWGJFKzlsZFFJN0E2T1p6aWxsRnVIZndaZ0c2UUdZaVFPWWZ2bjF3QzFu?=
 =?utf-8?B?QXMreG05YkFUZ1g3ZnFLMXFrVThSNkoycFJOanBmT3krZmNJUzNSbDRWVjYv?=
 =?utf-8?B?WXNDOTcralljUXUyUGxGSUJGbGV2NG5KV0xRV1RBSkQxOGI0eGR2ZzBPQmJh?=
 =?utf-8?B?OW44Z0wycnFzeEFiQXFhK2hvbTJDRDNtN2c2R3k1K0VabDROQ1ZmTmtxRHg1?=
 =?utf-8?B?UnRlc0hJUkhDYlFkUkFvc05mV1dGQmlQZ1dhNE1WVElwbitjS2F6bGJmU3I3?=
 =?utf-8?B?czcyRThuU3YvV3h2Q256K2xNc01pQnd0WXNQZDQ1czY5RXlmNElSeFRJYnFP?=
 =?utf-8?B?QkxjUjdjSlIzK3RBVkl6NG53TElBeHZMSjNxWFRXOWw2d01NWHA0RjE3RUd0?=
 =?utf-8?B?YjYyRFRMU3BnSitmRkthNkN4Y2hicFRJMHNtSzY0QjBNRm1yM3FDNVk5MC9m?=
 =?utf-8?B?WDRRT2NVTTJMMlpKOTJjWmNoTjRUY01xSDUyMHZJTW16ZlR4RkFISXppUER3?=
 =?utf-8?B?S1UwQzl4OFUyc3Zmam9LOFRZNlY3TGJ3Nm05VUZSQTFEcDZEaEZQdkxrOWJa?=
 =?utf-8?B?S1Y0WWMwc1J5bXZldUhNdXVSdzM0RzNKQytrZ2ErNkRjYUxGeDZ3bGdkNWor?=
 =?utf-8?B?SE4rNDRMZ3pKS0UvSHh5RysxelJjNFVUYzkyK2YwMTNobWpDbCtTNjFsZDBi?=
 =?utf-8?B?SisybEFuS215QW9kOEdHeUl0V3JmcmlON1ZKYkFyYmFOdW9GUUM1dkR0MWJ3?=
 =?utf-8?B?aG1kNVJ2Sks5YUtTSEREL2xocWgxbERsUHBKTXordU83Y2xEZ09XT3pJTnpM?=
 =?utf-8?B?a1k2TmVUcFdwZXZiTWZlcnZoT3AvQXV0T0o0ODNxekJWL21RYmxFZWJnQXlm?=
 =?utf-8?B?ZnR1QWV2a2hvSTRGeW16UG5PdkpKSzF5MjJVMWY1NzBJQTJwQWpIbTV4Sys3?=
 =?utf-8?B?Z2FWK0huRFcxaElDS0c5VGNhTlAzYkxKMjdYSjRTeG1aTGpPekx3Njk5Y2RV?=
 =?utf-8?B?YzRzWUdGSUdCYVQ4Q3duMHRLbWhOMjZudFhVTENHUUZRYkFiNHZqb2R5eW5U?=
 =?utf-8?B?M3VKTng4alFnSURlc0lxV0tZMzRYdU5SSCtvZEg4eXkwV2JBc3poNWtxZWRN?=
 =?utf-8?B?MlJDNmU0MGt6OVRaeERFYko5NzZ3Q2w0eE50TWZ2Z0ZEcnF0UFh6SDNWOGlC?=
 =?utf-8?B?VFFaNldlWGJOWXVmcTJjMElKOVNUbW52NlQ5VExKd1E2NTdFNUF0VnF0RFE0?=
 =?utf-8?B?N1k4TDhWZTV0YjlrUzZORkR2b3p2OUltVDE2K1BMOWEyNExtaVVLSGJSUnk0?=
 =?utf-8?B?SDZmUlZSQms4YUJjNVBIUUVDcjdKSmpoRU4rN0xqRmZnc1lGbGE5dU9KdlEx?=
 =?utf-8?B?Y2s4QUxCMGdBV29lRlhSTnZ1R3hvdjg3MjFaR3NBWmFsWmZHRS9zTHFFSGNl?=
 =?utf-8?B?OUJEUUxtUUNoZ2NaVG0rQ25kNC9Md0ZnU1hjSk5XT2RWQyt2MnpIRVN0djF3?=
 =?utf-8?B?a1JpeDFSczZZTGhvdy82SGJPUUdXK2lZTG1NbUtOcHFBbC94RDJlbjQxaSt3?=
 =?utf-8?B?dGRZV2lacjBqcm9VM1FvNEZGYkFSNzA2M1FmTHNmZXRqMHBHckM1TDQ4SUxC?=
 =?utf-8?B?Ymd1UFVqa1RlZGJOSUZURjhOMkcrQ2FhamhWRGxYRGhjUVBiL2EyRk9SSWNz?=
 =?utf-8?B?d2V4cnhlTFFITktUTUhqSC9CdUZZdmE5clpXeHNyMjhoZU9Cbk5MbEVqWHNj?=
 =?utf-8?B?cGhuV2dWS2VFVTdBYmZBUmlYcWRpMXE4SkkwenNDNmxFT1JyT3dGdUpsbDFa?=
 =?utf-8?B?YkdRcWZPU0c4Rlk2c2s4UWIrclBWdElWdlp3Y09BOWhQWVVDeUFyZFhRV1N4?=
 =?utf-8?B?RjF0VFdOODlDdWhsTVZLRHJIRERaako1cDdXSGVIL2hJNDBvVkpaTjh4Zk1u?=
 =?utf-8?B?SWxsRmw5MWJid1VFd3FLNC9uVTZlbVJ0Z3ZPSTZiMVM3YWFhcHB1TEd5VWc0?=
 =?utf-8?B?ZUdWM1ppem9VSTg4ZnpBbnRwR2lneWVJSThpaDh2ZXdpd0NISFVUV1RNNUFr?=
 =?utf-8?B?dUxJTVdNTFd6bFNiUlZSR2ZYRmozRmlTQlFTQXJrREowdFZLYklKa2NQcWxJ?=
 =?utf-8?B?UmpycStJSlBQUytvUklad1RIaHRXbStGZ1FNcS8xcTJhbEg0SkZUTU03WU81?=
 =?utf-8?Q?W023pIXwZDaG+kyMOW3IYE+Bc53vnDm/uhRke+iaNVNTC?=
X-MS-Exchange-AntiSpam-MessageData-1: 9Yf2LEv3GHUKWA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30f58c64-0545-4c39-6969-08df506ce77f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:58.3571 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dCokTl/ZpiEBEQ0rnyTyOq6ehfvf3t3WX4N15ec1oLsCL/Wpque0FoxMy2j2d3lHGPCpKoc2XMyF4c/4KPap8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460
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

On Turing and GA100, the r000 GSP-RM requires an image to run on the
falcon core during boot, through the generic falcon bootloader. GSP-RM
is suspended while the image runs.

The driver runs the image on behalf of GSP-RM, in the following steps:

1. GSP-RM raises a load-and-execute event, which carries a descriptor of
   the image.
2. GSP-RM suspends the RISC-V core.
3. The driver waits until the RISC-V core is suspended.
4. The driver resets the GSP falcon, which selects the falcon core.
5. The driver loads the bootloader and the descriptor into the GSP
   falcon.
6. The driver starts the bootloader, which loads the image and starts
   it.
7. The driver waits for the falcon core to halt.
8. The driver resumes GSP-RM on the RISC-V core.

Nova-core has no handler for the bootloader's load-and-execute event.

Add the handler, which performs steps 3 through 8.

Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[ecourtney: zerocopy derives for `GenericBootloaderParams`, no `unsafe impl`]
[ecourtney: derive `FromBytes` for `BootloaderDmemDescV2`, no `unsafe impl`]
[ecourtney: move MAILBOX0 check and resume to `handle_load_exec_event()`]
[ecourtney: module doc's FBIF sentence moved to the HS binary patch]
[ecourtney: move some methods to be impls of `GspBootContext`]
[ecourtney: load the generic bootloader in the handler, don't pass it in]
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/gen_bootloader.rs |   2 +-
 drivers/gpu/nova-core/gsp/load_exec.rs           | 131 +++++++++++++++++++++++
 2 files changed, 132 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index 7e53f287ca2a..b4631cf9e76c 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -46,7 +46,7 @@
 /// This has to be filled by the GPU driver and copied into DMEM at offset
 /// [`BootloaderDesc.dmem_load_off`].
 #[repr(C, packed)]
-#[derive(Debug, Clone, IntoBytes, Immutable)]
+#[derive(Debug, Clone, FromBytes, IntoBytes, Immutable)]
 pub(crate) struct BootloaderDmemDescV2 {
     /// Reserved, should always be first element.
     reserved: [u32; 4],
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 6d832cb9ec24..1eab4c00e4d3 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -29,11 +29,16 @@
         Falcon,
         FalconBromParams,
         FalconDmemSegment,
+        FalconFbifTarget,
         FalconFirmware,
         FalconImage,
         FalconImemSegment,
         FalconSegmentSource, //
     },
+    firmware::gen_bootloader::{
+        BootloaderDmemDescV2,
+        GenericBootloader, //
+    },
     gsp::{
         cmdq::gmc::MessageFromGsp,
         GspBootContext, //
@@ -172,6 +177,79 @@ fn handle_hs_binary(&self, params: &HsBinaryParams) -> Result<u32> {
                 );
             })
     }
+
+    /// Runs the image of a `GMCAPI_CMD_EXEC_GENERIC_BOOTLOADER` event on the
+    /// falcon core of the GSP falcon, through the generic falcon bootloader, and
+    /// returns `MAILBOX0` once the image has halted.
+    ///
+    /// `params` holds the descriptor of the image. The generic falcon bootloader
+    /// loads and starts the image that the descriptor names, per
+    /// [`GenericBootloader::run`]. The handler:
+    ///
+    /// 1. Checks that the descriptor in `params` has the size of
+    ///    [`BootloaderDmemDescV2`], and gets the FBIF (Framebuffer Interface)
+    ///    target that `params` selects.
+    /// 2. Loads the generic falcon bootloader image for the GPU's chipset.
+    /// 3. Waits until GSP-RM has suspended the RISC-V core, for up to five
+    ///    seconds.
+    /// 4. Resets the GSP falcon, which selects the falcon core.
+    /// 5. Runs the bootloader with the descriptor and with
+    ///    [`FLCN_ERR_BINARY_NOT_STARTED`] in `MAILBOX0`, and waits until the
+    ///    falcon core halts, for up to two seconds. The image halts the falcon
+    ///    core when it is done, so the handler learns from the halt that the
+    ///    image has finished.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the descriptor size in `params` is not the size of
+    ///   [`BootloaderDmemDescV2`], or if the address space and the cache
+    ///   attribute in `params` select no FBIF target.
+    /// - `ETIMEDOUT` if GSP-RM has not suspended the RISC-V core within five
+    ///   seconds, or if the falcon core has not halted within two seconds of
+    ///   its start.
+    ///
+    /// Errors from loading the bootloader, the reset of the GSP falcon, and the
+    /// run of the bootloader are propagated as-is.
+    #[expect(dead_code)]
+    fn handle_generic_bootloader(&self, params: &GenericBootloaderParams) -> Result<u32> {
+        /// Expected size of the descriptor, in bytes.
+        const DMEM_DESC_SIZE: u32 = cv!(size_of::<BootloaderDmemDescV2>());
+
+        let dev = self.dev();
+        let gsp_falcon = self.gsp_falcon;
+
+        if params.dmem_desc_size != DMEM_DESC_SIZE {
+            dev_err!(
+                dev,
+                "Generic bootloader descriptor is {} bytes, expected {}\n",
+                params.dmem_desc_size,
+                DMEM_DESC_SIZE
+            );
+            return Err(EINVAL);
+        }
+
+        let fbif_target = params.fbif_target()?;
+        let bootloader = GenericBootloader::new(dev, self.chipset)?;
+
+        self.reset_gsp_falcon_after_suspend()?;
+
+        bootloader
+            .run(
+                gsp_falcon,
+                &params.dmem_desc,
+                fbif_target,
+                FLCN_ERR_BINARY_NOT_STARTED,
+            )
+            .map(|(mbox0, _)| mbox0)
+            .inspect_err(|e| {
+                dev_err!(
+                    dev,
+                    "Failed to run the generic bootloader: {:?} (mbox0={:#x})\n",
+                    e,
+                    gsp_falcon.read_mailbox0()
+                );
+            })
+    }
 }
 
 /// Payload of a `GMCAPI_CMD_EXEC_HS_BINARY` event, which describes the HS binary to run.
@@ -291,3 +369,56 @@ fn boot_addr(&self) -> u32 {
         self.imem.va
     }
 }
+
+/// Payload of a `GMCAPI_CMD_EXEC_GENERIC_BOOTLOADER` event, which describes the image for the
+/// generic falcon bootloader to run.
+#[repr(C)]
+#[derive(FromBytes, IntoBytes)]
+struct GenericBootloaderParams {
+    /// Descriptor of the image, which the bootloader reads from DMEM.
+    dmem_desc: BootloaderDmemDescV2,
+    /// Size in bytes of the descriptor, as GSP-RM defines it.
+    dmem_desc_size: u32,
+    /// Address space of the image: [`Self::ADDR_SYSMEM`] for system memory, or
+    /// [`Self::ADDR_FBMEM`] for the framebuffer.
+    addr_space: u32,
+    /// CPU cache attribute of an image in system memory: [`Self::NV_MEMORY_CACHED`] or
+    /// [`Self::NV_MEMORY_UNCACHED`].
+    cpu_cache_attrib: u32,
+    _reserved: [u32; 4],
+}
+
+impl GenericBootloaderParams {
+    const ADDR_SYSMEM: u32 = 1;
+    const ADDR_FBMEM: u32 = 2;
+    const NV_MEMORY_CACHED: u32 = 0;
+    const NV_MEMORY_UNCACHED: u32 = 1;
+
+    /// Returns the FBIF target that `addr_space` and `cpu_cache_attrib` select.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the pair selects no FBIF target.
+    fn fbif_target(&self) -> Result<FalconFbifTarget> {
+        match (self.addr_space, self.cpu_cache_attrib) {
+            (Self::ADDR_FBMEM, _) => Ok(FalconFbifTarget::LocalFb),
+            (Self::ADDR_SYSMEM, Self::NV_MEMORY_CACHED) => Ok(FalconFbifTarget::CoherentSysmem),
+            (Self::ADDR_SYSMEM, Self::NV_MEMORY_UNCACHED) => {
+                Ok(FalconFbifTarget::NoncoherentSysmem)
+            }
+            _ => Err(EINVAL),
+        }
+    }
+}
+
+impl MessageFromGsp for GenericBootloaderParams {
+    type InitError = Error;
+
+    fn read(payload: &mut SBufferIter<array::IntoIter<&[u8], 2>>) -> Result<Self> {
+        let mut params = Self::new_zeroed();
+
+        payload.read_exact(params.as_mut_bytes())?;
+
+        Ok(params)
+    }
+}

-- 
2.56.1

