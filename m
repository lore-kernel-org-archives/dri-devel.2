Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC26606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S8C3+6nf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB79810E8C7;
	Mon, 30 Nov 2026 02:21:04 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011057.outbound.protection.outlook.com [52.101.62.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4290910E23B;
 Mon, 30 Nov 2026 02:20:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NFVDTrgtonNRcdqV9FWrdgCVxTKHyOd+JEHC/bjNpgsI4mD0h/D7smVQRE0CrzCSc06VyJuixm9V6Xw2MNKkwDyOfiayYuzzNwHgeraDvSE2+45MFMtv1DYsMRCIpfCIvDvV6rjGPblADS4GMHQGWpnW3/KeEGDH/6Evjdc9EAEUjqtdcDOd4n8Oa5tarp8e0CCxyvZxAO4gcjVNuezENGkqSiMk2YfGXBpy/pxf1D7a2wSmPl5SVwV7NZhSxcEVOtoZbIzxOL011vPsDQYNl6N1KbNrGyD3J3j4GYnPNZr8wFXTaqgC/81VNDU2xwkAug9zTTgB6iv0oVQgsyb8MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wtvWppkErBvGYKwa2E/Bk/d6+lV95I7AI2BI2JGqXw8=;
 b=H9XOGJm1x5j6FK5/yM6RiGZDcUq7zVfBcvL0zbKqYkwlpIunMLbzh3h6vTQe2GLt+Tc9/yyhOYvPtNXdzrjyE/ekSYBzcrpYZku9ZazWiDjpgiDw+EZcyMe6wj8D2XQPuPUkYCjuHdgV0KCARrE87fYXbx53UNOR4ll4ilp8X9gejiFUtYRBqMaF408z52Rnw4Qb6wytzPI8yxESw1Vm3yE9sKsGeERyCJeNk6mofC2w4VJqIqNHVhz+/QHnFXoZkabtRGviA9z6Aq9CXCTUyPF0Np968JZBrlvHdOIAO7g+MRY4Tb9C4oLEImpSS24diCI6ufVgLJBA5sCjsAOc3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wtvWppkErBvGYKwa2E/Bk/d6+lV95I7AI2BI2JGqXw8=;
 b=S8C3+6nfMJklkDe+fmZKWV795v/e32l/d+CWEsdzOApnGb+vk9hnL3uC3AkCU6l3xPrsMHfOZ5etG0W1kwHLscDl36cQnWneDfa2P9hYonydxfOo58B8z8Yk9SUeq9cM1cHGoogkX+P8cIzA1Hi7mmWzvStfsZcF4+aB4ysfKk8UYOnLYhM1BXS0wxhClx9jsUkoDY2J9TomWMwS0On3ILPflu/NyhKSNpF5m4CPVUV5RJTY7DuT8bu7omaWA0TPdYX9/amzihdz0q/nWUJeFRzcz1OSpVEhIB/vBHHt/iWwOyalIAfhDVx+XfG0hDdTT9g45ugKz4TRKoGiujKSMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB7984.namprd12.prod.outlook.com (2603:10b6:510:26f::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 02:20:15 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:20:15 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:20:11 +0900
Message-Id: <DN86PNV506EQ.2JNUZ4VAX3GP5@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 02/11] gpu: nova-core: gsp: rename and move the
 static configuration type
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-2-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-2-afd079026a61@nvidia.com>
X-ClientProxiedBy: TYCP286CA0269.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::20) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB7984:EE_
X-MS-Office365-Filtering-Correlation-Id: 145cc579-0780-46a6-67ed-08df4e88783f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 6V8lgme+IpR/67J56kifmRXa+oBilfjHDKvF+bMN1BqWkwKFIKkgbRpyN1gWrDvWBYNjajPc+Su2ww/MjAExyMOjY6ZM1s6VA/AjJ8iNakhBExaUTgHcYSAtYIxcJ5cfRmtEo0Akkas2s7FFMrnP5y2Ga0zxvTSJKQCOBjt0UGraBHzxEbjWJxYUjBvVbsN0BZbDGimHJWlB79LzN+nkBCGvxzqPbUE2Ip/ZxmolIGT1oSupG5LO9XTnI+f+xymT7rX5fwgy40MuqkRTuHfZ6ynx8PWyJ01FfNwR5mZTi2LxaSt1B4RGXJVAAC4flEKnGB6Hpwl4xea9Zq31P+EBhWrpiVGVaQwl85KonrqL6/EtjJLJBU0yp0RbVAVwQ1nPYITjfnvsrk+nK/515FDGRAhTVkbmZ70cLR80uB4K+QNg6i0gshNh1c+D02Q95mqRyBoHDabKPztcMRf6NPfqu/06jYdYSvCH7hXnnWRo/wF/2hY1ChxqRaiUYFL063hDvpFvFNshrpMxWIRyA53qw4IpFSY1vu4nZAAfnaWJb7yVGKYPq7fY7H2QsSPcJ0Lb1ZhcNdN4eFFT9Q5ALfrzcsvfVyYBB05uE32c2ORDp+8UH33nb0z9Ihap5wKlz+pIwOkd7qK7pdrGAbCaWvwew5cLB6fkjzB1L3VMIkolv20=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXhtVE8yWXo3Z3lFZ3ZSaUVTbmxoTFFyNi9GdWxTRHg4eWlEMkMvYnpFeENh?=
 =?utf-8?B?ekY2dGNhYnhyMzBiRTFaOW9FWEF6aDd6U2MzY1Nnak42MUUzckcyZU1hNHNs?=
 =?utf-8?B?c0xNUW1sZ0hIcG1jczV4WVJDL24rMC9kaERpeU9SbkpVTWthOUh3S2ZXbS9z?=
 =?utf-8?B?QXpNSUttcExhakUrN25tTGhxbllZT25HVjA2YVo2NSs5UDRublYyZWcyb0xn?=
 =?utf-8?B?WnhneStaS1p6OXZnVEV3dU0yNkppWXd0WjNCZ0FQQzNOaVY2VHkrQVJKb05W?=
 =?utf-8?B?QnAreHRmQ3VKeFc2OFlnRCtzem1QRGFQSi9DRFE0RlJQQXV4QXhkMDRtUVB3?=
 =?utf-8?B?czREZXBQakVYZmJISUVZb09adkFoOERtLzZjSlpITTl0R0VwOW9URWk2T3Vk?=
 =?utf-8?B?Z25PaGk4bXlhWGFMcTBRYlhVS1JLaUpkOUJCemEyNFlHMUt2OTVCWTBtY0s5?=
 =?utf-8?B?OHlGeWwvdGMrNThvWHRTYXcvRURJRGFhSy91SjVJK1ZwSjZOTEtLdWlyT0VQ?=
 =?utf-8?B?RHRBbEttQUZicSs2SCt0Z3N6R0RCU1UzTU1vV3djejhDYUZybjJwS0NXanpL?=
 =?utf-8?B?UlBSQ0FFS0VqcFRjVmMrdDJxZ0hnV3dpbDZBYm95T2Q5dEc1TTVvQkZGdERU?=
 =?utf-8?B?T0xFWmhBZ3pvNFgvTTNEZDIwQ0xPT2JPS1k2dFJTNzI0YnlxcVFhbTZ0SEU1?=
 =?utf-8?B?MW1Cd085dmlQUWRPOFZtZ2ZzRTBuMWdnWUs2M1FOMVJWTVRKbS9VOHJiVnpD?=
 =?utf-8?B?Q2FTRm4xaDI0VFpEcWJzOTBxZGN5aWJVemFsbUlGY1oyTlJqa0I4a01COGVF?=
 =?utf-8?B?cXUzMGxkOHFsVjBlTU85WlJHZENQMWM1Z0I2LzlSbWh5U05DNXFsRGlnTnhS?=
 =?utf-8?B?RmJZeVBxa3ExeWc2MWxESnRKcS9HUDNCZys5RHJTZWE5RXRkdmdqeFJvN3Nz?=
 =?utf-8?B?dkN4ejFHeGZSRDEzTkh0YlpTa3lKbTI0WnpIWFVFRENDVTNCVHJlNmh6MzNi?=
 =?utf-8?B?ZXBGL2xObUVzRkQ3bE52elFRMVFvdTkrQi9qeWd3UDFVOTlHTkhPM0VhZ3FQ?=
 =?utf-8?B?WnZMUEE2VTJSUEZFQmZvMUFaWW9Gd1NKK25PWFJrbzd2RFNMazQ5UUxocVI4?=
 =?utf-8?B?WlhEZGZ4SVVBbnozb0RiK1NHUW9BazlPYWpVa0xWWDN3RTUxMW12REVUUyto?=
 =?utf-8?B?WU95dGsxc2lZS3BhZGJ6c3loTHZBUE5BaWdZOWVXbVJGR0NzbTRmTjJCckdL?=
 =?utf-8?B?UVE3UTZIVXNJdUttZ0tneW1SeWtuZEV1VXRtUVJPTk1BRmxSSFo0WkNOUkx0?=
 =?utf-8?B?UUZJQVRjb3hSYnYrWE8zd0tjRXB3dXF4ZlA1eDgxd1RkWDVOaFhRdUxWa1Zj?=
 =?utf-8?B?N0RzaVJoYWVSZlZXVXVrU2QzaTJnWG4wTlVJRGFVamV2ODdLekhjWisvZFQr?=
 =?utf-8?B?RndhSVo2eVpvbnpIMkJqbUFsbTlkb28zS3diV0ZMYkNlZFRFb0VHU2pGUS9O?=
 =?utf-8?B?Q2R2OTMrNkwyaFoxR0Uvb1dDM0xlMWNxdWE5SVMycldJbVJaaE5HdVplbTdQ?=
 =?utf-8?B?clMyTjFPZlR4NUk2dFpidHhiVkxxSE9RSi9XRll3V3FHYWljR2I3TWhJL1FX?=
 =?utf-8?B?K3h4MlQ0NDcxRisxaCttNTFGSFR4UHVtSFRKSFVNSzQ3M1EzdkZaYitWUlZP?=
 =?utf-8?B?ZlZxQlpOaGRiaitjbHFxOGhadU1RSjZNb0xyRlhDQ0ZNT2pTeEl6VDdnUmVX?=
 =?utf-8?B?NUtqNnh2WnBoaGZ3bTdRTUYxb1RxYWozN1M0K2hWMlNOQ1FiaHY2cnFBU1Nt?=
 =?utf-8?B?V0pHRmpuMnlyYmd4Vm5aUUlpNUF4dXRZRlVuVm9rKzM4WjJHR3RqNnVhTmFE?=
 =?utf-8?B?VnM4L0tBQkZsOUJ5SGRHWWJtbUxnK2tOYUpvTUVPN3hlTTRvTVViaHNManFS?=
 =?utf-8?B?UjRVRm1aUTR0N0pGVkVvLzlUTWw0QmYvYXJSY1kxK1R2bWF6bmxJQUZzODRV?=
 =?utf-8?B?cXlkUkhWUVZRR21TUkVEK3c0bmVvNnEzNG8xb2o5Nms2cC93SEFJRGhwTnM2?=
 =?utf-8?B?cHdvbnRRVFVzcFpBNDloYlgrYzF2bkhHOFRybk9XOUR6Zy9XS0lZWHN1ZkJ0?=
 =?utf-8?B?U0QxQi9vT3RUNU12b3ROZGx4ekNoRzZwcU5NOU81am9oQTh2Sy9xeHJNSnRR?=
 =?utf-8?B?SjBBUklicFBQTWtGcUVVK2VxY0hmZE5TZXJWNGFvSGVUOTJ2ZklsdTdnWEpO?=
 =?utf-8?B?YWxlQmdhRTh6eXhsSWpLTkQyR2kvSW4zSFhFQjZ3WGx3Qno1VnVFVlNRQ001?=
 =?utf-8?B?Zi9qRUs5ZTR2QWRzbEhtWDc1b2RGc3dIdUlWY3czTE1pSnlQUHBYQW5IUkpO?=
 =?utf-8?Q?pMMbsCsl25rtwH8gI9fc3jPyPGWJe4McHoLX9MbcXOxEg?=
