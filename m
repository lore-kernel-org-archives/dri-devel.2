Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFEE606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=moeKtQ0M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A21F10F927;
	Wed, 16 Dec 2026 02:29:49 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0529210F543
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uzR9KadorixgPGscpmGjZxiEDLGDSMX/FH5ikYOV4sV4PzMqLo+BECPcuBNw3rQICKmBkjztG9lkxVXfDAJfu+2ktWin4C8YcQuvLU+4S38zKSz7Cqc1zzl4+8o6MRrdhw6HiSTOQWSKY3gbJuSEPjLNzXJHDq6m/fJ4yLdectPg9r/klCVpViI8oW8+z02zRgdnfKH7ZAR+uztziqD1oNHgIy2LhdUXufHBRDvCcUBMnNomynzymeQKRn6PmgcC1PkNS0BlVHHbOmBhgoomC4rmbYVB1QhBzdiBe6e+rwThqkF93Rm4SehMzQP8W9lAHaHc0tz5hZPYrWQK3VrgiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VEjPW9GRQf/P9bidfdw1NTHnpApMTrOXMUnzUY3VQAQ=;
 b=AyvasHCm/TDn+vDoZL6eVAxPpaT0DgbeNkf+f0A4tN1uNZUWQQSTRA7V/ptN+gzTaEPNgQ8Rb9MBeFnClvCvKpPGPTlVyrcVQLguDkNu+7eKCTtJebXh5IdSAPIfFXY8EcqdQgUdCWJK3FWJy9qj8vvkd7y1YnQiu/4cUxhCQtfe+PACD3gPYf1xAAe61qVhjNdVsuX3Osy2n3dFz++xoY35HG2uU1+28XF6HxSpB5yWknhPNA+8Ayw3xOkgfy763SRtIYqhIYyJ+qv4BeXcgzB7uskdFgzcSEMXLrbVNc41qZYSuYzTyTWbZQMjRvj1o2B2BMRn0Z3xeEpFSjaiGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VEjPW9GRQf/P9bidfdw1NTHnpApMTrOXMUnzUY3VQAQ=;
 b=moeKtQ0M2k7mge9B0MkZx8sXR8QAhy8433T9Ave+83CnUsOGwAVSrl5WjLMZk4y4trjodZmCsiL2sWcNbVHJ8CsqhiarIpapT8XLjGiaEAFkaTuB6d8sysGglZkeAucLqfDJtqrnXxmrfzl8WcIKXgU11cGZsluwiS733vmpbuVlTPyo1gU2umwkg5bIKjgcdCIGe6xuYkSGFMz3Ui5n+ojaiGzrrkLQCUqwGIq3BooXCUjnYJ6q5xPjU+hFXcxTiP6II45LRBNSicSymLbNuEFMVb4yKAymdEs/XQFk1W2d2RaA+uSN1aYq0RowVIia2aFBSCqWy1sJXeBO4SMOvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:22 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:22 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:48 +0900
