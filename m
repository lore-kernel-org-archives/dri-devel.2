Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAE8606A68C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LSru+4bA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EE8810E04F;
	Fri,  4 Dec 2026 04:25:49 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012052.outbound.protection.outlook.com [52.101.53.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B847010E04F;
 Fri,  4 Dec 2026 04:25:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LC7fG0a727Q3bE+tsLTqELJTKwL9kehHvSxb+3jjkTexXqSyYP7JwEypaxXqB/5krViodj70QfwfVgTBLYGL+bGPK9S2vrx0OAEsG/frGuqtji48wJ3qlTAXpHMw4G7LsVo+9aNMkURhTXium5aBBA6DR7TCQ1Nr5HO4q6qEwvLOrs3iQN/ZVx2DbGyKWOnKMgMKk14wfny9Dzsl3v5tSmpjXF3kDiFMQqwB27NKAmwnaeSg4eLPQbL1wxMi5ckz3pvwTrEGkWfwFZjXKea2ujrCChx8URyWSDfPBoyEI5y0v5K8QMbFh8TTcGj/esMh/4Cba6bwf9NE0bcgqSY1Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oa8sw2FyZaGqEudl881w6XkVwDTsRotaHLQZbiuoXMI=;
 b=H2SK2b773mKxIRHooVfccl4GbdZhqEUTg4bz6/Ek3GPYOBDvdsq9l80zmL2yhDu9rkjeBpok+55Qxfi4qZ3410NmX9gGx2Zxl4bdvg8BcA1Q1rONEiTXNkiLj8K19zFAuj8tFTJKjvTT+elUTRmxyIqMlAxcgxzLCQ7WQAplM2uWVQ4M+NT8K+trZbJZtG50cgZ0EwV1PGZECCXH7dtqmJ9nkP4Et1OnEnMgNug5sBZ9QpDPSR95NLQ41aJGJOmIKj4TyH6tXAqkhGvwKIBHoaZPiyJskuevoeHqclmYUvb8xG8ecZaXCXGo2wfG6HZmtZkXrBfl7OHKOfz9PtRIZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oa8sw2FyZaGqEudl881w6XkVwDTsRotaHLQZbiuoXMI=;
 b=LSru+4bAYsfpcmm5ycCVdgQ0qEvQ6xYwT+4+z3OFN4TUwbuRwO6dmJ0FUSoNB21YOEKnBT6yJz4QpNqgmyHgv0kToYoeLPBaoZJOnNQ5V1o/O16fyrYOxzxEc4pAuEFM9eVmDeB7kMFAUkEYSS65wnzaUBW+4Sljip2YQAKHNpI5+m7WKZ1SgUXmJNFCDpOQLNvPgQuURG0mLK+eLp3B9Pz41M/CR3Lyy6NuqECTM8qXdhFBwnINJ1LGp2a9n4qjbl+UWHZqOQY0Mkh2EM1EEt0cxzGVnYhO3Q9c9YsHzzZagrEmdAsg2/L/0lLitLxC/hg7rh8dgHJ+PZw8xWUUVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA3PR12MB307772.namprd12.prod.outlook.com (2603:10b6:806:516::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:23:37 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:23:37 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:23:34 +0900
Message-Id: <DNBNUB0DCGQQ.3TIV6P4R1NEK0@nvidia.com>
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
Subject: Re: [PATCH 01/15] gpu: nova-core: gsp: nvkv: add const constructor
 for Key
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-1-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-1-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TYCP286CA0213.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c5::19) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA3PR12MB307772:EE_
X-MS-Office365-Filtering-Correlation-Id: 8643fb8d-3642-474f-d304-08df51be5dcd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|7416014|376014|23010399003|366016|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: LUvcrEfPpY3+yZrOZ+tlneiE+Y7jyZTRU0g0/wDmCy1RemV5XXjrFCRQx/RDUdgsDcWbPAPmawxEfqqyAfU5MvLzImuMRADH8eDZ/ktQ9PKHtiU4dqkxLWK9XkgVTscbVPj+Apc7b0ibfr6DN2KppHWvcjiMCAuVUXezV9ZDJJH/6kUq1ihNdJulIw/lL5C/dxvfABqSKgbNiaSEcz8Gp9w3jDspGaO+62mhrm/gABo1mE/TM4jW62HUX9AiFKHzcWaatHz77+SGrfvgAEhQg9tEg/81tj5un36kURMXvnCrs5BWhUezm82b+47sGrB+x2F0cle9wHrhjEd8CM6KJJKrGe1hQKG1Dxa6+fq93bZLf2cie7WzsI+zpFzl1Ya6y9XVxwqj30ewJvoZezWks69R2uiWymAiZ4SG72zuaMY/Zx7i+mh22wXv/IhMsglTo5AOInJBrnImPID/MwhxLMKc+MSfo+n/zwnMatx+ZpL7WXaWpjKXV91UN59yQ3DIudw3ag0c+c/pqj+2KmxJaMWU8BqRP0qQauSxQP5uu9c3Q7xi6PB07bUQFNEOG+CTpmMzljyAABVAZnTgyImhueJBxiKkJO3OM/V1yYhKnndEjtr/fNUKA8bmcmRsrZyzm5EFCxHR60ttCX8o5DarYsVg3soCLRQnuNOpyBbGv2uhJdzP88snZtg/5NqDJJNj1hBSpgk+EvHZLBcYO4NokA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFJldzFuS3ZFUzU3ZGNsWmpCUEt3WEtRT1lIeHZmak81L2tOWTdrTXNhQkJq?=
 =?utf-8?B?bVk5YTBCMDNGV3JreHVpVDIvMDNON0dUby91b05KSkdrK0N2Q3l3RmJHdG1o?=
 =?utf-8?B?cW1iSldleFhrdWhmbExIM24rTHFzN2sxUFNjdFZIaGNsMTVmUWJLQ29KYzRY?=
 =?utf-8?B?ZFFyS0VqWmdXY21XMkRBV3VaYWw5ei9TY2FSZGNYZjRXUVdqTVlXY3BRUGNq?=
 =?utf-8?B?S2lkazR6YTdhM2FSUEx4QWJlUWJvak9IWXkxTkRrWXBjRnlOUjl4ME1LMytX?=
 =?utf-8?B?N01zSWV6U2E0djZJd21teXlNR2hKYzlYSjY5d01uYVNyVjIzSTgxM1BjZk5Y?=
 =?utf-8?B?SlgwS3ovYTVrcG8yRXdNamNTNFIxaTdleU1QQ2JvMk5vTnNDdlM5d0lRYWZ2?=
 =?utf-8?B?MUlpOEFVU3VnejJJUFh4K0NlbjE3SWx1ODFGc1VpQ2ZKR2RoeDZEUkh3VmJs?=
 =?utf-8?B?R1hWZHFDL05Qckd0WTZCT1dtY3IzQkhNUGpJL0NLYUx2ZktVVWcyRVhtUTVZ?=
 =?utf-8?B?WnIzN0xPcWRvRXFudGhsRmVtSGxkR1RsWnV5ZHdDVGFXbW9PM0o1OGlQUEJR?=
 =?utf-8?B?TGVtUVFMaGJZdy9XQ0xXVTJQSTQ1b0lReWpTR1NXVFdySWNoUDA2TkFsRytu?=
 =?utf-8?B?ait5Yk9aWnhBckJCeWwvc01veGF3L05UTXZIK0xRTG9LVEZMVlo4cmE2WTVQ?=
 =?utf-8?B?UDEvTGZ6aUtnZXdTUndDTFM4cmptV1kwVDJzN3JyaFQ3WnhENG1zME4venZU?=
 =?utf-8?B?YThDMFE3UUVtYmJJU0g1OC83M1dHMXdDQXRLSEpMZExodURaRjVkQ1RZeFRz?=
 =?utf-8?B?NUNRV0p6TXBMdkMvNVZxb0FsNWttK0ZPRUtWWVNzTTVvRFhmdUQyYmNWRUlR?=
 =?utf-8?B?a2lmMmFXaDNNdkxkSktRNVB4aTdWTmhERjBqbUV6SXVqR3lxeVk0SEtsand4?=
 =?utf-8?B?RkpERjdZMVd1RHk3b0dkay95azIybmd2SURVTk9BeWJmN25hQVlBZ1U2OUI4?=
 =?utf-8?B?dHRtSGxHUXB2Ynpyb2lOZkNzeTkxNmlzWWp4Ly8zTGU1cjg1N0xDelJQU1hv?=
 =?utf-8?B?RnNYSVVjMzM4UVlyekFDSElJWFpwVzBTU3JKWi9EVmNOb3lGZWU1SkhZWC9D?=
 =?utf-8?B?ZkhXVVl2WkJ6M09NR2JOS3F3bllmMXl0a21PVThiZG0xZHdUblJYdy93Rjdi?=
 =?utf-8?B?eXNqTi9hWGdUdTlxSEJUUE5jL1NWdUxzYVdIeU0yeUxld1MwU3RlR3ZhSFBr?=
 =?utf-8?B?SW1aMUNYbVZJN0RnVnZ3bGYrMWdzM0QzL1lYeHV2ZDA1Z0hNRzluTy9oSURC?=
 =?utf-8?B?YXdjY05TOXBIbWNTajZJek9TTzlkR2NEak8yaDN3K1Zqc3BuVkZpN0hYSXY0?=
 =?utf-8?B?cGhyQVUyTjl0Nit6TW5yRk13RWxKekV1cUhHWnNSZFVWZG5ZWTcvWE9qWHdD?=
 =?utf-8?B?M1NoVEVTRy8vb1pxMk5EVzU0ZEx0Nmw3dmovN3M1QlZFLy8xS2NLZUd4cXhC?=
 =?utf-8?B?MHFUMVB4WlhTOWlZOEovdDV6NFczNThaUW5vL3BoK3gyNVVXS2pVbXh4QWtH?=
 =?utf-8?B?Z2QyRjA5dnhzaGhtUS94N2J2MTZBSjBId2w5Vk1wRkgwKysrbk95V0dlUlhE?=
 =?utf-8?B?Z0xEbUt3aWE0Tk5SNEE4OGk1bTVheHlMNDdVV05BY2l1d3hRMUk3TmZUY0F4?=
 =?utf-8?B?Nm91NmRaZlIvRWpEUzdOY293dlhaZitML0hhMnFSVHlGTTR3SWRwUlFlSUxY?=
 =?utf-8?B?TUZUeVdiNkt1WmNSWnczdGpUdXRlKysvL05pTWhybE1tVnJyL2tUb2M2R3o5?=
 =?utf-8?B?K2ZjYVQrdmliVmIvNU8wSGtrSUdHWnVSc2JqMmF3QmNkcHJKM0hDYld6OVVw?=
 =?utf-8?B?eVBsR3NyRWRnQ1J2aDlkRUtiNFJVbVNzLytqSVhkbjdLcWlvL2NpUGRVRCtt?=
 =?utf-8?B?NStsOWtGL0xaQjc4QUplNzU3OWZTVVhPQ2EvL013bFNPdW81UjNGdXVwZzR2?=
 =?utf-8?B?N3ErRVh0cVFwVGFjSUFxWUVpcFZ1WnBaWisyME5ETTdtNG04emhjVFhnQXhr?=
 =?utf-8?B?RmdXZDlKUEJMeTJjUjg4R21pSHREc1I0WTRSYUExZGY4aW1PcTNSeGlnTmVu?=
 =?utf-8?B?c012U0JNelc2SFh0bkxWTFc1UTlrZmhqY1Q1V0p5TjRIaDFENEEvQ2l0SDRw?=
 =?utf-8?B?bWtabTFhMmxBdy9oNnRDSGJsckVaYk5LdEcrZEZxR3BTQVF2RXB5bjNicCtV?=
 =?utf-8?B?WjZ6UGdpQXBha3pZejYwZUVIYXJiZWJYNnV5S0JqczJnNVV3eitWeGM1R01S?=
 =?utf-8?B?aEo5eklNVGxaY0g4UW1BV3JLRWdSOFZvVXBiaFltTThmY3h2TUJ0SWFpaXpt?=
 =?utf-8?Q?lKBJOzLOpEGSes0G/uIFsrFEOhf+94c9aiBqOQjwYIz2q?=
X-MS-Exchange-AntiSpam-MessageData-1: 0/bKi6QjZQFw4g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8643fb8d-3642-474f-d304-08df51be5dcd
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:23:37.1052 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MIlSVVSTN1kJtZHnTZ5HlPJymvvULUfNz3XG5cyyQYOZlBK5ehDlt3oW6mKfkTpxrrsOUD8NWXPLWhxYxFdwwQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB307772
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
> It is useful to be able to build keys as constants, which the `From`
> implementation does not allow. Add a const `new` constructor and use it
> where relevant.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/nvkv.rs | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gs=
p/nvkv.rs
> index f81a9e60d89c..20015b5b0509 100644
> --- a/drivers/gpu/nova-core/gsp/nvkv.rs
> +++ b/drivers/gpu/nova-core/gsp/nvkv.rs
> @@ -50,17 +50,22 @@ impl<T, const KEY_ID: KeyId, As> Key<T, KEY_ID, As> {
>      /// The maximum size in bytes we allow to materialize on the stack w=
hile
>      /// encoding or decoding a [`Key`]. This is checked at compile time.
>      const MAX_STACK_SIZE: usize =3D 32;
> +
> +    /// Create a new [`Key`] from `value`.
> +    pub(crate) const fn new(value: T) -> Self {
> +        Self(value, PhantomData)
> +    }
>  }
> =20
>  impl<T, const KEY_ID: KeyId, As> From<T> for Key<T, KEY_ID, As> {
>      fn from(value: T) -> Self {
> -        Self(value, PhantomData)
> +        Self::new(value)
>      }
>  }
> =20
>  impl<'a, T, const KEY_ID: KeyId, As, const N: usize> From<&'a [T; N]> fo=
r Key<&'a [T], KEY_ID, As> {
>      fn from(value: &'a [T; N]) -> Self {
> -        Self(&value[..], PhantomData)
> +        Self::new(&value[..])
>      }
>  }
> =20

optional nit: Also switch the Default impl over?

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
