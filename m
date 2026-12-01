Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB5A606A68B
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GfG9CWFa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BD8110F996;
	Tue,  1 Dec 2026 14:29:10 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012018.outbound.protection.outlook.com [52.101.43.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAED710F996
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:29:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VtrUM0Yzfkps9gu22u7+Offh/KX8EfFA9+4hzPbOpV/7Ud+DaLye77ro4zQPNwb/NXffJ4iK+ibWzZUJ+TpH+16m6HRW0sEwsaP1+OomSUkSvuBfzikKNXgAjfcKM8RG29vExx/EH9cefO4VwMpAC0se6UW1pnKiYeM4jd2VURslLppnbTg8AotdXryXSDYdvWE2zr8+T368ppLEgXgBaG+vTl338wv8k28zeKgB+qo2XD/kazbX1cYB+d900V/R9IFon7Tp2XItavFC5ZtrI2OSA7t5EyxZIxJEOIn39juZm0e4AQ6BbRLuJSna6bQRMv10ysxXeyNIUaJO6FP52Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+tXL+wLCfJTkZYBp9prWPq7RnBj/66PExDqqVltNLL8=;
 b=fEJCLxpz+3f51WS5vvKYYYQZA48xfVj+hQ1Z/uhyqKAhK8bMQVt2yU+LTEzXxx6lLdNRN0Cy+Hd1xYNtR1bVguW/DUZnwlLU9yYVbJ50U+OjV8ckompqFpEGMIaz8T/48y3qmVrG1SpQU/6cyW/lmfEUfqzuZYU7T6ig9gBuUNkSh/dTL3WCQgoPQT1J1XRTYHQkrZmoOw/cImCQ0paVeD05KH8w4Z+gitROwM/FmuExT8FqsGOoVRAPVMzLOSPCJ2M8pHRoI0etY+Dd+gXgVUbJMWOSLFxVa2TDsnDe80nlCN9D8dsor8z88b/xWM/k113C4x1XguAmY/9oaDDqpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+tXL+wLCfJTkZYBp9prWPq7RnBj/66PExDqqVltNLL8=;
 b=GfG9CWFaAfS5YDvJMd1SlKlRw0AtgkJzR/P4zHxRfjDUCArbdX+nh2hZAEEr349Wg8tfplj7mIBX5PqPDx1Y1mrNgvsFyGAgRqTgPq+iZmQHM1ac+EqCdIKrH8OuOjRXWppXB3PbWuADFj7t0kxTz4tCJbRzCYDUvrrcaUo6qn+cOm6/1g7KybnSeEP1w15b64cr+jbbJnwl4+XwwsDHwlrb2li7LU2WdGo0rjxCJU8K9tXIxRLSvfzQtiNN+06ODjBzLvS+PqZsVqk6FmKvZ7OVQzgRCh0Jm7yBO3/3idLNuj4SI+y4MTmZeOQUuYVd4xzqZml/AmeIuzdeA//LJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by PH7PR12MB7454.namprd12.prod.outlook.com (2603:10b6:510:20d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:28:54 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 14:28:54 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 23:28:52 +0900
Message-Id: <DN9GU4KCBSW9.2PO91D546XN5@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 09/14] gpu: nova-core: gsp: factor out the core resume
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-9-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-9-cb94f87b5674@nvidia.com>
X-ClientProxiedBy: TYCP286CA0256.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::14) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|PH7PR12MB7454:EE_
X-MS-Office365-Filtering-Correlation-Id: a7f10a97-dd4e-4edd-15c5-08df4fb76d8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|10070799003|23010399003|366016|4143699003|6133799003|22082099003|18002099003|3023799007|261021123027099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|261009223027099003|261022113327099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: xx1N0Uejg0D7h64FfqNFewnqFBEHYuKk7e6tTqQmA4PpVaGAX0wq7/K0TWl8q52dns6I80n//XS1li0u966JM9mE4O6lqg96mq5Tv4q6ny2LeUYIk8lWcLNBtZWC7AwQmHGtbMCLCNdh28yOSA/T0W/H1aReL1Jt/ojR0ibvBQ59iToe9FEQiwP6UMPU9tDs/q/OhLQc7cehxNoqEX8pvrQf7Rfx3C0xQxf+PXJPGN4HWcRcis84iH31KI2h0A1dGtqrUHEW+9x8qqNEMDJE+nK61dPAArmtn+ZLJfZqMXVV1egZ6ZlOgiyiJ6b8Z4In0fBtouFgr4KQ+6hThmgv2KxmnGmFMo5Af2M3+7vZzwuGp8CluiStagz9kI8BwcKn9+64qkKXbMOG+bhoST94RNqF4jj2hyvm7IbsDRr4KVo4dpR8NyKxf6ooadHWsDUI5aK/VDY5xhI72OM9g6AuXRibISE+rNb+R7Bn7MJeECVB/rbK53mNIDmOxvtH4CElR150F8ayHWs0fROuCnmlyhLGds4o8TzYhb9yZK5ItAfuMysk7xvRXd33rTVE1r7eLx/QSP+CLon4uW1Wmj0qVu/rsaz1+DsZuBSX2/KPjJHEJz0PZ5zGJtikm2FOTx7Gk2rUteQIfUARaLLCPybMIsD5cc7pIhnqysIpixZ/sTw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(261021123027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261009223027099003)(261022113327099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RHBnWHg0RFFrZ3ovZy9ZWVlPMjQ2TmlNZGZJdHp5Ui8zK21wT3UrTFkzaGE3?=
 =?utf-8?B?MERRcEJ1QU9lMzZpaktIdWRSQitJY3M1NGt4YVltL3FtdXRsQUNnMEhKcGll?=
 =?utf-8?B?eVFIR1VPUmQ0WENhRnN2VU9iczhIYlpzdSttU2g1Qy8wdXMwWXphZVBHSHVH?=
 =?utf-8?B?bkRWRWZCMVVOdUQxWDNXRkIyZzNWaXV3SHJyMTdkSGZ4RFVaWFBFeGpzZE5Q?=
 =?utf-8?B?RzBZN0lQYWs0bVJheTk3Z3RuOHVCTGVMellwbVFEbDdKdDJkTWVvOXU3ZjB0?=
 =?utf-8?B?d0F6RytxWXZDWGZ5emw2dnVYVjJXWkJBbUpKSU1kcjNEYjVyU3hPUXJzODNQ?=
 =?utf-8?B?QzlMUCtTbko5SlprWVBwOEhxY0c4MjV5WnE3dXRkT0ZiaEF3ZnVwMGxlcTQv?=
 =?utf-8?B?SFRrYnFrMzA4anZTSWlzZit6dkIvenJ5YzFBakhtYk13MkNpSGJFNDFsK0dH?=
 =?utf-8?B?RWlYNy9Iam1QNml4eGc0LzNZbXJDRjJzRFpyNy90VjVzclJFWVhLYzgyMHUr?=
 =?utf-8?B?SzgxWXNFOHNuNEx1QlJNMUFqU3FzL2tjRzVod2JzTDhGalpCRXNaUDFSQVRK?=
 =?utf-8?B?TkJsd0IvbnVLSjBjZUc1R1g2OGhCSWNLTWZCREhiZTV2emQ5bUVpNWFMVUwx?=
 =?utf-8?B?TzVTOXlKb2hCZ0NNZllKcnhVS1FUdTFyMVdGSGRmNjZ3TmxQdTFSNTR3V2Nl?=
 =?utf-8?B?Nm5tUzFNcDJ5UUx3bFBHTVduM2hYWHJ5L1laazlEdGo0RWs4MFI2UnJFaG9F?=
 =?utf-8?B?VFZ2VlZuQnN4cWtUTGFnQU1Td2FyM0wrOGlGUDZSdktBbkJsS25CN0ZvbUNa?=
 =?utf-8?B?c1c1cWFpcHlrUzVpRmdKTVdIUTlzWTdZdWRITTFYYjFiY0hSdjgxcGVFMVRt?=
 =?utf-8?B?ZmxpQnFSUHgwS1h0K3RpRTRienZxRHliRDMzbE90UEhBS0pvaTdidXZoek1k?=
 =?utf-8?B?RngwZVRlUjlQdXFKczBEeEEveDRyZzhJR3hGTkZkOFV4ZDdtZXI5QjF4aWJj?=
 =?utf-8?B?QncxcWl0SEdoVGFKbzlRN3JhV3dnYkFxb29mVlp4OHZFZUtwR3l1RGlnb3ZZ?=
 =?utf-8?B?YmZ2dGhCdk8vRFJIaWNjSUczV3JNZ3p2SHdYSVdwOXk0cWt5enZER3EwR2xX?=
 =?utf-8?B?VWtOamw5MzVjeGRRZzdNV3VqYnZQZkt2cENDY3J1a3IwUGQvV21MamxHSU81?=
 =?utf-8?B?YURsSUxGOURmbzlyKzUyMVRWYU9VWHhNZ2VYb3Z3WTB4NUprcDZkMzJmOCtD?=
 =?utf-8?B?QW1zRWdydDNLaGVKaW5aRG9yc0NGTFN4bVBYcVpCNGVnRjdHcFJGYUFteEZh?=
 =?utf-8?B?WWZlM0Rzb3RBV0d0OWh6cGZLVGdBMGF3ZDhUTlIzVXhUSlBjVDdXdU1XMEdY?=
 =?utf-8?B?SHgxK2lKUTQweTJORVFWNnBtTndEcFF3SEJRQVpjNThrWFQyZk9tcDEvc2p3?=
 =?utf-8?B?Q1hQSnlWUXh5aW9uU282VWpZNFZLbWNWVmpIdzI5SWV4YjVMWlljcnd6N0Jy?=
 =?utf-8?B?eHYrNWdTSmhvWnBVUTIxS0FCTFczWDV2d28zTzdVd052ZERmWm00MnFEV1hF?=
 =?utf-8?B?MUgzU1lYamg2d3FidXVtQlFiTi8xUlJPN0NDMjIyZzRBcmsxamdtbnllOXIw?=
 =?utf-8?B?eWtXNXZRU2ZiWHRIT1B4ZUJCQndtaFZSbTlHVmhJdjc4MGhqUkQ4RXBtWVAz?=
 =?utf-8?B?bkZuWnJZWGdVaHJZZ2tBZlZxYzVaOWRVVEpGNHJJSGF4MjByUVFkeEdmR01M?=
 =?utf-8?B?TWNTd1BKUVlPeEw5ZURRbG9uNmMvTU9mT3FuNWlKUU1INFVSOFlHNHF6eURL?=
 =?utf-8?B?T3BsaGMvYXp6WXNjRDdldE8rQVNZdERsRVQ2T3lLZHZjYSswcDZYN3NTbjZV?=
 =?utf-8?B?Zk1qc0tCckhtbzJycUtqZ3RFVmQ1ak5UWGhEVTRnLzE1ZWRpOStCN05EYUJo?=
 =?utf-8?B?U1ZVcHBsRVdzcE9OSDJPL1lRREpXOWpoNlY0RXV1VVQ1RHFpZkRicU9vcDdI?=
 =?utf-8?B?bXU5Z3N0ZndiMjd1TVNJK3IwRGdKNVFUZmhPS2tvZytHcFlvaXhKcmVRZTB1?=
 =?utf-8?B?VTlGSDBMUmtxNnJteG8rZzZMSXdESkpDUjYvNnJ2NjlEcDZTWVRLa1VhYkRi?=
 =?utf-8?B?VmNzR2JrSXl3QWFtaW1mUCtjNkduNjNrS1hFV2lQbkZzYUEyRVVCeUhBUTh1?=
 =?utf-8?B?TmlKU0Fpd25lTktJL1crWCtTelNYU2x6WDBNSDZTTEt3SFpSMVhVUFhVWWhS?=
 =?utf-8?B?RmlJWUN1Ukx1VXl2ZVpoS0wrT2NyQ3puRlJnQ0FHK244eVdLOUV5d1JaTUxw?=
 =?utf-8?B?K2dtWnl2d1FCVy82YWRjY3ZTYjJ6VTBKZ3QyNmplc1JyT3UycVZmZUROMlFr?=
 =?utf-8?Q?q7HFj8fr9Xv9q//EToc7RmjE632IeNywyu778BQLTCDh1?=
