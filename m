Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C30606A69F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Nx8fw0pW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2E4210E04C;
	Fri,  4 Dec 2026 04:38:34 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011019.outbound.protection.outlook.com [52.101.52.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A451E10E04C;
 Fri,  4 Dec 2026 04:38:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MSvztlx/Gq8ZcaylB89FBNqyDUXb2zvxm0pZpgESDnOQyVyeEKpOQip8gRBJYe+geTgV7epvCbHy4enkC4AcWwfc+e87xq1bRPozNvai4RQLvZCHNXJBjkUZ3G32bxpVO4lDlytSHlW5uXZcpS8gIpmysuUqOaJ8sRyV66OGRDtO5v1bz3XyQHC2e5iHxlaUCr1WVnK0a0J/nSasCh+nfDzIc3LgItVJKiKZBnTgM4tZ6JUaKDN2XclGikE5QwcoyrMyWtjITxWttHj0J0GGDaY4oPnwFcCHeTy9VAWvGMeP6eLF/NFXdNOFxry5yZHiuNJNTHcbtOcn1cfB/Ea3Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tz/Za8Hv9oxljaWbLpL2GMhnUl/NfSY4nu/dsVp3aFk=;
 b=qHh++jBCQpbm3DIBhSf9K3DZfz2fD5W/WxutJhmCdrNwC22yqANBegBMVaJ8AxKGpriFKep/wYPm+q1AbNBiq02JJ/n+wX8oEbsvmCf/CSvdADStzFBALSjYyTalE2sUW73BB71oawbH8VwZ3KPEBEhgfhmkVBrMGPSDcg2HNCYBmMVNT4HkETBqzL7m1/OgYTDPjhO5KsRpndyIuONG6z2DYBzDQK1qVT5HUlKQ2ikglZ2TtNBHGky0QpLVT9sxApySfW4KP24D/FgFtIo05XGt3uJ5VY5JgMTiPWINv4P6eEzgSJ1UM9qC1HS48HVgY4yq8nL8MFC8HWONzohigA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tz/Za8Hv9oxljaWbLpL2GMhnUl/NfSY4nu/dsVp3aFk=;
 b=Nx8fw0pWw9JnFOVuapon4eBQCwwv4AGRO/AFdIij3vzCrYiEsO1dF29ECz6srY+ZMSZA15RN58Vt2//pAzs1IzGDQrb/5meMdbHIiZ98hbokgXoIHDmT2CK1v2WpJC3G2h0tzGD+MLjFogfP8pDblw9eo13UfM/amtMQmO5RMbn8LRzdh9ULBfeqwdth0CS75oMujUYWX8h/jvvxUXP3rlfHMllF5JYnR+czKLK18clfsucw3zMtoVRQZc2WG1w7PHKEPHZyJRsvPTyPeqj9KcWJZ3GiwWrx0VninG03gLBFHRVinGwOkp6ElXOXObDGccYAZ4AsHYb/WeymLjlzmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:38:24 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:38:24 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:38:20 +0900
Message-Id: <DNBO5MDNNXRJ.1N8AREOXAUULB@nvidia.com>
Subject: Re: [PATCH 07/15] gpu: nova-core: gsp: define
 GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-7-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-7-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TYWP286CA0018.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178::8) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: 6204f72f-df4b-4a6d-602d-08df51c06e76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|10070799003|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: wJy8rN62FfZirejdieqnPEXoF+E7L3Kwrx9g8nE6Kwez6dWqSftC8xCietcXWPb5JfRzGAIwBdakNvNJhrrDYoqn35wMUHiocloS6RkDXMKlutqbobJVRVdvu4s0WqSi9Zq+iDksaoM08qamSo4ND0Dpw1hH0bQ1CemYmwL/OsGUOfZCVYSK7YebRFkAvj58NTgxqjfsYkumhkpimX91bRD+sTItC3kP2Lx+rsgUn51vmviQUE+C640skvhl7r7LawkdhgAUAorjeQ4F1U5NWladl/fKOMzmL2qPUb/tFyMwccJnmlNPT0VuN5n/pscwXo3auv5avwOSvrrK7vqUQzigX88Pxt88Jc9Ix4UX++lms0/lbpmtu1Heq6NMTONLoEZXucMsfzTV7mmoXGvj33KloeHE/2vPJxIAKtO/2sQxyReRrz1b50X4Ku7lllRzyXml3mVgQx2rHSWUjT5irdaM/E94ESpTMA28t9ZYkUmsjavqdglnr/cr7n8/dArfdwkNhp1fBkpbgg75/wVS/gIc49zRRuM4dBRkiLFi7QdSek44eOl4ommBb1WR3lVfD+MEObHbzhmqEOjdzWqdBwM8lPSkyaUCro2+PLJuRQbGgFE42tZyPloxuNooLsGaHUNchWyUJfimLCgoIGkm1pse5xrRVgMYr5m4w2enYRlgyDr95oheB1ODhy5+MLU/j+LRBvVnikakVd58bB+QYg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ajZ4dVhWM2ZDcmNsZDlPSm9QQjBmUDFTN2FZWlVTK25TU2ttaHdrRnpmd2dQ?=
 =?utf-8?B?NitScWtyb1MyY3E3Uy9BQlVKWjVEa3N6c1R2TDA4WU9IbDhIam84TjBTUHdn?=
 =?utf-8?B?NjZVT2sxaE9qMk12Umd6eld4M0RRUG9BMUlFTzhlaEJvUTdBaVlHRkZkWG5L?=
 =?utf-8?B?NDc2alZkaUVBQWFLb2ovVjRzc1ZhODdlRFE4UW1DamtiZXk3QmFYQU1tZUlm?=
 =?utf-8?B?Z29qYWxSMjBnMWtQRUdoSkNrckh2aXVKcE5LNGcvWXp1RXRSallzd3JNMTBr?=
 =?utf-8?B?aVpFeDNhUVZkTGgwcXoyVFBCUW8vc3UrZnk1Z25XczZIVVdjd3JRcnhEcTZG?=
 =?utf-8?B?azMwM1RYNXNYWE9LY0hoaUlxZ0V6WE5JaVZVeXE0YktNTWhQN0pka3U4MzN4?=
 =?utf-8?B?ZDZzazdHaFR6SlIxRzZrUE12TTFZT0pGTWdHSVpCY3JDYTAxM2RCMzMwNDJB?=
 =?utf-8?B?bk1EeDRBSUprYUJTWWloaWdoQlhlYUk2NHJITmQ2NWxwTkMyeDN2TlFnKzFI?=
 =?utf-8?B?NU40VEVZUGlhcU9KbkpyVGpvdjcwZ1gvTUNHdGJhUlhvYXEwOWpCMkFiUEI2?=
 =?utf-8?B?ZEhHUm81d2NvN0szU01OeURTOXRnTTZyZENKaG1DYW43U29OdTRUajZHTGZE?=
 =?utf-8?B?NGtVVktrUW41ZW5LRTdFQVVlRk5ZNkVrYkhsYWdjOWU5a0MxR21ZT3VWcmli?=
 =?utf-8?B?bndGOWRVeXdXQ3lMUklaMkRrZHl6TXZnd3BXbFZETEJ5a3RNZWZSUkZuQWpK?=
 =?utf-8?B?SkdFWmpqUTNBTEp2WUc4Tml0NzJHclVOV0xMYjcvb21JTmt0NVJic08rYWtY?=
 =?utf-8?B?NVcydTJST0hwWDdCMU9pMHJSTnFGNDhveFdMaVNTbzltc29RWGFpMW1PODlZ?=
 =?utf-8?B?RnptNFVVRWRoNTFvcUxVbDdZYmIyTGxHOHZYRTNlQXNuVkpTTldNL29LS21W?=
 =?utf-8?B?UWtkWUxXTjBlbkNxVXEvSnUwZ0VTeHlpY0sxczNYejJud3RUbmRlUUM5OUor?=
 =?utf-8?B?SjRwcWdwbFArT2VFSHkyaTA0VmZhTWhWZWRNWFlORlIrTVFmeGpDcjhCTldQ?=
 =?utf-8?B?dzM4bktiU0FWMGI2RDZKRlp3SGFsL0NGa3BhczFsMmFESVZHeHRVS09iUTVp?=
 =?utf-8?B?SzhKVVR6MFpUTDMzaG1iRlNISFhHbWpGd3hlUEMzenArVFJrRVp0akFOb3ht?=
 =?utf-8?B?aDd2ekc0dENRQUc5VXlGL1N3T295cC82VmhpRkc0ckRvcHZsUG9uOVJkeWFa?=
 =?utf-8?B?cmZUbUQ3K3pBYytmNHFLYjFlbkhubVQxZ2k2d3N3SjRhWmdzSHNjc1N5T2VC?=
 =?utf-8?B?QTVTeVdqc3o1L1RRZ1JIbVRrM1hhN1d5anJkR2xFYW0zM0pyMEtlOS94aUh4?=
 =?utf-8?B?UGtJUXFleWM2SWtlRWRCU01FSUN1bHYyNHVsN0ZlK2ZDUGpXTVc1cEFaUDYr?=
 =?utf-8?B?blQvVENBTHhFaXdsVTNVL3Q4WDMydk5lMW4zQSttKzZWRXdXbXBLM3U0ZjZE?=
 =?utf-8?B?bzVGNTR3eU5rZHl3Y2lUQ0cwSXU1VW5ueXF6dUFFUGR4ZTRuMXZTeGJNSXdN?=
 =?utf-8?B?RUtEaFZqbFk5Q3pteVNLMkVaZ2dYbjJ5bmxrVlpXVFcrdnArVEN0UXBRd2VX?=
 =?utf-8?B?eWI5STRDSTRzWjM2VGtQZE5RSTVUNy9Xa1RDZVBKSWo3RFlWZW43elkybURm?=
 =?utf-8?B?TUlGVEg0NmpnYzJYODhrWUNiTENRREdOOW02bXVyOHB3Z1hzQUFLd3AvR3gr?=
 =?utf-8?B?T3NPQWlaNUE3UWJJUWFQWHNvd05ISTVJekx5ejBpYVZSN2x4Rm15UGYzVHBr?=
 =?utf-8?B?WHo2dWtDRXE2NU45MnhFeVZaRGcva3BjSnJWK0RzNjBPQzRSZVJJa2RxM0lm?=
 =?utf-8?B?d3Y1ZlFpNjl3bDl0UytlTzhNR3hKUDN1MThaTEUzeFJSVVpwTjdad1NDM2N2?=
 =?utf-8?B?alE1NmYzQlB4cW1IQkw1WjEwa1VjRmxGTFJxaUw0N2loVVk4VWJ0dWtLckUx?=
 =?utf-8?B?Qm5TbDEzUU1EUDh0UiswU1dxUllDbVhaYzVWMlBhcitvc1gzc0RjRWZ3OTJD?=
 =?utf-8?B?Zm1paEY4aDZVQmIvbFIvT1JkWWdwZ0t2bEl0U1RuTG5JaXcwMGVqYzVNVHBJ?=
 =?utf-8?B?dXczcm90WEdHb1dZZ09xNWhlNEFXcWszdzRsempWS1pBdFBwb1pxd0hWOVg1?=
 =?utf-8?B?QlBtMkFOSlBLMHNXYURBaUlmVjhYKzFkUy8zQ2JEcUpxWUhLZmkrbU0wWWNm?=
 =?utf-8?B?SW10QWZiQ1M5UzBvK3A1bmcvSGlId1QzYUhNM1pMa1lmRDhRV0szTFZ6UTBX?=
 =?utf-8?B?SWYwY3RBQXFNa3VNS2VzRTRjY0gxeWZLa3pZS1kvQVpUazRPeWcyWVV5aVlq?=
 =?utf-8?Q?OrjPp1d8Nk1S5K5KiZmARYxbAQxXmE7CmpKv6vTb2h5G5?=
