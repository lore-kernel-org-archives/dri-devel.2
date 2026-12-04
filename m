Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CB5606A68B
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZevfBDrB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 408AD11223D;
	Fri,  4 Dec 2026 04:30:27 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010056.outbound.protection.outlook.com
 [52.101.193.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72A861127E7;
 Fri,  4 Dec 2026 04:30:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tVp1reH4LoelOwQxg5Fz0K5fd5ZUFCxEIwjtIanoyXCb+O+nBeiARO5O9s2tq2rN11dTUM2Q/asBjMnxmSMS5ODp9OeCimiRGMLe6TrlwMrjh+D8l88fQGfghbKGqlJutsxwBhqq7dSzO0tFxeAm9Lg5x+SlyXXeBjgpgFm0TwciYCShAUDzlZS6c0v0SobT49jQp3ff+zHR1hW7Mkk0EukGurosrNoVTAM8tm02uN1ooP7JBAfj5aaQoqpUQSjiosXOgEw65uBJAtN/SQk0sCOFIu9L5sylizFyh/tVrAhnN2HBd56/gecuTsi2H1uTrJ4AmPtclvLdU9QRbSH4kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=osvTdjLuj2zIpVklhfylojmnNy8xHkH9cORdyMptStw=;
 b=vUM8T+LsbnviDv4J0MlwtSDJ+hn3Fprb4oBoCNjcQ5KU9jcmLwN3vVzJNq9pkNl6wZTOsSf+cZQ827QuS5T3Vxm7Aa3B/6W83/AcRA8fQChOUpiJvjH+isBtHt5m4pstR4+QMwtV+zfaHnB5Pe3ba6STe2bTRZ/ytZOGlYfyezKhssVjHzg89uqsTAg0/JAJ2Cn883AKfwkv+yL+2OQGFXeEUGEagi6LctI9RmBk4fap/W1U60MX8s4vFWwTp00KcceMJ9wXgwKBaHAMxXSj6/7rroaz1QZsdqWNhDKkFs8+GczjTEzQAOPLZhmLJj/FtwKWMYtJEmRj1GYszM19tQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=osvTdjLuj2zIpVklhfylojmnNy8xHkH9cORdyMptStw=;
 b=ZevfBDrB8VYBwvsbKBnrdAA627Lud1xAjkvnQ6jjdF+NKfAuAlSMQs3qsuaOBN96Z55fS2yoJBU/pOoJn8BrikheJValAUNmHFtu7etlvglnZ8TkqsGB1pyrg9wGglqlOhQ3Ojt2u0zGdMNX6v8AIuvwt7N0AJ/eHI23nkr1ka5+VaOTuHmViajJNJG7tvBremYN3CT50I8L00QRktW3er/NvvqcJLSRGecQmLxnB+bZUeSpxYyT5JRa/fCBppUi1akp+N5CX07qgYBNUtPr6j1AE+GpkYBPcndiB7Qie27q8oaPdVZV9zscSUW0b6Wc4uwqcTvK5pzp3Tnh27fRCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA3PR12MB307772.namprd12.prod.outlook.com (2603:10b6:806:516::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:29:21 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:29:21 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:29:17 +0900
Message-Id: <DNBNYOPZVI3U.2GZ3VZ1QZPZ6G@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 13/15] gpu: nova-core: gsp: delete the GSP sequencer
From: "Eliot Courtney" <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-13-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-13-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TYCP301CA0078.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7b::14) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA3PR12MB307772:EE_
X-MS-Office365-Filtering-Correlation-Id: b2499838-90b0-4440-f534-08df51bf2adf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|7416014|376014|23010399003|366016|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: meOv0/Y38Zx1hYXiAeds8JcoXbUbDJa85SId2D+1N04EIXhdb/yJASsUUogpBk2i6OcOBy62opLcAHp7PjSZkAxCsZSj4F2+EYZcfHfV8vRS6F4GLClPt+kjUI0wUGAsoGn6OmEu2K8ghR7qZw2WrQe15n6aL2+AV+eex89XDBw29QHx3iCR5XeKgEhSQA/Ud4Z4wlvCiz1lBN2spGsJOskbTR9vEEkjmrLoWQ11ybPR2S05A60Pl0Zi4L+9yftm9Mm9DpjXriW92s7t2O2nRWyjJDgReyYRhSM6lvpBcjgLDWMlqTW2V456PJkkgiQ+v7jq55dti017duuqC+vbEogLfRsSdCJ/Ef+gfxicrZIkiwEZLWenj0xjdB4oqZEulWHFHKYbSvdCeEnO5XRnaws8V0a9uT8sHSCgWm0rbKtMj7LLy409qNRLK5uZ2WLl8t7gY8S25LGWVCNeRpHs/lwwCEkXfnk8FZUHy8eAmxNpZApgy0wxtWQMfOlE+5IVke1dh3uAXbua7skRt0E34V+rZVkLKxpjtFiZv6UgYhRtTWIXuUvuK60eV0NA6vKyIaDKYQsf6GII7xwoFyi0dTfCgUSUdMOMfk9w1/HvhsvuXJm6ywa6d6SMLJP/OSgtc49sIAPpOcHgfqsWbh/55jead3P4AsWaDJq4zZRQIuxchk2q1Gvuc9AG4kaorIuOGc38JLf1OZjK7OL6lvUWdA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SXNxT21raFZiZE0zQTEzanZJdDZmdTNrdVczMytqSnR0VEoxRmgwSU03MjZt?=
 =?utf-8?B?V0JYMk9pdTBBZjFmS0NvSUp1QXp0d1JBM0FMaGxCYzdLOFZ6UlRPZ2tCNzNa?=
 =?utf-8?B?QXNKaXE1OFlzbTA1WTBTZytRd0J2SmhiSW1PNDI4bU52K3Z2RWhtS01mbTM5?=
 =?utf-8?B?TTYyNzYvTGY3SVlJNFVpYTFMV2pkbUpVVXZCN0RibVJ0YU4wWVoyOFk4dHNl?=
 =?utf-8?B?S0RydXQ4RGx0NXNCOGZBcSthL1BEL2RxdkZkS2Y3WStoOW5oRmRUQnZlSSt0?=
 =?utf-8?B?RnYySW5HZ3VjajFLdWowb29LckdBSEFDcEFyenFKbDdieEQ1MTZCR3V5bDFs?=
 =?utf-8?B?WE04R29ESHFqd0sxY0xpT0xsWHpLNk44N0JLbndrSi9mWTVxR1F0ajhuSTBX?=
 =?utf-8?B?OVZjQURIOHRva3pGWkE5bnNwWG5JaHhVSzFVa1dHRU5aeUlma25aa080cUFB?=
 =?utf-8?B?NXlKdTlLanc4Tk15TXgxckN5YkJ1OFFTZU8walJQOHFUOVlzV1gyeW8xZTcw?=
 =?utf-8?B?OHpELys1bVRUMDJkNjRTYllnWkJ1ZkRTNG1iVnkvc09ZbVMrNUtoNjcvaXpl?=
 =?utf-8?B?NkIyUHVZQVplbUcvMkFxMFJxVDVXNWVINll3MVo4VExLenUvMWtZS1Y4OTM0?=
 =?utf-8?B?UUZIOTJvTGgyWlNMdzBNYjdZY21mblZrbU03ZStsQTU2SkwzUWthZEprS0N2?=
 =?utf-8?B?bnNRRGMwZVNhRUQvK2Q5VWQvUDVjK01KeTIwZUFORzl0RnFaMVNpVmZUZDJw?=
 =?utf-8?B?UXByVWlPSkRQcTB1RzNYREF6T0dkSWVyckFVV2E2ZmJSeWFoVUtoUkZEdkpa?=
 =?utf-8?B?ZTdub1AyMHhlSkJxUkcyaktzU3Z3aE1ta2QzVmxGaGN6YStBNFo2dnZOYWZm?=
 =?utf-8?B?bTU0dDRvVFY3Z1g5MmxsOW9tL0Eyb0ZWTE1KeVZ6VVRqaFlyRHo2aVB0bkZG?=
 =?utf-8?B?WCtUMk04eHAwNzNZRVZBNUxEV3RlK0w2N0JrUjYwY1BZT1hpWTMzMXlvMzhT?=
 =?utf-8?B?ZDJkcmQyczQ1dmp5TlNUSDd1anBTUkVXSlE4Yks2bDNOTDdZUlIvb2kvak1C?=
 =?utf-8?B?VTBVT3FFS2tWNkhtMUhGTzd4MWk1N0JYajJrK3hVRGt5bzR5RWNHWHl0dVNr?=
 =?utf-8?B?YWJXNFFXeUZVWHN1S0VmVGJJbG9HNFlMc3YzYzBZdzJYa0ZRck9qWkgxNDVC?=
 =?utf-8?B?UnQ4NTg4OW1aaFM4RzNPd3R0VXlhYXU5Mk4yM3h0dzdJMVNmRnc2S09HQXds?=
 =?utf-8?B?NzRDSFFnSVJIUEc0b2NEMkJOV1R4Mkc1ZEpWcGIyd09BQy9qaTlKK0hXWWR2?=
 =?utf-8?B?U1JqYStEN1BNQTRTMU9mazRDeG9NNnJUaTNpUmk3WTU0akh0YjI2dk1iNW5D?=
 =?utf-8?B?RTlHYkZiRHVXWlFGTG5FVmFETUJySGw4S3g0ZHA1S3NldTQzZFpTSW1EMUxH?=
 =?utf-8?B?OXREQmRDTjg5MVFNa3VTaGtqSGNJMXR5WFNaOGdZa3VDdzBKalk3YXZzL2Uz?=
 =?utf-8?B?Y25Mbkt4clZjeW5XRXk3bTIrUlh4MU5WajB6bkpCK0hHUzZzQWxobWRLU3Vq?=
 =?utf-8?B?Rk9DWWgzc0FTZE5xZ0IzbU5KdFhraGJBVERtc1VSQ0ZDc2o2d0gvdWxUVVhv?=
 =?utf-8?B?TmFNNlFsV0FEVk9WYTFBZGFTOHJ5dUxFenI0dVJYaHZES0YrOHZjbm5VL3JT?=
 =?utf-8?B?KzJzQ2w3L1R1QzVMR1BXTEhtQUM4UFY3Z0wzekEvams3d0hwOStzY3JueVh5?=
 =?utf-8?B?clc0c1JHMnJtOHlsTEhlSkloQUc2VkJoQ0tOYStJRXBDL3MrVE9zRDdJMWhP?=
 =?utf-8?B?WUZoV290NStZdjluT0Nsa2hYT0UzaHd6VmlmUTdqU0htTHkxRWY5MHBrZmpk?=
 =?utf-8?B?Y0ZBUFBGU3BSMERrZkFLSmdOUStGZ1lQTUhpUnAreUkwbWtYMmtYcVgwaEln?=
 =?utf-8?B?MEdHUDQ3N2pYSDg0Nm5td1Y0V2lrSFFpc0lGaEVBTTRsVGhzVnJYRkxzRmR0?=
 =?utf-8?B?a2U1bjVyMkdWQStYY1JpSGh4TEJmdVo1U3RGMWYwS3NBN2pBQUl1R2tYQlRj?=
 =?utf-8?B?MlpKMmVQK0d1cEhkY3Nscm1RN1N2aVpBTFVJcWllY2x4cWgzbng5eHR1cTA4?=
 =?utf-8?B?eWJDcVgwQWNOQmFPQWxHTUZZYm11QjYzR3IvM1dBbFhzRzVjb1FoVll1SWJV?=
 =?utf-8?B?Wm1UWndNanR0NEVTNmxjN3o5dHRQYlNpVWIvN0xpMHd5aHRBTm12dHdXczdo?=
 =?utf-8?B?RE9TcEE4enZ6YXZzcEpQY2doZWFPZ2pxWmtMTGorNXIvQ2FGa3RTYk9lVGlX?=
 =?utf-8?B?cnQxQ0k0TXp1eUp1d0pKVTdVbEZ6bENvZW1nZmlIUFUvdFFPVm13Vi9JbUth?=
 =?utf-8?Q?/0GUNxe61XpGWksLdOCaS1IT4tUfplsX4bNsN/ylqR0rq?=
