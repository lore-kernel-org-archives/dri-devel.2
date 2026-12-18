Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845E1606A332
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=bFhWbF0t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEDE110E391;
	Sun, 20 Dec 2026 11:04:06 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023108.outbound.protection.outlook.com [52.101.127.108])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C24E113671
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:41:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ga+szhVEyOypR8dFcTutKn5EzVofyJQ5zw+5e6+Bh/OxjuJXFhnsMdRRpIHsRNLjpJg9KMPYSgoAgkDpZ9cw4QDpys21o0jDKwvPZ4/hx+r/pXvT1LClDoazdC+4i6vHx+vzXfUL0pcA20L88Zx5ODKvIL3gB3lOXL8xpQpw0J+q1dsw45bv7lq+zkil1Rm2+3hYPq78Bo9gIdaHu5vXOmiwEuPFTDRjbL/n/JjOnM412ezNTdQeFyQE4W8Wg5IcdiZWq4QyfhYI6Zh6nBPOfRxIfU1FEo8QNYehvkuaY2LbcBt67quamcUK66993GzwhXu1DXxPXeCgOyFwbrusKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bm9OXERr441yIJupS5vKlB1JTrIp2r0DORZcd1kZn8s=;
 b=mQHrNai25ic3p/piwQzgnjLBMtV0NdU1E3xB462jYUF8O8aGsJbRPmtTfjnnePC36EIAaL0Ns5HwR7xwWA9o3/ydgKAR6BJT/5IYuhFT38aJVlevKpqepBfjOGSWv/nrSBITwIwRwjde4WX9RBp5B70DRJU8jifje3kUJMHmAUxIUU9rL2hPGQGtEml7HzXg04Lok+fablDalv2PlRFftqcthbrXA8PCIAD/1DIWkKDZcKLRvieuKB5D4GzhAy97iy62vOsoMUdFjKDcdloZaa7SmPBX1ru4ipifamVdH0Ko9NIpJtVNdsTirgeldGLqN6r9wqjh/T+yma4k0hInRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bm9OXERr441yIJupS5vKlB1JTrIp2r0DORZcd1kZn8s=;
 b=bFhWbF0tLLFXkiQJi2YpC2e9Hqfn5WOQcxeOw7qM76aDVfcNDbg34siAi/98UIC2Dzojpq7AfNsmzQ66NiNo7hZU5XoCcRvV+q1zMRWJLOu4n/iFqFFdco7ctbeq5B6L4EXUQCFjfDto50Ykmnxj3BIF872/qlhG6dYY07AxNL0UESpPtRvi9U+HNdGoQJtgZHDX1rxxCXtJlJRphdDwKb0J68R818oqjHCU7tjl8JPhdHQFzAC7ka3MHhn2kYQQXcS3u0wekb7LDLu0dHUWzk3PBpNj6MslBPGPhBY19Ojdhc5Q4kFVIqQrnFyIu/GS2Iz/T4c1jFABaF68uyYSIA==
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com (2603:1096:400:426::11)
 by SG2PR03MB6610.apcprd03.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 12:41:11 +0000
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0]) by TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 12:41:10 +0000
Message-ID: <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
Date: Fri, 18 Dec 2026 20:41:05 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] drm/meson: Add RDMA channel support
To: Neil Armstrong <neil.armstrong@linaro.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
From: Ao Xu <ao.xu@amlogic.com>
In-Reply-To: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0060.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::19) To TYZPR03MB7396.apcprd03.prod.outlook.com
 (2603:1096:400:426::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB7396:EE_|SG2PR03MB6610:EE_
X-MS-PublicTrafficType: Email
client-request-id: e7a7eb45-77a1-49f8-b14c-5ac067d06931
request-id: 99d40f32-5da0-4db1-8e91-08df5d0431c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|7416014|42112799006|1800799024|11063799006|56012099006|261009223027099003|6133799003|921020|22082099003|18002099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: RE0R0gzzLFYP+YRrNE92S83VTUGJ/sxUCPffertVZLH/Hb2VQLS1574paUck5BOluXT1/oUJ6sTLyd5wyWohNxxLseqviP+scyhEh2K+2+sDzH9XiOGA5tivCeT5UQwpWm8UTy6/CPL0F5/Ap2Px7cGlW0OfntJeyXMMsN9LiVPEH5l7l+8FFEyzaYWkXP0z+oZoJugqoJ9Y7ygRJRWDiHlPcK+PWFgVtQQdXOSnxAqkeihL/KWPrEYMAU28clIdjsfflbdQn3i1ZiDkLZoLifi2j5ZwV4MvXnWCQmWbq4MQA3hH0e53Nb1WjC9JRPT742ZkSY9pbBPnxnmcIUBnyazeI4ZaDny8lJ98yKnjVHuv9zb3km+SOYrt5aIwpWp/18zcoGyOqbR6HroadebPn2ted3f/6X+5nOS0SpZ0WdxmGrszZNOp+I82KtYaqeP3Q3B8kVVTG1l5kGJUkOfO0PA+EZwahtmzqaoQCiDS/Eh/uAQJ2bxyawa4eVvi+KcFLAigGiY2yXzLYINgQowv+kCMpss9D2QYQt2B+cbXUmIlZpcA5OxxsYb1mg0MWIPj4JBOdbEX4z8J4ofqef+5foyV/R5LoieID26xa+Lulc23G5BGPjizrkQ8gHlRhvb/G6AXESeJ19Nh9y2Ru2wKY6iZuQq99pz2D+wLEPEbtboof0NCzHsPZX9G4voijEy9Ii9CTqKUuGbli8kPMhty/w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(7416014)(42112799006)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(921020)(22082099003)(18002099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y1BxMlhiekhtaXZ2YjRoSnY4OUlNSTZrWWtuY3BBcGtXMnBMWjI3WFl4Z1R2?=
 =?utf-8?B?UGVkTndUTzAzN0NtcnUyTVM1OUR1eUxPbGh0ZzUzdVUrYmdtcEtMQThwcmFm?=
 =?utf-8?B?VERoK2F4cEswMStOZld4cFQyNGdLZ2RwU2ZMMXoyWFAvVE91VkNQcVZETStE?=
 =?utf-8?B?Z1NQZ2l4dzVISGc2dG9tZEQ1NXFaYkIzaC9IUjB4Q2NiYklNUzFrLzNyYlZF?=
 =?utf-8?B?bDBHYmhXRkRNdnVLUGwrOUZSUk9UWDlNM0NINXU1Vmd6RjIyLzVma0ZURjg1?=
 =?utf-8?B?ck05WE1VaVlNcFpIZ0Qrc1hJa0FocmJDMkZmamEwNjl5WENqeDRDb1FCTkt1?=
 =?utf-8?B?MEZQOTZ1UkpsWXhlNy80ZEZQOVdLMzVMRURyUVNnaXNnQnlBVDlQdkdTRlUr?=
 =?utf-8?B?ZWZDUnIyamxpa2lJZHVWS2JianNyMXk4M3kxcDN4b2pnNHA5Tjc2cEdCOTB2?=
 =?utf-8?B?WVJsdU9NL08vcytuaTlCYmJmUTl3cTJnS2duNFRIV0EvSGh1bVo2UGhLTHpm?=
 =?utf-8?B?MHFJTnhWK3phTHRpekEvRzdoazF5NUtPdVh6M2psUnJlMk9uK1JSM01iNW9N?=
 =?utf-8?B?ZmdLYzJVaW9XMk5rSUVSY2xMckl2ZGlRckg2a3d5OTVVMWtxaDJJNzRhbUxn?=
 =?utf-8?B?blpyc21mZWxPUGZlbWhKUFYvcy9Wd3lJTDIwSFdPWVJCRXhpMzBoNDVtUCtR?=
 =?utf-8?B?ZE1VaDhxaFpUOWh1TTJDQmh2VHcyYkY2TmJCL2xaUlNBWnErdmk2MlBYMnhk?=
 =?utf-8?B?dEtTN1dBMndqbXhBOGU5WWV5MjU1eUZSVS92VHd2bGdPYkt6Z3VzaXl3WWpR?=
 =?utf-8?B?S0VsK1FTT2lDNnRsYlJVZWZqY2g4VzJpbWc4TEltUHJCUFhSV09ycjlSQlN0?=
 =?utf-8?B?VW03VC9yVllWNkNEL21QSmVDQXpLMFhrYlNvdUlBSGJHVnhpQjJ0eFVhRHM2?=
 =?utf-8?B?aDFxNVpmd2YxSHJDY0Q0YmRqVnMzUmpwbTJRQkE1c2xabStDQU5HVVdURnhx?=
 =?utf-8?B?azhLdEg3aldYN1ZzaGJvKzUwNVpObVpTdUh2d01pWWo5ZCs3NmRjd0JYdDRw?=
 =?utf-8?B?V3FyM1Axdk9XZkQxWTc1NFJ3c3lGd0xlZnZ1dUNHdXVTTlZRVTMrYmsvQzBV?=
 =?utf-8?B?ZWFabGliaU5qMFBiekU2YWJVSTFYeWt2Wmd6TU9PNFF0MTlqWjZRNVh5Uk41?=
 =?utf-8?B?SG5yMEhZY1owOHNlZkY5cElRVGFxeTdEcHozUzVybmxSZkRmMnJRcnN6RXo5?=
 =?utf-8?B?TXh4RC9EWktnSW1sSFdhUkxqaTRpVmdmVHNqSWNKN1p0Z0pCUW40TmNZY2Ju?=
 =?utf-8?B?ZHBON2ZoakN5dXcwdHNCYm1LRzY4N2k4TVZBMVMrUmxObk9TODVmZmRzSDha?=
 =?utf-8?B?amwvWGFUZEFuV2ZPL2RnL3Q3OEFHeENkT201Yi85M3FuN0E2Rnk3SEpVUGVi?=
 =?utf-8?B?cDJQWEVHOWRlM3JLYVY3Q2F4M1VZQlRhbTN2THR0eVJvaHg5YzlMdFI3amhG?=
 =?utf-8?B?M2dCeDhFek5HLzZIL1VaK29TSTJhaUw3bVhHSDVGc1NUaDA2aDVhdlhNUWZq?=
 =?utf-8?B?K2U0UE1xSUxFTUJkVjhMZnZYVnFMR0xJNnJFT01JWHZUQ1NGVzd6OWJycmpv?=
 =?utf-8?B?dHU3VWtPUmQzcXIxTTNzS3g0ZndTVEs0c3QwOUljYURUWjN3VGgxejhwZGV1?=
 =?utf-8?B?LzVpaVZqdGdCOGRvVG9ieHJ0QzBjNUhNOWpsb2hkam9uclJCV2VCNU9ZZ1Vs?=
 =?utf-8?B?MFNBUzBQZ1dZMTRva2JFcGV6eGFiL01WR0V6aVIrRUo1a0laQ2JlcHZDZHVm?=
 =?utf-8?B?UTFTbTdLOVpLR2J3OW5oQzI0V3pmbEJ4aDV0bW1lajhrZThORWRSb2ZxMVgx?=
 =?utf-8?B?N3BlQm81N2JlbVg1cEJmMXEzWkZQUUpWYmV1RnVZTnlwbUNhS2FYUzRaOG0v?=
 =?utf-8?B?SXVCSXBtTllmZ1poOXI5RXFJRml0dmhWRmdwbHl5UER6ZC9aaXVFMmJ3dEdz?=
 =?utf-8?B?eWVJUVY2Q0ttd1dLYVhucG5QUXJmTzdrZm9NbDNZdzBNRm9hemYyUWtyOER5?=
 =?utf-8?B?UlZiN0pVWFUyQjJJdUVEYmtneXFUbU10L1JqcFhkRlBoUFNvOTJPSkVhdWVm?=
 =?utf-8?B?eVFvYmdhelhoU0ZwUVlIL1hYemh2SS84UFc4RTBISC9QeGlvdDNsYnN4akJL?=
 =?utf-8?B?TW1OeTRZY21yc1RIMk53WVM4U2laL2NkZFJLQ0tGcTNZdmowUTl0aU9sSFF6?=
 =?utf-8?B?b3JGaHFmamVtbzVjNTYzay9lUk5mNVlGbmw4V1JJWC9NZ2prcjJqMG1lcFlC?=
 =?utf-8?B?MzZJU2VROXlFWnpGZTZGblNydUNmdVNRb0xjRnhzbU12TEhQenpWUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99d40f32-5da0-4db1-8e91-08df5d0431c3
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB7396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:41:10.7609 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4Py0NyQ6Keoh4DL7pTp/+P2ri8rxsT8ZB1T4yfEPsiOlP6VlgepBb4wrN7x5PTOeqFr5y2U68GbsvxTRQ9p5KA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR03MB6610
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry, please ignore this patch series. The subsequent RDMA and VPU 
pipeline refactoring will be combined into a single patch series.

在 2026/12/18 16:09, Ao Xu via B4 Relay 写道:
> [ EXTERNAL EMAIL ]
>
> Hi all,
>
> This series adds RDMA (Register DMA) channel management support for the
> Amlogic Meson VPU driver, along with the necessary device tree bindings
> and DTS updates.
>
> The Amlogic VPU embeds a Register DMA engine that can replay register
> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
> is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
> interrupt (SPI 3). The current binding restricts the VPU node to a single
> interrupt, and the driver has no infrastructure to manage RDMA channels.
>
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
> ---
> Ao Xu (5):
>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>        drm/meson: Add RDMA channel management
>        drm/meson: Add RDMA register buffer management
>        drm/meson: Add RDMA channel hardware configuration
>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>
>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>   drivers/gpu/drm/meson/meson_drv.h                  |   2 +
>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>   6 files changed, 652 insertions(+), 4 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-meson-rdma-f12131ce35b1
>
> Best regards,
> --
> Ao Xu <ao.xu@amlogic.com>
>
>
