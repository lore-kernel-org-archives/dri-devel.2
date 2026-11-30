Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EEF606A32F
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nOSQlMfw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2081210ED66;
	Mon, 30 Nov 2026 02:33:42 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013059.outbound.protection.outlook.com
 [40.93.201.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF3ED10ED66;
 Mon, 30 Nov 2026 02:33:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hjCduk8bzsvd4BiqC/GzxRQ7xmB1mVpCxpuZNmYJvp4UU3T5KYOXyH0/YmSlSicTBRqq5TplGrBMZuIIGAWmDsgR9N55DiuVDDXbdjyjDyt1S7v2HzDh15n99MFr+yJx0gu057qrUHQh8HkEGy7Euu6X023pieD4kQb6QMloNYpC2bPCZRfNR9lqVqfvrAGS42jzjUuZNyW56tgeyRzYeBFUYDdZM9WwRJZodmgbnF48O6J5nwsbmujCIFrAMx8gnrYGic/nXP7nb9sHN52qJMVW27xkBHX23aMNSIKRkHiynYYdI/8yD2a0RFBvd2ewX6qWQ1hqb5gcDYogrsA6hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EZZzcoYP8EW4Rrj26wPwnMuPktHKx0AOeKGGapqkfVU=;
 b=KHIrfWqdmWtnKTueeymkSPBTZB+72IDFR+nkCn4OI99h9qVf9jqdU1uVRv6sryGEP3ERWSowqT4ls0WC/p/Hw6gBxhcV4UrdpM9ew+jXY8U4EJco2YfWBQP96a7JlJVsD/6pQHpR3k6jJr2pNHNuD/XqVhVgZpHudQDNJQm/RxJTZpIU8NW3ZFPV2NvVany72bWKD1yb8ZsoSaRh0mse9eETAbjMPWHgozr2r1Zl3F9LTRuz/08eqBGH04Penbq0QTVlTcxrJvz6pVq9p37eY9sSIT5NdpOiEO3vvvcRWMrAbN/G1RsD5RgJ73lbc4fWjIASPUAMw5EWF68mlzJZhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EZZzcoYP8EW4Rrj26wPwnMuPktHKx0AOeKGGapqkfVU=;
 b=nOSQlMfwikPEdwxybLYWQrOa3mcRx4ymf4UbxHcdMt7Legm/D+a4gCC5eh2/YdinmtzdIvVIiuO4I0WFdFV+i+6arwbaR7n3rfPgrTG19oV2LpkV1A0y3Nxdq7ghbdgEOndY5qXCM+ek/C72QWlyu5rCY3a22x79sjLNBKvJiRhtLkPa5KIZbSyBaqwD2VPgmwbiiAHLh9y+oXPU5fgkX8eFXulzaEXz54gMuz/Tw0i0kzsiobg1qHSU3QmSYjpvQ+NEuIg0WBnv66Aq/vUyLfVw2P3mQq2jKMsFY15PWlMSU9o5EpmUKan4iocUeExDaIcORZFQaDFdbWNg2x9yAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 EAYPR12MB999157.namprd12.prod.outlook.com (2603:10b6:303:2bf::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Mon, 30 Nov
 2026 02:33:33 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:33:32 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:33:29 +0900
Message-Id: <DN86ZUNBVN9W.2IQYN76RPCMYX@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 09/11] gpu: nova-core: gsp: compute the msgq entry
 offset in MsgqTxHeader::new()
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-9-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-9-afd079026a61@nvidia.com>
X-ClientProxiedBy: TYCP286CA0289.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::14) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|EAYPR12MB999157:EE_
X-MS-Office365-Filtering-Correlation-Id: ffb0988c-6bd2-443b-9142-08df4e8a53c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|10070799003|376014|1800799024|261102123227099003|11063799006|10067099003|4143699003|261021121427099003|56012099006|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: h1MvfTtIoxEo1C4kA5WLjaD9Dr2iRoSGPzs0JECl+As2xyh31jqA0/akTghHIu7FRcLAx5gDzIqMqla1a1OXIZNDzqy17yvkC7IpWot6l8V2QpGnTgy0wwoULK0kCf5uGo6OBIHJBiuwRrKOdiid/qnti5OBogsNLjn0WJZAgMxzblKZ/5CmQIEOPneL7ViT4yQyKk1+Z0OAGDgg0z5xkc5WJD9r3b+k43XFAIzCMQ7Up4L1XWHBNz4lW61MBVzhDH0Q2oeaSDE29Kk8mnpQpHzhIRl5AmI/V/6IyDIXkVj/BMolvNxNwJP3XpVPhkDWbU9XW2NZ0MQbgmq3dis7ngit8ufzKxBpO3QJtK/sNUeOe0c9P6k9DMouAtRWEAGn8iIRBBshHnNznmCc0A9a1aImaV4lgdDRIA+8KY3j9uyaVbow+NMu9OfuEwyqhz3CxJ17yIQ5KX+TxhkshilqFcnZFOha4jUQ5+JM4w/Rm7D/QQtsqq8NmZBqrQQRo6060v+cgtjavDAsYK6jpMslf1HyBEwR/6R4Vp8eE/g/up/vY0Lh9pgZdp6sEjroceCvY0qq7kCpxdwMIqCJbF2Sb2UMCPdQxJLM9w5TQ1Eoz0AHlIxqr15Vj6x317a01ttF0bx6o6nU3LLjDCfMqGSFnBfTU06qgdthVAo0TCkM2Dw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(10070799003)(376014)(1800799024)(261102123227099003)(11063799006)(10067099003)(4143699003)(261021121427099003)(56012099006)(22082099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2JmMDBJRWRzMDNzU0tRemo3SE9xUHhsZUlISE1mbUM2NlN3RVUvWUd3RTR5?=
 =?utf-8?B?aEZHdG5FWGZuaXZqU0lSYlIrMzl4dzg5bExtOWhFNisxd3Y1YnovNkF1dFJi?=
 =?utf-8?B?T3RVQm1kQm5sWHlOZld0ZGl5SnFkS1Zkb0RZcHozYm11QVVHTE5OOXRWM3NS?=
 =?utf-8?B?Z0xvT2g2Z2NjWDFMbUw1Y1pUalIxVEJMTTB5WFBhQWRFT3V5UTRPSERzU3Ez?=
 =?utf-8?B?QklNVDVWSnYwNG1CdnEyR1ViTlhmdXpTSVVuV2tMTWxCOVdidFF6QVlLbm1l?=
 =?utf-8?B?N1BNT0VnZzJsN3RUdUNpKzMvSEgzMjdZYlhOTzM5dFVzYUZHNjlXWTVoSlpq?=
 =?utf-8?B?bWpKUFJvUUY1L0dTQWo3NitpeFdrTUF0ckdLZ2FLV2hPTzFpUVZibDVyT0Iv?=
 =?utf-8?B?OFFqZHBOelBraG9Rc3NGN0Z2T2hNRGJwUWo3QW1yVmNidEJ6R05zelFqNjho?=
 =?utf-8?B?b3llVWRENHZmZGU4SDFvbVZsOGxERWxMYUJUVDBHQllMQ2YxVW5GWWhaTkNp?=
 =?utf-8?B?dk5POTdncUJMQ0JqUVR2dGxIWlJpSTAxa3dtRHg1VjlJK01POUoxb1VWdmpo?=
 =?utf-8?B?S1YwMUhqL2Uvd2ljUVEvR3RNMitCUVc0YlpXZ3lVWTVnRzRONEh0UkVQNGor?=
 =?utf-8?B?NlFjOGtDZ0tvaUxYZktWQUZSdjUzM25XK2VOOTEwbUx1KzZJeDQwMGVCOU1j?=
 =?utf-8?B?ZDhpK0VBNElaMGtXOUpXTUJpUEs5aVBEd05YSW0xL2xXakNGOUlyZDJMKzRy?=
 =?utf-8?B?TWpwRzNxWXZHdWFyZXFJS0pWS01tUVRWK29WRGkwbEx5U2xlcUxDVkRsNkFo?=
 =?utf-8?B?Qm1ZU1pZcWJ1UUs0cTZNM1ZDRXN3Ukx5OWlaT3E4aDlmUHBCdk5SbDRybmFQ?=
 =?utf-8?B?WlVockRGaEkzb3N1NWV2aWJraVlUZUpnYzFrSnZlUmc4Q2NWZ2o1bEhsY1Iw?=
 =?utf-8?B?YVVWWkwyNG5GZGF4cjI0a3E4emN3bXMyT3NMSGhvMFB0dURlYjhJYUVZaXpP?=
 =?utf-8?B?MFJqdlhBNGJDNnhxcnlFVFJHQm8wTjJMcnlqbGd6Wm00azkrbVZyNldPVTRm?=
 =?utf-8?B?VGNMY3B6Y0RTRlQ3cVJCRUFCUzladHdJNzlYaTY0dVF2RDNpN0FOTEp1T0F0?=
 =?utf-8?B?UGl3ZkFBZHNsMCtpaGZYNWtzWk51eHZzbTRQNHVIR1RIaGp2L2pQU2hTblJm?=
 =?utf-8?B?ajZQOXpYUGYvSDlIQm5HQm9sbW1nNENiMmJ5VVNtcHNwdUZ4NnZqS2JYcXpH?=
 =?utf-8?B?TzhFVElEa2EwVmJQdE45WE5aZDR2QisyZlkzQVZtQ3hadCtrRjl2ZXFuRVVa?=
 =?utf-8?B?c1J6cWRTbk12VmxxVkZzYUpQRSs4MWtCa1FJWW5XMGdFV3MxTWRGN3Y0NXBy?=
 =?utf-8?B?a1l2dTBTV1NoQzdNYTV4WWZnMDdTVThQOVVpT1Z3N0F0ejZJUWw5RVIvc2xE?=
 =?utf-8?B?ZW5rWmIwYVNaOG94UVNaYk5qVWtUbUE0UXNndG5IbEhQWWdtbXVITUZYS0sx?=
 =?utf-8?B?TXNDdE43WDFYbHJ3TzBjZHRvUWJhMjhMTTNwdlZBWDVjYUpzaDAvYkpEWDdY?=
 =?utf-8?B?aTdQSDJOa0JJbDBkb0IxcDc5cUdmWnhESmorcmppWkF3QTFQbXgzMmJGN0Qx?=
 =?utf-8?B?VnBvbkQxN2NtdmRXeXVKTXQ3UDZkVWFPZWNtRHhFMGJCWkdTcmt6eFpMQTlZ?=
 =?utf-8?B?dVAreVN5QUYzUi83VWVNUzYxOFZVcC9SSGNZWGd3WVNiVzJob2k5c24rQUFt?=
 =?utf-8?B?UXIyUzZrTktKNHpueVZtZUFHQzU1dlBJdnlZOTgxZGsvNG5YbGNZVVg1b0ZY?=
 =?utf-8?B?NmlMaGFRbEgwV3lyLzlER2VWYVAwdDd1Z2J4N1lMNU9pRmxldWNLQzQzc3VE?=
 =?utf-8?B?UXZqcFpXaGh4VEI1MUorWE5YSGo5ZXpnRDl0KzhaRTZVQWVMOWJ0MzIybkNC?=
 =?utf-8?B?d0ZVNVgzVUR5c3gzMEhkVHZla05MV21PUDhYNWpDOUdaTGswRDNMaWs0RTd5?=
 =?utf-8?B?Z053ZFB3aDJlUVMrbVBQcXVIdjhhVFZWbTc3VmxEaUU0U2JwVXRiTnlPRFZB?=
 =?utf-8?B?UEVJOHd3dEpaYUhBQnR5bjNuOFVkZjJ2SmsxQTVHNzBnUW1hSmJ3SDBudXVw?=
 =?utf-8?B?bDJMb2VmVE5mWkFvQmtvd2dXUUlPUkJVNG1Ea1V4MGlvNjk1NWxNRHdFM3Rl?=
 =?utf-8?B?ZjBRZnp1M1ZMQ3BaNDlLdCtKS2lob3BOTWhHSFdsL0d2ZFJXNjVldXQvVE5R?=
 =?utf-8?B?am9Sd0FyUC9nZjVNY3cxMEZRMGErcTgvY3BMQXd5dVI4WnZHMXhLc3c5aE9Q?=
 =?utf-8?B?NU9BZ0JrK1gwRXJKTFVjQmFPVTFwYXZuWDd3SFYxQ2xob211S3k4cmFtVGhC?=
 =?utf-8?Q?ZyXn6nAGBZwxjgZ523jzk+zFM5/NAy/+N8wg0X4QjON8N?=
X-MS-Exchange-AntiSpam-MessageData-1: jI2UFy6u66uWlw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffb0988c-6bd2-443b-9142-08df4e8a53c1
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:33:32.8721 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F07KOaHB21I0afTp3HKgHtbuG59U+NQu80CpyRDFPGDB/SYlElj1m0batHBIFshz70FCKW2t2RadKhVxtKUR1w==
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The entry offset is a property of the queue layout. Take it from the
> layout of `Msgq`.
>
> No functional change as both values are `GSP_PAGE_SIZE`.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [acourbot: use associated consts instead of parameters for constant value=
s.]
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

