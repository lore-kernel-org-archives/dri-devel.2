Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2759A60770BB
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LGJOh/4z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73A5A11283F;
	Thu,  3 Dec 2026 12:10:09 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C371710E6E7
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:10:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YT6oIWog23btxoSfY630RFp/z7U5rPu1NZwhc01zLtcC9hJ4fsCsC4nORbS7jaGdi1G2CwwqSleKHHzRns0DUllUbhMerz1y8SjYFnK/QEBIH/d4bHUvANe9sgH09EvacqPgjg/tW75fG5KEss46o4aiFZEjjn6UFPFsF0n47TPK7joYSO1vuNBErwGt0MXUGicsY15sxqonYH8+zvFIi7VJ914tsrGpblHeSXH9AP1kFem8+OQTLL/NxBGElahhHxjUDKWDn8ra2BEmcJVJotLM5sLRARpVdHPlnVQjkdQbYEaf7EnBxn9HF1TwXG6uwU6h5ZnGZD3waB7jx9H5bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aNjE0DbDn5uXFGjswrxtlIJxhdU3IEmsiLiMcyAnO9Q=;
 b=Uml6GIb87BPxbs3eiexcpAVx9ScqWqlyZ3w3DCJBcwRBuloPJK0915XSxbJ4m08VrWXXtLMXvMvTsUss2ULmTK9H09aGCyY/b3ocQNn4eZDhGllD+V+mRtV3wINttKF9uXKS9S3QIwLueGXt/s+9nlCjs+qwSseM/sylkGwF0z2UwaDYY4dAJa0olxKxL9RRNsQZT9qz6JicyYyW+RZgEO/mBz0TSRrjWTyNP3tfLyCuCioH18cndXgWShIA7X8Sq/r4ZI2rUmsZz3atbDH2M6gWZ17qMlkvzk3jtllxnUxiqCHbfXTBdDIwCV144Lov124JPoyEZsCyXW2m8eukTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aNjE0DbDn5uXFGjswrxtlIJxhdU3IEmsiLiMcyAnO9Q=;
 b=LGJOh/4zG3R7RxsMjsuEX/C4JcL8SRD8YATyKbPXksL2CxVmLbm03yk+WkFN5m/QT8s2OqJO+UtWLpsAyOok3LDa6SxZaieuFom3wJux82yks5jtx6SnRkK/DOnanG3Q6fUIL073rsstZZWP3Rxg+XMy8Qey+spvSfB2mLg4Pkiq601Tu2KTvtg0pFda31d+RGEx5s1YfnZE9Xjy43aKfYn/EsfVWJqF79+RpwNBw4wl2OCiYDSd7j09Tw1ezjyxkCzeeDYoGrz9AHm14+Y+gxm2voJn1KRiS/T4T5BREez6d3lDrjRbdGXiab40z16n3Sf1qsAJePCJxtN9KMm7TA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 12:09:51 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:09:51 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:22 +0900