Subject: [PATCH v3 13/18] gpu: nova-core: gsp: zero-initialize FMC boot
 parameter structs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-13-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TY4P286CA0026.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b0::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: a5fea2fa-8652-489e-654d-08df5b1c64d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|921020|18002099003|22082099003|261009223027099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: iE8YbWuFM2RZk4Ojp9ea9MBpewUsDiecuYfu0YHvgsY426ZKjlXHboTQjh/DgFZidEnThvhK439VCbp0Hru1qYMGbxvfzPmD5rOCoVr5esflgWNhvJmr/I/ytOj4YdPhoMXVLlfNILAuMCeiDyqXdBEYjL5SGkvcuuTHRMrIqV0ksPOkvsHiIaEuBDUFOOFZLOvJAZspbApY3Y5fF13xHdjmkz3CfzA/OFUEHlac3pE7PJ7RPsSsV7ekE49R0GyuvyLxnENK24gAeAjCRXm8t0fy5r3nsvlEo/jOpT2EnmEZxZo2k8HyvIlm5P4PK2CAEN9tJLxlE0JxoYQsra73HCgr15YBn1l9PMKOozo+U3HJFne0RUUKajrO9mCPT5DXrGqMQsp8B1Rarmxt11Hi41OGa3PvosKHVDe418z6fmq4en9dpvDN0Kke8ULGUrcjipFcytHHu35Bo/mwNNyfdRi9KGX1XeJizCZnC0rHE/XXTA2L5y/jVVuP6SmYHRjOjSbta1v962FZ8URVUmdsZ4Qm/6fA/tyJCXKq9hjdJt56HGM6C+bpvFH4uD5yYjeo06IoSYnhPNCezYDTW1ZWMRbQqvKRGugjoitRUOrzlt0sAcvJbRmIKVln8VJe8CC2dKqPwUb7bWe/En6f2sPg52EKSQNLAMYTsskiDvv/X602ELUphKKRJJ/IlVkDwJSwJ+MHQQFxD/b8sq70dZjL/A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(921020)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MTg3b3YwendTNm9TeE1PUGdRckZqTmlrNnZITlZxNTRia1lyUFZFejdtcGow?=
 =?utf-8?B?SmYzdHN6R1B5SHhHK1hWbGJ0d1dGV2IxK1lZdDR1eGlKVFhxaHMzaGJkeFdI?=
 =?utf-8?B?THRmWFJNUm9FRDBMMWpYNjZxaFlpeklmWDF4YlZiSjVtelY5TWJHbVRPeHVD?=
 =?utf-8?B?VWFJOFprSmVTWWdOT3lySU4wZ2hwTUZJWVlVZUxkZVRVbWpWNWRHeE9zNmo5?=
 =?utf-8?B?ZWRRdVE4bFVYTm5uUUtUb1JXS0NJS1Z0RXpxdkR3RlhGUTBpSTU3Snp0Ukp6?=
 =?utf-8?B?dHEwS2ZramFvci91bllndENCb0FoNGxQZE0yN0U5SVBDM0pNcFJ0a0lrNnRG?=
 =?utf-8?B?UHhDZVFzVFhaeE1NNWFMclNGV2N5WE9MamRYNnJLTmZFYW03OUFSNFMvWkt1?=
 =?utf-8?B?bGtjMTRYUnVDREJqTzJiVEhjbTJjTW8vek9nSUVnaVgwWCt1U2JLdDRrRXph?=
 =?utf-8?B?dENnQjVLL2k1NDNpM1dmTXQyV2tyenI5NjRCTmRnVjlDY1ozeHUwZWczSkxE?=
 =?utf-8?B?WDBvd2kzcG5JeWY2QnMzL3YrODNyUmVZYzJoTm5zT2ExNXVXVjB5bCtJN3I4?=
 =?utf-8?B?V25VWVE5QWRlUzA1T0R5ZGlrYXQ0d1hBdU4wZ0VIbGFySUx0SU1yMFp3M0dS?=
 =?utf-8?B?dXdkb0JQRjVnaEFzQkdBWDRUOXVGK2ZPUXBEZnRRRWc4Q3dKekFEMVh3aDdY?=
 =?utf-8?B?dTJFa2xycmdHVjF4YWRnODNsZWViVGU0UnpSVTUxSXdPL1djV3pvS3FlNXdu?=
 =?utf-8?B?S1BpNXB1bGgwZmdLN1pQL2hoZGM4ODh4YmkxVUxEWTAvblYvRTRLZ1g4RENh?=
 =?utf-8?B?NStvV0MzdlJqWWhKaXBPODVBbDh2R0VsSy9WUTJXMDVGUFhoa012Q3REVzNh?=
 =?utf-8?B?akY4Qm5wNUF1ZnBYMzlSS3MvWlVWcTdYS2hQVFVuZm9WOVBib2Y4cndRRHVh?=
 =?utf-8?B?UU5yMzdDc0NPVUs1SnBMZndDcThnVW9YWHFrQUpBYlFGUTlRYy9MVUp2bnUr?=
 =?utf-8?B?WDRzaER0Vmx2V24yU3Z5UTRpczZJdUtoYXArb1NMZStxUGFtZ0dKU2VRbGZO?=
 =?utf-8?B?ZlJkMUlsbDVxUkkrVytaM0paSHQyMWN1VjdwZzZ5WkErMGtlaXE1UmlrWXRH?=
 =?utf-8?B?QXQyK29JNGIwM2s5ZDBSWWZnRVZPcVlmdGMyN3dvNnF6MHFjY1NIeVNnMzJ6?=
 =?utf-8?B?azloNXFLVzIzeG5Sckl2Y2RSbWg2RE1nS2N4NDdJMWMzU0JoTlIzNVBRcXRt?=
 =?utf-8?B?YmRPM0dCOHduWFo5SHhDR1dKeGZvSEJNUFRHMlpJcUx2aGpla1NKSjdNdkhh?=
 =?utf-8?B?dG9GUFZhSEZZb3pod282aVRzeGFnNXdBTVlaNzlXN05pY3FmNDE3S211MUZE?=
 =?utf-8?B?clhIcUF3UU9CZVhYUkN1NFNJM1dlUTZ0Kzl2WFZZTWcrcmllelRnK2hoMHVP?=
 =?utf-8?B?SHUxVWZobU0zSUcveFpMV1hzMTV2aEJTV0VDTnd1aGcyYll0OUJPSGNqejE5?=
 =?utf-8?B?TnhMMFlmKzVNdGFvcmpEU3FSVngxY0ZmQ3dndzB4cVhuSTBPYkFNd0JiR2NE?=
 =?utf-8?B?UlNrSnlsbzY4K0FPUVJjdWttVW0wTkh0QzVldTRTTjJTNUMzSXA2SHhJTzA1?=
 =?utf-8?B?TW1NdDhvYjN2TGp6YkRnZVI1blg5NzU5MXRTVWl6OTRFRXlGUFArWFNZdU8w?=
 =?utf-8?B?VjdOS1NYc3dIamNWdkk4Mk1hanJLaTNqOXZEdDgxQlF2c2tXelJDdGVGdy8v?=
 =?utf-8?B?WmV0ZVltam9OeFNUS0kvb3JkcUh2MHFMZmxjWlNvOVVobWJxMmVMWlhYZTNC?=
 =?utf-8?B?cVJscXNJb2lueDNJU0hSN0NlU21PeWFNK2YwSXBaUjMwcG1RR21wc3FxN2Qz?=
 =?utf-8?B?YTZjbnhzQ3VtaHF5MGpJajhZNUdxU0cvdWlYSjQwMTJMNXpYRUphNElEanBy?=
 =?utf-8?B?V29zcmVXMjl6VmllOWdoalo3YVRSamM3djJFYUJoU0JEdXJGVUdyaFJBQVR4?=
 =?utf-8?B?TkdPMUhQMnEzMk5YS3ZVNDRDR0VnL3czSVVhNWNrOGJRV2d3R1k4UDJ4N2tz?=
 =?utf-8?B?eHZFM1hYempvOEJ6Yks5ZUZNTUNCTU9uRkRwZTh5SkJHcndZVzlMK2cxdmJS?=
 =?utf-8?B?ODB0OEJIbTBQa3phMjF4VDdIVVQ2bzJaT1ArWkswVTlWb3dDb3N3V1YyWExk?=
 =?utf-8?B?VTNKNW5RQnJzU2ROVzhFMWVEVkFqY2UwREl3UEx6STZ2QTdtczNLSFo2UXdo?=
 =?utf-8?B?QTVjV1JJMUxWV3RuWjdGV0xNc1RsdDY4bGk4Ty9pUXBlTVpTdEN5VkYya2FT?=
 =?utf-8?B?SSsza0ptdmdnbWprNm50Ym5TN0VuSEtaKzMxZzFSK2R4MnVhakUzOEI2b2w3?=
 =?utf-8?Q?olImEaZn/SWUBewAqGnYA6KmXjecExjnCi8yKBY3fDk0y?=
X-MS-Exchange-AntiSpam-MessageData-1: 4j/Yy81vWfjQ8w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5fea2fa-8652-489e-654d-08df5b1c64d3
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:22.3962 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6u+csT09SRw/0ikqO5VsYAYMHEzYC/d8FiH4uCcUgBfGRPD7/CwGchY3+EAphP44jsNUi1mZB7NUz3fL2668Kg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8073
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

