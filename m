Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB2B606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n4hpy41g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AFDA10E811;
	Mon, 14 Dec 2026 01:55:57 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013055.outbound.protection.outlook.com
 [40.93.201.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0923810E811;
 Mon, 14 Dec 2026 01:55:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A5XiZNKR0UFTlXR4AVviljVVoEJgqyGwQ/NksvCRJu2C0M1MNPWP0ld9WkCzCIrtw7oqZJnWN6ZwN2PoQXVriYMv48OsNgExo1/rHD5AwZXM8truA2UfdqtYOIwQZ93wKnVkJGyBhOyuiFQ3g3/xUCTaKlouTvieQq4u1x0Ls2/SKKhRldeXhWNl+kzeKl1oEIjUasvD7Du3kCEd4r64RZXJu5tdAyekkTtvzLg8KzBsdSt/Fso7/jk57dHQ7sUDhzmV2zRZNQTrB643YBxfuWzfjAQni40zZZAEeV1zacQnP8rpHhpY2OffMtw37lQLmbtbOADKGg3/ZQ/ttKvmeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ury+cggHQqEc0nfeuUmMbkjvkd9Laz0hNUwTqFe1YAk=;
 b=fDHa3u4fpo18R/Gx4wKqnWYTMgTfnSZT1kIb4ONc71+f/xGg3JNN9izH3Pr5eY6tKVcUAV5LiqsxCL4hdI3DYNgcxe8UAVYXdL2/jLjPWaF6uLMSuIcIak8GzVrXjYCwsHGAa8BDlWSVVPG7iHJ+EUY1C/Ztf7mIIAdFGs4MtFdfu/o6BTr/i65DrfK3AoJbrk3TDli6NCBPl4vWeIc5dh6sXhfBRGc16BkViKJL6sfNYh2duf1KfEZZLfmpjYaHBJ5qcb180ciLRejKHxI1TZ9gTo6extFOBBWBrahNAUn/bqlFGabzKMVderjcm3u+itH3eQcX/3IFDq+NE/CJPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ury+cggHQqEc0nfeuUmMbkjvkd9Laz0hNUwTqFe1YAk=;
 b=n4hpy41gPgCZA9IdSFzbLoOf69Hxc8BmjYHSZoDGoqCxcQ806knIEzi6sVNCvJK3EJ5jocD1H8rAtYi3tmEjkyOqlTXv5X6W02LUcOvqQK29EZI94yAIfHcfQwLdparvtGkn+HbCyclgmB4N06oKjPGrye9WWtidoX63U8WnfQqsDJwD5iWRrn53WquLUjjcaGtgxaYbtnBk7v6r73vQDN8oiE8ZeuhBQaD+pFzxJ/gKo14DgtBKzl8Yt/3lMLjW1yA5Hpcc7nJOeHFzyZxTFC7kYXrx2wqg0H0uEmX7tYh8RNXr4GwAPNQvmNyOEULGCNkfrUzV81LtFA523oko+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by SN7PR12MB7978.namprd12.prod.outlook.com (2603:10b6:806:34b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 01:55:45 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 01:55:45 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:55:41 +0900
Message-Id: <DNK2YJ7IBRKH.12K9IQA0WM395@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 15/17] gpu: nova-core: gsp: delete the GSP sequencer
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-15-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-15-0b869dcbefec@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0087.jpnprd01.prod.outlook.com
 (2603:1096:405:37d::15) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|SN7PR12MB7978:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d9e7f6f-acb7-49ee-d692-08df59855deb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|366016|23010399003|1800799024|376014|7416014|56012099006|11063799006|4143699003|6133799003|921020|22082099003|18002099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: TeYAd4N9ppoRk0pApE3Af3pdcCW0J+Vu8lz4lsFC04BvIjOk7rLjHbAnKe6YHtXKUZ/rD6vxUkIoOAwBuF1uConbL1bATkr+iR47OqYCviBOSTAiGcYfWNjHyQ7FdEcqj9W05T610QjIkuxGp+O7ML0Y/g5Kqz8h089WmwKOptXrsEX1t1wf9eUc9aKeRLnWelmPds2l6bQyJH0w2BqzzuPuoMDpaAEql8PktuTNLDSUJFuYOu5tJ6S0TM1K46lhxNqBCYFri7GS0T7T4hQGRnwspJbdooe5cbBwiOI8KQodmgLs48zVxcjNn7f9EUzLYgInl3W6FjwcQVBQcfkS/w1YCFMbWb9u2CQECQrA9JNyNJR1msoqYGtyM8s7587mX8pytrnxvxHX1Fv6GbCfmMU3udTOg6aqet0Oy4kOtkcYAcI/ZLIHbQZ5eGj4HmJHqnppSPDj3wq2dYXbIspN8ORrcFNnMVgUEMaAzbZXC7h+FlMWiHzOpL4D0ZXXvfGcQex+ood5+fzmwtao+KGPxMOjOcuHIfPl533kUt0Z8oDq9mYGNoydGUfUL9MSuM10OGdbU0TDLfcdQTAIDjbxNzrmdroZPGjUlkBSU9vOu3Ehb2iybC7JMWhZr0/2tIP63xh36Qn15he9Fwrh7b9dyokS4YrvTfQGue3/CYoSFLfI7f9yCk4BcRK7xSluaMU/a6pqbrQNgPOe+NuekCWf/Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(11063799006)(4143699003)(6133799003)(921020)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cVg4cnB4RFROcUxiTFN2L2JPMWNVY1dHZFJDMzJ4MDNnTjh0Si9KTUtlNnJS?=
 =?utf-8?B?cU9BOUdnbXA3eHRCTXZlbzlwTEkwc3JYMFdUdnhBeVZ1ZjR0TEtiL1VTMVZL?=
 =?utf-8?B?WWNTbmZ5UVpqc1VtSzFoeklTaW1vWmZ5VGVwOVRjREhibzRlSFB2THhEVERO?=
 =?utf-8?B?dythMHdtUTZrcUZaZko0OVZMWUZmVFUwNUhQWE9URkFGOUpPUVV2OWtLc0J0?=
 =?utf-8?B?VDJzaXJOWTJpLzdjQ3JBTU5RdXVYcjRDOFRZU3V5WFFUMDhVamtvZzN1VVF1?=
 =?utf-8?B?V2pjL3o0UCthNjNEb2sxajlJN0xkbFZ6SldTM1h5b29Rb09VNkdKd3pUZHUr?=
 =?utf-8?B?TGcrSjYyT2ZOVEsxWGVwaFZ4bVpGVGdxQi9IS2FFNFZRZldMZUQrWTBiT0hO?=
 =?utf-8?B?VlA1eVVtTWRoa3UyNTVTSTZ0R3Z3Tm1wd3hLV1hBdW5YTW5RTjhVQ2lBU1gz?=
 =?utf-8?B?M2M3cjBWWmRnaXFPRFN2Q3lHWVBDREh1bTdiRHFUTmhVRUFlekt1QjRBMVZx?=
 =?utf-8?B?NzV1NXM1a1c5Q29VazdYaDUwMWpYUCsrZklabGFEcE9RZm9UcXdYd25UL3RW?=
 =?utf-8?B?TzBlVHhXSWZlcE5aWHhZeGhPU2JhYTBuSUJCWUVrcWFBTG01UFBSQUFFVkFv?=
 =?utf-8?B?QnlFT2xOQk5kZjY4enBEQmdPZm5Qb3BNenpwTUFkdDJlSk9kbTdqWHptdnFB?=
 =?utf-8?B?VTllb240WlNCeW5KMXJmR296RUgwaTNuOXJ5SWw4VmZVb1g3U3YzTVlSbHM1?=
 =?utf-8?B?emhRR1Fra3VtVFlmS1loTXZxU3lmcG9sVzlSRDBxTWs3TmpGL3BkeFB1cE9O?=
 =?utf-8?B?ckRFZEFXeXJySklpbURDWFFhSVpXMFZ0ZVNxdTFFdHRLVWQ3dkw0NENBSnor?=
 =?utf-8?B?aHpvci9RVCt5YmppTFUzL3hIaGc4a1VhUG1wa2lkbER2RVJTYzRJS2FMUTJp?=
 =?utf-8?B?a1podGVzMW5oRHprL3U4U3pXNURKeFo0SlVmSVRXL0tjd1NEYUpQQ0lMVksz?=
 =?utf-8?B?cXFMQjNWUXhUcTIvRHFkdGFuOFdFcmlvakE0cHM3bDlxNmpBc25qZFJUbGRW?=
 =?utf-8?B?N0JoUDQvMVhoRlZ5bE9ORmhLZ0twQmRGNFpWLzNubHRUcW9hMmRiajV4eis1?=
 =?utf-8?B?WGRtWUtNOGZyZWg4cTJJMDlmR0lQellXNDQzOFVBWldOSEgzZXIzRUdFZHVN?=
 =?utf-8?B?M0M4SjNCdVNBVjZSc3lzTU1HeHR6dll3YTJSMWxzZjloSHJoZ0crMzdFVzg5?=
 =?utf-8?B?WE1SU29BeWVSVWpLZFhmdEZDWHU0aXA4M3lzd1JsYXRPRXR0VitRTXVjSkYr?=
 =?utf-8?B?UUo3dWNCRGsvK1BoclJ3b3JtOHFVSVBWWm50ck9SRGdVcVZUOEcxMHBCcXVp?=
 =?utf-8?B?NzFDRnA3eW1KTzZ4TUtUNWdKd3I5Yms3c1VONnJJb0VwcHYzVXE2TWl3QkdD?=
 =?utf-8?B?ejNOd01lSUF5bVMvbkhHOWZQYnNsdW5sZ2ljQW5aWVozNkNESVBYMWhJTTlT?=
 =?utf-8?B?azN6aUVma2sxNldyUUUvUnFZbGtkWnJhRkUwZ2VoTjVWVkJ3RDZhb0YrbXgr?=
 =?utf-8?B?eENWaEpFM0hmTVZla29sbjlEdDkrdFRhRWd1UXlQVGxMUTJpY2hZR0JacERY?=
 =?utf-8?B?V0hmMFB2Ukt5VklNc0RoN3VHRDVPc2Z4VWtndHhvRGxVc0phWTFZR3NUK1lR?=
 =?utf-8?B?eUZRbG1aN0VuOTF5SVJiQmxNcW9VUUpoZWFoMm9EREs1RGVFYytCSllvWFFT?=
 =?utf-8?B?S0JwSERhMUVyZnN0NHo5ZDlkR0F5S0VLQjBJc3BHOWJ5V2p1R0VMWTdJTFNW?=
 =?utf-8?B?a3lhTkR2em84OGRFQkdmblhPanVlNUpYeTFDSnRwclRCSGQveEhUNWx6dTNR?=
 =?utf-8?B?SGFsMDZEUEdnMFplVW1FejIydmR6cndyS3VqR0dmZVBTQjhuVGxFOFV0d2Iy?=
 =?utf-8?B?Wm5ocWJRS1NmaWJnNTJ5cmdTRzI1K25XaW85QUJvWVQ1Qk5LQ2JEdUgvTFBu?=
 =?utf-8?B?U09XcmZvcVpYeUNOdVErbEVPOWlRMFQ2R3BDRXU1WTZLMDNEZ21TSDkyOEQ1?=
 =?utf-8?B?TGRTd0NqSlhPcmRyUStGOTdoOG5rbHNvV0lMazJNRnd2UG9HNHZ1NmhJQXln?=
 =?utf-8?B?aTJEWC80cTM5ZU00OHpNQjcrSGxrZTk2T0xoYy9lRVkzYkZLMTgxaFU4Uk8y?=
 =?utf-8?B?N3JTRXVZTEEwMEJPNS9HMVdrdXBoNEFLVDgrVDIrQnZBaWJTaUg5YUY2SFU5?=
 =?utf-8?B?WDRZR2xZd2REeDV0U01YQjRpYmRjSXducm5rSGlGejRicG9vRW95V1FhUlhC?=
 =?utf-8?B?QWRKaldKeWMvUVpua3JodnNpdmFULzVqQ3pNckFDZ2dqcUx5dEh1QVRDRU1j?=
 =?utf-8?Q?1yb1cJfX+nb+BbQyuCGJWnk4qFhXzhkQl8PcCdCMSjMhG?=
X-MS-Exchange-AntiSpam-MessageData-1: +UQIsXkYjZjOeA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d9e7f6f-acb7-49ee-d692-08df59855deb
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:55:45.2477 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yL/XldqYIXy6tKujrRB+5ljADoFTiD3O4vM56CwfrZKShrECt/jFhDDRmY4EOoDE36I7Q+1mwsXEQH0WVP+FgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7978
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> With the switch to the r000 GSP firmware, load-and-execute GMC events
> replaced the command sequences that the r570 GSP-RM sent for the GSP
> sequencer to run, leaving the sequencer module unused.
>
> Delete the GSP sequencer module along with its firmware wrapper types,
> RPC event variant, and the post_boot HAL hook. Also remove the
> now-unused `SBufferIter::flush_into_kvec`, as we have `flush_into_kvvec`
> which is a better alternative for future similar uses.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> ---

optional nit: Falcon::dma_reset and Falcon::wait_till_halted can be made
private now and it at least makes sense to make dma_reset private imo.
Sorry I missed this on the last revision.
