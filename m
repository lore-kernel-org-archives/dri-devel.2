Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AC7606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SzwCIgeY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E7B110F9C9;
	Tue,  1 Dec 2026 15:08:55 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010007.outbound.protection.outlook.com [52.101.46.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2715410F9C9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:08:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jhUHHDubu3DzU1NlHEQwK0h1jXsBdGtIdVrzmrygQL7xmloU2P34gUtsFcrqdGA2HnOFM+eULCjPIN1MgezBWqx2tcEFEhmanHoxwvEuwcvmiyZ3auitJF21pj86ZdpJcRPE/JVHAlJ6mvyNZb5mK7AscAJd2tv8mwUgQe10nyaYgGghmJ14NCSRJbi83fkmAt/dVQFUHsWyL7/+hs1qt3Vcgd0GifAk+jxlPTps/tJygHEAcSczOpUvESO6VvzNNFYG/Vw3ybWYBTM4TlVj9dkug6iGQhvmL6TCsFXhsfaLQ0O9z/dPB+KD3QJdD8tteBaHOwEB1wxdoP/PkZ9AQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vF/BNIpFa/GHvhmNJfPx2uWOEmK8aoipcZ6Beou6iE0=;
 b=MLW49sD0EdNsGdqfbA7LmtIsP7qdUPjQXrfYOEwFCide2EKuemlraXnlTNfOGrnjx3sabjj9r6LWYLwHtCMZbv0pkQFIF2F87gDuSJlw6qrMpiZpTKW1VQx0x71ncU0xt3WHa8mJd2CqID8kwVBM65YemmCiFiKmF2lGEdLZsuQbVu7/DSsaq6i2f34+IxLglq6p5Zcx50BEWmc6x+cGBWHUo9U5KO4yIqk7wJsspdcw9QAUJdtHXhoctUKNTrMLBibx8m2xtQWnzH2+bECeQzVNh9SOrpSTidliw57gEetD82gZKJzZ4aCrXZ1mf9rz+WfhmvJZiaHjY0U/e8RF9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vF/BNIpFa/GHvhmNJfPx2uWOEmK8aoipcZ6Beou6iE0=;
 b=SzwCIgeYzaJDjqNRsPOHRizs7Pr6oVsUKnf+gC0iw3uiUYr6ZeHlcQ+1wNyqce2jY86Cw+5C3+bMesTNRXE8IXfYtNyD7/o8R26Wcp1pbZBAWt4qrhIcPYdk6hJ+nPZgxDTLKHfZz0DVRwZ5YTNOVkqTrdDCZZLkoJ7/OBjoYk5yGrjbw/swz5XirRTcpFNOPs8WO59cYuXHAGJwPjHiR4bRbCY5g8DLXpWMmjiaL1BAwCxWGrbu4aSsXv79Ri073IxTEZgT+AZbpjSy0xmIzV2Zrwe4xeXB3uvJr6tsAVL8wxiRmvR/OpQqceIB33xdPnGXJtB5dkpz4YTD7hmwnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MW4PR12MB6897.namprd12.prod.outlook.com (2603:10b6:303:20a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:08:40 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 15:08:40 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
To: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, Onur Özkan <work@onurozkan.dev>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Bjorn Helgaas <bhelgaas@google.com>, Krzysztof Wilczyński <kwilczynski@kernel.org>, Alistair Popple <apopple@nvidia.com>, Alexandre Courbot <acourbot@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-pci@vger.kernel.org
In-Reply-To: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
Subject: Re: [PATCH v3 0/3] gpu: nova-core: gsp: fix the PCI location sent to
 GSP-RM
Message-Id: <179613770172.2146220.9155801498862613853.b4-ty@b4>
Date: Wed, 02 Dec 2026 00:08:21 +0900
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TYZPR06CA0002.apcprd06.prod.outlook.com
 (2603:1096:405:19d::15) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MW4PR12MB6897:EE_
X-MS-Office365-Filtering-Correlation-Id: 41fafe52-ae96-4693-96aa-08df4fbcfb4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|7416014|23010399003|366016|1800799024|921020|56012099006|11063799006|10067099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info: HDRXefeKREr1x6LZx1LKJulDScTQHLm2zW3EWdGjqm9sqPPY9e16RDOiKbGoD8eU4Fh+395aubrhExqrdFTijJBfV/1M+eq8IPLmMeyRPZa7YNv6ViiPZaRtNdpFAUm8iX6r/OQS2RiS1PXC5fs+XhPjidbLPTpk3HkZ/nFiAMca+R/9q0cgvEt2qK1K1ID5+tC9888HGnkR1Yb+wSwnwc9c7tKJ5ndFcPm1kuqzP5Qz0st0FyX7+eXnK60BtMe1KQkLiJlXpk0kMMonfPEkKx5wrv97OnZOs4HqNJKtBDlbA3Hhy3+y/nM9HxgbChow4Ucb6ee4GwAWzTsZ/BG+o05DkP+aOYNwDm6ANsH45OSXjZMDw1lzXWYntltDC4TwUCgM6lZl9i80GsxtLcDCpaF0rgJ0DJSHyihioJzCkbFd9e0Om37daPs+JKwfG2MZs8mTTK7po9b054d7nU0Yz++37xq3bYJ0IW9ZkLcMsl7GIt1EpjwIVLqIEkuWMzwEJmDaJaldfF0vZZUmR0LGO4/ZTcwVhKSzAVLfgJLcJZrf24CWTh/z7t9HG1p6wauiZQcc5VHt0VgXpCk9zjPpeH5PyCrvn/eA6+2fSqCMdNfRTtdsZzxtKp2cn29qB82uUYG3axlza+cKb43j8oRsr2RTDLRcX/dmcDxzM0DA0/kILXUpSXIWg5lSbpl2cmZdRD9nk0oVewUbTDqpXNuTGA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(7416014)(23010399003)(366016)(1800799024)(921020)(56012099006)(11063799006)(10067099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(18002099003)(22082099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eU53bThLaU5oUm5vYzVodDV0amJmMXh1ZCttQkJVM3VpaTlSMndubGVmZGt1?=
 =?utf-8?B?c25RbWg1anp1WUwxenU4SDJjWmhnelpOcGFwTjVuM0hPVlpDaWF2dFlweSs5?=
 =?utf-8?B?ZTZhWCsybXV1bTZZZzZUWi8yZytSQmd2OEp4WlpPRENMMlhvOWlTdWVoTDN6?=
 =?utf-8?B?L0NQdkxsd1ZsNHI0NnZTZU1vWnJ5Q2tPTDMwdks0RWpjUzNlLzJiaDlBVXlG?=
 =?utf-8?B?Vm8xWWhXdUNyMDhaVzVFb1RlN3hPYUtqU2d1ejA1SDNuYlRNSkpFZUhJeU5p?=
 =?utf-8?B?bVJUcmlMaThxWEhyamc5UHBCR3MwSmduYXdPN2NKMzBaVDAzRldwRkEvcTda?=
 =?utf-8?B?Rzh1eHgwM3pZMDlYbmxDb016OWhYUkJidnBMUy9QcVZvRncrUWt6ekJqVkU5?=
 =?utf-8?B?VlBMTU5PWXRxakdObk5tc2JkMU11NnQ3ZHhpODU4SE12S0F3YUxtaHJJRXRH?=
 =?utf-8?B?a3FmSC96dmlSZURIKzNyYzNYdWVidjRYRStlODlWVmhocXhOcGI1eTBiUzFR?=
 =?utf-8?B?amhqZkFKbm9vZDl3L0FxYmhGWVRBWlowUWNObEVHMTBmcVdYckE4WFh5d3hh?=
 =?utf-8?B?QVpHZ2xBU3VUeG1ISERlK3IyL3ZaakwrQlBHdXNheU56QVpKa1p0NzFidnd1?=
 =?utf-8?B?aVhDUGFucTBwUXc3MFhaVllwbHBJNjIzenl1d25Oa3RyekFzRzJ5d0VTK2Rz?=
 =?utf-8?B?a2dqaS9QY2VJOVRFNVlvWnMybUNCNVZRMTY1TkhWcFRubXNBRG9DdnZBWUhp?=
 =?utf-8?B?NkZHRUhuTmJ2WkpGWUhSK3d3VTdwT2I0NEEzUmVXcThQZ0VxWmRNUm1jRlVa?=
 =?utf-8?B?SDVNWFU2STBDNWdyTllUOHpSbFJ5UGE0T3FIWFpmTEVVNjhPQnpZaEFLeTJa?=
 =?utf-8?B?bEhKTGNtRFczVURxa1R5L2lUVzZkMmZuWFdHRzlIeUNadnZCTkxlcjNRb1k0?=
 =?utf-8?B?S2M5dU8vNDF0dUZmcURvSG5xS2tRM1AxZ2JwVXp5Wm43OXVkS3k4UHNHVTVB?=
 =?utf-8?B?UFE4N0ZvQmgyRDdWOXJwWkpBZjlCUXMyM2JXc1ZJWkdhWHZOSEFxblUyYVhQ?=
 =?utf-8?B?QTNxY1NXYlV1WHBNUFVvVGpIMnBFSUdyYnJ2ZmoySDNaS1pHczJZRWtnM3Fu?=
 =?utf-8?B?L2ZZQUtOUzFtVGd3TlVIYUg5MkwwNU1SSk9rVXZHUmhqMmhlajI0STZ4K3dT?=
 =?utf-8?B?MlV1WWpRR2ZsbGpabW53RTc0UzJkaTN4ejhCUktBUlZVRUNickNEYzNRK1kr?=
 =?utf-8?B?OFRPRXBPYXVFRHJzbEhZRXF3ejM4OVVPRnZLa1pmQUUzOEdUVjBndCtONUtO?=
 =?utf-8?B?MFJReldkdThlZ2FPTElIMFpHQ3ZMYlp0QzIrSGw2bDJqN21YeGErNkVTU3hh?=
 =?utf-8?B?UU9Mek9RcXBKS3NPcjVLQXBCR1FYZWdsOVFESnplSWNSZm9Sb0k5T2tEdWV6?=
 =?utf-8?B?M1J5TTRodzladk91Q0R6NDFwaUx3V3JZRG1DWUpNU0hoQlRlZUJsS3c1NEFK?=
 =?utf-8?B?b05wUWhYbENmTElKaHhXUk50RDJVK2hoaGVLSTByb1BJRjVoZTZ0ajZmTU1W?=
 =?utf-8?B?N1N1Z0daZzgrSGNDK3E2UThkcUZzWXhUcnVidWJOYzJjd2VrUVZSaXpxdWN1?=
 =?utf-8?B?Q05MUjY4Q1RNUVlVR0I2bnNpUWxMTnE5a1R2L1paYVNqUStGTWdrM2ZNTHhj?=
 =?utf-8?B?eFRpclV4TTcrR3JNczNCanczUVNFOStidmFxcXhjdWQ3cndqZ2s1OHYyc1Fk?=
 =?utf-8?B?czlIZ3JuRHl2c3pRT0lWWUxhd1FNRkRYaGJkNVhnYlVNQmRWbzNuMFpyZ2FQ?=
 =?utf-8?B?QXBWT3RPdzBpOTU0UDFOSkFzQjk1cWpPZTZicGZhOStia0RqaUZtc0Y3c1A0?=
 =?utf-8?B?ZGhaay9pTWM0QXBHd3dnZ3hoR1p1T1c0M0ozWURHRDd1OXZhVWgrZW5aY1Jq?=
 =?utf-8?B?T3FYaDFvdW5QMnplc044Y3RPQitWQ2xtc3FVS0xZWmNURkxuSlAvbHBXTDE5?=
 =?utf-8?B?NktFTW5adE1lVERNWUFiWVJOUE9EcmhFdUtHQVc5RGdDV0EzeUZPMkpBWFdk?=
 =?utf-8?B?d0V5dUd5SThQR0tZUzMvT3dtc2FNOHMzV0ZvN0pzdFRUVDdjLzk2RGxQZ2RN?=
 =?utf-8?B?c0RuY1NxNXpSSnNDZ3hqeU1XZVBWVFI0SUVqSGhvRGdvNVFoRk96dDJYUGdz?=
 =?utf-8?B?SndJa2MzRUdmMjlhbi9DOENHUWRkSFdKclEvR0JxMkFJckZ3Y3ZIejk3NUkz?=
 =?utf-8?B?WHBPbGxxbWMyYlR3MmdLaGwwQU9EQTlnYjllMjZZUkg3WDRvSUJ6cDBkdTVk?=
 =?utf-8?B?RDRoMW9HeS9qQ2lIeXdXUWVvdUVaajJ3WmdBZkdid2F3VHRnM094UWEzbGto?=
 =?utf-8?Q?XPzeOVJmA7iNNbBGXS25mA97RSbOWrDfV/trs0ic4IxPX?=
X-MS-Exchange-AntiSpam-MessageData-1: JuVyjRdZrPNGPA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41fafe52-ae96-4693-96aa-08df4fbcfb4d
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:08:40.0339 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CCMuU3sOR72Xll/2XpgoqH3VpWlkBtC2Z6tBgCDscdktFRIFqm2Q2JGMiq1Kr4dwRZONCVioGfn7BTg5M4oTUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6897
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 16:16:18 +0900, Alexandre Courbot wrote:
> nova-core sends the PCI device ID of the GPU (bus, device, function)
> where GSP-RM expects the layout built by OpenRM's
> gpuEncodeDomainBusDevice() (domain, bus, device). Both only match for a
> GPU at device 0, function 0 of domain 0. Patch 3 fixes this.
> 
> Doing so requires extracting the bus and device numbers from the value
> returned by `pci::Device::dev_id`. Rather than doing this in the driver
> (and in every other driver that needs that information), patch 2 adds a
> `Bdf` bitfield to the PCI abstractions and makes `dev_id` return it.
> 
> [...]

Applied to drm-rust-next, thanks!

[1/3] rust: bitfield: add missing doccomments for associated constants
      commit: d2abe8631d272ae5661613a4defe03fdc7317a6c
[2/3] rust: pci: return a bitfield type for dev_id
      commit: 76f1a24fac86482088d1d7d9e18e0951729e0466
[3/3] gpu: nova-core: gsp: send the PCI domain, bus and device to GSP-RM
      commit: c9a623455da336120f2aa54176e81e42c19c6020
