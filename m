Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB9D606A33A
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 04:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eyjs3SmJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DBAA10E241;
	Mon,  7 Dec 2026 04:37:57 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013062.outbound.protection.outlook.com
 [40.107.201.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBB4910E241;
 Mon,  7 Dec 2026 04:37:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YHFNoYSBvcXiYmY7HYpNAqlXb+3Pa8zhreNESCJzZcU5joJs2eVI84D2I7J1pz8z7k1ToHFOgNFreUFQ11g3uCWkU/3vAqHhr3ILHJFf+PJuuIVpLya8xsxhuK9UlsU+VCFnEwpoOfTcSssPLntJiQGItBvw1V5fqTiHop84ESIvHNkibQoDzGRKR6IlMLZJroQ8LcSz6zTq1VzRzYGSvvOw1upSXSj1t9uRpZnuoYgCrEm0cxbYN6Gvy/NCJD+1FaLUDueVbygSge95XJemH7SDA7bQd9c8oY+NKPRBloy1m2m+I9tN0z6231AIqFl3P0sIYhfDwEXJY0HpJ1ynwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RxwmzRKIgBGUKOCRQOsB20Evc+qLDJxkeMnyqDpHpds=;
 b=Ht+xgzBIBVRwwsSK9FZ7JrmVmPgQITrXNxtwW3AJyMy50ZFXcq1Pyr3IETVVFmD2gqIgbXOQfLMW9z8fHpWlioO1a13HS9Ivf6pi37do7wKbxru9rg8WCJnnGv2KOHt+xD9rgpQ2mUsQsZeV6bSBlxLQXqhAdvxeFMWLBtcFCarKuzw8Jz3DhRCt3QFpSCBaK9z9T9dZS1Eti0p591wIjm9YR5ycpFiNhYW+VuGQFNcdpBkPhn4VPvgZFecCkJVhEgYwT623uuLG+s2lj3z/Fx8Au0jl7lI6P8b0r7uxw5Ezv2lro3FujyZwEfRazDJ6t6MW3JsXZil8Ib7zcfZsEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RxwmzRKIgBGUKOCRQOsB20Evc+qLDJxkeMnyqDpHpds=;
 b=eyjs3SmJ/oeXaYtvpO5/VajXwjtyxKFiK32QxEalgbT83y/mqtpyz3FDIIvoAXO2Y9slhBPJt/hIEfyd3vCCCJSOhP0YYG+PVH52cswgnZQEaPeIACs+Cww/9cH2BKWAUet3Mn33hPV3ipsf6fTM1+b414v21HoJgXDrrtVSsBJwYviuRpEs6th/8wR0FaGEJBXjKG/omqCnIH9AZEjPZNz/sK9qg1cVWq0wf2ur+RPqdjd17Aa6h+ATRNGkAR5++CPwaiv9adNW0mzgm0AnqrZNCkCh/+IRWfrj3lc3hGvL6+b/E4JEaGFNVTTmWMXJsk+pPukRrphiwsbAJkPing==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SJ1PR12MB6314.namprd12.prod.outlook.com (2603:10b6:a03:457::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:37:46 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:37:46 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:37:42 +0900
Message-Id: <DNE80RJCBTWR.2JIED8FLXWGHZ@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno Lossin"
 <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 4/5] gpu: nova-core: gsp: cmdq: consume elements of
 unknown NVDM type
From: "Eliot Courtney" <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-4-17164ae87e31@nvidia.com>
In-Reply-To: <20261204-r000-followups-v1-4-17164ae87e31@nvidia.com>
X-ClientProxiedBy: TYCP286CA0333.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38e::19) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SJ1PR12MB6314:EE_
X-MS-Office365-Filtering-Correlation-Id: f1ba4cc9-87fd-4be0-744d-08df541bd727
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|366016|23010399003|7416014|376014|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022113327099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|10067099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: OS8jrXCiod9hVZbAm3qKa7vgnknXKreBc7hoQTLPwAoACyVkBoJOugohvXens1mlp1En9XIuz89XEKNMmeTWr53hTol78sQlcrl2Uc58wEaltQnIWlQFvQI+y91QL0ud4KFfSsfz9uSG2ihwHXqdEolPCm69JGFcT1pZVpXJMbswjGQtH1HQKpquHQBiigjGRE7wend9B//maa6Ml5VMjaeT1/SALu6TAveBrCPXnO16VsuRiF6fKR4SpNaKjU4NQK7oQJZhuJOewN4z/bqMG3pHTJIPBsaxjCdoMo4O4M47EjxZsjbhLXIjbt8Wi5NlOqJpm+VDWrTO4alSv6SsF0ItHuu7G6qhZ9jsuYDDN+WE9/iPuMZZbK1Ctm5gjdBQMvcsOoylZ8+lftMs4tM0XBwjR+nzX5Mf8bF/tQ4xHfIt33akDI81f7Igfl13niPZyjCIFlyAsFlx8vB0dOratgA05JndkDgTolHfWUtq3mLg6r8/Mz4PWSeqtZaVDtO/uTXtrvLDH6qXuXCreA50mmCI8FGAZkcL62wjiSDIVcZTDXqskq56kXYUzGaJaAsAcqccUsxhgXoLrt78E9VBZFjGiiqcIciPfl4FruVx1qas+f/Fq4BrKHuMKsfZSlU7D6dEpWItGPiHBIfE639CJsTRtw82IkB86bW5ZRZLzQI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHFFLzRwYjNBWjdvbFZRc3BlZHlOcUFMZ082b0RPRlV1anZnSDR4c01mZm8w?=
 =?utf-8?B?VmlpNkRvWW1jQlNsZlVLZVVDcDUvLytMbXU4WXNlcC9GYTVjR0M5ZHd1cnRu?=
 =?utf-8?B?d0J2UzB6QjVKS0Q2R0NKVkxvelcwVUVQdmNsL04rOHdtZXFZSThXcDRmc2lX?=
 =?utf-8?B?U003YWxjZWZ3cHdKQmRySnMwT2VXeDl2MHZRUW9sa3I5M3BnYzZ0S2tZd1Nn?=
 =?utf-8?B?T2NVc2hnclF4TnQrN21nMytkMERWcWsyMzFtcWRRVnA5VytVS2loZXFJR2x5?=
 =?utf-8?B?bll2L1g5V2pOalFOYlQwQ3pxT1I0VXBDQzU2aytiMFY5OTJzcytiUS9wRlU2?=
 =?utf-8?B?Y1N1YkFaSXdHTjVtTHJKc01OL2IxQkNpczJtUUJmcmJqNnpBM04rODBnR3VF?=
 =?utf-8?B?YzF4dmM5VmVqdmVIVUNPcXEzUVNCaFZXUVduU1JvZWc1RkJrRUloeXJiOHNa?=
 =?utf-8?B?RnJKSVptbmVJS2JOVzNNVmIzSDdRWE5ZK0dwTTMvY3VOdXA4ZGk4ZUZSQ0V1?=
 =?utf-8?B?WkJHNDF3K0paYm1BSUR0MHNta0s5cDQ5TnpmTFZYb2pUZmcxdjB4OHg4NHAz?=
 =?utf-8?B?Z0psMUdrb2xFWkFpMFpyV3RSdExmbVo2a3duNGZPc1dXMFhmUE5EUWxYbGYw?=
 =?utf-8?B?bUJMUUpuQldpNEFNZ0lONXpuNFB6cGRjeUZKb1dEbXpXcG54Q0NxdTdZdkky?=
 =?utf-8?B?SXM5bTRBb01EVWV3VFNSWnpEVSthYk42Mnd1aEIzakF6cXh6andRN0p0TGxU?=
 =?utf-8?B?QTJ0MDJnT2prb1RzdGtWcElEVDBOUnB3TVpoeHRKM1Z3TjZhMUtoUWgva3hF?=
 =?utf-8?B?NHhSWXlxQzBPa3BjRzVERGZaNDRaOHVoS3pQZklOVGJycG01WURhelRPMThD?=
 =?utf-8?B?dVlITzV4MTdqVm00VUNEd2tWaXBtWFNHYjZNWE1aOHNLZGs1RkFqb1hxbVJU?=
 =?utf-8?B?a24vRFBVRFgxeERtY3pTdCttMnc0eFBDSUFHRHB0N1pqeHY2TVJMOWxVNkdR?=
 =?utf-8?B?b013MHpocThMWkFkY2ZrTmlJNTBoMnJ1Y2hJYWdxYk96ZzRpNTQ3L1VoZTly?=
 =?utf-8?B?anB4ZUJ0bVdEc0QvRkZCejhnMGd4cGxQOFRnR1RiYnE0czBkaGhNQ1ZsN2lx?=
 =?utf-8?B?bEk3ZE12eEtuRzdxTjJaTWNUMXphQ3cxNjVkc0poalpBUGN1VnhQME9qNDdK?=
 =?utf-8?B?NndUZ1Z5VUJQL1NLZVBCYnRxOWpjVmdhMmk0L0RqS1BOV3FBVUJmSmlac2Yr?=
 =?utf-8?B?ZkJTZTN3TWhBc2tLODJKSDBIWGdGbktha01UV3U1WFpxbUdqdTRXcmRsZ0V1?=
 =?utf-8?B?UnNSRUg3Mk9vaXZmb0lVTTRsWUdqcnNTMHFJSGRadGVtN05jZ2RoUE1pamFw?=
 =?utf-8?B?UDJ2clY3TTN0aW5GV2QvakNkZW80SnZ4RWZnV2RoZDdheFNkY284T0NkcFJ5?=
 =?utf-8?B?R3A3elVOR2NOZlNjVGRseG9teTNyUDVYS3RFdjdEemk4ejB2SHpDS0doWUJj?=
 =?utf-8?B?M2NxbXRIM1RIVWVCUG9EMEZCdUoxYkdWVlY2Zy91Q3FObFBLeGxJMDQ1OWZ6?=
 =?utf-8?B?M3JrMTFDTVkycjNMalpONm16TkdGRG0wekc4ZXlpVmV6ZWFqUW5YSzR0OXoy?=
 =?utf-8?B?SVM3WktYbGwrWm9VVXhDUzFNR1piV3JQZzhsSGhIaytHR29DWDIycnpib2RK?=
 =?utf-8?B?TGsvM0pxemJzTUdyVWhmeGtSL1dpNmtrZldod1hwblg0SFFqVnN3WlNQWHky?=
 =?utf-8?B?QjdvRVpKZmFVM0doRkxlVlkrdHhZZGxsak11UUhMOUg4dWQzeG9YcEpyMmh5?=
 =?utf-8?B?ektyZ1RjRmJNdXA5WU9SNW05NFd1U2djMG1FMkRqQmZwNkQraFdlUkV0NzMz?=
 =?utf-8?B?ZGFJS2RwNC84RklyL3ZsL1o2RDl3OHJKQ1Bqa0NLeUdybHJXQWJQYjVPWXpZ?=
 =?utf-8?B?S1Q3bS9GRENSRnFMd2ViRk8yVHMyMjYrbW5CcWlDNmJOWk80YlkrNUlEMUtX?=
 =?utf-8?B?SzI0YlcyeGdoNEtMc01RL09SY3JORFA3Y3RUOGpHaVRUSlZjUExXYXczTWRp?=
 =?utf-8?B?TCtpWFZtZmNlZlh1VjRISVhzdmhnaHA4b2FHTEVobHdNZ1loNXk0TXpaOFlU?=
 =?utf-8?B?UTNvelBEWWllNnpDejhUejJaMHRNM2ZjdnAxQUM2UTIvcE5EaFRIWVA1c05L?=
 =?utf-8?B?d0NHbk1Wb3J5OGg0ZytQbENrakhYRTVlc1MzL1V6ZXFmWlYvK081YTJBZDEx?=
 =?utf-8?B?OWhmL1BNUmJqbUxPdndOVE13RTJpNGcxZTJuamhYUm4xNGtXblhwYkN6a2wx?=
 =?utf-8?B?ejRxRzgwMnhqS2xpV2E0a0JpRHBHVlo2RWpTZHJKaTdFSWxTWVBRNWJDOUJx?=
 =?utf-8?Q?OJjyxjplPjvM70hR3qAKJzAMXge+GVTnbkzm0tDkOwWdg?=
