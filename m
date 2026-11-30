Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E659D606A680
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tYkgcmrs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5942810E0E8;
	Mon, 30 Nov 2026 02:27:19 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010054.outbound.protection.outlook.com [52.101.56.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BAF710E0E8;
 Mon, 30 Nov 2026 02:27:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LrQsUbsJdCOdLTkYlcEp8fuAMkqrcbjHbxRdM5Fyxjg2IbOdqs1eRLzRgp7GB9PnG6wTOhM/JnZvWZCDS1ewgXu4oQ5im575zPnjqTMMu93dvaA4VroiTig6EM5asiyYHKz2iAtlHNX/LFvJZ4QQivstBqWTqEPJWGdZDxoRhnUcmgdrVRM12nzoY2Ii9jCU/P/RKmkhaNdDt+BinJovHeiltziUVwcWpiY/7AF1JRiMKWubyCEjnieDpN+Vl6VI3ZZF/QOcExZnUuhXMt6qDMd8iRDrvjptXCBorF9sNfe52b6orojVXNIagAOMlQ8g6fiDQ5CwcXyce/WlZ6sTlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o1F9SFDc9xe03bv/qhExn5wLut9xdTg0VmysPuXM6Bo=;
 b=GCKRl957EuzqbZ/7hjMUCZ8VBiaysm3Eq2FMuv12IR9AqxdA9T11g5MbD6tLAR53bMI7dl7/YgXQBj6Fx5XE3xej1hqslDsPTJJTkwDqtzF0aJ0EIncPg42ehAaWbv5wPgZ68TX2+4vORSGTmPPJogt1rb+Mu6YBq0hWDAqCao1ZSVo6ljOHunnlSua9qdg4p1UcFNtMd3YUV/5PFrhPfLp49th6q0p9Si/MX3EBbimsPr8hBWZcip7jUPfuU3jEynzOS1x4fdVZTTfngN4XlKuiib+0/BnHEtgcMfjOZWIsUwvt/VCX3sYiF4r3M1+y5ZaqgOPFnWF5/TUMPGci1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o1F9SFDc9xe03bv/qhExn5wLut9xdTg0VmysPuXM6Bo=;
 b=tYkgcmrsilOWAllO3i9n2sJvoCkBTeeEH3EWGSZYPY8F47djbAydawGOCYMHReapm3ZvmvVk13pVxM8AEZLH8AcFhOyoZRLVc9SLCNC7qHFq64EHd9EZ04dTlh/NlaYAoTOK9txz02UeCXD7gOj9L4lJ2lZDAsPLrWIeJMw7mZ2fyaL1JgoW959QwyWCxxS/QOyNa/IaQBd6pMmQOBvmCI3KUj9KowyPTPChI+rWarlCutbJoRH552bPQOusIMCfwiGwWDYgVDIcebGpR8NO72b+vY8GQykdkFUkMmvyg93NnY1nWgnlaS3bkPywCUUGYyG8ovmbVwHdT13ICP8sbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 EAYPR12MB999157.namprd12.prod.outlook.com (2603:10b6:303:2bf::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Mon, 30 Nov
 2026 02:27:10 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:27:10 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:27:06 +0900
Message-Id: <DN86UYPJLMDO.2OHLL13T5OIH0@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 05/11] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-5-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-5-afd079026a61@nvidia.com>
X-ClientProxiedBy: TYWPR01CA0043.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::17) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|EAYPR12MB999157:EE_
X-MS-Office365-Filtering-Correlation-Id: 65e6d9d5-e559-4d88-158a-08df4e896f87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|10070799003|376014|1800799024|261028144727099003|261022075727099003|261022105027099003|261102123227099003|261026140227099003|11063799006|10067099003|4143699003|261021121427099003|56012099006|5023799004|261021123027099003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: xAnozaWl5DeG0N6VhyvZXNjrUNtxeEQlx6j0rqyzwkoNNpAg3Jx6+qNWbPRI4NKVqwvWOwjSZbPB57MtUNzolHetlFnt3YYyJZ229opgxFKCHvkCwJNsYl4uiBwxn6hN/a8l5nitBOl4xJig0ebbcDXng+jnG6ebFAFJZoh90MkFLPmyZ55VueNX5w7iGrXM97fwJixPLJK1k2EilArqv8LMGQFFuTmV8mlnrM2KpGqgwV7ccMENOy0bo5K7oHkVxhWqnOA+SD7AJr6i7vWyG7xNp7zoBD/jRFBuc/mgjWX3XHgUjjJFbw5J1zRClEhM8sozdv/ASbfizU57O8iQFIjb9ZTqu7dTO/Pq6dlelGGiKKigvo2rhmHMWRdhc/YII1vaaJ1taoXwegNdbgawYPo7foOJVKalTrllBplKKj85k6wK/i4xBrpn19iRtt0gXTTWEX7EiPk3rookKKlnruJb+Lagxw3HHisjxPl2BiyiceGqV6aNtXeaXSl/gmPZ0uE7xXAjibOro6MNMRnFTWzgSCRal0wBham571rYmavQf0vJ6Mr2o6sinCtZS1RYpR2n8rij7wvxznyA3tkWAY6Hc5bly2oX7Xds24JVYw8ysFtryGqzXkoGevTIW3J2fkOodZzBtxnLPbnI3oJWGVuOEUPODYY39ysP0AoMhoA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(10070799003)(376014)(1800799024)(261028144727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026140227099003)(11063799006)(10067099003)(4143699003)(261021121427099003)(56012099006)(5023799004)(261021123027099003)(22082099003)(18002099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NG5ER3B4WDBTSlB3SWJTVUJKSENNUy82eXJjbmRLUVQ2RUlPeHlOL3JzMkF0?=
 =?utf-8?B?MmZBUk5WcHg0K2NYUCtmYVFpQWlYeDhnei9udTRNNUlveXBHTlgrWjNZS0hS?=
 =?utf-8?B?VWpRSGlKUjcrbEphUG9QUk5OdDM0S21BaVA2dTI1bDAycm5uN1dCZE82Umh0?=
 =?utf-8?B?L0VnMGNBcVJsOGorUEV4TWduVUwxdDkwelNKYklVOGwySmx1TUMxeVM5OFdD?=
 =?utf-8?B?eGtSazV5ZGtBWi9uc2tCRnJGUEFlWTdjcHRBZHVJQlpFR2dOK1dXODI1d0x2?=
 =?utf-8?B?QVRKMnpZalVlWGJ0TTRRbk14b00rZlZETDBZK3kyT0NUZ0hncHFORWtvMWZD?=
 =?utf-8?B?TnBUUWZSQTBMM0JtNlJmNjd3TUdPWmJLTE1hTy9aVXNWRG4xTStBcTJ4WFJL?=
 =?utf-8?B?R2FFc3prbnMvdUlYcjAvSGZsMmpzUVF6ank1VDZLVHhOaURWSlpSZ0dOWXh3?=
 =?utf-8?B?REh0dmxKN1hWcnVwRU55VHZ6c2Rhemw0d1dqMWxtOTRLRUs3Sml0cFg2RXda?=
 =?utf-8?B?SzNvK2tBbVF5b05pNzZaS1FoOGU5WWxTYS9Uajg4dWdXRW5pOTJjZFRqemdD?=
 =?utf-8?B?UjNmV3creVV2V1RIMDFsb2FWSlhNSDlhZTYxT2pNUFRtd2wybDVvd3MxS053?=
 =?utf-8?B?UWhKNFdhNnMvczBkbTJzRHREUktkTlJoVW9TT1Ztbk05RFVQVGwzWVFCaVVt?=
 =?utf-8?B?OFB0YUIxVFdscENTNEZkSWx4VkU3N1VJbkgwZXhjNGMrOUF5SU5OT1E5dTFt?=
 =?utf-8?B?b0FTRVh0Z0JMaXBhNmxMcUI1b3FNTHJ3cDN2TlhyZ0M5akp3YjhJa1BFWUpr?=
 =?utf-8?B?Ulc3QzBuSTRTUVAzcjNsN1NVeGdGdlQwVE9PZ3JmSDNzcVRSRHNOQnVYTFAx?=
 =?utf-8?B?QXNocHhhaldvQ2JIRUtYZk9ieWh0M2tWZllSbHFhTEkzVWZwRzBYWlNFbHh0?=
 =?utf-8?B?THVwdUhsZWlORnJQbkp5YngwUDMxZUNjMUlaOEhCbFF0RVk1U2FVQTdmU1lT?=
 =?utf-8?B?NUcvbXFnRWNyT3F3R21NTVJNM0dMVE9wQmkzbThuVEw3SnhwT251U29EUFBv?=
 =?utf-8?B?cmRUZVRpSTUySzRkUVpxRjNLenZ4OWdVckNWdU1TSHJiNlZERUIzVWxNcDI1?=
 =?utf-8?B?c0hkL1ZnQ1BRV082RnRNdUtBQ1lCV0F4WHhrUnlHalFTeXlFSDNRSUxwNzJt?=
 =?utf-8?B?VTV2NmhuMjlrVEFtNzd4M013OXJ6QittZUVib1NPdndOS1lQeDRvNmIvbnk3?=
 =?utf-8?B?Ly8vdW9uMllLSGU0TzQyMkJ2WUtrL25UUERJT1l3RjdKRHcySUVhR3h6UnBQ?=
 =?utf-8?B?QmZTeHZpTTFqOCtGWHlHMGhkTUEvQW9HczgrNk1OemFIV1dKQy9TRkhFUFA3?=
 =?utf-8?B?dUxnQmw4N1VTOENKd0xPT3pzVFBFQmVkbFpEM1FiWE1oTmR2czJSV1AwM3lJ?=
 =?utf-8?B?eWdQMW9qQ3hVWkgycllEV1N4RUM1bTRnWXBoSG9UKzZNenZLLzBZVG1Ea3J5?=
 =?utf-8?B?Y2FzM2NWV3FvUlNTL3hEYS9QZjRtQWY5MHZJSGV5YkFndWNtS0s2eDVQaHFV?=
 =?utf-8?B?bVJHSWtzakF2aTJ1OVZNRXVOTVNTbE9XcWtPMU12SlN3aytGLzlaTE42Nloy?=
 =?utf-8?B?OTRXWlJRU0xPQXp1NWk2dHR2Qkx6bStON2dzbWJhYXZYeHhhYll0RFdwNk5u?=
 =?utf-8?B?Q2Y3OUdKK3RvOEIxbFRVcmQwWDlwREJTbG15cjM4Mll5eXh0clArTjBCUE55?=
 =?utf-8?B?Um0xbVgrOUFodmxKUXJ2NGhSSGpTNTFIZHp2Z2ZuN1I1YVh5SlFqNjQzbGta?=
 =?utf-8?B?VTJUMDZEOGdCMk43WU1sVDF1V2tUWWQ5Qm1KQWRrV1NoQlFDZk5yVFZUckdo?=
 =?utf-8?B?Y1VTVlltbmRnQVhtSzlqRUxKRUpGb2FrUy9RZWdKWnU3MHFoamlqeWRMd0pr?=
 =?utf-8?B?ZVlGV290MUhlczRBcmhSSmZlakw4dDFsTFhJRFRVbEk4aEI5d2ZHRnNhMGcv?=
 =?utf-8?B?VU1uejhFOFUveVI1UFoyQm5DaFVLa3pYdFNBa2g1UFhZbHJvUzhuV0NxanZv?=
 =?utf-8?B?dnl6OVVMem1NS1VnUngzd0dPZTdZb01SZ0JGamN3NStjSmJ2THp6eWVURGZa?=
 =?utf-8?B?Q2dBTDAraW8zU0VqM2oyK3Y5ZGtRS1N6d1RvVEVjdTFoeUI5c0JDRENuU090?=
 =?utf-8?B?SnY0SzFDUzErNS94cEhNWTI0NkhlcDU5TjBBbk1WUDZRM2lvd1EwbkFBcHY3?=
 =?utf-8?B?NUU1ZSs2ZjVtd3RwZ1RDTnZueWZkUnMzOFVEd0FqWThWa3FaRGloSjIwTFNP?=
 =?utf-8?B?bk1HSkc2SzRkdjhQWmxuUjJYdUhsMWZUaTA3L1lJWkdJVFZ5aHpzQk1LZGhz?=
 =?utf-8?Q?gEsQ1cB39wq+VJkOc1VVOntjFOQPcS3SI0YL0Z+VjwGLk?=
X-MS-Exchange-AntiSpam-MessageData-1: 8YaSRyaKaUBT4Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65e6d9d5-e559-4d88-158a-08df4e896f87
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:27:10.0275 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x2ZXU6VCsrGSpGzcepHqHnaBBoRefiFV44PtZW8PwLQpaZ0bXgY1/l3afkOGMtVdQnWDSbBpnl6nfEFr0ACJRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB999157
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> `Gsp::new()` names each log buffer in the init argument array itself,
> which requires the buffers to be visible outside of their module.
>
> Move that code into `LogBuffers::init_arguments()`, and add
> `LogBuffers::COUNT` for the index of the argument that follows.
>
> No functional change.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp.rs           | 14 +++----------
>  drivers/gpu/nova-core/gsp/logbuffer.rs | 37 ++++++++++++++++++++++++++++=
++----
>  2 files changed, 36 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
> index bf0028e52e3c..eb5b62aa8bc0 100644
> --- a/drivers/gpu/nova-core/gsp.rs
> +++ b/drivers/gpu/nova-core/gsp.rs
> @@ -137,19 +137,11 @@ pub(crate) fn new(
>                          GFP_KERNEL,
>                      )?;
> =20
> +                    log_buffers.init_arguments(&mut libos)?;
>                      libos.init_at(
> -                        0,
> -                        LibosMemoryRegionInitArgument::new("LOGINIT", &l=
og_buffers.loginit.0),
> +                        LogBuffers::COUNT,
> +                        LibosMemoryRegionInitArgument::new("RMARGS", rma=
rgs),
>                      )?;
> -                    libos.init_at(
> -                        1,
> -                        LibosMemoryRegionInitArgument::new("LOGINTR", &l=
og_buffers.logintr.0),
> -                    )?;
> -                    libos.init_at(
> -                        2,
> -                        LibosMemoryRegionInitArgument::new("LOGRM", &log=
_buffers.logrm.0),
> -                    )?;
> -                    libos.init_at(3, LibosMemoryRegionInitArgument::new(=
"RMARGS", rmargs))?;
> =20
>                      libos.into()
>                  },

Instead of maintaining a separate constant LogBuffers::COUNT which could
get out of sync with how many buffers `init_arguments` uses, what about
returning the count from `init_arguments`? You could also chuck each
init argument into an array and iterate it to avoid hard coding the
indices too.
