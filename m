Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D258606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EICoaZet
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89C8010E046;
	Mon, 30 Nov 2026 10:37:05 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013065.outbound.protection.outlook.com
 [40.93.201.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CC6210E046;
 Mon, 30 Nov 2026 10:36:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kONpK2w9fv5g5Y6aGcpG0TrUFNAHwzJrD1Vx7+PWsNmFHqkszhFjedVnw+elb0kw9mzo6+p9a/ANzg35kRTjqPahYgv41p4lvz3ZSal2/kVCfs4UaYGfvxolLTy8KgDAk8hndv9wz5UWIWmeHBHa3+3do/s8/XeNV7H5tg5YdxCcUEEgqUlov5m3Bp0pRCV1+kVeo6M1qZIUXpjVQzcMmzPo3MwbkB6aSby/7kQVIeAPlPko04gr27c7+FxNI1axje1eE9zmHGhLotseHb+dYcDZCnaG0L3wYhkefzDASgvJgG+0kGviw1gSyNzFNzpotq/PEjkmkEhDxVi1bJGyzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z7OxZIR9YV3gX6KyRXfsQNbpz9UM99cr34/2KhDvHNs=;
 b=vrvSnGTTUvNZppWdBhbf7TsILTmxqTkNv1Zc/eQdfOELW8/ubaQ/95+L3RqztESfB4Yjh2UhItE/T5Ovu332PIQH5vW2uP9s8Z2jSUKAMEODp6qu1kIoP3JnDhYyV2Ilnl2fFmDJftqmITjGkD1clrYRIKJXE7SBsKH36DRCd5WAdMlYRdsKNLrLe3YXa4uoTKx6XMdWrsCzOp4KIqnUCjUIlne3mddHU5NTKFmraLOQ+eDcv/9Nl/76ZRxXrVFKNuOjhO5puS1jCcCPbe1r9Joo1ZLXVFG3PocLETpKJ0ruuBzIs8wbXm8Za/M+si5VyLZfTqDsuUjQYJCXh0xsfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z7OxZIR9YV3gX6KyRXfsQNbpz9UM99cr34/2KhDvHNs=;
 b=EICoaZetjJbAxIjh7iOFQ55vI89hTw+PJ4eGifqLgCS4Rp++ZtOVo9cjP9UDcLFBu3sDxFOiXkm1PocsCDChMyBf4afxDsw2JqZN0bVdfF3etucwkcuG3rlcoEbA6zqYBUN+UFlp4Lk/hzdZhiX3Qls3g5M2QTlJMZHvqLpblKyDgya56gwCERL5uwjK3wMXoFcpqyUinFEx3IrQ+7ZiCcfz/wwJ1XItfAE04THMOnhYMbiZ5D8YTswm+v6js3L39REQe/BuQzvmkPM1hQHblrp13iYb59ZoK01XD8LEHzBu7oAWgKelwWhy+UMvd4P/t0GN82vbysQlpAF2A7yrCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SJ2PR12MB8064.namprd12.prod.outlook.com (2603:10b6:a03:4cc::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:36:55 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:36:54 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 19:36:50 +0900
Message-Id: <DN8H9XKO2KLO.2WM4RX4XPW53R@nvidia.com>
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v3 05/11] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
 <20261130-nova-r000-staging-v3-5-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-5-55aceca8e958@nvidia.com>
X-ClientProxiedBy: TYCP286CA0253.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:456::11) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SJ2PR12MB8064:EE_
X-MS-Office365-Filtering-Correlation-Id: 24be2fa0-5899-46bf-7822-08df4ecdda1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|10070799003|4143699003|22082099003|18002099003|11063799006|10067099003|56012099006|261022075727099003;
X-Microsoft-Antispam-Message-Info: XGhxQLgiZRtc9BtmSBYa2QbvkMiwCGdAD+gTbTMieFqjxLY6imQK3Tju/KAoLE/HriBmJsP+Zp1K/i0WE4n99pdpYHEOoI8sElxFVp9PkftDsslqQTDjkOmdeCb+Alm2sZjTyTMKyrUKpBTc20BTzPhq7iefq23lvcqyVSHVx4dFF6PuG2PuaU9MM5LrQn6CD4iLsOnRz+AfII8kdyGRDPhcDsNmntXMtDg4kV4QzTZl3X8KtamAU+4TBsh72LhvRUASLhnchLRVhUj2uSeb+0YS+RFTGdjvSLZEYoZNyCLuJ5lE71UmdNQ7JeAgost3E89u2gInx5lC+AzQY4wiLUMnFxW7P5ctO0Zw6KaXZ7VC7u8E7rybr32z4QdvL9zxDePiEBbxhtzKq+QlP6A60gBOdoCYL6N05iljUU9WEY/TIJI/0wq+yxhUqyoqDu8HNGMnIZ1UAjDHXBF/DYbacknWmDjr9cgOtu4oUeY6CBkYQdVSTZt6VKnUdi1oNtI7fkq6erht7Jndja/uiSgh/hsm+G3TbBrFVvZGWDyZjIct6lSCUM2TcXGOb3sDZ8ZqeV6Msj63iIPVswCUMzPqYDYk9ySA7wDLp000v5sNbEvSBTj8ot5QVS0n9bZ3uq2GIdKlozVQHLdJU4qoEtT7FYXpCd0hPVBJB7oEKBQpA2g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(10070799003)(4143699003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDRMRExYUlRzb3gvcEMzRktoYU9PN1RVNXRiSnVHL1hUL1BJZkE0SjNmQWVh?=
 =?utf-8?B?NjNPYTZIaGUvUDZQNEpJRnhGNGx0YnpERU9DcEs1Zm9McitROWhvbW5hQThi?=
 =?utf-8?B?WXNLMktoWVlYbWJJNFFSU0E5M2VHa1RzcXUzM1d1OXE2VVdod2Q5REx0bWNC?=
 =?utf-8?B?c2Z4ZjhmcCtCMFp6UHNZSDZmWEI1NTZUT2dXVE9ETGducldRZTVYL3BDMmgv?=
 =?utf-8?B?N3M2T1pERGhnTlRHMnMxUlJWbnRKNnRCeUJuUHQ4eUxqbmJFNHRzR043bUd1?=
 =?utf-8?B?UzQ4bE4ySUtLbUNXQXBTL3Z5Ym4zRUJic0NjakxDVFMvNHR3VzRscmlSQmJI?=
 =?utf-8?B?WjJ4ZVlBUXhoRVBrSHRsMk1WTDJaNHRZeWZDdk9FcnV2c1FYRGRURDFaV3ZF?=
 =?utf-8?B?SmhrQk1QbGJ0RWRIQ1M0NE5HYWo3ZHBkWDdGa3dPcXZ2a2hEVXVTNnlvbXht?=
 =?utf-8?B?Q0VJRXQzWFIvaGJmTEZLTk5LYWdIVGwzdWk0UlZJTFA3aVhaaG5qTlp2bzJu?=
 =?utf-8?B?RFo3QU94RHM3a3c1Q3FUUU5rdTZoTlhaMEFCL1ZhSXpPVlZFczhrY3dzclFO?=
 =?utf-8?B?QWFkUExRSEM3WUJtOFhuRGVCYWdPWENNWit0UkFYQjhpRnJvdGMxbUxQcHNU?=
 =?utf-8?B?cEJROVZCb3pLY3ZTc0RIcDJIcXRKLzRySHZhYkN6c25LUDBzTS8wTFVGTHNk?=
 =?utf-8?B?eUZ3SmhDSEE3WThSUmxzUi9abnh1NGZ5Vy9jdm1hL1MwV0FTZU9sMjMrR2J0?=
 =?utf-8?B?RkMyc01LTWNtNzBRMHp5NUVKRXVMVmpVV0dIYkRNYmwrc2tYeXhCNXdEcjRO?=
 =?utf-8?B?QWI0Y0JkUmJ1aHpGQkpscjZpcUsvdWlYb2F0dHErQWRIMVcvSW5EeTJadFB4?=
 =?utf-8?B?QTNEUTdGTnFUWVY5enNwWXR5cGNPNjMybzN4K0ZNZkkzaVBqd2tjN0E3RzUr?=
 =?utf-8?B?MVIrekxOV3ZzQk02N0NHZUZUVlZyNFFUYVJkWGV4aERGWWM0V2htendIN2xX?=
 =?utf-8?B?cDdiWURPbUVtMW9ZRXM2dTNmV2VCNkY4cW5tdkhhZC9ZUzJhUGJjT0w2RVc3?=
 =?utf-8?B?eDhJV0FOUGJjUUszRlNieE13K1BKTklsSEdoNDArSU5Zdk9sQVgzdzQ3Yk1G?=
 =?utf-8?B?MVRkQWlJd1NDejJEem15Qk96aFVNZDEzaGFUMkxZbWkwbVMzNmRpSFcyL3Ny?=
 =?utf-8?B?UkRZck5VT1MxN1h4TU8vTlYrdlhtb0dBenQ5ajlDSmJDRWs5dDROeEN0V1Zx?=
 =?utf-8?B?bHZBeUt3RnJlZEV2Ni9JVlQ0MWpkak5wMHBtK3B0SFdHaHBEWEROWU51bFhQ?=
 =?utf-8?B?QmIxbXl4K2d6NTZLazBsdUhxUXAvZ09panBrdWdsZHlpbTIvOG9QRk1sSVd0?=
 =?utf-8?B?eFJTY0ZIeDIzWkNxNCtid1hKZk9tWGFkbkwvb2lGbW1iUU8rbTh3QW1aT01P?=
 =?utf-8?B?KzhEcjVBVXFhV0lpNW1ldzF2S2RiUFVvRjRpdGV3NUl1eHQ1WGptREJDZ3RH?=
 =?utf-8?B?Y2RWbFJoYWc0Um1XYzRlTHJDUzFFODJMeENYVXBXUVFOKzU5dWhRVENXeEp4?=
 =?utf-8?B?S0hBdGZ4ajArWVRSWkJFUEdVS1k2c1VEU2xZTDhXeHREcWhyWUkwa3dJVDJR?=
 =?utf-8?B?c0I5OXF0bXVsYWJmNk5yRmYrcUtCWlZ5b0FmVkdUZmRGOEpYNGhCYWQ0dHRp?=
 =?utf-8?B?MmYzcS9yZjUveEUwMjRudGcvemNQV3Fwb01BRERiTTloK0NYNURoY0trNUd4?=
 =?utf-8?B?TDc5SzZVVkVkWmFnVElkYmxZaEdBTXAxeWFzbkhVTTQxV3pTaUZvejVaMFFB?=
 =?utf-8?B?bldtdjY3akFuRjBGd2czZHlYNzNvbTRaWHRLdmV3MW5rM2ordTNHRlFrWllp?=
 =?utf-8?B?Yisza3Iwa0ZmSWtIQWFPOC9jRnJyYm5uWS9sUEljRHJWTi9GTyt3Wm0vMjVz?=
 =?utf-8?B?RWRJTUh5Z3UwMHRaZkRZM2l1ajFyWll1ejhaUVVvRzdIcEJ5L2dienQ1Q1dj?=
 =?utf-8?B?ODdTMERDbHdaVTladlZ6ZnMzSmN1cWx1UDNVL0ZSRFZIU3RwVjJ0Y09QbUVO?=
 =?utf-8?B?b0lDUW9DM3ZUa3FvNEdtc3Yra3VOTGRzL1lqZDNvRmw0M1BjZm9TWDZNZ2lY?=
 =?utf-8?B?Q1lwRmU1QUlYQjBnYmRvOXlZbkJMWlNGR2sreWRJNDZqYVhkdUtDbVhpM3lq?=
 =?utf-8?B?WkF6Q1gvR3Q1S3pCN2xWQzN4ejM1ZmtNcWNyRVFwS01qaEZiRTZTNGZMN0Z2?=
 =?utf-8?B?NHMvZ0cyNEhjZmNWMHY4Zy9xTmc5TUZRY1FlT1Y0aUNCbWpDdy9Kb2VESlV5?=
 =?utf-8?B?aHpLRUV2bG5NK2tOQ2x3akNMdWJkUDdRWEFFVTd1dks0R3hDK0pjSGljVnFN?=
 =?utf-8?Q?TbJ4/Iv/we0OEGspTTDAjxawZzANdf+fHilNpPNu18YL9?=
X-MS-Exchange-AntiSpam-MessageData-1: Up70IYRSaXRVRQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 24be2fa0-5899-46bf-7822-08df4ecdda1b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:36:54.7518 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VEJ7VYPkS7PVyjQ+/tYqJ8Ghuw6yx6e9CR5N4Z70xR75+/20A+pSgNWmO/xOzuSXup+N4YwmLytrU7IYVPsooQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8064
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

On Mon Nov 30, 2026 at 5:42 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> `Gsp::new()` names each log buffer in the init argument array itself,
> which requires the buffers to be visible outside of their module.
>
> Move that code into `LogBuffers::init_arguments()`, using a new
> `LibosInitArgs` writer type to fill the arguments while transparently
> keeping track of the current position.
>
> No functional change.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

