Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB19606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HsWIaodh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5735810E50F;
	Mon,  7 Dec 2026 22:07:19 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011054.outbound.protection.outlook.com [52.101.57.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 107F810E50F;
 Mon,  7 Dec 2026 22:07:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=roc+KbwFEa8Fy8+spJMQz0RLmI0t05uA7zkpbsAZLU74DiWVZzvBG5kfiHNjQP+BdNIYpY8UI7UXprzrYR3/y/6wF1HGdZ04OBCRm5wdD6xw6Wmj5hVsiGUE2MHQQGkMxdE9C90/g3io28xrcBG/JBZsyJEDVN5DJI/8dDdsAH8LEO5gzwoZV1mXoxkDUujbQiNP9kV5MpQE/QG5FByXOjWgMoap4bV44SFMmcm3sEJi//gFw8E4qiP4PnuM6sqjhJvGBJ/QpWKW45Aooo0zw/E7g8X11pEpiWbUL3ZHYh3yR7YKrvybzYqurjfo1IDPND9Kgi5DNt368WUBwdF6hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qm+x4H0hoRSDWZqeqdKRGjoRsIST9BJ8VjILFAWJkOw=;
 b=V378GpP0vA4jqG3EElSGvUFigPYxu/Jm2VbtsoKexq63p5miQv/WOTRP7zHjhc9KenzwjqAGSQVnplXgu0l7FlelkCvf3LQOns//bCD/eroWjC+fRn22y49lg4Mz9QzVB2PlD60ffoNvPrX8eaZ0Qo5ZRZqVprkGpSr9e8OJd+itfo5kVRlc60ErwId3L1L5Efkmcl5FBU+ELMUqs6QjqqZTaEL+dR5oNrRfgwDTDTp350qUWmJzpBWMMm7s8IR8vK7F3tGvW+PeCyAhmcjv3/pRNkoRDQuRHvLE1y+E9ASXQFUb5Cfn7V+T01TSd/ja9uz7xtR3TrCY8KSscdZ7Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qm+x4H0hoRSDWZqeqdKRGjoRsIST9BJ8VjILFAWJkOw=;
 b=HsWIaodhkNipkwrSH+dLwSJQddnsMP15b0FWK+K946aNzxtRRBn5Iq9h9bCmsdQjft4EjJJPwLJi1ycZYJFxhmcjLtw2FHrne+l7xGtE7Oh+PxxvWfsaQSzY3iboYUQDuhsKvQ7tCar7L1pD74EgX+G+Z7X4+hqOG3km4QDrlj4suoVvti4pjhiZvfXs6IPfspVKjAR4K4bwMl3yzD8m/Lzb50GZarij5R7tnTuMddqh5pR+vRUpeGyroBuVmfxG/C+HZTEjdW1TnU1tVDDGU243wkZ32Esrv5BJNsXFC8kctBdz9RliM0BFzucjb+OKdT5GYZ9W/x3CURB2NPWTeA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by MN2PR12MB4375.namprd12.prod.outlook.com (2603:10b6:208:24f::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:07:09 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:07:09 +0000
Message-ID: <40e9a88f-f9e9-4183-b76f-0cfa7b70e865@nvidia.com>
Date: Mon, 7 Dec 2026 14:07:07 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] nova-core: only bind to GPUs when explicitly
 requested
To: Danilo Krummrich <dakr@kernel.org>
Cc: airlied@redhat.com, Lyude Paul <lyude@redhat.com>,
 Alexandre Courbot <acourbot@nvidia.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, nova-gpu@lists.linux.dev
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
 <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
 <286ba5e4-6358-44b6-92a7-63f08bbf8184@nvidia.com>
 <DNEKSOK3PYZ4.CA4J2RBOITGL@kernel.org>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <DNEKSOK3PYZ4.CA4J2RBOITGL@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR03CA0015.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::25) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|MN2PR12MB4375:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c4f2b3e-321b-4a33-e3a4-08df54ae6feb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|23010399003|366016|1800799024|4143699003|11063799006|18002099003|22082099003|56012099006|261022075727099003|261021135927099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7kC3bYIRdDTIiQJwmpnF1HCBpcm60lFYF9Y277IFpSnh66oM727Ih+bBngUS8b37Plr6rsw5JtC557dFtd0y1TmRk2UDagTScO027TI+znQ3yCb91HFbhMUl3+nc7CxnIlOUVTihya6qDxniFDEN4Pv5OWcfm/LZxByxv0L9RU62XOmUiNfEKHMM2c0XqneUWnPBVXQxYB4ELqbUnuIaNiWtd+KzocSELjjbyMQXkx6cgzcPnTUAXsmxlR9zvqa2Q0dN3dPldDmmtPT/GVvqGtG91sXRgg+NQFQo/qw2Awx4eAS+CV8iCOn2pRVIuxGAFyMY1dpf5EshdRa3vd+u5mNQBvufWIQujo+9CtyKPSEF/AreEnxOfgUZV8xEaoY9oWeo6euPOy+xBQ1oe//1xP7SsTk3WpiQ5dT7qrJZh96WyAnuOnd1gvO/avDxPFK8JM3plnrXLg8Oxn+HtnIDzA1CJFhhBD1MdU0Y1oXjWY5VR9BsGQMx+4xEZ5JCrLA1vt/pPOR57NrfujCXQlQnHNJ8+SrDJhXaHqhoj2uqaAFF68J2UOjopsxvY5RjdJn2xYi5ODQcubMUTciRc+XmpUfzVbxZSr6SWIgZ283dUtQruwgTZPzgU5vDrT/sLfM3RKFtg3iBkS+dBrYZQwHfdqkzrM2W7VgZjIGFBNOWtFI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(261022075727099003)(261021135927099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M1Z5b1hmZVEvVUIvYmJKUUpyaE1TRk45aFcwVkNJUGljVGZ0MHRObzkxSG02?=
 =?utf-8?B?QS9KRHZXbGZTdWZSOEg5enN0VDdVeUUxVFE5dUdXUStxMURLNjRpTWtLcHNX?=
 =?utf-8?B?WnJZQmk3eEJ3alRXS3JKL1BjSUFLeXFWdmZtdnlSRnF3elVUMzlkNnVnelNS?=
 =?utf-8?B?QlFtNmY1RDFoZlMvdlZaaUh4cWNaaUlaWCtHS0VMdTFpU0lySHNpY1lYckZp?=
 =?utf-8?B?MTVKMVpkVU9YYkE2WnpXR09aRVFXc3NJZER5N0FJSjdMdDJTRUFRTDhZRTV2?=
 =?utf-8?B?TnAyK0doTWc2K1BseUlCNFJCZ09Ud3NGcjdCTXJZVHM4S1Zjck5JUTk3VENu?=
 =?utf-8?B?MzI5RktXVXQwbG9XYVVvRkRGb0xyWmdqdXR2bXAxOVEyWllkNytUQ0JKL3BB?=
 =?utf-8?B?ZnRnbFVEbXdkZjNhQjhScWtHR1pSbWtSQUs3NTVkbDE1b3ZPdEI5R1lDbUFR?=
 =?utf-8?B?RHJUYnN2bU5wV1RtT2x5NCtabjdYLzZPeitLNUZwYnVtcmxHQXRyamR1bkFt?=
 =?utf-8?B?VTAvUDdaZWFpTDFrUWhkR0JYSktFWXF2cDdmWDdLWk0yMUZ2WDNoUG5UMC9U?=
 =?utf-8?B?R1NmWEowUkNZTlpiSWs0RmJiSmYybUs2MG4zbmRtUFBoVU0velU5V3FtVnhX?=
 =?utf-8?B?aXdtcXE1ZlZNY3ZQUm92WEluK3lLZlJTaW5BM0dNNVEvVGlZR0FCaGxSODhD?=
 =?utf-8?B?WlNwT1lNYk10dW1Xa0VQaTJmOUQyNGpGei9WRXJqWlN0elQzZkUvZXdRRUdy?=
 =?utf-8?B?c2lZUEVlZTl5N2RjZTlIRmN4ZmZKV21RU0xqdzAwR0J0ZU5VeWJIOVN0cGNW?=
 =?utf-8?B?V0ZzQ0dRZDFJV3QwK3dWdVZJai9DcDBWdE0vUytnQy9reVkyNThHZ0FhZXZY?=
 =?utf-8?B?cWZHU1RRSkZGcFhQTDlXYVZDT2hYUDRSL2JQUTZleDZsb25IMXg4Y0VEYmIz?=
 =?utf-8?B?NTBud1lWTUU2N0ozZnhFNW54WUp0WWhuYlk4M1FyOGpZVkxTekF3S3VJdjNK?=
 =?utf-8?B?bFVZNVc0dzBVQlpaL2dCRDZ4T3M1L3BKZ0tDblU0bDBnclBjWnUzTUt1VmZz?=
 =?utf-8?B?c242c1BKcmZJYzh6MktIQUM3bTVoVUVadEk3K3h6Z3c0M2dpRHVHcmoxWjJE?=
 =?utf-8?B?U0U5aHdqd0hMVkFtV0w0ZzRhVklLV2tQQ2RZd1U1MDdLTElYYzZxUW1nc1lq?=
 =?utf-8?B?WnBoa3NCMVEwc3hrRTZLbzR4SCs3QkNJZ3JFOUIyZFlwZXJpb0hQZVdNRDdP?=
 =?utf-8?B?SEUzbkpzYVBzeTl2bmtFQ1RsTVBTN1lTOEo5clpFN1NmWTgzbWlKdFZ2SU1q?=
 =?utf-8?B?WStLNGV0elp3Y3NIU1A0MFhWZHUxREszUTRBT2RPZzN2NFY5VUFyZ2lWY3U4?=
 =?utf-8?B?ZGNqRW8vYkk3VlIwYlJlSDVCSmM1aWZnWEpSSktwbWJRQWpJVTJRYkJIektS?=
 =?utf-8?B?cmtodTRRNW1CcS9CV3NaS1g5N1hTNWNRR0YxQVEzQ1dwZm1ITE40TzBaelFx?=
 =?utf-8?B?d2dvMjJGRktOd1EwdE9UcVRZVERqV3BMR1lYUHdVYmJEMmxlV0h0aFNtOG9x?=
 =?utf-8?B?WUVGdWs1Nk56ZjA4MmRkMytWSmR1bHd2N2x1dE1sRE9kVjN2K3Q2UHEwMXdt?=
 =?utf-8?B?ODAwclpoWXp4QWVrdlErcDNiOGIxNE1rSXBlWnA0aFByRW11YzFucjA3SHF2?=
 =?utf-8?B?OFRHWktKVy9uUVlkYVYxK3ZybVBqVmlSOFVOVzFlRlhYOVZ0aXF3WElxS1Jo?=
 =?utf-8?B?UGQrYXBmSEcvNFVna1A2eWY2OEYrTFhacm4ydDUwYStMR21tQmIxeEgyQk1z?=
 =?utf-8?B?VEJIZ1hSMTlKNnFmNVpORjl0UEs5amxQUTFuMk9vcmRvaFNOUVhFMGhOUHJR?=
 =?utf-8?B?NmtpODMvU2dMTzF3YWVhNHpjRUxTUTBhVTlOUytSUVFUdUtrT1JhdHlNVmxs?=
 =?utf-8?B?QU9YM005QXEySVVNSzlZbWZ6OXpoOElobVJEZEhKcm5jKzlOUjJaektpTkM3?=
 =?utf-8?B?YkVVL2JOaDRlam53bkFQR3ROVzFiUW80WDAvSHZVMjdhZnQrRXlIS3phV1A0?=
 =?utf-8?B?VW80ak4rZm43QTBWNGE0KzkxYTk0VXJrVDVvRDVCR0V4RFltWm9hdkgxeW1O?=
 =?utf-8?B?RVFodjRwNy8yQm11ZlRuZkFuSHRLZEM1bm9oeXJPNm5YTjgyRkh3b0Z0OEg0?=
 =?utf-8?B?VEFNVDY5cDF2ZEZmRUVsbSsyMGloNVhHWDB1dkpZbmRLOGFrRElFWDdvVVYr?=
 =?utf-8?B?U1g0dnNCWkNoRitnWVdpY1BpOUFZYndYeE96NUlGaUhnSys3RmQwQWpNYXVR?=
 =?utf-8?B?ZUlGWGxQc0hLUzMwR1dmc2EzMEEvYzJlM2kwTlVVQ24yM3czT0V6V0NIMEVV?=
 =?utf-8?Q?gzSMkDknvhsk6cZE=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c4f2b3e-321b-4a33-e3a4-08df54ae6feb
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:07:09.2084 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dc/9rmhOe57tCXxx7jo0UIsBOrjI/hijEUDX6OGsjMC7XWGTo5tynOkbsIZI9mVBJF/Ljn5/ksm9H2tOmAz3Hw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4375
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:38 AM, Danilo Krummrich wrote:
> On Mon Dec 7, 2026 at 6:48 AM CET, John Hubbard wrote:
>> Can we please go back to the old days (v4 of this series, to be exact),
>> and let NOVA_CORE_BIND_GSP default to "n", with "depends on NOVA_CORE &&
>> DRM_NOUVEAU" and the nova-core default set to:
> 
> As mentioned in v4, I don't have a strong preference between the two; both have
> advantages and disadvantages.
> 
> For instance, consider that eventually nova-core / nova-drm will be the default
> driver and then DRM_NOUVEAU_BIND_GSP becomes default 'n'.
> 
> I think it might even be cleaner this way around, as nova-core won't have an odd
> Kconfig bind switch. Of course we could also change the whole Kconfig option
> once Nova becomes the default, but I'd avoid that since it could be confusing.
> 