Subject: [PATCH 05/15] gpu: nova-core: gsp: add the GSP_SUSPEND request
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-5-b1463ec6dae2@nvidia.com>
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
X-ClientProxiedBy: TY6P286CA0031.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::12) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: 0748217a-c61f-4b89-3b54-08df5136551d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|7416014|11063799006|5023799004|261009223027099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: RL6GA/BrMapJYvxgEP/O2xcPvJo95+OAINrMiETlpqmkgLyyKufPUBki/q6viV16fkfy/J/I7KkN3S4r/6Vcu3PJ2vdrcgDrC7E9qG7y0pAjIF86jwofgn+gsb+uNe5DU5ExNI5xY0hbTsAkFb9oqKMTr3z+CZncwxNaDMu5JeyWQpNH4lwKUIQWKtM8aVhbg84brPhFfBmL/Z8+uDyHqSmCBV0+hHQp4MXsmq45RbPskEmzVhk58QwulIxLNo39P3MjQz+s7A1RwYYu6EimgCoRRQPqIus4H23GW4rO8SOpPs7noHaRB9DYooMwK3R+OxeUWDgzZpVheMWv9Y7vdLHp4K1ch+8KlSjqFapApWHS199CHkms6t6SD2oMtsKPZzxeIBsdT5W5CMpao7AUedARSiaGIV72DWI4RNKlrtUjhmTGbzo2DJ4mZ3yPtlHd+DJVa/2iFve0JPCWYofcTnzXRjoTdX2culdyGnSmTd2BoyrX+TTtUejMjOW9W9MeHIQe9MYQC6gsOEr/CGC17BC9tGVo0AJ2KoiubD+vw0NvrzXcgn/j/fffEcznI2wCDEmlLU/ZZmJafxlmGmWNFvM2ekzwt8qvtFxr5rz9+QH4NtN0vyrN0eoP/KOadops0I7bC3VS1/DczRnL2T2qP2Nrq6cA/GKc9CMXo3DNlyOeBHmGoMi9ylwghD4xJdxx
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(5023799004)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K0VKempveC9yZDYzNkpsRmVvMGNreXlqV0JkbDFXUHZjQnRxU2dXZWw5RTdK?=
 =?utf-8?B?czdPUE9RTnpkT050V0tWK0VjSGllS2s3S2w5WEpocGZwYkhPQW1PZmppbDZF?=
 =?utf-8?B?RDhWQ1F3TUZWMXpwWG9pZ1pNVXRORnpUK3RtcTcrNWw2U0t3UFFQRlkzSW4v?=
 =?utf-8?B?ZE94ZHZ0aitNc1lrUEYvWmd0MXh4VFlZVC9tdW1xSFJsZnhVeW8wS2w1UWtE?=
 =?utf-8?B?WnBQQklFVjdwY0FiSG9sd0llWGNSNFVjY3FId0ozT3czcmNEL0k0VWpTbnpO?=
 =?utf-8?B?S2dZRzlWaU9wclB6czB4ZE1ib0Z5OWx5c2FuYXoxZFlHbk1kK0x1ejFySzQz?=
 =?utf-8?B?bWVHSHpadzNycnJPR0hYcVNOdlZrS0h2WTgxYzdnRGo4ZDNwVmxOKzRGbzJX?=
 =?utf-8?B?YjVZZ0FLTk10WXVUYi81LzNaMC95RTNQTDc1d3lZSmJvNFFoMzFFMHNTMG5y?=
 =?utf-8?B?cjNBOVBISTV3V2VKelRVcTBoQitCVktibGVXZWMxVERLZW55SkltVUU0OHk4?=
 =?utf-8?B?SUprdWxMZjlNRDYxRVdyRjZtNEI0dUtJanhmZzRJeWR3SGthSzdzVjlmSEVQ?=
 =?utf-8?B?bHkrTlNJc3FFTkV2eS8rOGZZbEtNZFpUWlhqM2VCdlpCMndqd2hDUW5Rc1Jh?=
 =?utf-8?B?aHNuTG9ZKzFNbTFZYXJqSTlKajhJbUZQWTVFY1dZeHBuV0pBNU9BYU84Z2p3?=
 =?utf-8?B?L2dhVFQwOW1GN0FHbXltVk9yaVpwRzFBaitvajkxU0tuSzNrWVRDeGM5eVdI?=
 =?utf-8?B?QWtvSDhwYWRMUThnd2xpbEpWQUFiRXN1ODRKOHBBdXdtSlJTeTlGMkhENjNV?=
 =?utf-8?B?Mjdkako1YlBhQ2l3MzlLbUtWQ0dqeW8rcEFYT3VqOU95OXRycURoZjBSZUFV?=
 =?utf-8?B?OXdhbTYxanM2OUtHZE1lVDh1OVg2SWJJbDNnamRkR0daVkxoWmphcU5mM29O?=
 =?utf-8?B?WERQcmVjRVJQT3IvLytVYVcyTHRsS2FLNXNsSWlCV3M3ZjZEVi95Ri9Qa0dy?=
 =?utf-8?B?ZEZXMlhGQllncTNTc21xWGNPa2hqaDI1b3lTTEwwZEFRZ1E4MG1kYXpsZlpa?=
 =?utf-8?B?dkw1bHRjK1diUFZZTFlCcVVOTzVsQTh5Ykhtb0lqWnd5QVlLVkNrK0NiZ0Jv?=
 =?utf-8?B?VFM0d1pkUTY1dW1LeWhIS1Fxcm15WXJKS1puYnBqZ1ZmazBzRlZHbzBzc2M1?=
 =?utf-8?B?cEpXcThDRVN1cnIzTWdrT2MwK2dTL1hPS3Y0aUhWd3RQRVcvbTFjcVg0MjBG?=
 =?utf-8?B?YXkyV2hyUHdJWXpFNXBwdlMwd2F6dnZXVnk3YlFrcmk3Z3JLVjdnR09DSzZz?=
 =?utf-8?B?Yk9SRktUa25WQzUrOGhQczlEcEpyQ2MvV3lkK2JRZE81UnRMdXlNdTl6Uk9X?=
 =?utf-8?B?dnRBcXQwSE1FdVdPZW1Wc2d3bWpnd3RkQ2ZvY2dmU2hMdTZJMDV1R2I4ejRR?=
 =?utf-8?B?MEF1UU9Jdy9aZUFFKzVpWmNQcVpxOEZTOFExTll6VVF2VWtDN1FHY2xIVHZM?=
 =?utf-8?B?ZlB2VGlYeVp1bmM5RDF2VUhveXRDZEZpaXJCWlBVRkFlTnFLUWkxaGo3aWZT?=
 =?utf-8?B?NklPckFGQkVFek1UQjVKKzhZNUNyV3ZsNTBFODhWYTN3OXJpTjBlQjg4RDMx?=
 =?utf-8?B?ZnBBUDgwK3FxeG9pa1lXT3ZveXV4dStoN2FpaHEzdUpKRGdTUTZ5SVBxb0lL?=
 =?utf-8?B?bllCakcvWW1yaWZMN2NkNzNnVENWYU1WSVpsNDVlR0JEMkU1azRXdDA1ZFhv?=
 =?utf-8?B?elBQWkp1S3U3T1YzaHJrUUdKb01rZVE1b21jYVA4TGhZbWhhYU8vSTN3UEo4?=
 =?utf-8?B?eFJkdzMxN1p6MkJwWkdvYWFtR1RMQWpadWc5Vi9pUUJ3cnFHMWZmZTlTbUQ0?=
 =?utf-8?B?Tldna09mRlFTYm5ZWXFwUDgwSG9BYytCY0hCVWhDWFRTMzR2OUpCTnN4bXFD?=
 =?utf-8?B?eFV0Vk9ZUGkzaEV1YVBmUG5yUkRIU05zTFZtVFN1TVVUcWlaUWEwN0VSNmN1?=
 =?utf-8?B?WXdIM2RWYjR2dFRuUDFOZlpXd1JFaGphNy93Mys3WkpFSGFHb3RpeEdLMk1Y?=
 =?utf-8?B?M1F0Vy9Qa056MFNXdHYxRE1TbUl6Y04zTW8rZU9UYmlJUFk0aDhCM2RLS0dI?=
 =?utf-8?B?dUNNdFh1ekpIU2ZvSVFJTTJjOFVyRXlYVzd1ZFhRR09vMVJDaU1VWStRZktK?=
 =?utf-8?B?VndrZHJOMlp0aDZkRDNuaDFkOFhrdkVEN1RPb0Jpak5Oc1AxbUFaRUpQQVFs?=
 =?utf-8?B?bWtiekNaZnR0R0tUbGhVYVZuQktTVHRobXY5eGRSOTUrUTcrSXJsdSswY0pO?=
 =?utf-8?B?a2ZHRms0ZWd1QnpKL0hLckN6c3l5VVNlaHhFMmNJam1DczZoV1pFR2RLUUp1?=
 =?utf-8?Q?5l+lzo3WFqmz101cZvYn0Y/eeotBGopGXlpM+bQSsYthQ?=
