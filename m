Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164A7606A682
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kAcm9W2J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F17510E0BB;
	Mon, 30 Nov 2026 12:57:05 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010056.outbound.protection.outlook.com [52.101.61.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F0FE89E69;
 Mon, 30 Nov 2026 12:56:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xzhFoMzVYEUHi0uHCKYiZ6KavSSAIsM7dTnCW8Kuqgb1bR3jIwKypYGTEw96TE7UfGeb4ZkcbgZvZtLsw8AHZsSOA1C2lcs8fXBHGuAee7aECmACZzbJmb/P8Qcc31q4xk/YQ1e6z79YdECbL7JWO1ui1MevvmF2dVTELhZtldlhH12XxoZ+KRpPBFzhNfyFE8w8yrx2xDltMe6T5jjMc3/bic1HmU/ONc/Llni2ofKofQo2WpCogOwypBwe4aW/inRAertYgdw09R0JVXhkoUT2guDmOkW5dTVjW+pxAQk8LvxutvdBbuVs18bspyKWVccaWFv4V7uXWErTWfQIvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lZDSaylbNmwUtp/nauqhDPTtlyEAsXU3fkWSURDCaiQ=;
 b=I0gLtt33BUCTNRrLFUyk76CNY0eRQeH/q4nAJig86zYr8XXDf/GT5VjSYs13bCJgFeWTQqq9JxgQc873df0yx7rpp9RQPGK2ChjnQANo6fewn6MhWjidNR3fQ2rxwn9Ay8UCm1Tgag2amjcj1dSsOE7chlrXY+iUdR3GOlAhvivBVKyVzOC68tSid6IwEVv/Q/N/a9qrb4Iw6+luTfq6FTtWdtKfpGOnYT5eP+DaM9kw3+QohAp6naULz1lEjXzPOfz0njjWGvk44eAaqV71jwEWw8a+q3KiGCdkaeKCc00qFjUJ4/pjub6d0ITOV0Id62TRQdr6Uz4wMW7a917ifg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lZDSaylbNmwUtp/nauqhDPTtlyEAsXU3fkWSURDCaiQ=;
 b=kAcm9W2JJbfFeicUqcBOlawPicmFsmEIDRAsoajbEv5q6G9Khy3qObOI35nrBScS3schSVzjc6zSuJM5sgzfF/qnG549rEQmUB0grxP1TDvXSqL/afAX8b1JQNqNcC39Kjea4i7TAzmgwcT0Au62xRCo9n7ci4k0gczvh/F0mX5jyEc0qFqXrEKJu/iTJFizumyGgHLGfqLHPDsaMaY3c7LPyNMW3/b2VQd6SQCtV4UTFRj0PMku0hy6ozZCTDN9qv+t7cKSSMN4T7vuZpkmPdpG8XtZjVlWWMLEgaicT5WY/gxbhxgddb3oF8xP/2nJ3uRAeh8c/dR6ycGxvut8RA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 MN0PR12MB6080.namprd12.prod.outlook.com (2603:10b6:208:3c8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:56:49 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:56:49 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 21:56:45 +0900
Message-Id: <DN8K91YXUP2V.136JUVBOS6BPL@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-pci@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 1/3] rust: bitfield: add missing doccomments for
 associated constants
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Yury Norov"
 <yury.norov@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Bjorn Helgaas"
 <bhelgaas@google.com>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, "Alistair Popple" <apopple@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261127-nova-gsp-dbd-v1-0-0fb5f7c2ce63@nvidia.com>
 <20261127-nova-gsp-dbd-v1-1-0fb5f7c2ce63@nvidia.com>
In-Reply-To: <20261127-nova-gsp-dbd-v1-1-0fb5f7c2ce63@nvidia.com>
X-ClientProxiedBy: TYCPR01CA0205.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::6) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|MN0PR12MB6080:EE_
X-MS-Office365-Filtering-Correlation-Id: a6a35be1-60eb-409c-ce65-08df4ee165a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|7416014|23010399003|366016|1800799024|921020|10067099003|56012099006|11063799006|261021121427099003|261026121527099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: LdFLUIeGWiy/hUFD+EvlHoszSJyBzrWQ0ffrLsl1pU5e6LgUOPzcEHwdahUDskraOxjIDbpiFah1Vwl+OLGId3j+80/2pZy8km2JST/oOn16F9LDmrYu/lYvNFr7ISS/1di542KwBQ96CjWQSdvMtVcPwT0ana1CddO+IOG2nLTGECYrVdZ+LGLMNDbeqfcEseYUIOs9xYDs28fzRDcXGFU5fhxio8/Tt3V6hwvtRYnKk4fvXf++jfiLEkrb4Qu2erMQk5cz9tFFQf5XdShSHweXvxYBNev3RTEfBueBc38pUDfVwrncL8Tlu4L+h15+JmJAIFyd2xQ2rYcsaH20n5U63Y5Q6s3FDnhnfHK/2b0RvRzyQEogbPCc2Zw/rn2T7Ufh2s9lb1NKbZ88P3ZX1s5UBW23rsNJ4rbh5pcDM7dVx2b4G5EpMzHDR2p4IzZQyAAHIYRcLDu+7blLgUGghxFSPubktSubu+1vwOw5ycwzhl3ov9/YvQaojdbO/8CD0FRHyHR67lff0bcx/MmUyjq0ox/MQ1TN5j9431llBR+AsehwGus1sSyrd+6Q88IiZBXQCQJH8pvd2ulAoNruNdfOQGh49A6IWfRx+we9GurJEKICv63ujbA07GfmZ7bzULYcZvWeqxVRc2Fh7iHe/zGZPtWwu6Q3UHTPWB/q1EsAv8xmWGofIyvd1uqLT6t3/CCzWAtUVcsp8d+5py+mUQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(7416014)(23010399003)(366016)(1800799024)(921020)(10067099003)(56012099006)(11063799006)(261021121427099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVBNNklhdkFJalA3SzByZ2NoUDBWMDNzMFBSdXk1NE4xT2IwZjNNeklhaW1L?=
 =?utf-8?B?azZidk9Nd3JBSmFITEJzd1pSL2QzNndBckVmcWFITFBqTlJ1aURMM1RNV1dF?=
 =?utf-8?B?dW5ESlhCZi9ITDlRcVdTNW95aEdJL0xhbmxJeFA1RWV0UEU1aWUxZFJwMDBq?=
 =?utf-8?B?OW1CTjlRcHBaN3VzVGUzNFhJN2o1ajBnSzk2Y0JLblhDaDQwaEpIcEJWOWJV?=
 =?utf-8?B?SW5HN2ZGczlDYjQ1MjA1NVVCTFpMY0FHNTc3SDhyZUtRK05kV0xvWVRScXpP?=
 =?utf-8?B?anVxbUo2VW0vSGxPT1d0eExVUjBPbDZaUnhBd3R2alRqQWt5QWxkakhiNVpI?=
 =?utf-8?B?MnYyUHJPNDZ1MTU0M1FZc1FaMEsxcytNQTFVZ2ptcXJpb204WHZ2ZlpUVFZZ?=
 =?utf-8?B?Q3oyc3d0NUhDSjY0MWhjbW5IbHB3c2Z2amF3TUZ0eWZGMUNmQzF5blBraDg5?=
 =?utf-8?B?WmpGKzNYaFFTQW5wNGlqdEZRdXUzYUxBYWpoK0JEOW81WHVxNS9neWQrTmdP?=
 =?utf-8?B?SnRaYXpTRCtScklLd3hwZGh1RHdVZ3BoTWRRTmZJcTFTdTVna25NUjlmbUNZ?=
 =?utf-8?B?Vm9laHN1Mmo4NU5uTHFQaXFsRjN1U3BueGlqRm1tM2VTSHBBVWlkVmR1QStO?=
 =?utf-8?B?RmphNTNKNUJtVFU0RTZ1K0JWSzVxa0wycWRBS1Z1VGtNTHI2OE80WDBCWE1U?=
 =?utf-8?B?R1ppRkd1YnBHeTkvVU12SE1TTmRsbDR1N3pzays3bUllV3NOZzVBcHljcjdz?=
 =?utf-8?B?WG4vQjFhZjVhUndVbm5rQVdIQldIOS9KSTNhemJ1UlhrV3VwRlJHcjVieEYy?=
 =?utf-8?B?NEVzM3JWWnBxRjA5MHdMZGtSWXd2MXk5RHN0VEQ5VURrQkl2VEMzSDQ4MEVw?=
 =?utf-8?B?V0NWQUlYVUxDUForSzVDMURnSFRleXJvTERMdTJrZjMxN3d4TzBUOFljcWtR?=
 =?utf-8?B?ZTVwL3ZwZ2wwWE9jdi9Yb1QxWUE4VG52aC9oR1NiVVJRSHM0cHZOY0lOd1o1?=
 =?utf-8?B?OGVCcGtualJoMS8vNUVCNTVBYkoxRHNmNDI1blQ4dDdubmtsVmJUZFJCQUY0?=
 =?utf-8?B?amxBbFVsVTQvNnhsNXJlN0xLOFUyRTM3QVhUU1pqV0JVQlJmVWlIZjFZeUkx?=
 =?utf-8?B?YVBRTTgrQXBHZEdTVWN1M3dBMzdSSFdyY1dXbUs1N2lCU2NRQXowSDZ6OHIx?=
 =?utf-8?B?dnY1SUNBSXlsUlZrMlVsQ0NxdGJKTTJYb0NOcTM5N0pUVlFDZ1BZNUVPYWx6?=
 =?utf-8?B?WnVhbzFyUUVVMUlUejRidGRtT29ncUY5SUZUTnVpeXZoRWNsbXk2N0QvSW1J?=
 =?utf-8?B?ZExzcGppOGhHNlhaWEIrS3hTdWpjSjFMZlhGdzFXYUVkV1FFbDVrYjVtMHNW?=
 =?utf-8?B?MFRwRWZGc3Bmc3FtWDJJczlPQjZld2JFUnJrcHl6VzN3RFZJU3BsMkNuRVZt?=
 =?utf-8?B?RVF1OE1NRmtiUnkzQ1hOQXRhWHAzRVRiRzZJMEg3YlVBUlJyL3Q0Tlo1WFli?=
 =?utf-8?B?ZVdZQ2JjMllRZklpT2owaEhxZ056bFVwOUVtTGR5aytWL25ONE9FdTZJVnZL?=
 =?utf-8?B?VWFrQXRkSGR1S2w3WnUxSXhMTHliNVdKbVB4eWdmYUNORW1CL0pnckh6UXV3?=
 =?utf-8?B?d3JVdDRtVjB2d1lHeWNzUzJsbW5UaGF5UkYvL2NTS3JHUFlBZU1CcTd3R0Q4?=
 =?utf-8?B?NkxDQmxaUkpmQUxoZEc2MS90YnQxdVRXUG4xMzhVZnFxR2wyV3YvK1IzTnNz?=
 =?utf-8?B?cWNkVysrZUhoS0F4MWRTSFVLTEZqeTJEdnBUWHFFbFluNGczSG91MVBNTUpu?=
 =?utf-8?B?aCtZaElvQ0h6ZyttU2tTU0FEZzNORkV0WS90Ukh5d3pyUFN3eUFIRys3akta?=
 =?utf-8?B?NFIwdXBwaXBkdHQvVnkwN1dURFZQME9tbk5qOUViRmdJM2grMmEwY0xQSUVH?=
 =?utf-8?B?ejdrMXpiN0FveE1YOHROaG0xdlAxZXlLZGphdUs2WUVxeHp1T3VUSXRlRUp5?=
 =?utf-8?B?eE8wKzlHWHFzbCtQeUs3UGZBWEk1Vkg5ZnlUMHUwcGYzMldETHA3cTFBV2pT?=
 =?utf-8?B?b2M3czF0SjhwckFKdE1Jay9HUm9yT1N5eEhwaGphOTJ5THVBaU9vZHovejJo?=
 =?utf-8?B?eDU2WTdkaFByVlpiam8vR0plb2xJLzFtNjEyZkk4L0hya0UzSGpacTF4OU02?=
 =?utf-8?B?Z3JQUUpBdHd3bkkwVm51UXlSTWR1dzhCMG1Dc3ZtMmh1MUN1SE9BekU0TkQ4?=
 =?utf-8?B?L3JVUmhKY2h0ODBQQU9TNCtWdGlTbXp3dk1XKzE3bis2dlR1L3N5dUs0UlNH?=
 =?utf-8?B?UE0wT1cvMFA2YllsY1BGVGcyUTJOeWxuek5nYnBnUjRWdlprajZrU3pkYnpI?=
 =?utf-8?Q?1+B6m+VA4SFgo97GxuPoahaQLQQuTyTKGGb/g7JmdO/YA?=
X-MS-Exchange-AntiSpam-MessageData-1: hmhwFtLibD973A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6a35be1-60eb-409c-ce65-08df4ee165a8
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:56:49.5476 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IKALrcamrmkgVIJxp9gzi2+1We4wo0q7JU8rcpB2MFWkYvucNs78LVS2iGkF1/AeOv7JNqrDNNL4NCadkKgi0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6080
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

On Fri Nov 27, 2026 at 8:46 PM JST, Alexandre Courbot wrote:
> The associated constants describing the range, mask and shift of each
> field do not carry any doccomment. This triggers the `missing_docs` lint
> on bitfields declared with `pub` visibility.
>
> Add a simple doccomment to get rid of that warning.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
