Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966C9606A68B
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KSAk1s8y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E878E10E719;
	Fri, 11 Dec 2026 06:10:44 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F2DD10E719
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xXnR0I1AOnKCVAJryZihEfMMUrLN3S7yGvTVNxf86I7LCDjv1pOB1w+H+gFT6A1oLWPcxkJP+4L9BDWkSCeQ1tucO8l56mCvQjP2IE6AtBZUKQj/rsd7w5UiAsRrKYVZ7rTgrF0XWfy6m8ubbPq20fjFye4+eabPYvCCnJdot8LwqyVm7MD1kzfL/wgcdOh3gcSgDuf4dv9g0MXGv5IvOzoqtObgS4SgT4BITRS/O5y7xedb58p+L1eaXnUzchylpSEIZZe0Ed8oiCcecnYfHpb5NDNJGtZ+HyIGcsRITrWuz+6dVuS4Z6/tHGNY6VqzhrAEG3kYrZmbOR5IzV8dJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VEjPW9GRQf/P9bidfdw1NTHnpApMTrOXMUnzUY3VQAQ=;
 b=lJ9EbwfjnbNNTcb06Tvg5AWEYwS6eUKRKlmdpNYl/+zzqYV8rx6KNgy0hFRdZZw7gn2Dypz1MvB+82SmhXvbuOc/NX8IrDeO8dGOxKMO5KcAQWMwM3N5X6BjYdiuIOYqSLvcMsliA0DdMMNhwWfTgFXAzDtY9WKKaqS24oZGIcLu2SKBZae+knDePOi3TE06C3L3taO5SrmM/p2L1K3zLQPUCy7rVsc09cUKcOgj+HtOD7o7moNuCoQTPkkh4LpX/DUlulGL+VdJJO7/G832OGbb/JkBEJqKG53E9MrsZtqHYoHh6F8Y08Ses9eldPox3SoYw0+HEJvrnR/f3mEbkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VEjPW9GRQf/P9bidfdw1NTHnpApMTrOXMUnzUY3VQAQ=;
 b=KSAk1s8yFjlhuaB87L4+e2syy23c2L6SajAlocz7TUyxAFzOQcjnzS9qinLLLsWXnK/B8thSKJRXQnNWrllpbDvK/Woe4iJ4f1OVS9qm1VjzX/uLxdKcoxWJo9mGjjokURnx4HluRAJ7HAHLSPqBdSWsvNukfZTzCBWWyv0ONdSnCEwC3NDLhTSSsrlUs9GWjlcl/Qh4Oq9ArzpzSdugD3ynmNyySKwFTWaPpE99RrmPwxwoqzmJs0E0oIItPLM3tOhneOD2fY607CbcUcGXij0b6RJl2kEg2dibp0BPmMKyoKrA/h0ioLLjIeMJltDPg+KFasP5YtUrDGXgKZEZUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS2PR12MB159464.namprd12.prod.outlook.com (2603:10b6:8:40d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 06:10:24 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:10:24 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:41 +0900
Subject: [PATCH v2 12/17] gpu: nova-core: gsp: zero-initialize FMC boot
 parameter structs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-12-0b869dcbefec@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0021.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::8) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS2PR12MB159464:EE_