X-MS-Exchange-AntiSpam-MessageData-1: di9J8fKAiN0vcg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2499838-90b0-4440-f534-08df51bf2adf
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:29:21.1312 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ykp6hwiZEXZ830trLLkuo4Uh/oVas1P/6vk0MSvDoZN5TWzGfRagoh35KvYI8wlh84DUZ3AbxgAQUaNv9ca15Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB307772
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

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> With the switch to the r000 GSP firmware, load-and-execute GMC events
> replaced the command sequences that the r570 GSP-RM sent for the GSP
> sequencer to run, leaving the sequencer module unused.
>
> Delete the GSP sequencer module along with its firmware wrapper types,
> RPC event variant, and the post_boot HAL hook. Also mark
> `SBufferIter::flush_into_kvec` as dead code now that its last caller is
> gone.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

[...]

> -impl GspSeqCmd {
> -    fn run(&self, seq: &GspSequencer<'_>) -> Result {
> -        match self {
> -            GspSeqCmd::RegWrite(cmd) =3D> cmd.run(seq),
> -            GspSeqCmd::RegModify(cmd) =3D> cmd.run(seq),
> -            GspSeqCmd::RegPoll(cmd) =3D> cmd.run(seq),
> -            GspSeqCmd::DelayUs(cmd) =3D> cmd.run(seq),
> -            GspSeqCmd::RegStore(cmd) =3D> cmd.run(seq),
> -            GspSeqCmd::CoreReset =3D> {
> -                seq.gsp_falcon.reset()?;
> -                seq.gsp_falcon.dma_reset();
> -                Ok(())
> -            }
> -            GspSeqCmd::CoreStart =3D> {
> -                seq.gsp_falcon.start()?;
> -                Ok(())
> -            }
> -            GspSeqCmd::CoreWaitForHalt =3D> {
> -                seq.gsp_falcon.wait_till_halted()?;
> -                Ok(())
> -            }
> -            GspSeqCmd::CoreResume =3D> {
> -                // At this point, 'SEC2-RTOS' has been loaded into SEC2 =
by the sequencer
> -                // but neither SEC2-RTOS nor GSP-RM is running yet. This=
 part of the
> -                // sequencer will start both.
> -                load_exec::resume_gsp_rm(

load_exec::resume_gsp_rm can be made private now I think

With that change,

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
