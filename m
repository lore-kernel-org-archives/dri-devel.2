Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7651606A32D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 19:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=RGK/zpo3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA41810E154;
	Sun, 13 Dec 2026 19:26:25 +0000 (UTC)
Received: from CWXP265CU010.outbound.protection.outlook.com
 (mail-ukwestazon11022105.outbound.protection.outlook.com [52.101.101.105])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95AB010E6ED
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 19:26:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F8hkFfIYT/1mWkeTeQ92aRByFq2AkAu04ml3KZZ97hRLJ3v9ed9bDJ8QbCo2RTEqmPdIKRlbIF53SUxrluWMW2B6U3/oRMPJuJ0KvniuwslM6r7cSCxi7i7lF1uSq/27W/GDfxwDHx8mrcjMt1NweVyDns4uEwBXSOiGmEK+oGg83pjFTV1RFpH2YErSDcuJJdh46u9kLOFY534ixJRSqFIjbMN0d5YdTFPg0GOVfVX6MX/ACKcXAhjSLvJm5BPV60D7EUCCAm79SKzPtWKmZc7iPMi1w6Cqbca1EEonxp3n3Wlm03zlTnPu5/rny4/4WwDBxqkb0r03ns5J0OkHEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sSpBh8DfX7r1w1ejv8pRfDC2/2eI5OgHMn97SEQCYbk=;
 b=vYR0fi7vaqsmrzqyHLv6re36GYARG0HXYHCcHf9UYETyFNkOLdhJRtaNmi3qj17IYMNIWZDE5Dceswld+yggv9EbNMsj/K3e0RO07BNCES1GmEzWAyKRn8vAOO9UsRV7XUaYWVIyAcpwZPxsMcg7UKVyODNdDY7x3VY02OYg+FyDGTCCPffES3LZNA+6uTPkZXWjGn9adMcl5Btj25c/R0bPAJKfaFTW1TFx2t+MCJrPJ+6bi43ts/o7C3GicFesu6gktEiSleuUl/qI94HWzUno+raTnn/oZuuooWfTyrfrh87wY4YOd+xWefZjbIo1yFRiIfO2Zv5mxmE3bHfCNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sSpBh8DfX7r1w1ejv8pRfDC2/2eI5OgHMn97SEQCYbk=;
 b=RGK/zpo3zIBXrzpc15tBNlfYHuT1hlW6rW7m6/+a0CGPPJJhlLfz3VeHKEYPzTksXUwArrlMqgbpNVkCWq/79rIRaIjqA6qX1bipJ9eDyCFD6WI3ZdHnJhZow9ia3frZsQJZ0wB9wnrEbH9ZPZJ2W+dMgKN4XMEWubEnxrGVexY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB8668.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:27e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 19:26:17 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 19:26:16 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 19:26:15 +0000
