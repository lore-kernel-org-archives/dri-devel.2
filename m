Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3B9606A332
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LLTS+TRx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F3A211279A;
	Thu,  3 Dec 2026 10:40:42 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012049.outbound.protection.outlook.com [52.101.43.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB82A112798
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:40:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tinTg4pR1A5D+GXk2E61yQ6Kklalyo60enjzozOoxBuKJBhfnNaOPmlnxngFXZIxB/Cer97DwhHDQ19PAOIugexgo9jukNk7oHznTpskrsby04y/NreujoOatCaST9horI591QbD1tVo6TYPa/JYPI73gUyj5RRrirWdj9AxraMoz6cla9VQ6tj0+HDMJM2ozVDz76cSdRvBwtxdJ8QF501ZmR8Gtw1FywfQbkV39LP8XiVvfp1zeG6UQf7HKjK4bixGPqSQ7MQ8S0fJkDr2QhtANaK2jOMZQ08k07Re+bf5ixNjmNyJ0LjYQe9zDRZSJ2X6MYKMTsY6rhjxQ+wQwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QOByoJIVnx+9FgX7dY1f/ApexHCjIFE8jEqa6+EkYxI=;
 b=xNpuSNgIiYRkbVwTwPgN3NgtiUCJ1iZ9BuMZtXeqoQwLMOD40l6ELZe66G8IHyhvxS7WIlrEOd9chrA6SmGROhLYSNQ7LQYqK0qdNZIkgimOOLdDqJmlnLI+WVN3kKNOIosgRvRRfT6b17ulHfiFZ6wdSP602SGY++6R8BrEAAEfV+HnBoCthovAHf6wGNWyNnUE6NwA8+v4umCE+3WyGNKNAwtjr8oclSDDGFSWFPk00/71HjUN3XpPp7B+yLGwjEhjrwXHWFKUCc6gAnxQVkiSY3HagWgJLxnmYKMA5hfoaiEcyVkb0BhypRenobypoSkNz/afe52Jr82waydPLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QOByoJIVnx+9FgX7dY1f/ApexHCjIFE8jEqa6+EkYxI=;
 b=LLTS+TRxB3zhupQZtx0ZcvpXXQ1WxYKA3IvR6rRxp07hWsB9KFr4ymMgPFDhQitdTYrudh77+b6Y9ZMaR40S5TN5zO864hRVkOEmG0jF2r/i3QT3VW/MISr9CaMrLHnMjqHNDYqwi00CgyRJh+UunuKKrX9C6d9susM962sgR/n42jpQhftUqyJ3PigggWNOtmHmJ+Ob1OyLzrgNxG1l2XSTo5YFvB7hrnmShr3+mle8xgPSKtd0fXggZcT4Jbz1roGAAiVLhKVLR/qZrQtww4x6nIMqzzD2rx0bN1ZhwI+cOuX/egXTv1iWRsBLqg7cqpcYRDwjmMCT9qkHs4MZUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by PH8PR12MB6748.namprd12.prod.outlook.com (2603:10b6:510:1c4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:40:23 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:40:23 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 19:40:20 +0900
Message-Id: <DNB188VFNS3C.10FZ0J3KR9ELN@nvidia.com>
Subject: Re: [PATCH v2 6/7] gpu: nova-core: gsp: add the r000
 load-and-execute bootloader handler
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
 <20261202-falcon-v2-6-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-6-33ed73a20796@nvidia.com>
X-ClientProxiedBy: TYWP286CA0020.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::7) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|PH8PR12MB6748:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b18d490-cffb-4cca-e5ac-08df5129d5d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|10070799003|376014|18002099003|22082099003|10067099003|56012099006|261022115727099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: iKSuNHXkRF1gFZ8j4QkEZAImltdhIR2eCYy4wQXpRk6eh+t/mB2KEKEjxAeQ3jtv1N4zH+iygj6rxTYN/sNv4e6pGK3fO0sA5idb8iMWFeLe2TruIsvcPoLjELnQIFEeQTzrC8a+IkILgkP30lfe+S2GRSBIOonvwzDXLTsTAGxLnSKQYJG7N19Nk+6NFy8B7+k6itmwGCl7EbrdAb25TwGm4wm5PmMpTTpTV7FGWp5AiunHHthV7yDpcH+VRVhkP2osKgosBN/6YrCJZL09A4x5y0Pm8KwVnS5qdCvRgz/qDtmNHOx6eJJ0zbySB4ens7+bSsAvzOpPLmWLdQT2Ppuacg6O7WcfEmh6U1p9s7Hnzoi1mnioaJoICZp2tqkuH5y015EISKhuTo07jaEmHiozQccnnL5eMGFtMOrFVgidQT40/HVpgRUA7riBJm6Ls4j+JkpJ4vs23WVCU4ra/ddReZEqt2CNPMlbOVtygmtHSbMVaQvxs9oxWf1XeKqRQ/V+QJvkDrOqNBq4K0mbrfv/CEotEedFXZzbhRQ/lWw5GAUrKSFyAHk41DSIGzABji2Th/+0FNer/LdvweZJRMflj6iNMH/vb6pJ2ZMpZ0Txck9kBRAmXFU2fpV3SRGQXHC3FXGDajmSh/JM6Luq3N9Lny5z1m9H4b3N8GVo5iQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022115727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bExYVjAxWGJ5c0VpSmVVREFFQmJVNU83NnhESzJnN1dIelRnb3huNXUxbytj?=
 =?utf-8?B?MFRUZjNJZWxma1crdXVES1NsalZLTzRsQjhJOG4zWUI3TldKZ252ZURJdGt1?=
 =?utf-8?B?WGJUaTlIOGdtSVdGanl5M1hQb3VmMnNHSnNRVWs0UWZTSzhlbEtUaGJVRzJU?=
 =?utf-8?B?R2pRMCs3OC9WSEFHSm1WVnhMd0dOL1NDOXFkaXoxOTlIeEI1NXU4OWxjbWky?=
 =?utf-8?B?WUdNMTNUN0Vlelo5dUxFVHA2d1FVeVZMeUxRNVdFTU9GbmR0YytLU0Y5bmVJ?=
 =?utf-8?B?T0lyNkNoc3pJamN4VkkyZkRjbGJZTDBvYXlleVYyNVg3MUJkZWJZRmFYNzZO?=
 =?utf-8?B?eW1VTU9udldLclJHODE2eXdtaWhCaENXYzNUYkd6cVpUcms3WU9UMndhNk9J?=
 =?utf-8?B?VkplNzdKZzZyMUNBUUFnQXhQNUxJK2hwbzQ1Vm0zSG5iR3RuODJFK25VK1ZE?=
 =?utf-8?B?VDlFbjRNam5malFIZXZpWi9LMjRqcDNidCs4QlB3ZkJzSVIrYUFiY0gvZ243?=
 =?utf-8?B?UVZ2cHpjdURWN0hzbjJwVDFSQjBSNlc5WFQyY3V0bE5pNzFsZjZTbGZ2K3hm?=
 =?utf-8?B?OUhkcTF0cU1EVm1YeFVJcnFhOXBoWnlIK1UxMGlHQitQUnR5ZUs2K0FzS3lt?=
 =?utf-8?B?aXBxYlN4Wlg0NFdGZ00wUlZYaklSaXY5bXBybkFOOU1uUnJqaDJ4ZmhuWGFr?=
 =?utf-8?B?eG5KYW9US1BJK1FJTU9GQmsxUlB3Qk1zUGwyV0ZlREo1VjB3YWg3QWNzV2cw?=
 =?utf-8?B?bTR4Tzl1QndsRzJ2ZWtHbFVxQ1h2VXVZNzRMdEZkdUgxRytCNzRBWit5WU1l?=
 =?utf-8?B?Y0JKZXVNa1RFaFdrb1JlbllXenpTUG9EUTkzNUk4RGhlbUoxMUZnUXVNS25B?=
 =?utf-8?B?QW9LS2pYWXZNVitkeTV6Rm5KZ3hwNUpZZHkrTFQwaGdaUytrUGVXbFVmS2tC?=
 =?utf-8?B?OE5oVnBRdXRDNXM4YzdRV0YwWnFyRSt4RXRvY3NHNi9YeGhWMkJ0aE5qV1cy?=
 =?utf-8?B?M3JsK1ZlMjZ0Mko5eGVxUTk0MnR3Q0xrT1FEUUwxQWFzVFc0cTdoSjlDOHU3?=
 =?utf-8?B?NUc5TndFeFdBajMvRnI4TE5WMDFhMVpoRGI0U1N2bC80OTBUZUlBMytwMy95?=
 =?utf-8?B?THNxejk1dW5qbkFjb3MxcmpZaURtanBaYUhZM1lZMC9GTHFGNlY3dUo4eUs5?=
 =?utf-8?B?dHh3ZXF2anJhN2UwRzZ2aFFIa0plL25BQUxxSlhwcjdGUk8rS0cvSVhqeTh2?=
 =?utf-8?B?bzlJdGRKM1pocGYzRWJKNjBNTU84am52VFRPZWdsQlZuN3RGUTVUaHloMVhk?=
 =?utf-8?B?cW1QTGhOY1hPL1RrZ0dSeTRqRWlVSGh3aWZMRU1sQ29WanRlek14Tlc5WWRk?=
 =?utf-8?B?UXkvMjBkWVBNM2lLWDJBc3JlMEN3cDR5YlY5NTFqYTZNR3pNRGM2a0d4NHp2?=
 =?utf-8?B?a0NCeGlMWjJObURkaXZ2azJXS2xJbW5RbTR3VzNOeEVZNTlWRHB0L2RjYUJV?=
 =?utf-8?B?amFLSmM2eVE2dXdjM0tna29XNnl0VDBxQnRqWE9SWE5tOWdDdmRtdHlCTG9B?=
 =?utf-8?B?eUVuOHV4d2xjUVVYTm5IeHFrSmdIcUpwUThLRnlteGFRY0l0Y3I1ZUtFdE9j?=
 =?utf-8?B?bG5jb2pLcUVLYkhBQ2FtRitCMXBrK3RBWHlIcFU1NjkwRWlOalNjOS8xSWVm?=
 =?utf-8?B?ZlJzRGNEWnNqaG9JSlNwWVJBc000U0M4VDNDcFJmVU5aRDM5YTV1NFhaOWRI?=
 =?utf-8?B?QThQOUxIL2V0MkdIRVVOWGhEZG9hQmRQZC92UXdxS1N5NGNFcWFyUmdmQjE5?=
 =?utf-8?B?NG1hTFFpOVFPUks0UEFLeThkMy9PZ0kySHhvbHQ5aWVRYkZRcnIxQm5RWWE2?=
 =?utf-8?B?VEVna2tsakFzK1orOFVHTTdhTm51Q2cxNTg3SlNJcW03cmdsaUZrMkgrWVJa?=
 =?utf-8?B?R2lSMmd0enlOT0pHK3ZhRzhnaWhhUzFwblQ0VDJNNVdUdEwzME5NWVNQODR5?=
 =?utf-8?B?YWpPRmkyUWlyemxBNnNCRXBQMHhyV0ZiQ1p2VE1iNjdhaGFmZ2x4cTN0TUFt?=
 =?utf-8?B?STUxQW9zc1BIUVQyZHpSYmZ0R3F3M3hlSUNxd29YUFNZZEdKeUtMcWxnSFlk?=
 =?utf-8?B?K3RLNkJwRnZOc2pKUjU3VEJPdithM3MvczBOUjRsNmtvd29xWTNINVlsekx2?=
 =?utf-8?B?NmdnQWdPY0VoTythd2lOM051WHpXV1hMMUdIbUE5V3JJajRwL2lpOHQreGxG?=
 =?utf-8?B?OTdJcU5ZclhNUDJsbDQwd0psVm5FWlcrbFlqTHpSNDRBcTNvVWJXWUZDVkNw?=
 =?utf-8?B?VTlSTzZYdmd3Wlh3OFpTeDZUVUlXSlBjR1F4bTBobHZia2VUNGpqVkpqWW5S?=
 =?utf-8?Q?4HSjvm2nKWxmzHDXb+h7WieRvWpSrgKiT23IB+1BMsIVA?=
X-MS-Exchange-AntiSpam-MessageData-1: ff0/ybZQbh2Qmw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b18d490-cffb-4cca-e5ac-08df5129d5d8
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:40:23.5128 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dfElEe3IULHOVegQfwWjIbHM2yzWrjf9AjOAPT+0XI+7qgYC8KhjgI8eo8SN0YH7uNkVsONhcPXVicTvdvBNBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6748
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

On Wed Dec 2, 2026 at 9:06 PM JST, Eliot Courtney wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> On Turing and GA100, the r000 GSP-RM requires an image to run on the
> falcon core during boot, through the generic falcon bootloader. GSP-RM
> is suspended while the image runs.
>
> The driver runs the image on behalf of GSP-RM, in the following steps:
>
> 1. GSP-RM raises a load-and-execute event, which carries a descriptor of
>    the image.
> 2. GSP-RM suspends the RISC-V core.
> 3. The driver waits until the RISC-V core is suspended.
> 4. The driver resets the GSP falcon, which selects the falcon core.
> 5. The driver loads the bootloader and the descriptor into the GSP
>    falcon.
> 6. The driver starts the bootloader, which loads the image and starts
>    it.
> 7. The driver waits for the falcon core to halt.
> 8. The driver resumes GSP-RM on the RISC-V core.
>
> Nova-core has no handler for the bootloader's load-and-execute event.
>
> Add the handler, which performs steps 3 through 8.
>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [ecourtney: zerocopy derives for `GenericBootloaderParams`, no `unsafe im=
pl`]
> [ecourtney: derive `FromBytes` for `BootloaderDmemDescV2`, no `unsafe imp=
l`]
> [ecourtney: move MAILBOX0 check and resume to `handle_load_exec_event()`]
> [ecourtney: module doc's FBIF sentence moved to the HS binary patch]
> [ecourtney: move some methods to be impls of `GspBootContext`]
> [ecourtney: load the generic bootloader in the handler, don't pass it in]
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

(dropping my Co-developed-by as I'm not sure I actually contributed much
to this one)
