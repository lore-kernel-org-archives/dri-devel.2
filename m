Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2014606A691
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LUo6hWDV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0928411238D;
	Fri,  4 Dec 2026 04:30:21 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012005.outbound.protection.outlook.com
 [40.107.200.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79ECE11238D;
 Fri,  4 Dec 2026 04:30:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YLU8wR+jZ4q0uz477432PR9y/elzIx1qsG3RmVW69Bq2IPK22drQ/O7AGqXjxJLCIcpGsIm8IKsQzZxqe+5l1aas3A3MrELH7pt2idqVXKGmKeaQ4GaYOlKTVnVcenAFxMDUivjeqDNw6Nl1LhdzWtPVs5uWww53LglX/1ZRH+PL6gLuCTFhmXTpbbD16wScLrFp4mIT1tQmvTYoWscLuEDTVm0VcJYGY2SyhTrNlLSx2INKUoFOXdMt60hQaF7XPyYLqMzeoX9F9unT+iyznfuDCKl22bUI4OUCKZZjMWDPKllDWEdTFpmU5wu4qzhb/OTpzLVV1Z1WFhOhQt1Xbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IEFFEvZxlDgXae3l7TWeu1JKFmgEHwTP4Fru1JB6TTI=;
 b=ixv+IoUyGZD4m16y/kTTYoD+65pcXA1Gg7/qIKDhSW1YmHFU3vqRnPdcLJ57l9+gV9G9JF6qAwRAx0GifHGBE06J6LKYXTDLUFvoufFQexhc1IeBmt1lgi5LzY7cj++7FCNSHsKRLy9wr4jWtABMPPhkxfKGbooFFUs3PIEG+w+0iL5RHkK4RMWhTrgQonaWl7DzZBXWRoLFA37FQrz+HDNDpL9luvLpLbpH7OfeBzmisbAIY+s763wofLMlEj4eji4fGf4Uu1/mO19QFmopUBhNDhM2N7G/jMHrhWxHvQLTnbvIB/m2hkH2rJMfvKHemITbY3u8kEBx4C+EBg+viA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IEFFEvZxlDgXae3l7TWeu1JKFmgEHwTP4Fru1JB6TTI=;
 b=LUo6hWDVsmUqbEsjq2f5grFHORoZJOeRvRTOVXcBKGBXGNoiR6LFz9lZqE2NH96UzKE76YeZhPCEiexoyewFPC5jLysfNoXKGjLD8vBUql68oVC3vgGK3DnGjTtqKlHWPSqA8EXSTxvuGwCWblXA5L4E2nK7FlYD8dXDEn7iH5ge8gOWcedfDwkdBjRE2Dknz/cnLpy1rDw4lHYF/WlTBZLqUL9u8GATkJbGZJurbuUSVc65JR42p8lRRreMpA09dWpEQugLReTjYSexsYs5Et+5doG+tL6po6YUJW9uvgVfYkrGVcNR20T82ivE4WFtT86A07PxzutKzZaO2ry/Gw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:30:08 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:30:07 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:30:04 +0900
Message-Id: <DNBNZAIT2NL2.1MU8WGUQT7AMB@nvidia.com>
Subject: Re: [PATCH 10/15] gpu: nova-core: gsp: zero-initialize FMC boot
 parameter structs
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
 <20261203-b4-r000-switch-v1-10-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-10-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TY4P301CA0126.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::7) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ef14177-9af3-42c3-c06a-08df51bf469f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|10070799003|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: yTSVMz6jTXVbj9X9II2uBGprot+mQtKLbV+AMzYSp/e6rNUVkPn4eaXaIGPM2XrydBtaTIBUgBiVC1nhhJg4kzpm820DQagDs2iOivQd3JARYuGB9lwsdLrThyRtk3oIQarTTP3hk81TIBj21LIgV0MRaWRj5G1ICiBwtR3Za+OGfkwTW9OHDNj+V7sbwoAmRYlkUpIswK5Jrnj1VeuPGdsHkGRsDizAc80/56+z9CH/n0eCS8H9uZTro05VYaIuFsHeA+BpwFFz+e0Di9jeOPi0kbs+2aIkirzeIjt/hLAUwvPuoJQxwEajyddoZTu7znVsryZh2Kz4h39H8bOPlbi/fhtm13KFxF88spiRMyWH4jDMi4aHHnvveOc5Ef/23TcUT8Wj6pSLuaybE8FVITyt0qHiZxBGC+3ATHvbcKKagOWasgr4kvgbjWaL1CW6IkdfuhyA+nqt+Jwddt/+F7CyFjpLBt+8qruDOMhtDKKrx/5SMePoJSfBAnSNOtP5QItr5Hw9GIPFYBlAxjfXhkBu41pVvWVJvH2frsEBLgutDlTyx8PUG7rWaBy0B3jrQmtaeICqdA73c23s9AtlEdzqw8xrS9GQp7t08Vj3Omu+gU2PjKZKnO5rI17Sd9oaEUKxI7/UYKVMUM863dUQ8UwL5s44pNSDSN6GCF9Ob7gXd2/jpIFO8kgrimDxcdJcg13thV+ZF120W1nPtUTiQg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UEtua1FQMEJHNm1nLy8rQzROSlhDMEdLRXVTbG5xaW9zK2JQWFhkL2hCUFZv?=
 =?utf-8?B?SEk0S3BPMnVlalNFVXFRcklBM2d2blp1TWxkM1dzdDJOenhEVXJXVkpFQ0J2?=
 =?utf-8?B?NGttRThSSjdNTTkvMnpLWTRlWmI1VW1Cd1lnS01ISHdvTFpRVmJ0NGgwVnJz?=
 =?utf-8?B?UXIyTHFpdVUvV1lJaFZVSUkvd2RESjl2b003OHZYdVNlcHUzNnYxR2JrU3Ev?=
 =?utf-8?B?MGNJVXJqZjBqZytNMkdpU0ZnZ280dzJldk5DQ3NjMGNvUDZXUEVsOEM1NVBV?=
 =?utf-8?B?T25SajNKN24rL2hpMmtYN1RPR1JGazNaMUFlSWJwSnVWbzJ2R1R2Tmd0YVhM?=
 =?utf-8?B?L29hc2I1T2VieSsvaVBla2tTSy9YeldOakVxRmVkMEtEK29WKzZOQ3ZKZU91?=
 =?utf-8?B?dWJ6U2lXZWZGRE9HZGJQYU1tK05DQmNZTDdrRXF6dldBSEZpWTFGVjZ4NjZu?=
 =?utf-8?B?cThXSTlRUnFDcTlWVUdLcGNjWE5sbkhtSjVQeEJCSVpVQnM5VFhXdm5yUWRH?=
 =?utf-8?B?UlNwVWRHOGN3MGxGT2g0MjlDYlVJRlFhTnk1LzMwdFBJT0Z3NUVjZnQ5WkRv?=
 =?utf-8?B?MTZqYXRZdmZhUkcvc1FWZkI1Y0VOOUlFWUZYRkVGemF1eHRoV0NQVm1rdnFi?=
 =?utf-8?B?aUkzbmdMVlg1QmtCQUo1WFVReHQ2dnQ4NUJBQ3BBaXpxSjBLZnErMlNsTTAw?=
 =?utf-8?B?V2pmczJmWjZCQ0JnSjNHSmxsOHJDYm5WWlBCd0V0QnZNNkxyTWpMRlBRQVpv?=
 =?utf-8?B?NDM3cVNhWCs5RWhTWW1EcmpCODdDemVhTWhEVzNUeTVpZXhMZUJZOGpNRnNu?=
 =?utf-8?B?NUt0VjMzK3VIb1lOTFpaaDhMY1RWaThkM28xcHdvZ1ZNVExWemwrajJlellI?=
 =?utf-8?B?Z0V6N3pteWJiQXdUd0V4WnVWL1N0MFRBUU1RWFdWcVJlK3JCMG1lM01yWUk1?=
 =?utf-8?B?NnBVVEtHL1hZdjZYUWVtQVRRVklzalRNOGg1b0Q2bmJHQXpxS3ZaeHdWVStw?=
 =?utf-8?B?QjFSVi9MckhtemNRRzRzZUpiU3VzSnRiVjg4TWZ1U3VXTWhTZmhzekZPOW5V?=
 =?utf-8?B?SDQvMzZGZHRvbzRWYTVBNVhYcXJLdkt3YklxZ3phL2h2NHR6V0QwNWp4TXpZ?=
 =?utf-8?B?NUNkc0h5VEtBSVVSSUlMTGc2S0NMUnptQUIrOG5jajFQd253c2VLS3ZLanBm?=
 =?utf-8?B?U3pRd1JYT0dFRUZTZ21GOVlsYnY4WUpQUVZld21saFhqd0U0cFM2SnpFYWtJ?=
 =?utf-8?B?V08rbXNjNXl1UERPSEVVQmVCcmdzYVYrUUhrZnRBdDZJcHNhbmRQd3M3TWdZ?=
 =?utf-8?B?NW43RHJFdEgwY3FUdmpzRVRhclYzYlQyWE13bXYwSzA1OHdibCtQbmFIejgr?=
 =?utf-8?B?RG04ZG4rYVIrSVJyNGpCZ25LZDRwdXVnajdnMFJQT0M0MDI0aEsrcGx6NVRK?=
 =?utf-8?B?U1BMajFpdVQ0YkFuWGNCYllPUVJmS2o1OFNqdlNRZURlcGtqMnZPTjViRFBi?=
 =?utf-8?B?ZVdHUXEyR1hVMXh0bzdmcGV6THQvYTIwT0k3aWdlWFRPM1pzQmhadHFxUzFx?=
 =?utf-8?B?UnlLVlJ5dEJmUU1DWU14Q3c0TmZzNktwUS9NU2I5TjFBOG1xRkE5OUdrMWZl?=
 =?utf-8?B?bSt3SXliYmhzN3dxWlpadE5CenBuaENPNHFtamRaMlFNRWxRQmxFbFlKeElu?=
 =?utf-8?B?M01LSkpKNFBCdnRFTHdrM0pScExZeVVEblZ5cDRqT0pRTTUvZTBiY1J4YmVN?=
 =?utf-8?B?dnZMaU1sMDFtTnRRT0RERWlKQUlKMS9hT3dCdDdpTmxkbzU0MW5FaDdpZmts?=
 =?utf-8?B?WCtZTGlJcVpYazZHYTVpdFM3QXJPWEVpWDJnY3hOQjZXdFhFRUswUEw4Y0g2?=
 =?utf-8?B?d3lFN0gvYnMzUENuZTJEU2hra3FQVXk0L3FsV2NpcGZ5M2lpbE1lR3hYMVYv?=
 =?utf-8?B?bmJKQnNNUWoxV0lIbWIzQ0xUckdYbGk4RE5BVWlPYkJDUEJubW1Kcmt5VXln?=
 =?utf-8?B?LzFrSTM3Y2gzSEJuZ0FKT2tOamdpTXk4cHFDMWlSb1RGaG8zL1BMRnZNSThu?=
 =?utf-8?B?UlVjMldjS3RkSmgrcWtBVXhYRUFpSDM2LzMvSjFEQ3NTbG0vb0EwT09VOGpl?=
 =?utf-8?B?cUxZTUVMa0VZcTJ4eGx1ZmtNdU0xbkVxVlZUcEg3UXE5d3oxdmpRT3NMQkxB?=
 =?utf-8?B?OEI4dDdaenhFMWNvK2lVQzB5bzdSL0ttTFlDK0tTVkhQN0JVUVZGbWRTek84?=
 =?utf-8?B?UjdjY1JyTnF5UEtxbWM4djU4SGVPdUliY3BSMkpwSnQ2M2pVbDNybG5Qdlc3?=
 =?utf-8?B?cUR1dENOVlc4ZjZFM1ZuNDM0c2NoNXBsSkFPWS95ZzYxVWk5M3BwVkNHQktt?=
 =?utf-8?Q?l71dIoFt0hDSzpIyYq4aIpXBrPviRaVmLMtuFYfrHzylj?=
