Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12FB606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ruFo8a5l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EC6A10E6DF;
	Fri,  4 Dec 2026 04:42:30 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013000.outbound.protection.outlook.com
 [40.93.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8FB110E356;
 Fri,  4 Dec 2026 04:42:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ocWFwoKwFEfwgSO5uwj51iuZ3ZUfmoqCTnCT1GoOvAIYDaUH2pwNKRIvn0dKVG67G0pm5VQc/ZkY5WOm/BoMlYqNaxPNE/BnVLdEoOqmncjjcm2zbg86rEmZUPenzDZqmFVv8/kxFl1IkHVQCVq2lP6L7nwwwk7k9D5MbM+QRrLC6M/DWFT+4dFHAyMKImt8KUS1KohLfoHYKn7HIbFzBKsMYfoaL+rTAEy6oH5v597NmGVBbbzd0i8EHrAGahsGfXE++uWN7+Nb+JI8C81d3Zh1kMcwQdsGBVq5/AbtZ6bY5hdGBno4ypCW60xdwqc/pttlcNdPavO9gjfgrOs8tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZylG8OAWVTPJHDTnSTGo395oTQo7ey7X4BzDRd4axXg=;
 b=OoA8KZ+4U6o6aZDSm8FA4weM1EygKh31jRWW2PfDm2zg+rnx8Lf0dAmqKneciDFevc5z2W/abI4zS8WCOaTwL6LTyRRcv0YbB+NomHTGPJXc5+o4jdnhNMOui+33jYQ8A8/8obSLpTuKLjwBXUzrGDgb9KiXQl3e2Bm/7INSo+3687RNlxqkEjCbe/h/ygmnBT51p7E6j4VbbS9WqSr+4SVoUwdhhQwVoZn9iLehRuxfdF72T+Qrn/m1uoP4wXGWGPZkjxeT8LifpXrVUDPvVKijF57hIGyOBySz0MsOHqMhAS6tg08/5Jf0xn2hp+c/weCxYsbQECemULJV7h0Vag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZylG8OAWVTPJHDTnSTGo395oTQo7ey7X4BzDRd4axXg=;
 b=ruFo8a5lM2PS47HnB5VtpJlfFSjQrnWzvTxQWvYeaStdh4dvpsY1q0zXNhnjmDaISe/yQSwQcumhwZGguN85ElIwAh/MmNAN+KaqO7qb10mb/H7YcagVBeqOgbaqiNKr5HE5GDdm71vf15NJuvHvy2PAufbshBQb3RjoOqPKgANRe2HEEs6A1qs3//5lDIppVZUfA6VTuvU2BHDYYMo6TW10Ln8j6/9vmdk7M7zLqsutgYFYaazGx0l576gAJ2U+SFqLVg1IAt1ERHmpX29zf3HfcDm054gTHHPVpf6r2QiA6BaDXs77M+/XT5lGFzVpcmXip6M8i1cc9aX/YzfiVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CYXPR12MB9279.namprd12.prod.outlook.com (2603:10b6:930:d5::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 4 Dec 2026 04:42:18 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:42:18 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:42:14 +0900
Message-Id: <DNBO8LQX05FW.39Y8D3IH2C5RR@nvidia.com>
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
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TYCP286CA0025.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:263::16) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CYXPR12MB9279:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f3e1499-3efe-47d5-e5df-08df51c0fa16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|376014|7416014|366016|22082099003|18002099003|921020|10067099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261102123227099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: dZlC0UxYN/68Hm6b826j/HtridyuGv1Qvx2U3UFeEQkj7d+9Xgmszqk+J30X8NjDNUc7xYy6FjfRTRj/KHAk7/aYQqz7AUscfImG3e8WK4CZYpcoiOWXx/oHf7K/339pootQzhjhY5Giv7u9xVKc013xUVIrbnvpJSVbfx40+kA7BqIF25Q8kG1j13cinX5HINRABsBDiHHcmxZWgKuZcfS0WTjSjZy+C5ClAABaw8jBSiAVue8jwwLRY3VlTnmcxQ1UET6Yr7e5ASq5UkkT41SftI8k73LGemGex2uw/ejPWWV+dUGudeHCgAD2Egktsrovao+y3eTZ1PiaoDmkkPFHcSY+nOkcFjKADfXIs+Z8d/JgKXj5pOBI+Yh1KBR+nz9c16T+z/R606cXp2h3w8nJNjv5qC09nJmYzHDp3uD9qepGFhXqt5EJMrDjJb3+Z68wcbKjKp5zcFStHvEotW9yZIprHU1v22TG1XX7GamX0e2ypku4roDGq/P8kugwTcFXcDWXJNJxkrYwdueNQ52IaOoqXXZin26Jk+cVE6GasY8kFnbR2YMpXxSe3EHzki/YxWNSZ1FtH2E9iQgWEnFpHF82EjPPUC8cBb6wQDxAkL0xlDQfwbgJ8Jj6804/m8OGOI/zFYZtfn+SCmNRXT95cEs6jzQOXt6rzSroMgWahdPtcAdfPQlrHNHdwxKb0JUDrvVTmcs3OAmzKHZkEQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(376014)(7416014)(366016)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dU53K2xPUm5Mc0VGNGluRzFtbEJReTdXcXRNTlA3VHRkV0FvNEJCUmUxUXpz?=
 =?utf-8?B?d3hLd2hmVlJvMVorRHhaK0dNTmUrYkprTlBycXBmdnlHV3BIc3BXL2ZpT0pI?=
 =?utf-8?B?SFh6NEkwL05RZ2NCdXdiRHE5TEZvejBLenBsZit4UEtvcU40eWhnZGc2ajBm?=
 =?utf-8?B?bC8rUVM2YkpqRW53ZnRIVGpzcUhkSmFBOEtsdERFZU1wMHZVNUVaeTZUYTR4?=
 =?utf-8?B?azVJeElZZ2tEZWRteks1S0xXZkJ1UTNzR1I5Nk44V0doQXNOWmJhQ0l4cTQx?=
 =?utf-8?B?QXh3UmdMY3V1UkRrajRRWThuUEdoSXU1UTlINWwwNmtkR0pRQXgrMHU3Zit3?=
 =?utf-8?B?S3hNNzZiSHpUcER3UmZ1azdTc0N4N3ZiVGxDRW1DKzBUc2NwTkV3M0FlV2RO?=
 =?utf-8?B?NlE1TnBqVkExakxPcFBjTHFJNkJ4TGxqWE03ZUFod0ZzQ2JsQjFrNTdBcTF6?=
 =?utf-8?B?bnE3aGJzYlNUemloZlZUSDQyR2FsYXh4Zmk1dHUrVzdIR2pwTFlvZ3NDZDh0?=
 =?utf-8?B?d0FvdFRlN01lb29XbVpXOG1Nak1OMjFaRStRdzFPMlVKUm9iazlaUm9ONW14?=
 =?utf-8?B?b2ZDV1o3LzFpNkJDZjRITk1scC9kcUNlVG1YY2lzaGc2dW5TYzFzNCsvZGwx?=
 =?utf-8?B?ekc1YXVQb3BXdG9tUzhSL0N3SHhlOUlNajU5bDhmckRnZFJ5WGZUMEFITCto?=
 =?utf-8?B?RzgvbWNWZ1lNY0hDNWtNam5LV1VCcGFUbmY1cGdLVjZ5L2lESFlPMEF6NlR3?=
 =?utf-8?B?U2dVaUFLY1dtbnY1V0Y2V2pubVdqYWY3d2paNkRzVk4xNmpqYW1MaUNpb2VG?=
 =?utf-8?B?V3dNb09sdEh3QjBDT0ZRYVZvaFN4T0ZzNW85dHFzL2JZMU5acUVLbXpYeW1p?=
 =?utf-8?B?K1dNS0t0bVB1Y1BOc3IyMmcrbGRzbVNDV0UrT3VCU2xuTVJhVnQ2cERuV3B2?=
 =?utf-8?B?OVIveG5uZ0l1cGZhNjFxQTFJS0xJYnhKb3VReFpnN0hPalRiTm5aZU5XNG9S?=
 =?utf-8?B?cGVOUCtHcndhVVk3cStuSWFQbC9kYWxKdzFOdFhZK2NmNS84V0szZTl4d1pk?=
 =?utf-8?B?dnFVaGY3Mlg0Wno1ajVtZ0JIbjFmSkR0L3A2c0VuNnF6UXdDcW5TL0ppRnRy?=
 =?utf-8?B?SkJMenJVeFBvOE1jVmV5dXAyTFN0bUdZN2JSQTRQZXNlbk8wN01yQUNPb29E?=
 =?utf-8?B?cEJscFpSMC9mOG90S2dGdno3RVpZWFloNVE2QXRMRGpGQlhCRFBoMWtRQ0VW?=
 =?utf-8?B?VWdmcmdWd1QzWnBpWjNyNWpLTm9WS2JDS1ZhcFViZ052VUIzSHZCRGtuZU9x?=
 =?utf-8?B?OE1oaUdLTzBwa2FzSUI2dXlqSFRORjZlbHg0SmZDQmVwM21sYnJyeVBKSlhX?=
 =?utf-8?B?bWZJR3NGZkRHekZkUTl1cW8vRUNwVVo2MzdQYkd3VFo1QmxkRDNGS204MzQr?=
 =?utf-8?B?bS9RRUJTbjlsOTJ4dkRRYXhXRHdEUHNqbE1ZYSsrZjBTODZEZ2ZHWVpINTBv?=
 =?utf-8?B?Qmc3bXZkOUtEVFQ0VTlQMkxlRCtjeHdqT2pLWmhVMndKZWorYXRoblQ2dnhs?=
 =?utf-8?B?UjlLbjI2elBMZ3pzVk1sZkwrVDlWWXlpUCtmNWxMenkrbDJtVTVKRnRnVnNy?=
 =?utf-8?B?SXkraElWZmhGWWI4OGY0NzJEdGNqbkNIM0tGVlNpZXluU00vbkhtY2ZmVVdW?=
 =?utf-8?B?UlNOcERRb2ovTWZlSVVBaVQ5UW96dEFVL1R2T2NzOHVxNDVHQWxJVGF5ZTlC?=
 =?utf-8?B?dzFXK21EREUwUEZ1MnB0VDlCOEUya2x0T2dNdGxrQ1pHK2ZzY091UEJGdGFa?=
 =?utf-8?B?dmUxbkpBVVdUYjZBL2xCME1ra1lRS0p0Wis0Wmw5NHZETWl6ZzF3WWNiaUFZ?=
 =?utf-8?B?WldscWQ1VzlwV2l6Zzh2WnhnTzBqSHVtdis5UWp1N2tFVURYSUlhSlpkV3U0?=
 =?utf-8?B?dXBUQk1IM05YaUR6Mk16WDdVZWpNR09yM01mUUF2aHgvdzdUL0c3cVVoN3Bv?=
 =?utf-8?B?Mm4yVWlFc1lRTklRaHk2dUxTbTdMYSt2Tll5WFpuTG1JbVRkcERGK3MrYUxH?=
 =?utf-8?B?MmhLQ1FmZ3hIMjMrbFgwQzU3dkJ0eVBqbUd5TUR0SCthQVBCeERmaWZOZk9J?=
 =?utf-8?B?Tkx5ZHBMQ3ppZGM3QnlaWjRETkYyNm83OE1UeFVqR1N2SDBhSXNhbUp6eWJ4?=
 =?utf-8?B?bXVvcVN0WllTTm5WQnpDRkJDOXJYZXdiMzh3TVlZTm9vOE1ra09HS0RxM2FN?=
 =?utf-8?B?Mm9lem92S0pneXdHRkRFS0NaRnBiVUtzYXVSMldUbzUvd1ZIZVdkeDJpRkJw?=
 =?utf-8?B?bTBkMVNaNDZWakVFYnp4S0QvOTBPaytnd3RRaDZaTlhlakNDMlhUY0VqYW50?=
 =?utf-8?Q?CL0RomqKas6tD/GIW9aj8YxiK8UBe9DP9OHloGPA5aMoG?=
X-MS-Exchange-AntiSpam-MessageData-1: i4hE4IcJVo4PTQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f3e1499-3efe-47d5-e5df-08df51c0fa16
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:42:18.3357 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d9MYNCaAob56FILJ5ysWjHvSPq3Xln8nM5VUjAp+CDx4elw6FPWNVhNKudMSctMy5AIyIvn6tkd/ei2ydWlHbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9279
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> GSP firmware requires the VF BAR layout to route interrupts and doorbell
> events to individual virtual functions.
>
> When vGPU mode is enabled, read the VF topology from the typed PCI
> SR-IOV extended capability and populate the existing NVKV VF information
> schema in GSP_INIT.
>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> [acourbot: also add `RMSetSriovMode` regkey here.]
> [acourbot: avoid double-match of `VgpuState`.]
> [acourbot: use `bitfield!` for `VfInfo::flags`.]
> [acourbot: document more returned errors.]
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