X-MS-Exchange-AntiSpam-MessageData-1: ttQYH+Q+5I6IWA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7f10a97-dd4e-4edd-15c5-08df4fb76d8d
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:28:54.7779 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eKb5ZrwJ3URH8L5rlkfObRFnfIC98px+nz+edj1jlTsXRtr9Hs5u0q4TwTsBHNlUZabHMtt4nqu7m+yXYwiLZg==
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r000 boot protocol requires the driver to reset the GSP falcon
> before running the binary of a load-and-execute event, and to resume
> GSP-RM afterwards. The core reset and the core resume commands of the
> CPU sequencer already do both.
>
> In order to make the core resume available outside the sequencer,
> factor it out into a module of its own.
>
> No functional changes.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [ecourtney: factor out only the resume, `Falcon::boot()` calls `dma_reset=
()`]
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp.rs           |  1 +
>  drivers/gpu/nova-core/gsp/load_exec.rs | 71 ++++++++++++++++++++++++++++=
++++++
>  drivers/gpu/nova-core/gsp/sequencer.rs | 42 ++++----------------
>  3 files changed, 80 insertions(+), 34 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
> index 2f1cdf8b7bec..854062112cf1 100644
> --- a/drivers/gpu/nova-core/gsp.rs
> +++ b/drivers/gpu/nova-core/gsp.rs
> @@ -20,6 +20,7 @@
>  pub(crate) mod cmdq;
>  pub(crate) mod commands;
>  mod fw;
> +mod load_exec;
>  mod logbuffer;
>  mod nvkv;
>  mod regs;
> diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-co=
re/gsp/load_exec.rs
> new file mode 100644
> index 000000000000..68bca8c87a36
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gsp/load_exec.rs
> @@ -0,0 +1,71 @@
> +// SPDX-License-Identifier: GPL-2.0
> +// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFIL=
IATES. All rights reserved.
> +
> +//! The core resume of the GSP falcon.

This comment only survives for a few patches before being overwritten,
let's just leave the module without a comment until its final one lands.

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