X-MS-Office365-Filtering-Correlation-Id: 35fba382-8d54-4b49-c326-08df574d71bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|22082099003|18002099003|921020|10067099003|261021121427099003|261009223027099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: dHdqYNXAXsGNjtDPjgNx4Hd+xNmLfq1uu33fRZqu9Qqa2PDr7KAH6n/pSSkLCVu6CvkgUYoiG2WsN2ewZU63MM38e8fv6rJX5EC3JRIeY7YymhIQyHLrQZ7wo6sOvl3grBj0qjx6z5yMwr6jPr+vRdw+fpcafJ7YjTZ/5d+N6m+eQcNYxj2ghCDhYdw1BSkxwbHBPth+IHf2c3BWWyoyZWJaiP2uFkYb1G8RLHDm6cdD7b+RnyNxBOueWM4U4EHrpllkxTW9/1tsuxMVv45myQjGj2nokskr9+BOCT5PRzbBvyNKNp7ApoFq8FISge4dU9r94Our7XhecWG+ddRLXygErcz+T5DWPh8+B6ntyW0avvj1iKezBDw38goUiEHdmehpM06Y1R/i9bn7bavRbgBzriXsJrhGjNLyzPQNMNAh3lkJxkSMJzdp4NstXr/ofozN4WJ1c/3yVS4yfneynUYvjKGv30KfpOa6HgwG1u6lCY7g4YQiVLktJ9oFuJTvszE+qQUhHBps7XTuPx1p/sChhgTcgAtP951PNQHVAgVtKf5V2tKJ0frTctcDwbWPBX4BlAIqwDoJAbb7xZgZgrHKxKb/dCE6tIfo47g64rkp7ubsMjdZANizUkOPZ0PRv45iGebU1IO93VvY3UGK0xFGqzbZLTOSqavJzH2fdKMU1F7KDLgBrFIdGqVfWihAhXR9uTYlSoRDgAdnRzwHvQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dWJ5eXBiMktUejUwc0d0NWhZZ2pON2Z4YUVHbXVIbGprZ3ZyT0xGYUlhQklx?=
 =?utf-8?B?QnNZaDFkTTJESkY4a2wrTmtWa1J3VXRoYlhmS2RZeXBvQ1oxQ3ZHN0NSKzJr?=
 =?utf-8?B?cThzdExUNzNyTXhGQzM1RlAzNTlXK0ZxTW9mT29GQmIzMEF4WVVkSnVwQkRq?=
 =?utf-8?B?T1BWWW5YOXlPUURESEdnNWtOWXl3VmNnRk1kc0M1NmRPMllPZmIvcHY2YkNM?=
 =?utf-8?B?M3YxdG5mZnErTVBWYmZWNkxialFQSUtIWnlGcWwxejVzRDVNV2xWeElWaVRp?=
 =?utf-8?B?eW91cW5KdFdxSzdaeVVCOVg5a2RqL1VEbmE3alQ3cjZkUXgzWSt6YmlhcUMx?=
 =?utf-8?B?REtOV25GYmdiM00vbnZjYitwQ1dqZms1R3FkRGhDWUhra0E2cno4S0lnNkdU?=
 =?utf-8?B?a2xveUEzZUZyODNkT0U4QndueXRRdHF3RnRrbGtOWGpvblEwT1p0Smd3ai9W?=
 =?utf-8?B?cFdtbHR0SmhNZS93Y0J5U2J0RXg0bTNtZ0VTRDIwYlJvLzZTRUQyWjY1M2Jr?=
 =?utf-8?B?aWY4UXRqdFZ3Ym0vSC9ERkhSeHdZalduTjZTYlh2VW8xZlQ1Yy9wbXpxdUt4?=
 =?utf-8?B?elFEbmxnL0Vlc09aZmdRMDFRckF6R1dydU5id3NhWmhsKyttbzE1SVlYKzdL?=
 =?utf-8?B?UVFkTjk2dXp6cGRzWkNWR3pqcEpFM2FFK0dMR3JLUWZoZnpqaWhxa09VQ2di?=
 =?utf-8?B?VVBDYWtzWW5NYlpjVHU3OTlscDNxanZBVGtSNnM2QkV4cFltVVNERko0VjVl?=
 =?utf-8?B?SjlKRGtESWovVS9FVnRsd1lobjA1TS9UdGFvT1NQZ1NERVFoTm85a044Nk44?=
 =?utf-8?B?Mk9nSU5HZG9WcW5UNHFabk1DRFV4bnNBQUtpVWx3MkdudmdGN3BLakswSHVD?=
 =?utf-8?B?dGhNSS8vQTBNK1poZ2R5Q1ZzekV4T2FFVEtZMWJiS0JJQWdsYWgzcmZqVHZP?=
 =?utf-8?B?ZFR6Ti8vVHczU2loTE9uc0s5eTJablVjVDA5cG0wNytxdzlVdzN3SlFnVzQx?=
 =?utf-8?B?YzUvZm55NFRLdWZSQUZwVkRad2lldk1lbjBSU3MzNy9HNElYSDhsV1dOWmVW?=
 =?utf-8?B?TDM4bmcxcWRoK1UvUUE1S0xqSGtFRVBxTk4xNUtON1V0N2R3K2lPZjYzNWJY?=
 =?utf-8?B?UVhqbTd4OWFPaDdYNk1QampSQWlQeFRUZzRRU0NDUmlIc3J2NDdDZDRFOVo4?=
 =?utf-8?B?Qm42eXdHcmtnVjNrM0dZWFd2ajYyd3ZoT0FNTE1aeWwyNUpDeEJldnArek9n?=
 =?utf-8?B?RWYvb0NmdzhmL2RBcjFNdlhrRWpRRVE3KzRxTStyR2JDSVp1eUVsbUR4eXAv?=
 =?utf-8?B?MXBYUWc2VFBKYmZxOXNmYmNjUUZaQ2ZPblZlVjBNYkRoWVBoQk5HY25tMG9L?=
 =?utf-8?B?RE95Y2FPUDNOQktBaVdwRzJpaGNQMFRrL3B3RmdqV3NpMEpJenQwQmR3S0dM?=
 =?utf-8?B?VnphSjZ2Q0ZqSTRjVXVtRmlFOEZ0UG1LeC9QNGRNVVc0MTUycUlvQ2NJTm9y?=
 =?utf-8?B?VEc5MmlGenp0NFFTd0JMUmVocGx5NnRhNGpGYmZ6cjhsZnlBR2JYL3pJdkUr?=
 =?utf-8?B?UUxVR1JFamhycWhQYTAvY00wT1NmY3h5ckRhbWJ5ZTI0UDdiQ3F0WFBSeXlD?=
 =?utf-8?B?NGlXTm4zUndXTnB1MEdWajRtTTFNV24xYzkvZ2hleHo0ZHdlMnpyOXI1cEpm?=
 =?utf-8?B?dFFaL2RCR1FnZGVEbTlLM0puRzJOYXBCOWV6SkFTbWFjbTRLcnFja0RHM0Ur?=
 =?utf-8?B?UldvRHZHVThkeTh4Q1JYd0ZLazByeVR0WU51OWRsaEIyZ1Q3Sk5yU2U1UWVr?=
 =?utf-8?B?c2ZBcHl0RFJCMGxyN0JVZjRyaDF6Ukp1L2JSMStSWk5XemRqd1J1YzJSM3Vo?=
 =?utf-8?B?WXBqNGJ3ZzZrRGd0YU9uaU5oR1FWckJNYlpHelQzRFQrRnhON2FMWVo0cTFn?=
 =?utf-8?B?azB2RzloUEdCR295S0VlRURmU0Zza3ZFRXBiQkNienMzMzdUNTkzTlAxczgy?=
 =?utf-8?B?K3Z5YmVOZTVMUWtxRm1QSUw4L0hCNWpUNnJ4VTJ4NHF6UDRjWVJnbnBOekhR?=
 =?utf-8?B?NStjckR6dnVBMFZZaG9iMGVtRitYRnRQK2RSdE1NR1NJZlFTRmR0bmR1QnRr?=
 =?utf-8?B?T2o0U083bXNBUUE2bG5NS2k4MGtrazVleHZjaGt5RXppdXNmUXdjWkVwL2pn?=
 =?utf-8?B?VDlNUklzNTB5QnZERHpIYWNwODloRWJEbjhEYWxuOU5DK3FIQTU5WHd4TkRa?=
 =?utf-8?B?MzlPNFh4NW12OUhqL2tpSUJ2cjN3MTBVMGpCaWRXSVJzT2xSeHpHanBjZk9w?=
 =?utf-8?B?eVVHM2s1eFVleFFTREdTSnFkeERZSFlob211U2RkcllFSzZieUNqS2xDaDVR?=
 =?utf-8?Q?E4HHzspjJesHwdPEGZHDnGahy25AbEhwIBf8vkJVRlaMk?=