I was kind of assuming that would be the case, which is why I was trying
to optimize for each phase in time. But if we are constraining things to
not change Kconfig (much), then that changes things.

Anyway, it's not a big deal, and I don't want to hold up getting this
merged soon, so I'm OK with this going in.

> The fact that making nova-core take precedence requires setting
> DRM_NOUVEAU_BIND_GSP=n intermediately seems like a minor inconvenience, which is
> also only present if DRM_NOUVEAU is enabled in the first place.
> 
>> Also, the commit message (and the bind_gsp parameter description) say
>> that nova-core.bind_gsp=1 alone switches the driver, but we actually
>> have to set two boot args, right?
>>
>>       nouveau.bind_gsp=0 nova-core.bind_gsp=1
> 
> Yes, and I'd love this to be a single switch as well, but that's actually not
> straightforward (and it is the same in v4).

Yes a single switch would be much nicer, but I mainly would like the
documentation to be fixed up to be accurate here.

> 
> A single module parameter needs an owner accessible to both drivers. Putting it
> in either driver would introduce a dependency between them; otherwise, it needs
> to live in shared code.
> 
> nova-core deliberately does not depend on DRM, so putting it there is not an
> option. I don't see an obvious existing common component that should own this
> policy.
> 
> - Danilo

thanks,
-- 
John Hubbard