X-MS-Exchange-AntiSpam-MessageData-1: ovN02/U9sD8dsA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ef14177-9af3-42c3-c06a-08df51bf469f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:30:07.6949 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2iuSNN1dr4aX5uNaMuki8kiMov2mRUfzjfv+U7jQMsJ2r9R8Q/dWa989d581HSqPr+MLgKdI7bb737+P5NUDiw==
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
> Use Zeroable::init_zeroed() for the remaining fields of
> GspAcrBootGspRmParams and GspRmParams instead of naming bindgen padding
> fields, as the r000 bindings replace those padding fields with reserved
> and zero-defaulted fields.
>
> No functional change.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/fw.rs | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/=
fw.rs
> index b08f0834ca91..74e642e11afc 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -1263,7 +1263,7 @@ fn new(target: GspDmaTarget, wpr_meta_addr: u64) ->=
 impl Init<Self> {
>              bIsGspRmBoot: 1,
>              wprCarveoutOffset: 0,
>              wprCarveoutSize: 0,
> -            __bindgen_padding_0: Default::default(),
> +            ..Zeroable::init_zeroed()
>          });
> =20
>          params
> @@ -1277,7 +1277,7 @@ fn new(target: GspDmaTarget, libos_addr: u64) -> im=
pl Init<Self> {
>          let params =3D init!(Self {
>              target: target as u32,
>              bootArgsOffset: libos_addr,
> -            __bindgen_padding_0: Default::default(),
> +            ..Zeroable::init_zeroed()
>          });
> =20
>          params

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