X-MS-Exchange-AntiSpam-MessageData-1: QlPYuSIGQCI6qA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1ba4cc9-87fd-4be0-744d-08df541bd727
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:37:46.3024 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XnH4BYQaR8uNZEt30kjUsD0WpRIZjAOyMy27R2vtfgBAGcJ/DjkhGNnr7q5y+wFvF8yTdTzaMTOspwdHW6Inkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6314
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
> An element whose framing is valid but whose NVDM type is neither RPC nor
> GMC currently fails the receive with EIO and stays at the head of the
> queue, which stalls it for good.
>
> Its length is known, so log it and move past it instead, as OpenRM does.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  Documentation/gpu/nova/core/interrupts.rst |  8 ++++----
>  drivers/gpu/nova-core/gsp/cmdq.rs          | 24 ++++++++++++------------
>  drivers/gpu/nova-core/gsp/fw.rs            |  5 +++++
>  3 files changed, 21 insertions(+), 16 deletions(-)
>
> diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/g=
pu/nova/core/interrupts.rst
> index a155c0532cfc..bb3509f636a3 100644
> --- a/Documentation/gpu/nova/core/interrupts.rst
> +++ b/Documentation/gpu/nova/core/interrupts.rst
> @@ -581,16 +581,16 @@ reply or an unsolicited event:
> =20
>  GMC replies match on command ID and sequence number, and GMC events arri=
ving
>  during a wait go to the caller's handler; unclaimed replies and unknown =
command
> -IDs are logged at warning level, and other GMC events are dropped.
> +IDs are logged at warning level, and other GMC events are dropped. Eleme=
nts of
> +unsupported NVDM types are also logged at warning level and dropped.
> =20
>  A command's reply must carry the RPC sequence number that nova-core wrot=
e into
>  the command, as well as its function code to be considered a reply to th=
at
>  command. An unsolicited event answers no command, so a caller awaiting o=
ne
>  matches on the function code alone.
> =20
> -The read pointer advances past every valid element, whether it matched o=
r was
> -an event. An element that fails framing or message-header validation, or
> -carries an unsupported NVDM type, stays at the queue head and every late=
r
> +The read pointer advances past every element that passes framing and
> +message-header validation; otherwise it stays at the queue head and ever=
y later
>  receive fails with ``EIO`` until the device is reset.
> =20
>  The polling path and the IRQ thread both read the queue under the comman=
d-queue
> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gs=
p/cmdq.rs
> index f6bede6a77e7..f526558d4d59 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs
> @@ -57,7 +57,10 @@
>          GSP_PAGE_SHIFT,
>          GSP_PAGE_SIZE, //
>      },
> -    mctp::NvdmType,
> +    mctp::{
> +        NvdmHeader,
> +        NvdmType, //
> +    },
>      num, //
>  };
> =20
> @@ -432,6 +435,8 @@ enum GspParsedMessage<'a> {
>      Rpc(rpc::RpcMessage<'a>),
>      /// A [GMC message](gmc::GmcMessage).
>      Gmc(gmc::GmcMessage<'a>),
> +    /// A message of a type that the queue does not use.
> +    Other(NvdmHeader),
>  }
> =20
>  impl GspParsedMessage<'_> {
> @@ -440,6 +445,9 @@ fn log(&self, dev: &device::Device) {
>          match self {
>              GspParsedMessage::Rpc(rpc) =3D> rpc.log(dev),
>              GspParsedMessage::Gmc(gmc) =3D> gmc.log(dev),
> +            GspParsedMessage::Other(nvdm_header) =3D> {
> +                dev_warn!(dev, "GSP receive: ignoring {:?}\n", nvdm_head=
er);
> +            }

Actually AFAICT openrm doesn't warn here, it just silently ignores. Here
we have some un-ratelimited warning, plus the same for unknown GMC and
RPC messages (see gmc.rs:log). It's expected that future FW versions can
add new e.g. GMC message types, and the FW stability guarantees should
mean that additive things like a new MCTP message type, or new GMC
message kind should not be required to handle for things to still work.

So I am worried that this means we may end up doing a lot of logspam
warnings when a newer FW adds some new message (both here, but also in
the GmcMessage::log fn etc). For now I think it's ok but may be worth
considering rate limiting, or dropping this to dbg, or something. WDYT?

This is a preexisting issue so ok to do in a follow-up.

>          }
>      }
>  }
> @@ -645,9 +653,8 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<GspM=
essage<'_>> {
>      /// # Errors
>      ///
>      /// - `ETIMEDOUT` if `timeout` has elapsed before any message become=
s available.
> -    /// - `EIO` if a message fails framing validation, or carries an NVD=
M type that the queue does
> -    ///   not use. In this case, the read pointer does not advance and t=
he queue is stalled. This
> -    ///   is a fatal error.
> +    /// - `EIO` if a message fails framing validation. In this case, the=
 read pointer does not
