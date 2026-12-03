Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD3C606A334
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gvw2c8jg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 546CA10E6F1;
	Thu,  3 Dec 2026 02:23:21 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B66510EA48;
 Thu,  3 Dec 2026 02:23:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xx41cLlKqlQnWgy6IAn1BciiEJRMX+KSpswV++fat7Lq2y5r5i2AsgoQopZiVzWOIM2+cwAeGH/RrlsIEC9Ha/6rlRInw7b01UGTysdaA1qdm5BS1hwyg6bnO3LtultLM7/Gw4SW9ay12xVyo4V9FIPdm0dwqL+jcbYzqmWdXAFfAL6L5BS8MGf0cwvQ67iX2DFf0Stq4AFSD5YkckC9Jw7Npopdd1pbyzMX0paHANduYGSx/2sCu/3e4O43gOhtxuUuBnUag6qXkr6BC8L42BBA6xB+kYtRo7j8fseVdih3L1r/1RYxC0DxLMV4SB0WbIeMXgyFJFv5Il1ALnGxlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OYqYUXlo4Furp6ygkeH2yYH7jmHlD9MBzAqo1iwjr5E=;
 b=qRyVfyqAPYBnCvGQ/qAJrxl5nkQTSPNeP5w8yEJcfCBlLHenv6PLG3BWmedYbvkIGc88IGrgA35vgaqcwge/LCTS1kzPDIad2KC0YnelcW7f1FDRY1gsLrtJ6WPXK8NnpIYxPbmU+wwL5IziIOTmfIAT4tLaWYbctQEFMS+XMbqxJrYYockMS1GOUiPGNJTuvAL2aC25uVKL+T2el89bLqmTieokg1rM2kyEXISjWwaNie4Rvh2W1bfs0EYJ3Qkk+ffYZ+WRoJLN8SCwTIv9BwZb6FCFzdU/nqSayN4/IPlT3k9Juv8TMPknfQPkKBNY4tnYC4gsHIeUOPcH8vYRlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OYqYUXlo4Furp6ygkeH2yYH7jmHlD9MBzAqo1iwjr5E=;
 b=Gvw2c8jgJMBmyVh8X+FXNYu64Fp8dleuxht2KgH9JBRtgvY8Vd21//o6eoePmZ4EZ/VLwM2UyinXDijIFpS+jk9l+3z6UnwLxnTb6FTPu1JaQTakD+qcd0OytDswPaGBrEzjWiTKDwR3kLuKCIWgNHdIgF7uiJ/nEND/QdyyZITqOLQypK0T/38+wZmGbEqzuKd+gxCXxB8UBtaUyaNFsbVU64Yzv1tKmY8W8KyHNQYB2Mhrd/lEnb2/giZqTYHFgYJSUvRxz6nCMhQ896WZZ/pc/hQc/LaIDDYzOqfpX8M/+qsWvpwiwDS/ntoE+tM6oIx+LpD5+qv8GSYRfia9MA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 LY0PR12MB943461.namprd12.prod.outlook.com (2603:10b6:404:231::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 02:23:11 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:23:10 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 11:23:07 +0900
Message-Id: <DNAQNJHKOM59.3I3BNK586I00X@nvidia.com>
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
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
Subject: Re: [PATCH v6 01/34] gpu: nova-core: populate VF information in
 GSP_INIT
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <cover.1796191007.git.alkumar@nvidia.com>
 <43b3d9be2e85a1da99e410ef662e071f2176431a.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <43b3d9be2e85a1da99e410ef662e071f2176431a.1796191007.git.alkumar@nvidia.com>