X-MS-Exchange-AntiSpam-MessageData-1: ZDcjl4g0cSKVoA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0748217a-c61f-4b89-3b54-08df5136551d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:09:50.9532 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AiBtMbfyG3hZPZ2hHrRjUlt1tP6K8AOP6G9W1/zOvD3jHHm2hs3cbuDk3ELivwySc57wiJMuCuxGjeW80zDj3g==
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

From: John Hubbard <jhubbard@nvidia.com>

The r000 firmware suspends GSP-RM on a GSP_SUSPEND request, a GMC
command whose payload is one word of flags. GSP-RM sends no response on
the message queue, and reports the completed suspend in the GSP falcon's
MAILBOX0 register instead.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[acourbot: set GMCAPI_GSP_SUSPEND_FLAGS_HIBERNATE for Level7.]
[acourbot: use bitfield and drop the FromBytes/AsBytes impls.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 42 ++++++++++++++++++++++++++++---
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 19 ++++++++++++++
 2 files changed, 57 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index f0a0a6798d6b..cec66b80c489 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -16,12 +16,19 @@
 use crate::{
     gpu::Chipset,
     gsp::{
-        cmdq::gmc::{
-            CommandToGsp,
-            MessageFromGsp, //
+        cmdq::{
+            gmc::{
+                CommandToGsp,
+                MessageFromGsp, //
+            },
+            NoReply, //
+        },
+        commands::{
+            GspStaticInfo,
+            PowerStateLevel, //
         },
-        commands::GspStaticInfo,
         fw::{
+            self,
             commands::{
                 GspInitRequest,
                 GspInitResponseSchema, //
@@ -101,6 +108,33 @@ fn init_variable_payload(
     }
 }
 
+/// The `GSP_SUSPEND` command, which suspends GSP-RM.
+///
+/// GSP-RM sends no reply on the message queue. It reports the completed suspend in the GSP
+/// falcon's `MAILBOX0` register instead.
+pub(crate) struct GspSuspend {
+    level: PowerStateLevel,
+}
+
+impl GspSuspend {
+    /// Creates a `GSP_SUSPEND` command for the given [`PowerStateLevel`].
+    pub(crate) fn new(level: PowerStateLevel) -> Self {
+        Self { level }
+    }
+}
+
+impl CommandToGsp for GspSuspend {
+    const COMMAND: GmcCommandId = GmcCommandId::GspSuspend;
+    type Command = u64;
+    type Reply = NoReply;
+    const MAX_REPLY_SIZE: u32 = 0;
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        u64::from(fw::commands::GspSuspendFlags::from(self.level))
+    }
+}
+
 impl MessageFromGsp for GspStaticInfo {
     type InitError = Error;
 
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 791a336bce16..2dae9f19b6c6 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -276,6 +276,25 @@ pub(crate) fn is_power_transition(self) -> bool {
     }
 }
 
+bitfield! {
+    /// Flags of the `GSP_SUSPEND` GMC command.
+    pub(crate) struct GspSuspendFlags(u64) {
+        /// GSP is being suspended as part of a power management transition (S3, hibernate, etc.)
+        /// rather than a full unload.
+        0:0 pm_transition => bool;
+        /// Hibernate (suspend to disk).
+        2:2 hibernate => bool;
+    }
+}
+
+impl From<PowerStateLevel> for GspSuspendFlags {
+    fn from(level: PowerStateLevel) -> Self {
+        Self::zeroed()
+            .with_pm_transition(level.is_power_transition())
+            .with_hibernate(level == PowerStateLevel::Level7)
+    }
+}
+
 /// Payload of the `UnloadingGuestDriver` command and message.
 #[repr(transparent)]
 #[derive(Clone, Copy, Debug, Zeroable)]

-- 
2.56.1