> +    ///   advance and the queue is stalled. This is a fatal error.
>      ///
>      /// If an error is returned, then `f` has not been called.
>      ///
> @@ -669,14 +676,7 @@ fn consume_element<R>(
>              Ok(NvdmType::GmcApi) =3D> {
>                  GspParsedMessage::Gmc(gmc::GmcMessage::parse(self.dev, m=
essage)?)
>              }
> -            nvdm_type =3D> {
> -                dev_err!(
> -                    &self.dev,
> -                    "GSP receive: unexpected NVDM type {:?}\n",
> -                    nvdm_type
> -                );
> -                return Err(EIO);
> -            }
> +            _ =3D> GspParsedMessage::Other(message.header.nvdm_header())=
,
>          };
> =20
>          let res =3D f(message);
> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/=
fw.rs
> index a576fc86708c..5fd8cff209df 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -665,6 +665,11 @@ pub(crate) fn element_count(&self) -> u32 {
>          self.mctp_payload_size.div_ceil(cv!(GSP_PAGE_SIZE))
>      }
> =20
> +    /// Returns the NVDM header of the message following this header.
> +    pub(crate) fn nvdm_header(&self) -> NvdmHeader {
> +        self.nvdm_header
> +    }
> +

If we add this, the below `nvdm_type` seems a little redundant since you
can access through NvdmHeader, plus it's only used once.

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
