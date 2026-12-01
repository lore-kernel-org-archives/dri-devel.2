Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A9A606A329
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M+KJeXfx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A3CB10F661;
	Tue,  1 Dec 2026 08:49:14 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011005.outbound.protection.outlook.com [52.101.57.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55E2610F67E;
 Tue,  1 Dec 2026 08:49:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fQwEm82NCdW3Z5ewVbKT0Bbl3pbzO1Y71qIyAvEyuO16ZPMvlcFvfq9tguP8L0Fuv87Tsys/uETuTqrAGFf1Ipb8oPm+mLuEB6gLXVUNPBFv5jB+qljguPF2DRq+UfACZWaM3+YLflxTm3kx56m7GVbKH+G/YTQ74nMLSF3nqYxCrcUAPpPNhDdGQB1L+fN8NGzlxt5J6Dj5JvluM5uHehB8AkVKeRaVVjnoXQZZ1MRdW1sbdds/SweOGw6gteMZFXdVGOqdqwNyVbSNV3Cq1Y5187HZflmS+PFPrp4MobEmMzPyqTThcQqbj8TIxy+w8wkGOjpSilPv5lWUXECC3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N/Pu+cTsOA2sPDJGubdKg913jLnKfMqQyfBgnklJt/s=;
 b=ETzI2xWQv+rFYGORcVf3kBZ29W3efwUlKyEoyBVeucv7Rr3sgEU20Q0AO9LWpsOObK3fq2IhB6ahfxRyJviPZS9iUUQbJ7swfhTFpd6x8lWYX9vyoSX+PDJfFekMGvHcsrG8nsbrtOuvqihny0RuZkge5raMSShAj3NhjAEbviDV4NeGAIaM7azF70yAGMEJGtyAZEoax1Sq3nuWeWhBsjT5hu3xRfJOL/CsypAegyYUQkptrRa6LDajjbwIRmOAJb7QB2BxISx7VdC4FxbL5LUnQAtKxUg1USw+uvMDlDsflFkVOJ7DuGgrxARtDq6yPC7Tfbuy0TciKJ/nmnCI4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N/Pu+cTsOA2sPDJGubdKg913jLnKfMqQyfBgnklJt/s=;
 b=M+KJeXfxho4SPpz5yNLkNLiun13FIvQ3A5HP5HXkqKcn+KYdjgfZA9tPUdN2hWtuL3c0skfyhNTProbybHyE+BoCdpR1G0nq/f4jP65qe7legsVYvWjGJ7Fh1KCXvbrfFdt39Tfz/pDVYfq2pN5GmTzK1r+FUjWZH1XCnwmITFJdNPvnTChkXS+IkbGbFR77L9eMWwNjtaCod2MFk7pjgsgzNZ+98ZvV1RhAvEbFi6VjilUaTA11x1mL+zVweROE6Uj7j/60bbHbjYN1MV1yCuSXd+3zxN0lWb6GZ6GbDwle6/mkkD4s6hQDi6ySEsRp+3W4gYD+LJtWIAR7jULxXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 BL3PR12MB6594.namprd12.prod.outlook.com (2603:10b6:208:38d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 08:48:56 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 08:48:56 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 17:48:52 +0900
Message-Id: <DN99LSZ9ZKF8.2HEL7D1UU7LVQ@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v4 6/6] gpu: nova-core: gsp: logbuffer: add LIBOS3 log
 buffers and state monitor buffer
From: "Eliot Courtney" <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
 <20261201-nova-r000-staging-v4-6-de45770a47a1@nvidia.com>
In-Reply-To: <20261201-nova-r000-staging-v4-6-de45770a47a1@nvidia.com>
X-ClientProxiedBy: TYZPR01CA0003.apcprd01.prod.exchangelabs.com
 (2603:1096:400:361::8) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|BL3PR12MB6594:EE_
X-MS-Office365-Filtering-Correlation-Id: 1848459d-57ca-4d87-6199-08df4f87eef1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|1800799024|366016|23010399003|11063799006|5023799004|4143699003|22082099003|18002099003|10067099003|261026140227099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 6P3bUTnwSLqIsIyBgHLj/oDNFwJk8srPkylR2aUhM4EF0cn2nGRMPbFIfRGdAymztNw9A+mhC1ZA6ACyM9/VPMbpDmgnyifbDKLPKjEBRyqZgVvjfKyMlAz6T0OI8bFxvzgTi6nBFHx6dG4JaMH7oLY627i/1jRAUL5dWqdnmWod/oSWkaE16pPe4mIhySjA0MnOOIQW8taSOQJsaUB2XKjAqRXM8YxR/8iZLNInfeC/Ak35pJGXZjlg9rp8ZExYUtYm2GCNU+xRVeJyz4z5bplJBz5by+qWTuYtOX+TctOeydhsmWJnZkTYdgvCvYY3bBMzKnkgL+qBu3yir9J0Z8+TIvF5oE4sS+c+rxcghlspoC+AKqujsmUcD0I0Urx6D3YoBmTO03FyygeodutzMkpTVkSksT2eJTOP/iRtk569P7Qcjx+lwvyk3qbw7aKCEAlssppAkpq8I6IQBtVAO2fbe7WFtskD6Oi19+aM+J2Lmv+vc3nmzBkZsxfRKm7gFRZYNLv+ERr0x1J4DMMzd+p3ybQ/ZX8cKo8I9t240++7r3v3DrWZlROHZ8suyMTJGhYqCgk3EXmobr0Z04rx2npl6aD7ErAMUhNniYclop67HIOAkZUV8fDbPFymYuRY/kNhgfHfPYIc7MIN3qmqbteVRpwDWP6ecR08ggdyrYU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUt3d0k2YUMxQVRWaklLTzMxYUdxTVFrMUp2c25SUGY5VzBodUprOTFjalRq?=
 =?utf-8?B?U2EwNFk5Yzg2dlBpRlcwbTdEVkIxczgwUVBvUUdlOXZCQVF2d2lZV3V2bDlU?=
 =?utf-8?B?TVczZFhmQWt3bmNnQXlldnJUamNheE9EZ1dkNVRYN2lNNFFiNHFXSHFlZkpw?=
 =?utf-8?B?U2NpeDVmaEh6VnU4Wnk0L3pDQnlWaFVsalFlZis2U2NQYWpWQU9iWFVVaita?=
 =?utf-8?B?NmdzVlpOQjEvU1VuRHh3Z2svdkxlaVA2bVVuR3RnVDZqdUEySGRxYkdHSmN3?=
 =?utf-8?B?bUlMT2hxNTQvQnBzemU1SXBZeWRVZVBndzZadFdCdjNHZCtFei9lSU1NVmpN?=
 =?utf-8?B?aFo4SU1xWjRIVnFmeDAvVnJ5YnpLNk1lbzNEc2ptb3kwUjZ4bDcwVENndmtr?=
 =?utf-8?B?alM1M0ovazZDY1QwL3ZzTThoeTFLOHRjTEU1MzRkNkoxNGJGWVRSTnJ0WjZI?=
 =?utf-8?B?YmZXZEJIVHNieE9iNFdleURROFlJOUNLU3ViS2ZxYkkzTEFMUERxSXVNMUpw?=
 =?utf-8?B?dWEySXdzOFlkZEtPeGRQSmMwdW5LSWpSeVVaY01EcXIwNDI4YVhJNmpUUUhP?=
 =?utf-8?B?cTBhWXJuZ2h5QWp4cEc5N3VSZUtEN3phQ0dPVjllb2VtWEgrck5aeE8vREwz?=
 =?utf-8?B?SGZaMGlrZGVySTNPUnBTTXJyOGxJeXZMQTczTlFseVRsRjhxSE1YVDRnMWR1?=
 =?utf-8?B?WHg0MWttVTQ3OTYxY29PK0ZuSGdhaWc2STU1c2g1bnZEZHowNzk0OFFzMXBn?=
 =?utf-8?B?V21HOWhJYTBKMU9sUWlWT2krRXJabG1uQ25YRUJDYkIxSURHSjBPS3plNVBM?=
 =?utf-8?B?MEV5Q21oNXJGNkhyY0hiMEluSHVYSi9vdGZ3Z01JTXlKelBIV3JCa1VWZ1RH?=
 =?utf-8?B?Q0pxbHBnS3RNcVJnTVhZN29jeTV0MTRYNFJzQ0NQTERtLzZoUVFXbnllVUlC?=
 =?utf-8?B?aUIybWRZbXlXUVAvTWI3VGtPSGhsZXlkVXVRaStIdDBUTXdzTkR3NmVBaHpG?=
 =?utf-8?B?bWJib0s0Q0JGbkZGejZZSkZpRE52bk5zNnZjOHMxa0xNakdBUy9takw3c1J6?=
 =?utf-8?B?T3dWRGZ5RlVCNGZpQVVGUGlzVUpXbHNXZmlzeFoxcThYOVVaTlhXajM0M0VK?=
 =?utf-8?B?L0dzUDdhdGdLbTRQcGI4NWVqYzYwRElKV3V5NnNYZUFRMnptS00rd1F6Mlc2?=
 =?utf-8?B?V1pzZnVITmcrUCtVS1BtWXRUdXp1WXlJZDBhM25EV2RwNE4xcnBnU2FHVGFO?=
 =?utf-8?B?UWFHY1M5VEsvRkRFTWJiSXBwUWhyMkhjOFpoUzNWbVo3Yk9ncTNFODBJbkM1?=
 =?utf-8?B?UEJVY0UxMmtCVnBtVW9IKzl2clJjSy82N0lXS0NTN1A3amF1Yk5xOEkvM25F?=
 =?utf-8?B?bWlraEN2dWFyMjZRK2g1dS8yN2w2VTFOenJwTDh0Z0wxOEQzWWZlYWRJN1RU?=
 =?utf-8?B?ZE5MN2RITWFlMW9VS1lrTjBnT2g3a2c1MlZHNGJhUWY0ZENvcXRhV3FmYXo3?=
 =?utf-8?B?WnBNb2kzVUc3dzM5NkR5V3NVaHZTVVVNcGRhOHgxRjEyZDlBZXBHSFgrN2ps?=
 =?utf-8?B?RThmMUlEVHJ4SUtCZ2VXL2wvUXFMUHA4dnFoNm5zTC9SQXJDK29DMEdwRmYy?=
 =?utf-8?B?V2l4cDdaNk8ybUVVVkxQZXJaMWJRcEtobktrRDNpTnNJLzBtTGk0SWtZdFBo?=
 =?utf-8?B?My9ONmlBUGlKNmZpd1dESHhUejBVRnNqRTFoWjhSSytQaHBOWDMvcmlQakM1?=
 =?utf-8?B?Z0R5SitrQUFETTl5WnAyQkRWNExYSjluQWZlZ2dWUlRzTkowRTBxcm5GV0NP?=
 =?utf-8?B?bU1DQjN5YmlsbTZzZVlFNHR6WHZ0NXdVQVcreUVuRzR0Y01WeGtWY3oycnVp?=
 =?utf-8?B?Qng2ZXZDVUlDWUl3Umd6b2Y4d1V4Y0NCU2g1UURtVy9WcFJ3UU9HUG1zSlho?=
 =?utf-8?B?aVdzWkRjY0xPeTV6MkdyRENiMjZLR2xWcVF0N0pQODEvbHFGLzRBM3crMXJn?=
 =?utf-8?B?WGZtRk8zUXFGaFVKME1INHhjVVNobU9HQ0RrRmVVelU4RWpXc2pTSFRKM0Nl?=
 =?utf-8?B?TG9HZ3Zxa2JRM052T1RRQTZka1JNVHNiQ2Y0MWI3RW1Nb2FHcDRCblN6TnM4?=
 =?utf-8?B?SHFUdjZLYWRMS2wyWldxVWhwNENPSnpyRzJMKzBnOFBUT25BeTRMUkprZjBM?=
 =?utf-8?B?N2ViYzFiTUxvbFJpL1VzdllkTU1RRVp5Qmd1M3BwaHJ1MU0yWjQ4THloUDl6?=
 =?utf-8?B?aFBuVXdJVTdqd1ZKSllqOTRCNHdPSjV6SFFvdkpSc3ZTaTZIejkycXo4TEIy?=
 =?utf-8?B?WkMraTZKR0hBN1YweDllRlE0UWtQb1Q5RlhxZ0YzNG9xelJ5SGJHKzlXckpr?=
 =?utf-8?Q?4WTlrxII+r4mxurvK3YZb7dbTxTetX40fLh2eIGa6jGn2?=
X-MS-Exchange-AntiSpam-MessageData-1: n3dpnbTGZZj8Ag==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1848459d-57ca-4d87-6199-08df4f87eef1
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:48:55.9208 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bb6RJ5bYhIPF+3BCI2fg6yhbwfb60040mhrCHWaLSxUfTpqcyohf83Q/7RYLBAXPQHhEFK3HINAzYVrAceVm9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6594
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

On Tue Dec 1, 2026 at 5:15 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> GSP-RM runs on LibOS, and each LibOS task logs into a buffer that the
> driver provides and names in the init argument array. On GA102 and
> later, the r000 firmware runs LIBOS3, version 3 of LibOS, which has six
> logging tasks. LIBOS3 also expects one more page, the state monitor
> buffer, in which GSP-RM reports its own state. On Turing and GA100 the
> r000 firmware runs LIBOS2, which maps only the init and RM log buffers
> and skips the names that it does not have.
>
> Nova-core allocates log buffers for three of the six tasks, and no state
> monitor buffer.
>
> Allocate the three missing log buffers and the state monitor buffer, and
> name every log buffer in the init argument array. Give each new log a
> debugfs file next to the existing ones, and retain it after unbind under
> the same module parameter as the existing ones.
>
> This is part of the r000 support. As it comes before the switch, the
> r570 firmware is passed the three new log buffers too, and nothing uses
> the state monitor buffer until the switch.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