X-MS-Exchange-AntiSpam-MessageData-1: nQmQb4au8dcW7w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6204f72f-df4b-4a6d-602d-08df51c06e76
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:38:24.0123 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MFnVwk+5DofgcqL32SmoC5670j/PGtxKMB2ZQxgU5HfdqQXQC4xiEZ0H3r/o+bNUwg6iAp3C9BmvW9zvlNK6XA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r570 bindings define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX as 64 KiB (16
> GSP pages). Starting with r000, GSP-RM no longer hardcodes this limit in
> its headers and instead expects the driver to configure it at boot via
> MESSAGE_QUEUE_INIT_ARGUMENTS.queueElementSizeMax, which both sides then
> enforce on sent and received queue elements.
>
> Define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX directly as GSP_PAGE_SIZE * 16 so
> we don't depend on the r570 bindings.
>
> No functional change.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/fw.rs | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/=
fw.rs
> index 927c6548fbdd..b08f0834ca91 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -68,8 +68,9 @@
>  };
> =20
>  /// Maximum size of a single GSP message queue element in bytes.
> -pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize =3D
> -    cv!(bindings::GSP_MSG_QUEUE_ELEMENT_SIZE_MAX);
> +///
> +/// GSP-RM receives this value at boot and allocates a heap staging buff=
er of that size.
> +pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize =3D GSP_PAGE_SIZE=
 * 16;
> =20
>  /// Empty type to group methods related to heap parameters for running t=
he GSP firmware.
>  enum GspFwHeapParams {}

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