X-ClientProxiedBy: TY4P286CA0087.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:369::15) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|LY0PR12MB943461:EE_
X-MS-Office365-Filtering-Correlation-Id: d1b1abf1-9f34-4075-4a74-08df50e46005
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|6133799003|3023799007|22082099003|18002099003|56012099006|10067099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: tncJ9BDv4mfzfAXNRWUzQ6WjlqWFzoxzZ6vK/TtFwMHEg1OOtnZ8I+L+8UY6cnpXQO/5lUX9JNDOQ00FlzPfxwy38SHkXaXFAVQGFdE0eaeAkPlSst3MfmhhPr0q3EqXWxx2KdoLz4NPYQs4vx65Uz9Sk0S4y/qcvAdjI+PGFxq04gTTbCIQjUB/oal2bZ6xD/5GQJB5z7muDuWHzj1RCyWKOtT5z4oHuJGV9ICnkTXk2cW1jfjVKuCWrY5fho1b/eekB3noYbddfSgqD/FRjUFqcRC98keQ3457oUy5rcCxW2K6W2tmq1k9QjDi6458tx+8BuofWlfd8OlLQFeYR7MNDZgo1R6Jh2L1DLirblQlbODPCglShCqD7kAZJf99zAlt1jbmr7jO4yQnk6Z2DcLuxQGaogmJiLe08Yv8iHd3bNV0knMnOIDKF8w+yEwlUQAextAqnZNbLeF2LQoflg5lr1lPydd+ME6wR/xlEutGKGDqCUR93ne6XgNv0g4JP72ovunKqIFsRclBX/A1GR9d0xhLO133QPggKYwdC7gqm8sbnmt9+L9y7S8orVW1i8YzH13bOfea1omP3ljKtgYmdUgly6k0WWlu60Ik3E+PjV/Zvi1om+wpUAkdBybrMjvis4YHPwT3gSwyz+KGAuBD2q0QUsYFPz9IIPBafjw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MU8zdU9zSDhRem41b28vWFppSm92Z0RTY1h3MEoydFNETklxMkkzaFJFMDVT?=
 =?utf-8?B?RWY4YUdtcnRSZWR6Q05WTWwxTEJtQzNNSUxCZXlRL2gwc2IxQ28yRDlmY25M?=
 =?utf-8?B?WkhGbmZQbXhMWTl2WE9LS09XdE1YTkVBcFF5UFVDMHZWb1R4ZklldUhXUHB1?=
 =?utf-8?B?MWw5UjlVYzByL09UOVZCNCthT1B3Mld4TzdaOFI5SFpINGY4TXZWYXRCa1RY?=
 =?utf-8?B?RThkdVFwU21ISTUvYmEwNExURUEyeXF6YzRENi90d2NWaDdkOUFudXhjQ2Ja?=
 =?utf-8?B?c0J4QTFPMXlBNE9MbldScFNIS3hNNG82ZnlEb1ZXQVpLTjdpSVpNVGd2aGxi?=
 =?utf-8?B?cHVyemZ4R3FFTU1scVY3K1ZBTEMyT1RUdVlyWXUvSEN0dUhZTzJnWVJQbmtI?=
 =?utf-8?B?R3p5OFZLZlU0QzFxTVFrVEVDTzQyWFZldjVNdDJuWkN2SEVNRkJvcWlNZlBW?=
 =?utf-8?B?ZzBuaEtkZTZNMEpYb2RBamIxa3VwSUJMc25sSExuUU0vTHlPM2RBM0h5VW9u?=
 =?utf-8?B?ZVVIY0V2SUVvVmk3N01ybnMrekVpZTBWWFJRd2JiQ0VNRmhCelVXc0kyYXRw?=
 =?utf-8?B?Q0lTUWgwdEgrYUM2VUJkTk5DNFdSR2xYWnpmQTc4OHNRYy96bUFOWUNCdFhT?=
 =?utf-8?B?NTViQU1Ya3A4SjBCdC9qaDZZdHFtUGhCL252cHVtamtSNzJWZXA2M3dTNTBS?=
 =?utf-8?B?RUlXcTBMdGhIQUpNczd4YS9CWnMvdmRKQU42SzJvcG9RQlVjdEo1aFdaUlZ1?=
 =?utf-8?B?VUkyZ3ZISFRoYmNmOWZDRHhmNzJnVGZDakRsSGhWL0x5RjY2TFdSbXhTU0lG?=
 =?utf-8?B?OS9HY210K1ZNQ2pxZHlRcHdHOTcwYml2Qjcyd3poRnpJTXRCQVlja2VSTi9y?=
 =?utf-8?B?bHlrN1JUU05GbGdGbktBQkUxZ1BBYVNXdnR6djVIUGRqdjZPZTd3RCtRODRG?=
 =?utf-8?B?Q24ybm5PbzN1QTQ2b1YxdCszMGZDSlJxakpYZGpDdndJY0RaNGt4MFlkaG5J?=
 =?utf-8?B?cWgvT2w4UjhuRHVSS1duMDFEbVpHVHNiOVg0cWNTdTVGdlN2Tm9NTStWbXJZ?=
 =?utf-8?B?RGNacEJFN0Y5anc4My9vODF4djE3MzlHb2RVVUxtRUxvNnU2REtzWmRXdFV0?=
 =?utf-8?B?ZEFFZGdtTW9xMjRobWdBTW1Wc29EWHdnanhsaVIyb2xsTHVCbE5MUmVXUlFQ?=
 =?utf-8?B?QkQ0Y2NiVVRGNE1UQmV2MFNyRGxMRVNwRURabDJGak9LZ0g5VjFEcDF1bk0r?=
 =?utf-8?B?MWhxQWRlN0FLV1dOM2FNNTAwazVQNE9Sd1FSMTR5ZUNSM0ZEN2tDTlIrNFRZ?=
 =?utf-8?B?eXJSNVR5Tmo1U2thb2E5ZjUzMHpmWFFVWTFVeHBhSjNlL0N5VDBTMUJYcXlo?=
 =?utf-8?B?UFkyVXlsVmpCejBqWDNyWTM3UG1PdUtacVh0SmpOVWFQQTljZXI0T3lTVzJm?=
 =?utf-8?B?YTFySW42MjdmWUlKWUhDL0ZoN3A3UXVjVit4cktBYjBaUlkzZWpmS2FwZWlZ?=
 =?utf-8?B?aGxTWEkzQjY3Z1RUekNHaVRYa01qSG40RHFBMXhhajFLRitRbHk2VVlnQm1w?=
 =?utf-8?B?V2NLSXZGOFFUT284Y1h4ZUxJbFluY2dDMmh6Mjh0UU1kU1hWOVRLMUN0ZmRa?=
 =?utf-8?B?QmRpT0tHZ3V6ajRVbWo1akRHcm5tTmV0YTc1UXlIQnhYUFNDRjBLUUZ0aUNu?=
 =?utf-8?B?M1puanROckI2anFwQ045b1I2akZJRXBzazVTeUJRSTVIVFl3dnNKYzhuMkVO?=
 =?utf-8?B?VzN4bnlQNzNUZHEwVWNFZVVPamlNSUdxc3lMOEc0ak04V1JmQU1HRitaRHov?=
 =?utf-8?B?L1dCdnBrL3NtRHFFU1R2M0tNdEl5djJYNFNoaGt0ckJRQnY2RUN3TE4rSm1L?=
 =?utf-8?B?dGdhOUI2d0lBeUxZNWpVUXBveUFOTWVZbnprcDQ4WDd4eDE0NXFtU2RNdVZD?=
 =?utf-8?B?VU5HbWN5aW12WG5rOHQybnlQOHQ4WWQvSWtMendlQno4b2V0a0tjb3JDT2xY?=
 =?utf-8?B?SExSaUdJeG55S1kwaXNMM3cxTithWmZKU0pEYVdQNE9MNjBwZ1JtWUxRN1gr?=
 =?utf-8?B?bFRBMWUzK3EvTnl6MnhLYnVOejl6NStER2doaGlKbER3VnFRcDBvTldrQVNR?=
 =?utf-8?B?QVpmN2lvVDkwZ2xVTE1lWklDSWI5dktXSDE2RjVUZVltREIyZFlSL2wydzdW?=
 =?utf-8?B?VXBXc05LbXJ0NlIrbGNuVzZVb0t1RXV0RmF1NHZRVlUxZ0FnVHdVUkJNOFly?=
 =?utf-8?B?VzI0WEhwNXVSZHZCZno5d1JkU0kxYVV1cTFZUnQyVXZac1paNnp4NzQ0eGNW?=
 =?utf-8?B?K1k5M0ZnT0RCWFhTbVYra0wwRzRmbDVyN2psT2VnNGF5a2kvdDJ3OG81MUtE?=
 =?utf-8?Q?azt+2SilNcogfLfjRZa0BKieoekSNTO2PmRSKIg88YuN2?=
X-MS-Exchange-AntiSpam-MessageData-1: sAX5vkvD9lYc5w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1b1abf1-9f34-4075-4a74-08df50e46005
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:23:10.6793 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nNDfmglv57RNEsOPrClgfi2aAFuXm1Pmkf6pDWfOe1vbcj1GdlYB2EXEFuNpb5gki3jCDC1Q9Cz7AKp7lreHUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB943461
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

On Wed Dec 2, 2026 at 5:28 PM JST, Alok Kumar wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> GSP firmware requires the VF BAR layout to route interrupts and doorbell
> events to individual virtual functions.
>
> When vGPU mode is enabled, read the VF topology from the typed PCI SR-IOV
> extended capability and populate the existing NVKV VF information schema
> in GSP_INIT.
>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

