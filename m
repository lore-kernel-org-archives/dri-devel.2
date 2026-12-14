Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17D3606A686
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pXTf0OmK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E4C710E216;
	Mon, 14 Dec 2026 12:13:29 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011021.outbound.protection.outlook.com [40.107.208.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C30A10E216;
 Mon, 14 Dec 2026 12:13:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LrUB0JPtJ64UiGppw4q8bUXTDRnGPpElnhrqjrlUG1xyltPk/Zw7dbJkkyXZ/jaDuMq5+Ej9dPTIe6ugKm8xbhiCDtWLqbFaX4BhwkAED5dsGG2W6CIxp6rSVW4HsUcfoIee8FNoZu5cEWWCTGCVCa7CzkQcAUevUwh/BslIrXTJ8gYfGQvw+IpNKLy2642idozCSFZYuZcVStqZML7ppui2HszGn9o4VuPzi7VRvXEN41mG7hJyRw0v7c++5wyn4gXIwPFCzIHb/JX4qsUCNQkXChxEywYWbBfSzdBt5IzH+7kukX4yy4OYui69tjIyFHuUnBfJDQNhsozX6Y0aLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kBSyyLH65+tk2x47x89qGINu6wKlcqiVJH5gXLkVYhc=;
 b=Ubk8rflOoIcu4dYC4w5sTkkd6cF6ZVIwQUNHsDnhzheHD0jH5ZPWYPzdK4QUMh42dA48Zcr2pZhw+rjFtiMKonAgEd5dMTTG0UdylrebaeQSUvtZWHuvNeVK+cLk5jYfCJTMnAgOJ7QxGGEVQk5ui44tnwcB8f2rOiNamCxdrxjRklGvHmLjnwTRVoTg/EbOTI2ZK/YOKgMNeD4fXpydSEdfENnbx4vlhvVRKEJ8BP0SbYNHpyku9HhCru+10UrWoW9yYnH78icgfxXVaDPbrIxDth9xhKe/aJ1zi4UfSRDnEPzKvnjUj/fpGkZPsHd1u3j0uIHlf+ouhtwLEYc7tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kBSyyLH65+tk2x47x89qGINu6wKlcqiVJH5gXLkVYhc=;
 b=pXTf0OmKCfGdwwO2keX6nnMLhlvKFlOD2M7sj5/pk90VyEzHigbrSlEQa4OtWDFttq6RhS9McxlWp5eaEpM0C+s+N8n0XAQyRN+HYF9zW+baAYg9H0t0WQwjJEnsLnILRHMFbYVMai+RC1W+afdoj2LQ1S+KqprZa0YEZtc2e3KfX1G1AAvUYUU+qCfStslGx3lg890nuN0ZUH8cmoXLsJaBg4oNpdAZ4inyabX1Dp2JtjeQZ6yNcGItCqOqnG4l58ie7FCnLq6/4qwfB6EVD+rrKZH6cqWhqKhTulzkxmKK9XLmJs41iLR5gw8+WL7M04yJiN3bN5qIRRtwSEj3Vw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by CY8PPF3712FBF37.namprd12.prod.outlook.com (2603:10b6:93f:fff6::545) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 12:13:20 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 12:13:20 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 21:13:14 +0900
Message-Id: <DNKG3DA0E6FG.3H0JSWDE0Q3XR@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Alok Kumar" <alkumar@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 03/17] gpu: nova-core: gsp: add the GSP_INIT command
 and its reply
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>, "Alexandre Courbot"
 <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-3-0b869dcbefec@nvidia.com>
 <DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com>
In-Reply-To: <DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com>
X-ClientProxiedBy: JK2P305CA0017.IDNP305.PROD.OUTLOOK.COM
 (2603:1096:180:11::8) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|CY8PPF3712FBF37:EE_
X-MS-Office365-Filtering-Correlation-Id: e46bdae5-66d8-4f25-7a9c-08df59dba493
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|10070799003|366016|23010399003|56012099006|11063799006|4143699003|921020|18002099003|22082099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9Lf2W4wbkbNBalT3y05ipgnECiF0uMbe7to0TJVAaMLMH3LtR2+hSJiQkvjT0z0Zi4BfwyX8DvleIYpsd+iKsbFTVDecqVviqD2yLKW0XO251CWcD59JZbj3slV8ZmnLnkkm6BAWEq3kOntckTQABgkeo0H3jTlrtudvYoG/vDqixLgZGuwApDDsGF8A+QrzrjJ6dEk1eMpyGWB4MCOvfR+/Rvblw9k52apz/ll3VNumEIiI5Mwt9cbt7gmLIgBsagr1Qhfp/q9kLMjn3EFL6FxWL54Kqo0sLNrtt4R6U9Q+HLCk9kl7wFh7jeJItPEo/wd7U57KP3FmacYvm8U4JSyQpYt7s4KQAaW5BKwTUMcqkuRnYsjlcb9FXFGWJ89lxezj4BoZaZ0HUEIVSE9zwfX9K+96Q45AHnAkQRI/H1muHOGE2OfY1tOpbMltiU4Ax5GR8U+rsutbzlaq4jAWrHxTgGF5sAv2lRi7PlOTwKzGvZFnwBxxf/WUFUa+JVSd9YKiUjNE+kzjrFYrhDnV9gocGQqchb8j/UpyIMwldqnx2UALtV7pImq/LyUUGwn4E/RVy/mMDYTUo8dfUw0QGsvjxqOlqOIMelCS4gJV/lbRQnCZH7dvQm2yCZ6/m0IMYbuKTVZyBVX7p5zf5gBuGgs2E5GQdZrcI+CgyCN1Ex7ch9u8nfkDkvPcFBQpqwTEnZ7jQVERf9ZGyqZst4VhOQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(10070799003)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(921020)(18002099003)(22082099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VlJJMHZ0K0U4Q3FmdlUrak5tUUxwR1VIdDVrRk8xanpvbGtJS1VTVG9VeENM?=
 =?utf-8?B?MDRzamZsbHdOR1dhTytBYUduVk82V1d3NWw3cDlOWmRIdXl5YWc2K3QxdC83?=
 =?utf-8?B?RFowVXhOZzVWRGxUR2JnQTVWNVJ6bXNKZGNGR0NtQytvSEE5YmhxbkpJRVg0?=
 =?utf-8?B?NERRZmZSNFcvTVlJOWVBdTlnemxzcWtjUjBtV2VvRWZqNFJPVUhMenZWVDFT?=
 =?utf-8?B?RUF4aUsrS3crMXNxM1RieWd1OGZFQkdyaVhoUGtHVEpxUFNSdVRFWHZhZ3VW?=
 =?utf-8?B?V2dmQkZnc0dLK3I5bWN6c0hEZTRXdjJJWFZBK2dmMVc0KzM2QnRiMm1wb3FO?=
 =?utf-8?B?TFdqcXlWTytwdEQrOVpKUGhRSjJUQ1RlOGUzSXo0OFZ0MlhBK3lrbkFpL1B4?=
 =?utf-8?B?WFlGZ29rV2xza0pBdGhvUzNRVllGM1g2ZkVweHpRV3h1SkNhbHpoNGRLSHNV?=
 =?utf-8?B?UEVXQldscHVuODBwMjdCbEpyODlBNDJvNjBtNnI3OExaS0RLcXhSdCtabnJO?=
 =?utf-8?B?eU9UdVJrUzhoVVhoV0J3NVhiL3VYMmdDMmNzdU9wNzhiWDQ4c3hPdjU4Z0oz?=
 =?utf-8?B?QUlQZmkrbWNVck0vQ1YvQkw0U2FzcFFpUGkydlM0QkdNeC9UMDg0Q2p0SHE0?=
 =?utf-8?B?V3BjZm5SU0oyaUNrZ2FCT1BnejEzWTBSejlJVmJjOWRQYUJHK2l3T2EzN2Vl?=
 =?utf-8?B?YUMxVWJySXZWSW5NUjRmUEt1UVlyWk4yUFZNdmZ6MWFsSFE0bGpiL2Z5VUFQ?=
 =?utf-8?B?Qlo0cWNvZGxiVXc4K2F6OTA1TXpOcVhBOHFUa2NvRzJmVGp2MGRWSTA4cUJ0?=
 =?utf-8?B?TXdoQTM2S01qdGdFYmQ0Y0JKcHpuNCtJajJ6S3I3NzVuZ2FLb0pFOFM4ZjF5?=
 =?utf-8?B?M2hVaFlrTG1PQkpBNU84YmViRGg3N1dWcHV2R2tYMmNVY01PUGhIUGtRTDhl?=
 =?utf-8?B?R1JlVVdSZWdVbHRwUXUxNWFtcE1XeE15amgxalJLWnpzTjBUSm9sNnEzTzVr?=
 =?utf-8?B?azJYd1FJa29aM2l0UVIxQ01BNWJYQnBpd0t6WnNueFhZK21MdzlTcUJ5K1p5?=
 =?utf-8?B?RUd2cXRGUTF0SE9ZV09XUzdMQndGUzVOT09aTnhnRzQ1bXhhZ2VsMU51a3hE?=
 =?utf-8?B?dHhpVCswTGNKd1Y5UXRPcWRUTGVOMURUVjdvVmhaS0hXUFZVQTNJZzZ2cVFP?=
 =?utf-8?B?czByQ3VsWVI2Rkc0ak9leitpNDd2Q3d3ekVvR3p4eU9yUWxBQ3JWb0U4NmVn?=
 =?utf-8?B?M0ZWamxWb0pmYzdzYnA5REVWZ1hJRTZHY0tvSit6TCtQcWlCTXQ5bm9pbERL?=
 =?utf-8?B?NklFMXRkRW02cEVGS1BMTTQ3eHg5YVZ4ZVdVM1RQNW5tdURqS2tXdEZ3ZkR1?=
 =?utf-8?B?d21lWldLV3MwOXhxbnZ1dngvSmdmUHhPSWdkNUxWZU1jUnpFOGxidTUyQjJh?=
 =?utf-8?B?L0Nsa3RKK1BsSE9hTUdSd3Q5MlZDVlZySHJpT2NVNG5qNmlRU0prUXhCelVN?=
 =?utf-8?B?OFl4eWNNQlErYVpTeG81VGVxWG9qMEtCQzQ1SmtLZ3RkSUV5cGpoQjU4VFNZ?=
 =?utf-8?B?Um1TaUtHQ2hKNXNuanlwd0taWTJGNU4xMEpaOTBEKzc3V2NjcTJkN3crSGdG?=
 =?utf-8?B?NlE3V3E3VlVYbmpMSkYyL3B2MGRLdThOS21SMk9CSHRYV3VjWWs4NittMzdr?=
 =?utf-8?B?c1J1OUdzR2FORkxqL21UYkdwSEp5VitTOEwwSVRPR0w1SDdVaDFDMDdhU3Bo?=
 =?utf-8?B?aysvQ2FxR2V2MmdwZ3FORCtWTEtrcEh0Y0g0STluOXpYcXJOMWFiTFJ1RzY3?=
 =?utf-8?B?SG9hVytkMi9nWUkweGdLdnRWeGhHUnRHYW9hN2V5elBFMmZFTG1vQkd6RmNl?=
 =?utf-8?B?N1lOTUs2L2VYZWZyL09xME9nKzA4NXlnNXdDcHNqSE9KcXZoTkk5RDd5SnBv?=
 =?utf-8?B?WjI4TEZXR0hCNUhhenBNVXU1aG1MdHdoVmxKVnNPNllWZmM0cGwwSElnZWJq?=
 =?utf-8?B?bVZZbmxsREcydHY5WWxQNjl2Uk1TeTZHNDBsWFpyUUxzbjhpQndLeW5pY0x2?=
 =?utf-8?B?Q0h6am10eUFZcjIzZm9RdnovMTZzNWRvanYzdGtDK0phQndnTU1YeFNUSSt5?=
 =?utf-8?B?R2FhZzkyYVI3SUdDQUFYdVZ4OUFwOGR0RE1LeDJKVGpQeEN3dGZaRnRlL2pl?=
 =?utf-8?B?MU1aYjNjcnFHWS9zanczd0lnS1k1eUtJcDF5TkQyaGdKRDd4OU4wSkJoRXdV?=
 =?utf-8?B?ZnNwazF6S2FOS3ZnNGpSd1RidFg0WVJPU01FTXFBeTlLZzR4ckN6cHdNTFA3?=
 =?utf-8?B?ZElxLzZvbGV6dHQya2tnYU5LUkpIbjNMb1ppdkdiNlVoNTRzWU1NbHlMTW01?=
 =?utf-8?Q?bvB3bmBdAMNnk5pD8ZZnYu+wFl2bPOxOGGxfZDs5gKJ00?=
X-MS-Exchange-AntiSpam-MessageData-1: pViMuR+/f9f4pw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e46bdae5-66d8-4f25-7a9c-08df59dba493
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:13:20.5527 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dusC8nPJ/On/SzN2WUboLgHjxDuEUs2mGtiCuZMUcqsWfajg09PO1NsYuiopYIDbNHBKmRiPEsiogXRVIvgG+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PPF3712FBF37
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 8:25 PM JST, Eliot Courtney wrote:
[...]
>> +            gpu_phys_addr: dev.resource_start(0)?.into(),
>> +            gpu_phys_fb_addr: dev.resource_start(1)?.into(),
>> +            gpu_phys_inst_addr: dev.resource_start(3)?.into(),
>
> This is using fixed indices for the BARs, but sometimes they're 64 bit
> and take up two slots (see driver::bar1_resource_index). Let me send a
> patch extending that helper so we can use it for bar2 as well, so you
> can use it for both what's currently 1 and 3 here.

See here: https://lore.kernel.org/r/20261214-b4-r000-preqs-v1-1-0083b998578=
4@nvidia.com