X-MS-Exchange-AntiSpam-MessageData-1: H8sf2vJPtX/9Ow==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35fba382-8d54-4b49-c326-08df574d71bc
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:10:24.4201 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y4XxefKPGB7wkToZkMTvxQIygTZLrWoH8FbKNgUEKKILffjj/vveB1eIdv3faN0fHq2DwBA3PZM/gFw7g2EhYg==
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

Use Zeroable::init_zeroed() for the remaining fields of
GspAcrBootGspRmParams and GspRmParams instead of naming bindgen padding
fields, as the r000 bindings replace those padding fields with reserved
and zero-defaulted fields.

No functional change.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index fe4e3e3d3283..08be50cd6eca 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -1263,7 +1263,7 @@ fn new(target: GspDmaTarget, wpr_meta_addr: u64) -> impl Init<Self> {
             bIsGspRmBoot: 1,
             wprCarveoutOffset: 0,
             wprCarveoutSize: 0,
-            __bindgen_padding_0: Default::default(),
+            ..Zeroable::init_zeroed()
         });
 
         params
@@ -1277,7 +1277,7 @@ fn new(target: GspDmaTarget, libos_addr: u64) -> impl Init<Self> {
         let params = init!(Self {
             target: target as u32,
             bootArgsOffset: libos_addr,
-            __bindgen_padding_0: Default::default(),
+            ..Zeroable::init_zeroed()
         });
 
         params

-- 
2.56.1