Message-Id: <DNJUOD6L1ZUC.39KDHCY2LZ7PE@garyguo.net>
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
From: "Gary Guo" <gary@garyguo.net>
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>
Cc: <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>
X-Mailer: aerc 0.22.0
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
In-Reply-To: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
X-ClientProxiedBy: LO4P265CA0079.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bd::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB8668:EE_
X-MS-Office365-Filtering-Correlation-Id: c01dea6e-b841-4b7d-5a63-08df594ef54a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261022115727099003|261022113327099003|261022075727099003|261021121427099003|261021123027099003|261021135927099003|261021130227099003|261026121527099003|261026140227099003|261026130827099003|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: qUgrpMnLX3gt7SchywKIX6WJXmpUd/l4sxmIbLH0xZPz9AqyLHGecH6FclYj9JsBf9jIRXz/s1Dk0JTdrA7GgqQ0FqxwhLqJzXTuMKgm2N3/TNWKl4oKpP//cFsxzkfxeSKyObrZRmfd8nZ8oPCI627B5zoq/WM2s2NTcIgxY7E8bBT7QAHTY2Gp1GvS2th6jMzbXWu5Jafi1emLbvSK0+Dl9ozDJt0TtRWI5XW3zJinwFKPC2u/K/JQ/gX2EGmOapJkZJxeJ1g+5vU7XkCqAe3n6CHCE/lFh/e35UW8eGFAOtMAG8r/p6hQSbkS/EEtFzbxMlSvzkxs2nbFDDUliRUgdaLn8vB0F8Q40o3vocFm0nDUq3Ow6I0KcSF3OGqI1Q8z2WqqoU+/A2RvmFq/239+i63cDihME2aen4JAR49FWWl+BluEcPPOb/Or707HgAaSkFr1eu2Gu9mfV8mQrPMttswWkir1qOQGBru+M+LnFCC0e4P3HpET+MhsX5/MLZxIDXQLPawtfjAMGokumQII9WVNrKwf6/QTWyg8uYHUtISjCiZdhxpcGH0JHq8roeT8MoT/Gsb+C5BcXIdE3JAp6xHO5N4QhHhUtAicq3jlieGhqnkXQiNvi53yvK7Poie4RJfPw6r3p8vGSr4tAapclOaNRWXYkYBfYTk/ib36FCC8H+cwxCHz3Z0r7CWZ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261022115727099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261021130227099003)(261026121527099003)(261026140227099003)(261026130827099003)(6133799003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QWN0bVFEYjJCVU5zaTRaenhGWEloanMwY2RiTUJDbDgwcFNqbHVDNVptS01B?=
 =?utf-8?B?WUIzMUhkOU5VZzJuczVTWmpBZXRWdGliTDlrejJTaDBmNnVZdWNuVDV5WStr?=
 =?utf-8?B?SnhSZUhaa2RJd2JpV0dwZ1JYcTlRRUNnUlNBeXExKzhqS1RmQ0ZoVHR6TVhE?=
 =?utf-8?B?ejhoalc0Sm5aYXlTVk84SjlDV1pIbHppWkVBbDk3Z2VtWXN6cXdrS1NUa1Y5?=
 =?utf-8?B?L0hEd2hTTjNuazB1SUZtYVZkZDVFNDRudmdHMnlkY3V0aWtBRjBBQ3dwK0Jn?=
 =?utf-8?B?WmxXMkxSaWMyS3prSUxQcDFxb0FBM0dZZzI4Q0dBQlNoRTU4dTJHS3JPMnFH?=
 =?utf-8?B?cXlwdDkyc1RNQWh2dTFMZjdMTmp1cWVBV01hdlRvRXJyR1hxajNHN3ZqWmly?=
 =?utf-8?B?UlAxTDdwUForb0pWcU1ONi9OVHNkVGFWOXhCZTZPdmoxc1FQUWE2QURIYUxi?=
 =?utf-8?B?b2ZLcXIyZU5YT09iVFNNRGxWNkZnSTByYkRCT2ZtYzNROE02OTFFN1MwY1Z5?=
 =?utf-8?B?VFZZMDlvekpqalRIK21sYXprZ1g2Wi9JRWM0eG9ORFRqaWQ4RG95ZkdNUExW?=
 =?utf-8?B?dUhtOXNhM1F1OUd4Y2ppT09xRk9yQ1YvbXhOZ21sU0RpWVMzRnN5V0QvcmlP?=
 =?utf-8?B?azR0NEFBeFY5ejFhUmNzWVJncUZSV2c2UTdTTnFRbmhtNURTUG4ydy9mWG5K?=
 =?utf-8?B?M2owcjd5WXJwbHRTSVhvSFFpYXJ4Nm0wMURlTy9oNFNkNzFPSEsycjVhbXk1?=
 =?utf-8?B?bGZaOHhmTU00MUwzdDlUTjhoSGllWU1JUnFNdjB2TlovMzk3d21ROG41RHVs?=
 =?utf-8?B?SEVGNFJ5N3NmR2ZVR0ZXeTFxakN0V3BuZlBwTjRPcytRZ29vQnFKeHZ5RWFo?=
 =?utf-8?B?TVorTGxQSjBha09EOVpFbjUxeEszcm5SWSttdmlyYkw2VmFyV3VnOTJkSlRG?=
 =?utf-8?B?QjB1S3BXeEJTd1JFdnEzdnlPVGRYOW00a0s0Wmg0QkFDRjNxWEZCR0NIaEJj?=
 =?utf-8?B?WXNPSGhCVmpPYU12akl4d1VsVHdHQVFGV0VjL3J5YXEvZ2lRd1doVkJrYllv?=
 =?utf-8?B?dTM3bXVCek1zMkZ0NGhrSllIaUlwc3lPYlZ5amsvSytxLzlraWF0WTRnVHN6?=
 =?utf-8?B?V291clh6SExtSkZOc3ZESjhidVlYWi90ZHFEbEpOYUZmelcrZFArcjErTG4x?=
 =?utf-8?B?d0lOdEYrUGk4NWlGTFVvMnRSNWp0aGlkUTBXMXR3NVErTGlwS2ZjQlFLZFk0?=
 =?utf-8?B?UzAzZkM5RVpueGVqYlZMRXBubzRSejQwS2FpR2RzOGxGeDF6bUMyRmpWOVdF?=
 =?utf-8?B?Q2l6S2xkVXBqY1JpbjVMSUR2alphdnJDaGVtUDM0djRMSjVsOGI1UzhuS1Jt?=
 =?utf-8?B?MmZiNkE3eEp6UmNyaHRDYkhVQ1hXZEIveVVOcy8rS2hxdlQzSWtZY25NNGlv?=
 =?utf-8?B?WDkxZWdFV3hMUjRBWVFhcWFpWStaUzNqTUh4TUoyczRyeFBwUnNaSVZQSENp?=
 =?utf-8?B?UHlDeGhwUVZpVzdUb1RSOFloSjRPc1NSSjk0Zmh4SDZjVHdJbEJVZHB6dEVW?=
 =?utf-8?B?OXpOSlhicDdoVmkvNy94YUZGVEszNlRNSGJoaGxxMnVwWlpXS0lBL203TXBJ?=
 =?utf-8?B?REdyZEpsekkzbjg4UDJleHg1T0F1UzJpV2NSeUFpKzdlQUpvbENCV1ZDUTNs?=
 =?utf-8?B?THh6TVo0N2lyTTExQUhjMjZqSVFZbVN5UjhOMTRKNmZRaE9IYy9QZFNSVzJD?=
 =?utf-8?B?SmpNRTlWRk8rM2N0eU9HSktuR0toRTVROVM4K2hmbmI3YkZydFlHN0cyUmFt?=
 =?utf-8?B?eThCWStqZmpkam14dkFqd3F2cjR0bG9JbUhWOE05OVFWVXkzZGl3V0ZtdVBC?=
 =?utf-8?B?U2llWmRwRXNQallySVJDZ2hOWmFqRTdNbmxOU0Npa0l4TFN5Q1Nram5IU3pn?=
 =?utf-8?B?TmE4TngyVEVvKzN4MGwrc3hkZGFLL0RrSFdWbXg2ZTBVbzlkSmMrM0tTd1pE?=
 =?utf-8?B?SjdGdWhaeFR6bzYrekVkL3czL1VzOHlYcVV0YzdndDd5bmg2RkhIQTMzdklY?=
 =?utf-8?B?NGRnUGxPbUtmMXEyVDJ1T1g3dkpRUjMyUWNCTTkvdzBrK3lWTzg4U3dtNUdB?=
 =?utf-8?B?TVZvOGM3NHJXQXZ2ZzN0UCtFZmsvZWo1dzJyTjROVW1sNkJEOVZZSWtYaUVD?=
 =?utf-8?B?Y1NpUDBxUGFuZWdqYTd1czJ4b3U3WWNGUFZ5dnVXS3FmYzlaREZIYzlkam91?=
 =?utf-8?B?Yzd5cUEwQy8xcXV2dU0wWmlhbjBsSVpXRTQ4UkIvbUkremxMNUpUL255SE5J?=
 =?utf-8?B?YXYzVlZ4bDVDdDNTSjFiN2wySjNnSWdBNUxLbkZwRGMzcHRRTTUxZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: c01dea6e-b841-4b7d-5a63-08df594ef54a
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 19:26:16.8978 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hoSZmGqGGzj+0YhShu8M4Sfe6vk9bKblPrEnZp68vdOSvBFq4R3V0vna9RjWjhQjZenoD/mq2e7/rvPAlxokAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB8668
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 12:09 PM GMT, Andreas Hindborg wrote:
> Add a few convenience functions that make it easier to work with the
> `impl_flags` module and C APIs.
>
> These conversion functions are useful when assigning flags to C structs i=
n
> Rust abstractions:
>
>   let mut lim: bindings::queue_limits =3D pin_init::zeroed();
>
>   if self.rotational {
>       lim.features =3D Feature::Rotational.into();
>   }
>
>   if self.write_cache {
>       lim.features |=3D Feature::WriteCache;
>   }
>
> Or when providing flags from C to Rust:
>
>   impl<T: Operations> RequestInner<T> {
>       pub fn flags(&self) -> Flags {
>           // SAFETY: By C API contract and type invariant, `cmd_flags` is=
 valid for read.
>           let flags =3D unsafe { (*self.0.get()).cmd_flags & !((1 << bind=
ings::REQ_OP_BITS) - 1) };
>           Flags::try_from(flags).expect("Request should have valid flags"=
)
>       }
>   }
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
> Andreas Hindborg (2):
>       rust: impl_flags: add conversion functions
>       rust: impl_flags: add bitwise operations with the underlying type

Reviewed-by: Gary Guo <gary@garyguo.net>

>
>  drivers/gpu/drm/tyr/vm.rs | 13 -------
>  rust/kernel/impl_flags.rs | 93 +++++++++++++++++++++++++++++++++++++++++=
+++++-
>  rust/kernel/lib.rs        |  1 -
>  3 files changed, 92 insertions(+), 15 deletions(-)
> ---
> base-commit: 21227ca9c49b3755414b4cfc8e492538d1dee0a4
> change-id: 20260215-impl-flags-additions-0340ffcba5b9
>
> Best regards,