X-MS-Exchange-AntiSpam-MessageData-1: kXa1f/caWOuadA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 145cc579-0780-46a6-67ed-08df4e88783f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:20:15.1415 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P38smztROtq1z9e6nenkVw2DdE1GMVi5l4X4XlHGZKvRFnyR28c7EtS/Cz55KbCTv10iKn8BaB6uOF0n73vc2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7984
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> With the r000 firmware, GSP-RM reports the static GPU configuration in
> its reply to GSP_INIT, a GMC command, and no RPC command fetches it.
>
> The type that holds the configuration is named after the r570 RPC
> command that fetches it, and it is defined among the RPC commands.
>
> In order to make the type available to a GMC reply, name it after its
> contents, and move it out of the RPC commands, up into the commands
> module.
>
> No functional changes.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

[...]

> +#[derive(Debug)]
> +pub enum GpuNameError {
> +    /// The GPU name string does not contain a null terminator.
> +    NoNullTerminator(FromBytesUntilNulError),
> +
> +    /// The GPU name string contains invalid UTF-8.
> +    InvalidUtf8(Utf8Error),
> +}
> +
> +impl GspStaticInfo {
> +    /// Returns the name of the GPU as a string.
> +    ///
> +    /// Returns an error if the string given by the GSP does not contain=
 a null terminator or
> +    /// contains invalid UTF-8.
> +    pub fn gpu_name(&self) -> Result<&str, GpuNameError> {
> +        CStr::from_bytes_until_nul(&self.gpu_name)
> +            .map_err(GpuNameError::NoNullTerminator)?
> +            .to_str()
> +            .map_err(GpuNameError::InvalidUtf8)
> +    }
> +
> +    /// Returns the short name of the GPU as a string.
> +    ///
> +    /// Returns an error if the string given by the GSP does not contain=
 a null terminator or
> +    /// contains invalid UTF-8.
> +    pub fn gpu_short_name(&self) -> core::result::Result<&str, GpuNameEr=
ror> {

nit: while you are here, use Result not core::result::Result ?

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

