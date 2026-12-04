Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6601B606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c7YboQKO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D252510E110;
	Fri,  4 Dec 2026 07:22:46 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012009.outbound.protection.outlook.com [52.101.53.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C208610E110;
 Fri,  4 Dec 2026 07:22:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kLM9N3V6aFuHoTS52gEEzXipCIHVXMpMZEOWT4yBXIPMiu43Rm+haQ2hRZCiA2zZUWEkWA99epNokHgd27uuC20Jka6/cxT1iMzEWm50ls5y4XxDCmbvjjt346NG5G4qJfBuQgZkZxFX8Pu08057CIDdDuhNrIffHcmJwaegk0G1mmTSy23iIyVBvd1pNH7Sdj9AFt0DOY2SMg7XmsyNzSG69h2XX0BVHc3MVssamIDFNzSEX5t45Amd8thmhHnsyVhB7EPLnMOCLB8mE/DTsp1f0ZltQNktcRDpcG7OnbcFspsHePrbKlwNxnJ9jeZne7Ci84OKeBFvk2mVf5IUxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dtDgcx3Jc9VvFka4iEKIf+ib5N90b5JDrE80k6iyWPw=;
 b=sBfibs02CIuY8zQtsgZGtCza8i43eskuHu5EFcDGOVMVw5mUMQRVnQXyO9dNAvjZE0+ZRAQbny7Rayt1Y/3104l3TTSNXFs7mfVFeZTk1mbYYcq2KkN83vpSj5GCyxTzVxzB0BY5QnNvfmFhoLI+G0NHcld9q6oWCOdE7ctT551enFI8C3GPKSk7Kp3yPA0aFKWtoi+AL9jqlICj72sv0JKOzLMIraP+SN2dsmv09viC9Nv+XSyDfOM2DEnlFzwx4qzqPlhYa2TZuRTk1fZRq+BN2YKoQiCGgvY8diGho5bAHoHWwdOuJv1NuNDGhUZfx4FNkTEpQUIo4TdzwlC1MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dtDgcx3Jc9VvFka4iEKIf+ib5N90b5JDrE80k6iyWPw=;
 b=c7YboQKOKP5YMq8/GAE1kG8zDLLkH0JvqiTKwG8PilPXu3/nsZTF4FkzNu18Lobc1dRDIYTUbmXW7rZjpQcS/EcQkx/d0f/KqhhHovkKIXOTILJMk8VNp1rIV31KCJJ5YapDYUuF+Eg0aDtgBRdZtOtGvnGbCc2EVsUGfnFPVTHDmipZEwQT2tJXV2ajbumrP/oPqVGt/pqdkLO6Jzxj1dJLR0y0pXLUCqeFLN7IbL3ceQUbTvTuuDxyJrYPKkOLuk3Y5e6ZfG2042Xs0n+wpB1LMibS+1t6hQqOX1DUhVYXfnvxcKQ2akJlwpWMHUgKa6pjhgHQTF2/PnlvyAi0GA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 DS0PR12MB7745.namprd12.prod.outlook.com (2603:10b6:8:13c::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 4 Dec 2026 07:22:32 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 07:22:32 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 16:22:25 +0900
Message-Id: <DNBRN8VK3XL4.2HDDF2HUT7UTP@nvidia.com>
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
Subject: Re: [PATCH 1/1] gpu: nova-core: send GPU timeout defaults in GSP_INIT
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261117061053.915254-1-alkumar@nvidia.com>
 <20261117061053.915254-2-alkumar@nvidia.com>
In-Reply-To: <20261117061053.915254-2-alkumar@nvidia.com>
X-ClientProxiedBy: JK5P305CA0016.IDNP305.PROD.OUTLOOK.COM
 (2603:1096:180:9::29) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|DS0PR12MB7745:EE_
X-MS-Office365-Filtering-Correlation-Id: c84ce6c8-419c-4454-c321-08df51d75c24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|376014|7416014|23010399003|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 6LH/Bq4lwtlsHs3j12kXQpcpYN8pObF4rTFoZQLsCsKAvu84cxA0ucfibuF/Cfwh+AnBojGJB9lLljaKwA/NaFvw+QuJzKVGWd72Z0j7jrQH0W5FnjyKkQ3MN4I4KwOWkFGfbfZewjEMPm1xJIT0aAuJQtAfdvEDaUIVci/6xHDOrV4uz0RYWTex7haV2iDtzH1InOgVdomch7yfNDMoMoIK3XeqK2PTBqdc0LFhGC3zQ5L1hubPFLirvn5+/M5j+78L/zxb9s+jGmSd5nPL5A2p9khj18NpUfo9LH7H4l5G7+wjXrDhG9a50HFGyqyDRMMQdPH8JBJu3qopz6BX89ZXU2Fu4PG//QFEQou7SYpsqcwwIQ7JQfjmUrpTZwTsY3tvRacipio0w+Am/jYVU0IVInjpS8jGv+MhthuLbIDtFbaRanPnD+EbOPx8DaezHjYMp5rwfKbuGChvxJZXuPITWko2cIgC4npbS73SQxlL8LJshO98LY2eK5yXBKJGblR/o0HVqLrP8p3vps5TGkwyrCeTwCOBNcgfGZnMh+rO/Iu1g9c7D6I1E/0qcdb8u3pY+/O3E12TsvXWfi6u4cQqMoJzipdORFiOHt5+5C7NHN0GI4FtU1xUO+T7quQ0wRKy1xc2NpuYLNbAaxI+AoDm1WlfoltS0kt7Nz+tbJw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(376014)(7416014)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGltUjA4Tnh0Q2ZDakg5SVFMVm5kcTE0cVlQSk8wNU5oMkxMb0tsMDc4RkNt?=
 =?utf-8?B?cDFFRkJHRzhFU3dtSGVhTmJUbHlteUxlOU9reWVta25rbjlVcFNEajAwU2pB?=
 =?utf-8?B?NEtQMXhTVTZXU2tKSzM4Nms0eHJvdENxSzE4WnU4eCtRc2NUOGdxUVVCa3Ux?=
 =?utf-8?B?WHdWNkNldDFDaFVuTmN4a3RMdXc4Q3RqdlNwYWl5YlNmMG93Yy9WcVpOOVhO?=
 =?utf-8?B?UjBGWUFkMjlKS3RwNHlNV2ZlQ2s2dmxCMHVGQ0h2c29QVEdYdTgzZE1DdmRt?=
 =?utf-8?B?MEZZNnN4M2x4cWhtc1pZMHZjUGRwUG43NkNqZXZna1hGWUF6dzBKZHVLK1pP?=
 =?utf-8?B?WDhweDhJelIwejBPc3FRdXhGZXl0QXkxOTNaa1dEUlJEdERseUQ2V1doVm5s?=
 =?utf-8?B?aUxkOXliNGs5Mks3VGlkeW5JdmpHVXo3TENGOTZqQ0dCck01eDhNL0JVN0Fl?=
 =?utf-8?B?VXdmczllazIrUVZFYTJXT01KaExhOVVMU2J1VUhBalN4YnJSRUVVWlJxeTFk?=
 =?utf-8?B?MzFvVGFHSitGZ0Yva3QzSVplYklvWHRHZUZaRmFyNC9HZkgzeTlzYTFOc0lR?=
 =?utf-8?B?UjlaS2V0WitwMlZvSi9ZOVJ6SVhwdnVGbHhybUhDbjlXVzY4MDhFK3h6WjY4?=
 =?utf-8?B?NHQ0b3JMT0JvNER5REFLeGk4QkpoaXFsSTdhVE14di9MZlUvd0RrMTExR0Yv?=
 =?utf-8?B?K29uK09NNGc4SWNLajZvTmVneVV5cDRCRG1hOUZqOUQ5THU4b1lzRStSZjFx?=
 =?utf-8?B?ZTRyQjZKY2NtWmgxUDNJdmxQTTRZcXF2VmlWRGlJbERTYVU1cU9mOHYxOGF6?=
 =?utf-8?B?QmxNS1lVKzk5UFhWNTlPZlhoYVBKLytuN2JCRUlQVmhySTVjbmh1MERyZnhG?=
 =?utf-8?B?VVIzRWdieGVhZ2laaXNFOEZjVzZlTUUwY0ZidnNqbzJFc244N3IwL3RpUi85?=
 =?utf-8?B?YW1LZkxBbVJQNlZvaFFjTjlvS291cGI2bmFGTXM1TVJob1o3YTdQejhXYkRL?=
 =?utf-8?B?MnhuVUpSQm44YWFnYWpYUG1JVENSTThxcnF3NEkzSTdWMjdYbmdmUWEyZUdS?=
 =?utf-8?B?QjFYTWRsWVk1ZmdxUXVWbUNkb2ZjR21ibnVaZnlJK0dLWCthQitKeEJmVGR3?=
 =?utf-8?B?VUFFdmFWK0FqbG1RcW1RbjgreHpEbWlISElaQTB4ZXJteXdrS1gyNEg0SUdW?=
 =?utf-8?B?cm12MkI4QTRVdmppajArL3hnaDNyWVpBcUszckgvQkpReWdGRnRoeldjK240?=
 =?utf-8?B?b0Y2blcrQkJKTlFjVnRNZE1QYmhKN296cDJndXI4VjJwMVFnakJiNWpYOVVS?=
 =?utf-8?B?bUs4Z2F2MlA1SVpVUnU2L2VsSGo5Y0F2eGl6NGtGdlFQVmVxRWQvckFVQTlG?=
 =?utf-8?B?NXU1TmJaQkRnYnd0QlRCbHJzcTJ3Vm5KM3dYZTVjV0NmNWZING9HK2V3TkRE?=
 =?utf-8?B?ZEdTMkIrMS9oSCt4TS8vRHpkUVpIRlRlaDI5OUxnc1ZjVEJ2R285VWpwdnUr?=
 =?utf-8?B?R2dLbzhMRWVaVEtKekVKd2NVNnp1RWR1SGw4NDFRK1BVbUQ0R1Bpbzk1bVBy?=
 =?utf-8?B?Rk9yZkxGcTZrU0JwMW41OEhudkZtdlNiL1RoWDczWCs0WExxck11UUZVM0py?=
 =?utf-8?B?V25LTGxaM2JBTktOWGVZZW5RbmJKc0tOQnA0Z0piNi9OcUFLMzloYitvUmJG?=
 =?utf-8?B?K0pXdEgyUTN4d3YyMXBHeGhPOTJOQ0FTcXpFZ3Z0MmU4dm9PS3lmck9jOUpK?=
 =?utf-8?B?T25MVWVMdDl2NmNNMCtKanB6NkRJZmd2Z1BmdzVQQ0xQaENyWnJQWkQ2dlBX?=
 =?utf-8?B?VE9heitVSkluSzBDczZHaEJEWFEvRTkyWFJaNVQzL1pwU21IZXFwT2tTcDky?=
 =?utf-8?B?cm5Oa0lhNTBWOWQ0d25rVndJTzhPYjZiRCtTcWdzSjNMN1ZiSi96SUhXcWxH?=
 =?utf-8?B?TUFFczNWNHB4L3FDcmdPUmtsMEw5SEJiQUsyZFR5ZGFqa2FKZ3NVazY0Uitm?=
 =?utf-8?B?dkc0UXhsQzlDRmNwY3hoRDRGK3gwOGMybDlsVlBIL3hqMnpYcWR0Y2pMYTRy?=
 =?utf-8?B?RXYzbTlMQ0VQbjNOUkNjN0hYVEQyYXRuOVZHT1IxeldKWE1HNnUxSHNEdDhO?=
 =?utf-8?B?WGFnV0UxbGljK3VGMzhNVk5CUkFuTWRDY1gvcW11N1FNZUgzK1JNTW1rcExV?=
 =?utf-8?B?SHhmSFZWWms5YWcvUytNVmx1WmJ0U3pMOEFpbk9CWVU3U3BOb2cvVDFsVExq?=
 =?utf-8?B?M2tYS01YMy9NQzA3SHBRb3BzWGh6UXlkY2VaNFdZUERFVEhjTmxUZjlGMFEz?=
 =?utf-8?B?NkJLb2xnL3ozTXlBMS9Bb015RXlxR2VhMjF0NGtzbW1jNTk1ZjRHQ0VMb1pu?=
 =?utf-8?Q?5kJIT8u/fMjoWTw4pqp1UsAO3x41GQi0aSoqqHsOR3ZD4?=
X-MS-Exchange-AntiSpam-MessageData-1: 9DT6JLbN8VdVjA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c84ce6c8-419c-4454-c321-08df51d75c24
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:22:31.8727 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3KBWYeyWSdGKy0VHasSzK7N2/VZidUtZFh2x14F5DfCs9TNlug46nnUZ+se7oZxj2riQ+4Lc9DTQL/tmwZappg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7745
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Nov 17, 2026 at 3:10 PM JST, Alok Kumar wrote:
> GSP firmware requires a nonzero vGPU timeout in GSP_INIT.
>
> Populate the NVKV keys as u32 values:
>
>   0xA0: vGPU timeout,          1,800,000 us
>   0xA1: graphics-mode timeout, 4,000,000 us
>   0xA2: compute-mode timeout,  30,000,000 us
>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

