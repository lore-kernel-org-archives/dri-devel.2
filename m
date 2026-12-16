Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C2C606A33D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ughL3n2Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3785910EC83;
	Wed, 16 Dec 2026 02:29:42 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012002.outbound.protection.outlook.com
 [40.107.200.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68A1610F543
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AC9U7+Zibc4UNDFZva1H0jgxnLRuJT6Z/FT6cs5WcS5u/v0QQmA57gveQnJ1cpPw3azfMpoj4GCPd92WvtAaUxpm/rADxbcMOgxY/+JW+02ygPFoqeANBLfN7o1eMh27N7yyXlK+YFVYF3dML+V78FEybJVh+bncxOBhzFHZbQJKon764SK6XskHipq+fzqOaM5o9PE6/DvEPAaSe/OtIrXwMjz+NPszPqQMlSbdIGwPPzVoWjmYvMFsijmTonwJw6tGCO6MeBO+DvH7nCytcoFE9TEEghx7o1tGvP7EIRwS2b3xyPmTFG08FY+iFcLbVyZAjG/3kAsJKWaYPUo+xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YGyJ9+gJyCh6fN2SxAacA4feCnTpjkrrYp+3wqE/yqM=;
 b=trhSA2jJHycZoXH7OfWJZEd+4OGAYHJXY49Qd6d8YyptQ425Jj/2d+jYQkRJPQdwu2mfbey3AdcrMDSwnr7CchcBFTGzUEhjyYZ+dZNn+vVs09BvhN98CKlWKvRg0rmQwQTFtZpyCDrCGjNArC3nsVN2XLRiYOU1JcAOWmGoI21UzVf8s2nOPpY3SGhXDgPaAe5qkr5wj/WwjfwCb2sWJHU250YcRzLQ/8MQNDxNxrUDR0nutrSnhy/DD3BgCBLhgTNGEK3aCqjp2OAIpaj19d8DO590D4f190DXHusHOBgEks82x4f0MmrZmerEmz1s6airQEW5YfhYGa39DtVkvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YGyJ9+gJyCh6fN2SxAacA4feCnTpjkrrYp+3wqE/yqM=;
 b=ughL3n2ZfdGvPC8qYC6Fc5CpuR9hJss+/ivYFRAQ9JKtZLD0ODFtYKHrfr5Yqqn2GFjgov8/gx5/hM2fj5aS2kb3QdMlgQvXJXOuimx0vDqxulgOlYXuUB/BefHQzof6Wj5eCVG/7os8nn8XI5fQzned5lOR7KJw7HlRH3t3DGSIDW7XU6xG4sU3P+8cx00hFXm4KSgG1iuoTm/GNJjGTlVewpyocgfeYEyDzPr6rUl7sVDsEANlf1pvvjrBj0wVRjyqAtDsl3che6iLztnjAYvh8llC0oS6i1VoKSlO1pgAi33pSZH1XYydH7AUa5XTLufwKB5M5r4+T4vGYW838w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:11 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:11 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:45 +0900
Subject: [PATCH v3 10/18] gpu: nova-core: gsp: define
 GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-10-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TY4PR01CA0103.jpnprd01.prod.outlook.com
 (2603:1096:405:378::16) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: 67174848-ca33-482c-9dc8-08df5b1c5e87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|3023799007|921020|18002099003|22082099003|261009223027099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: des1w8/SjuRi86VzI5ppEZQcbBOQXpDRdEZYUarAMtbFs63Jc7e0hKIO7tWSsIY4KI4MGApNwZuD5zHmZX8uckqltQ7gfFbFjTaz1NHu67FLn9t0G1Iq7BR0MVk3Zjq6njHFB5fQ6G72tBobPIRiaBm7Ce3AQeVZFgrHR72NPckt3fFrjGh0ub2EyC99bxP2q21vIFFHd26Epl1Ku6UxuxuaN0phoPgB7CsDWXIYPahnMSra4/IfEJn4/63I8L0LgIivdhwQnkAs4LsObx3GQgVJr/1H0cH9kn1bZccdyP1zJ+5uNBJ64aYgmIGLKi/N19kc23VHPTuv0klryAv1vyPU3oUTA5U04c9EN7PWv/Fpgag+foARhy7STfs+fS393Giq/sUilsvboBtUha3qtg20u4Vm4r9kgpmiNRpONTrXF6aM3Xm4NPSSxQuU9Neuv4V0KiuN4u3m1TaVHjH1eG8hj5184/ebGkaCoZFV8guB93DmVUVPOERSAMBhQpXoNxmlmJO7NI9qo2xX4C9QmKacjUN5zuNQWZdT6gSgMmtQRPgQlxqaMXSFb+k1oPp80+7qpbzSTyM900tkFDL+BVRxRi9CKo3HWK8ps3EXbWM25K14C8+bKlpI3vu5Qgn1Hztsw54pgk7c80rSyM/gsigAlDJbr/tA3gVHn5pyye0StqykgWWYVvEfqIDM9Eo0OZUFIcDFkLBQrr0Jx41txA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(3023799007)(921020)(18002099003)(22082099003)(261009223027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TzQ5MlZOOTBkYVFuaGY4cW5BdC9VeW9KS2pkMGQvdnVkZUFEa2YrZlIzVGl3?=
 =?utf-8?B?eGZlT3RaMjBSSjgyZkJ1SUN2bFNqNG5OREtHbS9wL2Yzb0tFMVJnWWdLQXRK?=
 =?utf-8?B?RGRCRC9Nc1pKU3VvN3ovM1FSRnhRZTVndmE4ZGt3YUdaK2dKUWx1bldUM2Y5?=
 =?utf-8?B?ZXl0UXJhSUR4YTZkYm9nb3ZWdU5QQ0RxVWc1YnFWOE1DdHJnMnhIZG1KMnlh?=
 =?utf-8?B?YytlbkRNNjJsWm4wWnZ1b1FjYk5keS9SNzlwbHp1VGtQc2tsWGhJa09jQlVX?=
 =?utf-8?B?S2dhQlBQRmt3RS9JVVR3VmJVTnVLVmpacDh0UFR1b3VPMWhPSWxXQzE5cmlp?=
 =?utf-8?B?cTdHT25mT0xZdmZLbld6MUNyWmN3TlpGU0l0VjJScyt2Ym5lMCtrNGIrUnpH?=
 =?utf-8?B?UVR0VU8wSHpzWUxLdk52dkd6OGFSeEhMVDF2a0Fvb3pZTDBVYkUwN3poLytR?=
 =?utf-8?B?VStvSmVDTlp3dVBXa3U1aGQ1YllMT1BvZlppU0ZrdEVkeFNic2NMS3A5c1ly?=
 =?utf-8?B?MGgvbm40eHNnNGlYV3ZtcjhTaGFYNFU5eWdLU3g2Y1c0Mjd1SmczaDZyWEl6?=
 =?utf-8?B?ekhxOW5DSXpHKzJodStDMU1JNElabjZRTFhxV0JKamhQWjBERnErT2ptOC9T?=
 =?utf-8?B?bjZWdDgxMTkwR01tQlphTk9IcU1td2RUU084WDJaOGpGK1ZHTmlDczcwOURr?=
 =?utf-8?B?RTlKWEc1Q2ptSDFJdnU0aVp4amwra2t4aEVRMkd2K3U0cm5Galk1Vm1sZ3da?=
 =?utf-8?B?c3pqNnZqVlAxWE5UWmpSU0dHU2ZZb3dHK3VUWmM3dDBETFEzTXNlRWNXRWdT?=
 =?utf-8?B?aXN4Z1RBRjQwSitjMEJDU3lXd0swVlZ0SzlmdnArVWJuZUc1TE9kMkFCMDh4?=
 =?utf-8?B?VHpwNmwwdUIxakN5Tklib0syNEUwVDh3ZjBBOVZuS25zVTQ4QjBpYzNLY1VM?=
 =?utf-8?B?ZkorSGNnNmdIQXYyOGR1SUZxU3RlV00wd0FCdzBiQnZRVlcrbDhPUTBBNkNQ?=
 =?utf-8?B?eDhjbHBNRncwL0owam9KQWtlWXRGdG8xZlRXUDYxc0lUOHFCak1aQm80WDZC?=
 =?utf-8?B?V1lOTFBoYWVNL0RwbXhBbzdSenFXN0Z4cXp5U2FqWkkxOFZ6bUpHZWdsTnpB?=
 =?utf-8?B?MlROaEZIQWZIVTlIM2VSK1BrZ1UwOENuR0pRdE5MMjBGalR3TjNPZGtnTkZB?=
 =?utf-8?B?ZndaWTVOVFVobHFkOHJRdklVRko0WUU5ZEF5Q3lsdWJZUDgrTUJJS0FIcEh0?=
 =?utf-8?B?bHFGdDQvdHQ3S1diNUF0MlBDQWd2Q2I1QzFlSFlWaXJnWmt5cksrQUUrZzRW?=
 =?utf-8?B?eCtaZnFFdVhNRG1LamVFK3BsRFZCSFc0UTdCOCtTY3M2cTNTTjZjTlEzWU5k?=
 =?utf-8?B?QnFqQ2Vmb1VuY1BHemt1VlRGa1JxTU5NZGxBTUlZc0VOaXQxVnY0MWs5UFpt?=
 =?utf-8?B?UGdEeU16SEFjclVYeGpkN3JOMjl3WDV6QUNDVURjdXVUdXhqczRoRmFDQTBk?=
 =?utf-8?B?L2RidENFZVh2Y0tMZmxTRXVBT092TTNmaEV3NXFGQ3dGMWJTUHlOVm5sYm5T?=
 =?utf-8?B?N1RYU0JZWkJKYndLRVRDL00xNXVNTW93bStNaHU1TEtaUGh1UC9MZVlrN2s5?=
 =?utf-8?B?QWFuZENPNzk2RHZ4aGwyOHdRTmFpVlZzaE1JdHlyRTlObG1uZWZsTlpmbHNj?=
 =?utf-8?B?ZFZ3ZER2RmtBM2hQVndYWXRxZ0p2aHFpalRwdXozRVhnaWFWMEZOZTByZW1S?=
 =?utf-8?B?OVI3RkswZVQ4d2Q2eWZYNndjdGJ1WkZCOVp5dUU0VVF1N1EzUXdSalJLeTZI?=
 =?utf-8?B?UzVnZm1hd1ZyWllHOWlXSTFMMFNoeEx4MnoxODZtTENKbWNqM2xMT1RidGVk?=
 =?utf-8?B?dGN2VWhCWlNhdUlnMHpXbmdBc3RlWVhJcEt1L1JkcTVxcEwrd2JDUWFqYUVI?=
 =?utf-8?B?WjFBcGwxaXpYUlNKbnNpSllpKzFvZjYrMDR5OXZTNUxZM2s0SkdObnlNTE9v?=
 =?utf-8?B?Qi8rUmRpdWNvSkw4LzlLejVKbzBaK2VhbkVQbGxBTnRKazNRbXlWM2FMZEpa?=
 =?utf-8?B?ZHlkT2hMdmhPcEJTS2lxN1dkelBseEl3bUU2SEZ1YUc1UXJ5bGxnd3F2MTlQ?=
 =?utf-8?B?VnNUNTZwOStWWEdEVFZ3Q3JPbUxYV2pib09PM3hUWStxRWxBT0k4ZkRIdTBH?=
 =?utf-8?B?UUh4bjNiSmxYUG5JUFRQYmd0cWtyMENpWWxGWm9WS1pMRG85aG1RckhBMWhm?=
 =?utf-8?B?ZklwWHNDbTRhTk9wY1dnRkw2akk2OGRuY2lwdzhsUFBjUzdKS1pibU5XNkcw?=
 =?utf-8?B?aGpSaDFFUURLSzc2RXNJS1UzT2lYQUNuZTdyVE9Wck5QTGtmSXdFYXJsRUxC?=
 =?utf-8?Q?3RSBH05FCv40FFbPYCfSmNcckU32xU7araVE2Pcltv9UU?=
X-MS-Exchange-AntiSpam-MessageData-1: Nyg2XoZPXsTxrw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67174848-ca33-482c-9dc8-08df5b1c5e87
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:11.5850 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0zjY0Sx0Tk7UuGun5QY7453fDQik3WwTkdDdoa9DNyxzoFIRevvyprew8ifBhGg5Zs8U0htxEHnxNA8w6JG2Rw==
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

From: John Hubbard <jhubbard@nvidia.com>

The r570 bindings define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX as 64 KiB (16
GSP pages). Starting with r000, GSP-RM no longer hardcodes this limit in
its headers and instead expects the driver to configure it at boot via
MESSAGE_QUEUE_INIT_ARGUMENTS.queueElementSizeMax, which both sides then
enforce on sent and received queue elements.

Define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX directly as GSP_PAGE_SIZE * 16 so
we don't depend on the r570 bindings.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index ee861b47eeff..fe4e3e3d3283 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -68,8 +68,9 @@
 };
 
 /// Maximum size of a single GSP message queue element in bytes.
-pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize =
-    cv!(bindings::GSP_MSG_QUEUE_ELEMENT_SIZE_MAX);
+///
+/// GSP-RM receives this value at boot and allocates a heap staging buffer of that size.
+pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize = GSP_PAGE_SIZE * 16;
 
 /// Empty type to group methods related to heap parameters for running the GSP firmware.
 enum GspFwHeapParams {}

-- 
2.56.1

