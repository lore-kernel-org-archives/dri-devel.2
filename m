Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2219A606A69C
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hpn18lg4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55ED010F99B;
	Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011016.outbound.protection.outlook.com [52.101.57.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 844CC10F9A1
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:29:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YxXAKBcLdQh3S3ZY7oLlKskQvBOc5CbsIYKkFncptN7+n/0RElYZYiyIOcpSeO0UeafbwL5cI6+5CBgmMpzpBggqQuwpNxUJgn9F3h0fX6xp+ScuHTkoAs6BbPmBW4jVQvbnoDIHB5uvLg+Grwy82Q9FHpiFKb77uJKtupJ7zSjsBH4T146+fhiKWhvhVw96Ut1Sk/Na2FhAHLgUjBtq5pS5k4R63DTUfI9SM3BDiPwsIegMXWQsg7ocGVlwdkGhFLKsAQicnfYhJ/7QISmdqX0qBTLpxAneBH+sp/UVuzfTKrLLZnGy2tzwYdnbI+S4/5qKH20/CUwpvFk5Nk1cEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qh7m1VZdLjQC4Y6PvxITyugyULllUv9UvyxYRPFjFqk=;
 b=ZU3c98YWiVOG0V1RdmFbEfA1nfjfP0m9KVmAG3LIR2s14g1xxFdfdkIAc9sMeeimDsuyv0hso6MQlrzY47MX7Y7tkVEWlKsxNJ2mGCZzESWnOMdLQ5bkZ+gzBU6br/BkPmbNrj74jCOEVTsC6SFkIvaxdVjOX72FU1wj4W0i1c3oBQFwQK1M+4QVbyL35LrQQFW88rxACUI1NHKpVxlNYoU3/81i2Ea3UXCY0IDSoRpVViGD2Ny3DnifXxZ63b1Wv8ebI63SBcZ1ep87RgZBEMHJPlm3B05BgFPjKfpqFPDEkL7iRmPvs/SYBHi13bZ1h2vOK7Vq1evJa53ubzCEkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qh7m1VZdLjQC4Y6PvxITyugyULllUv9UvyxYRPFjFqk=;
 b=hpn18lg4Qq7gallRU/ZRbgMp5pGso2vIaYBb5h7SszbO3YeCMFus2F5KzYPMDuQw6tzetc7THGWJ4EGOQtOD4gehIDsSEMQcLBTr9k260pwilDV0+Rf4Dcih51Av6SfK21Bp58rc4tAMk4/n2jg1+zH1nCDTtHNxxa0nERKdqZseWbD2gtcLwmMdH+dl/X0QhSghGmMzrRy4I5n9i78R956xF7tB1i9Eb5uJmSEPK4B/TBqMm/gM/tcpXVI/ckosNCedR3vUVA121GyjqrkvdjIrXpzGP74O14SUQymXik6xXUs+RRsDMAnsXGMAA4R+QgSUd3LREL1GWES0HMcX/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by PH7PR12MB7454.namprd12.prod.outlook.com (2603:10b6:510:20d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:29:06 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 14:29:06 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 23:29:04 +0900
Message-Id: <DN9GU9ZMV0UZ.2I8DKT3HNZAQM@nvidia.com>
Subject: Re: [PATCH 08/14] gpu: nova-core: falcon: factor out the wait for
 the GSP suspend
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-8-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-8-cb94f87b5674@nvidia.com>
X-ClientProxiedBy: TYCP286CA0166.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|PH7PR12MB7454:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e935321-31fe-484f-5f2d-08df4fb774c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|10070799003|23010399003|366016|4143699003|6133799003|22082099003|18002099003|3023799007|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: LUHR7fju0BGMBc8VxvpF2uNuObJ9cOYvpqTqbq5bZBW1MY5pCcAqY++MvMV44r/h8R27MDtsLTJMLQQTG73FMtcxs04pU2JYGiI/sJ5T8Noc8ZLJCDz+MSpfzsTGYDist6+m8q1lYRGNY8dzskqoUYa/SHGJ8UzgIZTRMabaizCYMtf16mbQSF9UVPiicBES5zdFAw8AcOJOiLMj/25f9UD1M9jcAZt2KNJ8tcVH15fqEc5mYroD82jh/VazU2FlyTuCOZMvadS5VuwaQHxTR/NJ2R9wY9PMqeKjg03bQOFIi1yKjASz2pHcvW9JnZt7vty6NpFskJx9ndGrEa8YpUhD7WLwqxHegk73mGChNoLN6Pe8KHkuQd0L3RsZbJ6rz66BFlvr61cpxCeKf7lWbiAcbYHivE/3w8fyCyzWfAp4O34WGIXz+h6vjImwQp9wC7io9RsL6byq2FcOc2MkzxD3x0QWSxVXHDRNyg5KxS4SWKgkZJweptyPhpWY7DAbNob0G6aiqPKqttcw9+rgN/WS19h4C9x1VKTGsyW6fSwiLOUA1yZT4i5HcBJEG2+COPyAhtnAzF4WschTmIdbX+GIiSZa3IRSWL7QuvUdWZ+3T+EHlG73A3t6CBUMg08LRLdqM2i6zlYNjqaKurGaTXsA6utLjdlZhoCFqj5ogJo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWhXczFHRkt0VnhMbzNXV3ZnTitzM3NpKzZkR3NVZ01MTVNqSFV4eFhISVk1?=
 =?utf-8?B?ZEViOXRvZ3BZeStteXJOdEQyMlhwQmRWNUh6TEFYd3kwcXlCOUkybUZKWWE1?=
 =?utf-8?B?d0VJb29Sc08xMzBEMHM1VFlNVGg5TWpBL0JnYmZMamhqZmZqakt2UWMwMWV5?=
 =?utf-8?B?ZjNSQkVwYVRQeFBzN1U5N3NORHdibjBkVWcrRjVhQzdBVlBqcERUZzJYbVhm?=
 =?utf-8?B?dXIvRDhpcjhsa2VsYXdvbHo2eGw2WlBMZHpqc0orSVNSTHZTZnVnUHhhSlhW?=
 =?utf-8?B?ckpHTm5aOERzblJ3aitYUitLYzlMRTRzdUxWU0tDdXZPcEVPS3VSSndQK0hz?=
 =?utf-8?B?amY0bHFCNEFya1d6YVI4Rm56TGFmYU9FcjRGd3E1N2lKcEVOTFlYODRXSTlF?=
 =?utf-8?B?UzIxbGQ3NVRRNjlqQUZPdlBJemNMSHMzd2tXVytheGlnRkUwbkkyeTlVR3Mw?=
 =?utf-8?B?eVZyb0FFanZNakJKL095MG1Oa2RGNCt6VG5oNjFpaCthK3o2VE40NVJpSTZF?=
 =?utf-8?B?WU9HUmt1SFcxVUJqQU1Bb1BkNUk0T2tFMmlBSGpyL0Y4NlNqd0ZsUUxZa1d1?=
 =?utf-8?B?ckR2UmJxRWdub1dXWHhxRnpYUmh5RkVpZTFSYU5CQmJyQ3h0TzJQSHFYUnlX?=
 =?utf-8?B?bUNKRkMrZVJzL25QeEFTVE5zM1ZxN2F1OHpmeXZaRU9WdUxhTlFxN2FBVUtY?=
 =?utf-8?B?a2RDWThLOHJ4Y2RnbUw4azVnTVhsL1kyRnJObExvZXlSNjZiQm5mQVNPZ2Fj?=
 =?utf-8?B?RHl4NmUvQU9rUldpWXFZbWNlSFVrK2hZYlQvWnhYc2h4WEZRbTI2eHdJaE92?=
 =?utf-8?B?aUpZcG51ZGRNWXJPeXNGUzI5VHVOaDVsUkJxcjN5c3c5Z0JnTTdqMUl4UkVl?=
 =?utf-8?B?b05ZaCtjNXVMNnJ1WUsyRVkycE8yUGY5WVdyRFNmSEdmUkFFbDlIR3VmNWJR?=
 =?utf-8?B?MGJnWWZxeFFlaVp4WkJTbDQ0N1Njb3EzcnlqN3lXRTBBZ3hSdjBpT21xUnFI?=
 =?utf-8?B?Q3U3cmVnVU5PdHNwUkd4MU43ckJvSE1IRjBHTlJYWHpTQ2l5SDQ0S3pxeFpw?=
 =?utf-8?B?Qmtod04vMWxHSDZWVmpZMWh0QWNQTlhieTZ1cWYzM1BQM3gyekg0YmMxbXht?=
 =?utf-8?B?SWpkMS9zYWxxazNXTFJWYkw4T29adEZGQUorUUUzOXIwMGFDRGIwUjlMaFpl?=
 =?utf-8?B?N1hSeXVGa0dJd1hCSEhFNFFMU3hWZWt5b0FXaDk1ZUphbFB0V0JxS3Mxb0NG?=
 =?utf-8?B?SFRIaWNxZlJGaXJwM0xtcnR4WmRZVVFjRXAvTHhQb3RaSkZ1MmtEZ0VxZlEz?=
 =?utf-8?B?dWkzcDUwVmRLQlRFV1B3bXlDOFhHRHNyZCt0Y0NCRnBXdS9NS0pWMTRKWjI5?=
 =?utf-8?B?a0hYTXhSa3Y0YTFXM1ZKMlZVdnBUWFhrcGJVZ0VycjcrQ1lSUmxXMU0wNGc0?=
 =?utf-8?B?R2pxU1pwR09kWG1UQVQ4ZndjTXI5NXAzTlZlZWVidXloajErRmo2N3NwZXJM?=
 =?utf-8?B?d2hsU1NFVUYrdlUvWDZxMDlQNjcvMm1kclR2NTRybFZDZ0FDb3duMWI1d05r?=
 =?utf-8?B?Q3QvMHRkcHBmb2JhM0FpOVdxZk9ScVRxcjRNZmN4aWg0clA2QUIrYktyRFdF?=
 =?utf-8?B?eFhtb0FZS2JHbW9sZ0hQUTc4UkwxT2V2N3Fod1RYcUNBSHpxcldzTDZwM2lZ?=
 =?utf-8?B?OGo4MkppVWtlY2JnU1krSWhWOWRIUW5oQWlQK2liN09IN0RtVWlhV2lsSEpV?=
 =?utf-8?B?MkhsbnZRNWNzY2V5YjZYWXorZWJuWnNSdXFXOWxxVXVNcXFLTkp4dUF6MzZI?=
 =?utf-8?B?VldJUTdLQW56WlRNWWN3U1ZJNnNCQVNaOWNaUEtYZGpKSmVRbUx0OUFYeXY2?=
 =?utf-8?B?TGo3K1JNb1ZSZks0bUkvclJLcmxQQnFDM1dobDBlMWJDTlpmdm12U2xJRm1J?=
 =?utf-8?B?dnk0Rzh4UnJwU0VkSWpuaXVXZ2pWZHhaZkNFbGY2SzN1dlhqa3AvbWRidzJP?=
 =?utf-8?B?Y3pLc2NndHdwbm9tUENVL2ZCckNTRnkwRlRkdXJtenZDZVMzY0U5eEFVMjZE?=
 =?utf-8?B?eWF4QTEwMWVvQUR2NnhRQnFoMkVjVE8xUTNnd3FpVGFTdW1uTWZDbGhYVGRY?=
 =?utf-8?B?eks3R3FZZEF4Z0xIc082cGVGL1JHL1IzUmdlcXhhK2x5UXBuaEN3YlRtQldj?=
 =?utf-8?B?Qk9FR0gwdG9EbHhjT0ovT2w1Mys4RUd4ZERHdUNtczJROWJwbUFYWTYwbHRN?=
 =?utf-8?B?N2VkeDlvMGFta0pkVlhTd2NsMi9McEVmaDVLYzdDaW5jQ3I5MFNCbU9tRy9S?=
 =?utf-8?B?OVZyWWpQdkhiRWQ2RmVpaCtCNDhpUnlHM0crc2I3VWRKVC9MZTVGWHZvdUJv?=
 =?utf-8?Q?kefDJH/YC/EvWjwUeAtL7S+u4S4q8NukzgMdruzeJRXAv?=
X-MS-Exchange-AntiSpam-MessageData-1: m/0rbqBy1cQiBA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e935321-31fe-484f-5f2d-08df4fb774c9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:29:06.7947 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d3B9jp3F7E42CKOKrLHfw8p+Xlz3CmVVDqdQ/IHlm4ksAekYiSJF+N5Wx1ZCL+wcBI4KQ0XYyI1bSr+8eTtM8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7454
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

On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r000 boot protocol requires the driver to wait for the GSP suspend
> bit after each load-and-execute event, as the shutdown path already
> does.
>
> In order to make the wait available to the boot sequence, factor it out
> of the shutdown path, into a method of the GSP falcon.
>
> No functional changes.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
