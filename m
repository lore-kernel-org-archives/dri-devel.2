Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4283606A697
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PPedMgdB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 211D410F14C;
	Tue,  1 Dec 2026 07:16:42 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012054.outbound.protection.outlook.com
 [40.93.195.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D30E10F07A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 07:16:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZeYN7pG31u6J68o+CciAq/20XjHKPtPeTfikcCfj5EGUwduCxpAAF/b3q75vsGFbZa0PNedZsja+xqE/1SWXCey6/6VMsVrR+r6GysPNpxtKTsffGsm/Vi+KJGG0pRqCOIBtXrS1WihqpFepRmpUFywm+lpjp6LNsbF3komY64HwXfmxXl3zKHwpVxS05pBhuIpOgvZWMxqGnilegUjdmdWewme/GuF4zEoTl1RX3bmmwLRaVkG8b9D8DM6V6TUD134EGIo4fqYHKM5AHYmB/jmbKftxMQUtNq9HCcfEdxxN3IfXHGb/nvH6aElTkvha6xh6DTzd6dFJuAu/KIXCXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jl0ydEcQSVkjDwrFPZBnp/GJva9q1My4ZQgZbNIcJLc=;
 b=Q9y+3SVHBnb8Ofrf9UVUJEAIbVt/j17Xnq+DLEfnyXH51ElewUeg9+Nu1ivVT0VJBhJoDUBpPtPNarei6Rrb7GfUAozPjLzS6QgKRDfHBOSbkR+qN5PB96uaKjljNhO9Kmnuor/vP72nNLTdr2b6sG7RvfMgEKtpnaT5hQHd3uBbjvxv/RTnCTCD9vqIbFNPVbZobz+oPr1NU//sI401zUctxquZZWvLAjlhYUx313Qd51q4OOiHwqaKf8/FvjUNg0FCTv5mGfhcZBuYsuDOD6ojwg3wFbEHCSD1mvp9Zlp8L7ZXa/+IkTZCT2F+eCdE1qISg1Uce5I2aN6SAo12UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jl0ydEcQSVkjDwrFPZBnp/GJva9q1My4ZQgZbNIcJLc=;
 b=PPedMgdB/6ktL60qVdhMo5SoS9ATNx58bgzl8C33lbsOSfvkMiSi2gzzy5TWb/fYOcn6gvpbrDF9mEyJmZJGkGiu8ZKj+ZlkTq0tGJg6LOo7VpZehUZ7KTddqRjCpLdW8fFf2elxPzEmcEOa84a/KHuzn54DM9Rdy0mDP0RKPf0WL9t1Wc+HjQwlyhT2EYddn3P1E9z7Y5bdW3cidMRXCIfv0XOYMmrp2mOenqImUbl8pORpOKbNyiwXp+xcitXYWV/Kl1KCNAkl1BTICXU2tzLO6qARqspFXLR01HHrQRyPgcX14AlS4ekKKVXQGSpFrYFRWYecYiphHYmFl8OTXw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH2PR12MB4293.namprd12.prod.outlook.com (2603:10b6:610:7e::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:16:26 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 07:16:26 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 16:16:19 +0900
Subject: [PATCH v3 1/3] rust: bitfield: add missing doccomments for
 associated constants
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-gsp-dbd-v3-1-3ec5deeaed2e@nvidia.com>
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
In-Reply-To: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
To: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-pci@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0055.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b5::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH2PR12MB4293:EE_
X-MS-Office365-Filtering-Correlation-Id: 8174d4e0-c0f0-444d-7f5b-08df4f7b033c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|10070799003|23010399003|366016|6133799003|22082099003|18002099003|921020|11063799006|56012099006|261026121527099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: efOFfvPcEnHOjznWWUUfUyOk4G9nIWg9ig4Ho0FB/szt8yPHD0XYjma10WkcukIIj4NENmMlhS5smvMoCMHt7TrpTbluRcv8skE+z7Zk7rEdsVqXkkyrRsvG89qpMTwa8MUzlltuPdH5aEUuz0Rf1gYFYA6TnjLKXKUYT5GGURKcYuib5oWx91OC1sBCWeFdTxO9NRNDxi7mmB8dKZesZqA8l45SkE/W17G7dV51U2YoaIQ6gVBjXYruXC4oT6BIvCaa95GZKp/hSdMy1FUXlVaotVD3iF4hupANPAHQDtPduZxuB9HfuP5m3n/HLeqU5jnsv9V3G6RLtYTA/HY63IJDUxZr83WoLn+nFkHH27qJHXbAGfNlDEAWL1v+2+QuU79dnMmTg9InBi0BL1vGMUeeXQfsp/AWlZgkarixJv9a0VAnPAsRwSQ6vKRG91KJOx0mQKgThYPF95Ky96IlupfricscH6oSNn6zDRL9GpX4F8Y6CXJb8m2HCOWYWO5R1OS1neJWWcCfNElqLchUYFkw6JbHVntxMyDtBwWollHJswRPcpWiutOGuENp3KTMvMsw3W+M0p0oEQ40HLJ8XxJvgzijlFv9rUSQHEuL+nseW0NmmCpyF9IuhSZePtlwKi6BjkkyB/4QSkZjt/USTEdyepQgDL84Mrnc9pxRJNRB1f1n0sF6R4YIyRXlmgBXFmYWiYIZs6rfs302w123mg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(10070799003)(23010399003)(366016)(6133799003)(22082099003)(18002099003)(921020)(11063799006)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K3JmSVJxVVBjNUtGMlRKckhHUWRMR1VOL1FLWGlYTFgwUnFtMHJGa1hCS2NW?=
 =?utf-8?B?K3RySFdQOXpvclFvcS9VZWpJR3ZWQmV2QVpiUlJPaml0T1RzcGJWT3owMzM0?=
 =?utf-8?B?SVV3MGs2Q3dMRDJlb2NnUWVHUlVoWTZQMVcvbkxjeVlYZXB5YkNzRUpTMEpk?=
 =?utf-8?B?TFNLaUVYZjFIeVFKc2k2eGkwMGJGVEZSd3NaZSswcWdDNmcvdk1XK0huL01t?=
 =?utf-8?B?RFVQMHRpOGdtV2NUNTZ1UEZmRU50ekZvdG1xdzBzZ21hS3FCMk9QQ01sM1E5?=
 =?utf-8?B?K2NBa0IrRzRzUGJsRXJNcFkyYjZNNkdHb2Z6SFhuQUgwZXdQYlZ2TXBVOXRW?=
 =?utf-8?B?NG9VOFNYOGtKNVV4REV2WTR3dmdLSk1GRU5GdWVNekd3SDJzU0FlZHhOTGVP?=
 =?utf-8?B?L2p0dGRTSUVDVTc2QXBaU3R3UU5acFI0eElaU2dJZXNZNndNWmhidnBFK211?=
 =?utf-8?B?Qnd0THlCS2YyQUQ1dk51Yi9HSVk5WnNxZGVpMDhFS0pIUGFmc3krd2hreXpj?=
 =?utf-8?B?SWdaMnptRHNHbm9ZdFVSbjU1MG9wVCtxUzdLWFB5VHBnazNHTTBqeC9xYnp5?=
 =?utf-8?B?UUJtczV2L29xMVBjTEJOeW1nNzFCVjZJbXFocEZKS1puQjBUcTlxdWs4Yjli?=
 =?utf-8?B?MGVCaFpsYytYWWdpSmZOMnc5Q0R0dG1jbStBVlRsUjVVQWZQbmk5U1AxbEl3?=
 =?utf-8?B?RmZaUldBOEMyMFE3ZEtZdkllTEVWcU43eGJzS3pvbTdYaWt5bXJkWmNkMkQ0?=
 =?utf-8?B?WmtqQkQ4Qm9wMUtzNHNQUmVyMGNDdldYZ0dZL054YnJhdno5RHprWDM0TVE2?=
 =?utf-8?B?dmEvVkU4a29wdUVyUzJrOFFOZkxNMDkyQ1N4WCtWc0c3Zk53MituZXRxbkJ1?=
 =?utf-8?B?MVRvM3NsUU9vMklkQytsU1Vac0gvSEtvL0l0SDlnZ0hHRUtsSDNjMmo2RnZY?=
 =?utf-8?B?WG9ySDE1Wnpqc2w0L2dhQjh6dGRRcVNSSkd2Z1R2RE1MVHNndE5YeWd4eG15?=
 =?utf-8?B?bkR5Ri8wMlQ3d3BZcldzejRIWkl2YVYxRHZWeGd6SWwrZWxXRXVYYUtNQ1Bi?=
 =?utf-8?B?RWVjNks2TXhVYmc2YTlrWE50YldkZG1YcjQ4L2JSUnFiVzhEbHdRTS9wbFhl?=
 =?utf-8?B?NUVCekh0UEVwWXk3TGEzb2ZYV1BheDh3czliWGxzWDVhNllFQW9pVnlHTFlh?=
 =?utf-8?B?SzFmWXN3ZmxoRmpKRXdZZGt3YmhhTHJpUHFQZDdNcWlSd1hhcjhLS25kZVIy?=
 =?utf-8?B?ZTNDbzZzZ0VrVXdxQktHVHB6N2dTN2hudEtQTVZJa3hDcG16VUhCaURvSHR0?=
 =?utf-8?B?TnNXM3pIc0tUbTNrWU1KaFJ2aUc5ZHN3alliT2VkMHB5VC80USs5ZDFVbUFI?=
 =?utf-8?B?UUN1cjhMNUkrL3ZNOWcvQTI1ZXlRQkNQS3hoeU1qcWZmUENKanFiR1MrbHlS?=
 =?utf-8?B?VTBHQlBvWEE2MXBvcCt1M3Bza3pOcFpMSTVxbUV4SEVkbjNNcjkvTDJvWElH?=
 =?utf-8?B?T016by8zcmppMkJFb2FFVnVNRVJ3c3hOSGNMWm9DS05rcDRoeDBPdzNxa0JK?=
 =?utf-8?B?Ri9pQjd1aXpTeVZZTkxZWDMzK0l4bDU2N252TXQrbW82MUpzeWJNTHltc3Fw?=
 =?utf-8?B?eHFld3VqNFROTzhWc3VRbWJQelN3dFB5S2U3ZnRVK3RYTVNSTDR4RWdTNGJh?=
 =?utf-8?B?czdwdnFHaXZhQmRZWVE1d0ZhSWJCemNKSFhTVmVIM3p5R0JuQlF0aDRyUmRx?=
 =?utf-8?B?SW9WSEI2eXBxMlB2RklyV2Vkd005OThRVzRmVWp0a0I4ZDd5MUVMblAyRE1j?=
 =?utf-8?B?VTBudFlLeVYzKzZ2Z1kwZjhJTjdhMS9iY0h2TkNUbWt4a0FhSE1CZWZDYTJK?=
 =?utf-8?B?V1VOWmZ3eUZxZXpteXZ2T3hRN2YxMU9oZ0hHMi9LT0FkcHNXQmYzK1Byb1Rw?=
 =?utf-8?B?Y0FTSi85ZlJKellXdTlXem5ZTG14YlhVNFRXRWkrbUxkbksxTUJCcmQxcnVK?=
 =?utf-8?B?TFp5T0VvUzVFZmtjeTNTUUFTS0ljMHp1enNRYjlZZkFrN3Jud2JlTng2VmdC?=
 =?utf-8?B?SHVFSlZsbWR4WE5jWGFvZW5vL3N5RTdNR0xheDNvRjZHUHRUTGN6ck9VVVVx?=
 =?utf-8?B?K3FoV0N5SEpTTURXbSs0emp3Sy9qc2RTUmRVeEtDcGJTejdwOHBrNXFGb1Ev?=
 =?utf-8?B?OHkxQ0tHY1F6ZmdMS3g3UDREVjlyWGJIVUV1RWdYVGQ5MjhSaW9kV2RwTDUv?=
 =?utf-8?B?dFdwWjI2NjZzbDFmSjBJZHhza09VQk56TGN6Q1h0MmhLaUJFZ0ZDZm9kYWps?=
 =?utf-8?B?cjZNSGRGVDR2bzBSMTFwc2twdEpNQzVGT0dzRDQraHNISmFidmptL0gvOERS?=
 =?utf-8?Q?JcCK4i44xejCcATLffsGtVrH7agrh2a1ktVQW7cn+1uP4?=
X-MS-Exchange-AntiSpam-MessageData-1: 2cSHzNX9drCpZA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8174d4e0-c0f0-444d-7f5b-08df4f7b033c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:16:26.5729 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NdDRjB5KAogu6I63FFk3j7G1npIBwQ3NlMYtmDcGEn/MiQtuxfvIkbGIj2hPmutO+4n8rcB8y9GaquU5LOHR2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4293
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

The associated constants describing the range, mask and shift of each
field do not carry any doccomment. This triggers the `missing_docs` lint
on bitfields declared with `pub` visibility.

Add a simple doccomment to get rid of that warning.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/bitfield.rs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
index 8d7d78175336..22b1575c177c 100644
--- a/rust/kernel/bitfield.rs
+++ b/rust/kernel/bitfield.rs
@@ -386,9 +386,12 @@ impl $name {
         @private_field_accessors $vis:vis $name:ident $storage:ty : $hi:tt:$lo:tt $field:ident
     ) => {
         ::kernel::macros::paste!(
+        #[doc = concat!("Bit range of the `", stringify!($field), "` field.")]
         $vis const [<$field:upper _RANGE>]: ::core::ops::RangeInclusive<u8> = $lo..=$hi;
+        #[doc = concat!("Bit mask of the `", stringify!($field), "` field.")]
         $vis const [<$field:upper _MASK>]: $storage =
             ((((1 << $hi) - 1) << 1) + 1) - ((1 << $lo) - 1);
+        #[doc = concat!("Bit shift of the `", stringify!($field), "` field.")]
         $vis const [<$field:upper _SHIFT>]: u32 = $lo;
         );
 

-- 
2.56.1

