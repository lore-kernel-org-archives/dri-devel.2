Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBFF606A338
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=f75eLA4N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7017D10EA76;
	Tue,  1 Dec 2026 06:29:28 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011024.outbound.protection.outlook.com [40.107.208.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 478F810EA76;
 Tue,  1 Dec 2026 06:29:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aPHM3tP8ZisiJqhf3cHxUTHmpmPDpNXBflx6CCVbRPKh8Sm9OjowMLZRwDSb6R0SDtmZwEYsJ/HrgTvADBOPBLshjes4jtF1iJJTF7wPHAMNWdEUdDvtnDiZsunrmdZtj6hQi0QujYpIFYL3n0FXwGp9WomP/d6Zs8GlYkZOp7JNq70tkUia8BAuLydQue6tWVQYd2hkK2nxQ3ddjUvqY0X6eR4tGkKRV6LlckN4Oyre/wnpz10kCZ+f6PErN6GRQk0L268e8YOjW4sQCsaseQcPnDNxKKcKrfpqAVnC+v7YgFE4qNCRftRF90U+IluP/4Q+FFgegtJ59SpgJ/Rcww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q9gPyR6PZeEbiQ3zQ1vDP6SJzIhloi1CPg+wg7LQozo=;
 b=gnFean+P9a02ii01Lh1h1vfrRXDDED5Af/E5lujW2r6iWVuvsLP1vPLjTg60HpUH2fPmp9zS3wwyTDzf5dEJwoEd/t8ZhqmgT27eogv3vk9AlfDx8pQaYGt5JwbrDRB/hyHVPCCnewKeb4I7iLS7kP9fS8MEhIu0WmDHRg45NRIlbBEBJKNK1yiWr8XepPNZ+CFf7VqmSQB53qwO7/5CVkFLEvrF1zJOSSLhPPebFkG1ew1wEyIt9HsLODzUTriFTKmiYGrKLgPog5i+oOSVyLhRslzEFutlDR7jUd9/TPC38FdCKOShuo+satGHmLmikMJILh5kUBpYoRlmIQXT+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q9gPyR6PZeEbiQ3zQ1vDP6SJzIhloi1CPg+wg7LQozo=;
 b=f75eLA4ND9HfgD/RaKc91cH+sfSNe65kbi5bEDub3Sb/Las0gM5mPRdxQVQsvYDhpxr2KXv7Pz0p/ObMFBGhxV7M00TjmiHY3VqUWGyZ4sGAGfPd6A6v9Hduxynyg9xuggfw5YNIlwdYiiodKnfWLHBV29w5sxutRg5WapUCzNpCOARXabKsYhIRw8aMMPTVDR4cT5hLmF8XGF7JeWZe0+5pjFBpWQcrO0K+cFwXS2p8rvd5lxwM1REdPryXHrrp0jrdArT2ehB3lP/fh9u/C5xZ3ft8UvWvsvp5slgK+V5lXgQMyYmMdmjAa1XSyzKpXQtTSXnPPS5NmTDeGiKf7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 BL4PR12MB9507.namprd12.prod.outlook.com (2603:10b6:208:58d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 06:29:18 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 06:29:18 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:29:15 +0900
Message-Id: <DN96MWIFQP9A.ESVU149Q3XQF@nvidia.com>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
 <apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>,
 <xinmengs@nvidia.com>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v5 03/35] gpu: nova-core: gsp: decouple boot context
 from VgpuManager
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261124135937.18583-1-alkumar@nvidia.com>
 <20261124135937.18583-4-alkumar@nvidia.com>
In-Reply-To: <20261124135937.18583-4-alkumar@nvidia.com>
X-ClientProxiedBy: TYCP286CA0327.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::20) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|BL4PR12MB9507:EE_
X-MS-Office365-Filtering-Correlation-Id: 738f2689-9673-4623-a525-08df4f746d69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|10070799003|7416014|376014|366016|56012099006|10067099003|261026121527099003|261021121427099003|261102123227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 3MhvEjn2xcvH1hTL6zdlRYs38EBEj5BB/J/QRBR8hGP5xNFmnOT1xYzcHQ2+yjVMBRzMyRFSnOdA3zOa5dNyNolgimTfohvhtzfQ8FrkGQV/bw0QrgUQHezwF+PzW7/VAR29g6xcqp0e9gkt0Dp8CPrTcuC87lKdYGRK6J8Ujes4ewOLtksMGF63Xngbu0SYp2PG2yOmbwmenn00aCweADOGL7cVyJb7HNlpKcp+jWFI3W5qdRxCTQaodjtmf958/z+ZCxsrpPd7PiDsWOGrLcYxgreA4LnYEZ7d8BZ1Uo+y+53ZQvyMfGHoDt/dgQSbOCGXNG0esy2bBkYcSuMsbycfVYe8IuAGeXnU8pr0XtHr+eB72fFSzh5OOPMCvrZO0Fg/t75BKbdFuwFG0lVQK6ytTRettYUkBg87voK/CttMETV28W1Mk1Wk/FENDvPRdXpRACCz2g/kKdptjt6OWmGXI4aYJfirKbyiEMcFsjajb76krPULW2BmFfaKDLeSpbn0rh3ob9/XeWNzty9hMLJfq4LjnR8xVm00ndTqWvA9ucW7HEuKeDmFCdXMIUc/7sWvnx45AhX6Qgd64vlvV2FZIQK0D9na30REqbFWdA+U1KA8s9SJiLRTkf7m6tqcyZpIS2XQi/GJA+/CUOD5iTUWUV+QoJL0yjvSN3razuc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(10070799003)(7416014)(376014)(366016)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFNMdzh0T0tEay8vMG9PZzRWc1k1V01GUzdPNlpRd3laUFNDdnd1TjlOeWwy?=
 =?utf-8?B?cEdpMkxxQkxNZmNUZ2pxb0Y0Q0JBMzBtVjlQOGtRTk5LaC94ejFKWDl6OUZB?=
 =?utf-8?B?dUhoanViWWppNVNQRGUxM1FIWFVJTk1JVjlscVVBOE5raE51UzRSRWlQMHZL?=
 =?utf-8?B?U2pHMHpaRmV6aDNoVjk0a0hkL0tUbCtCb3hnd0RWdStZMFhsZ2haNkNUeW1O?=
 =?utf-8?B?cFgzOGNJOGVyMnpHSFlyV2hzVU9nVEJvUlBTUzMvcjROd3ZuN1NIbnBFNmx3?=
 =?utf-8?B?aGt6RGRVUzdxdTRhdnl3NEpNdDBsS3RxUTdEbUlpVHRtdUdaQjFhVkFjb2Q4?=
 =?utf-8?B?QVk1cUJsdzRLVUxGZVQ0ZlFpZWsveEkrUDZYRnh1N09VQjNLSnBPU1JHb1JD?=
 =?utf-8?B?dHpCQ0QwSzNQSTN4eDYwSE5qV1lCMk5SdVZLZm9RYVNGeUc2clFzZWVhdVJG?=
 =?utf-8?B?WmhHQ0xRZzNkVFQxaGVaRVRib0k3YlhQOEhYcGg4S3BvS3hyRy9WMXdDVlZD?=
 =?utf-8?B?TWZwdnBvb0xOVTJkVlFxWG9ENTJhU2IrWjVqbDZqQ1hrNzZweklobVFOT1B6?=
 =?utf-8?B?N1EyTEtRalBIUTZaMnZqVzlhMU5xZEI1d2NXRnNkMitscW5NTTJnaFI4ZUd4?=
 =?utf-8?B?Y3RNUVhWR3N6RzFucWFIZkhjcExzRm9lRmtBai9sWlQ4KzJIYjlVWXR1eE13?=
 =?utf-8?B?OUxaYkhSOUp4ZFhDL0RZVEpuNy8yQVFZbURKTFBXNnU5bm5RcjhqYjJYNzlh?=
 =?utf-8?B?emhUb1kxNTc3VTRBcmoydFkvVUY4Z1NLVldRbzRXQTlWOVVtSDBzSThPbVlq?=
 =?utf-8?B?cHIwYy8vL2xvbU9wVUo3QVduTFRQUTdSZFlmYnNJTSsrSkVKVStNWWN6VEc0?=
 =?utf-8?B?Ui96RzB5ZXJOY0h1Vk5TZkVNOFp2T2FZZHRkRG5QeE51eTIzTWtXK3FJRnJl?=
 =?utf-8?B?bjlyZ1FOWmprNjZlczFocm82WG1NYkVCcjdLbHFNWkZ2MVFrUnZnbzlBSS9y?=
 =?utf-8?B?djZFNmlMaTF2bzZ6NXRKVnRoVDlaSTVFbE83dFF2dFdSS01uVUIwNkxuMHgr?=
 =?utf-8?B?dGFJUUlqNWZydExmS3lsTXA0dnpnSWNKblkxeHJqTWlkcHlUdnVtNXFOYU5p?=
 =?utf-8?B?Yll5bUlLR2pzb0kvUXNiR2pwQkJTRWtSZklwWmo3Z2E5T2RnV09ERlFwTVYx?=
 =?utf-8?B?N3RFNTZ3Y05QNDJXdngvVUl0eVRZaGxLeVVlMW16STM5MTU5OHp4THlsbjdQ?=
 =?utf-8?B?VG9IazRHcTNweUgxRWloL3QvQk83dFBxRlVxLy9WVUZ6TG5LemYybTFlTVdC?=
 =?utf-8?B?RkxFaUVaSkVTZnFjWjZKWEkwR0kvTlREZlRrRlgyWnIvNklRSEg3dnhGMEM0?=
 =?utf-8?B?UnhlQ0FoUUZ3LzdITkxFa1d6OHNoenpkdDlEdnNMd2t2bk9qRFVUNXVJSlNs?=
 =?utf-8?B?b3lHRmRCV01mVTJHa2FvOEFYajcvYnBPQVdIMjNlYTJxV3VhZWtrc0p1SFRv?=
 =?utf-8?B?YVBSUlhROVFIR3hVd0ZqREUxWWFWSFJxU29oSnZxWTFrN3F3VVY1bGE5ZjhK?=
 =?utf-8?B?WlNIcjdBVzhzSFlaWDlxeW5vaC9BM0NOWURwVEc0NERJZVRZZUFlUkM2M2N3?=
 =?utf-8?B?MyttVkhUempWb1pFRmw5TjhvRmJGNVF1TXpNMGJxbXBGSGdaVXNPcGQ2WXdp?=
 =?utf-8?B?UUUxelkwR21WQWxUSlhDU2N1dkZYaVFvOGZZaE5MMlp3UkMxZlBHZjNCU2Nl?=
 =?utf-8?B?ZTh6Rkk3Z3lsZXFuSkhIdHNGZ2UxS1dMSzFPdUgxRFEwTGdYNkVnUlFTTXlK?=
 =?utf-8?B?a2hjS2xpbGVreFdGWEw0QkRTQy9Ic1hNMC9XUDNDMTlIUWZpWEgzOFQxdUR4?=
 =?utf-8?B?T0k1ZFpnbVJ2dUN0UlRRc3RNbHpweHplOXJKaWZPRUczeENHcStUL1QyQ1pt?=
 =?utf-8?B?RmpjUHFRc0p4OTdWcExHbEJHN2JUSW85cU9DbTE0dDZVZ042K1FhcW94Qnpj?=
 =?utf-8?B?OUxtQTY0elZjMlduakNHL21VZzQ3NGNnK3AzeE1WT2NsNWNESEt3elVTNGFE?=
 =?utf-8?B?ZE82ck1jV2Y0S3RyTUQxcHpsdHVkYnpWSWVHWnArdHJhU1lNWHZ2ZG9JZHBO?=
 =?utf-8?B?bWN1YnRDTVJNMjdYb2RsTGJENXI2NU56MjVxZms5U2RnZTYrV3MrckRMb3VH?=
 =?utf-8?B?d0YvMkg4L05xeHRqN1lUczJleDdVQ2FWZXNSZzAwSVFRV3lSNWhrMEkzMnJC?=
 =?utf-8?B?WnFVVTlDVVlYTExKeU54d0N2N1l4N1h6d3BCSTJ3UFE0TnBRNTNISE9LcjIx?=
 =?utf-8?B?TkNPa2NtMEFVN1dHOEpuNGFOckNkTC82R3RDVkE2ZGtXekRHQ2FnSCtlUlJx?=
 =?utf-8?Q?PwDavYKxuEcvuEo0f6VNAF9lALq1OrV0vs4eET3QS+KJy?=
X-MS-Exchange-AntiSpam-MessageData-1: LbMEBLOSQsKQUg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 738f2689-9673-4623-a525-08df4f746d69
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:29:18.3094 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YpCRSY4bvN7H2+YnN2m1YJhrkcbSR25yb+DnE9947UiLtVndkW7FAhJeNbei55fPdQBuk19RFsRd5x3XtQeyUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9507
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

On Tue Nov 24, 2026 at 10:58 PM JST, Alok Kumar wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> GSP boot uses the detected vGPU mode to size firmware resources and
> populate GSP_INIT. Carrying the whole manager in the boot and unload
> context couples these operations to its runtime interface.
>
> The boot code only needs read access to the mode, and unloading does
> not use the manager. A short state borrow is sufficient for both
> context construction sites.
>
> Make GspBootContext borrow VgpuState directly and read it in the
> VRAM and GSP_INIT helpers. Return a state reference from the
> manager without changing mode detection or the values passed to firmware.
>
> No functional change is intended.
>
> Cc: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> ---

Suggest squashing patch 4 into this patch and storing VgpuState by value
instead of by reference in GspBootContext (it's Copy anyway).
