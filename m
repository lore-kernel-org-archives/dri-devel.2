Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A246D606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=OLgyzg35
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBBE610E9F9;
	Tue, 22 Dec 2026 08:34:47 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022118.outbound.protection.outlook.com [52.101.126.118])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E463C10F56C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:41:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AL0yMuaVA/Rq8o4Tx+3w6fTIaZzrqLdSeX+n/lXXtZJBPZhHNtHfBHd+IXvftxLd0sEwpQ7JKFMzObHn+fpp3W9VPJMoaBwFRKFpd6QdAArA/xEnTegTwHpxGXhB82mHncgm+SYJHgIe3mHQNkdgsTtFXENPq9IAEIEWObG+Dyt8XkoDmO5FdE3P444gu0AvwTpnamwbph9QWYMCjOkn+cXjNWtC++BNyQpq6Ns/1praIS8cICs7pcggpXkUg4H9HMvmQg4PGu9oi4FA1AmWsHQ+FYCwAaod3L5RYLlvdyyDIXga+EV75w7SPLeK4A7xayAcTWPmXezgOtbiTE7/iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5MaX+CgMuVm2mW9ENpuKWDdbx75xrpxzGoELQFRgbyk=;
 b=Xam0LiK7D9eP4Cmeb/TT4iMDq+d6YFGFyJSuSdxv2zf81Aiv2aMjrDZCs0mxa23s22YSJAgwyHl8o9pzKeo700TmSr2v1WQXa4eHWwMLKd3KGEXshVmCdj9nk6ggDXN5b7rCxvvZDoPUPEoWXpZj1Z/v7I0JF1gFuWCwb1mLZKKdbn+g1wJwoRaQIkVvrwqu02G3RRTUMadXl0T/KQDdJckGDH03cj/U5PaOmsVPfOxg7a0FGN1oLhO+PwA5YvdYh1OIQNILwTUrEVSLfGwhh7pERJ7mhXOw5OkRrzCZNKZnupOzSSlJF9w3Ajts1/E2MtLtyG9rWxFvRFmB5G0iaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5MaX+CgMuVm2mW9ENpuKWDdbx75xrpxzGoELQFRgbyk=;
 b=OLgyzg35QwlsPsA+/+0EdMKs6LPXK9kzh794wkLtnfK0pgQPZldlLFHA9zWfFDjbkBkSnycP+IsPEOaSnE7SnGRymoaby6V3wt+YdxWrPb3T0JW92+fICO5SEYDxiZ7VgPy8tYlYrdpIkKHkHZI4eQ3iX78Ex0D0/KdNzyIu9oidIodWxWfB+ORdC8cnnzF93piI3MTScoQwBWFgM1eyoEUNDHs8Fwa6atH4BRn5LohwBNWMV82vvSydSqSznC5kWaIKuSILR+ephN4eNb0+6ItWQ2gLUln1sGWD/fxG1ykGIa3529V8ZrWE/rOPtr1bR0uK6nBqLBx3lweGO+40zg==
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com (2603:1096:400:426::11)
 by KUYPR03MB9903.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 11:41:48 +0000
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0]) by TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:41:48 +0000
Message-ID: <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
Date: Mon, 21 Dec 2026 19:41:43 +0800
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
 <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
 <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
From: Ao Xu <ao.xu@amlogic.com>
In-Reply-To: <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI1PR02CA0049.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::18) To TYZPR03MB7396.apcprd03.prod.outlook.com
 (2603:1096:400:426::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB7396:EE_|KUYPR03MB9903:EE_
X-MS-PublicTrafficType: Email
client-request-id: baf2ddbb-a3e7-4177-b3c0-5288cc89a18b
request-id: d55fbc61-5605-4b87-a6c4-08df5f576580
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|42112799006|10067099003|6133799003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261022113327099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|921020|56012099006|11063799006|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: k0tDGOWYouiI3QSDCvsELdQFAi3skcetZzjQb7kQRYxey/9MYsU44+Dwq7Bi2yvypeZmmIpYt7PgF/Pn/DWWV9+BeA830G0Ufi3PIoyFOOL01HXIdcfJKZ7E5Rovr4oZOOBKoV/JNHcSJahhoHdqYavFbDx67vH5Fdg9rkmQGxPW9UC9InzMsXPOvanCjFjsdQuu4doTk69nIxK2vRL1Z9J4sbQawyGT/Fb6iVsjqCRfzzSjfBdP//yrfdU1BTzvNtuhAGb95BJe4OZB2OpIJUIEWXYSyxWruuWpgO4dHh4Bl9uLdrRonm5Qv8eLLT2axirfgZ+PiWAJCz9U+TvCLx2nRjm4sH+j6+GKHkeIiiiq7tw4/hL9ORd4b0omLkJCQGzkpawsCR0Byvj50CkUWCvqU8dijoGWLM2csg0aNT7PVH5z1Oazr1CUBkOKHBQJf6Co1IJzCE1/wHZCYWLdbm8lt0iqe35NLHONH78Xe4ByDmJTSrOtdpSD4DfTFH1aW2TwC5DBGTWB7euVbOtk4yCuFkbaBCAQmHlo8NCvs3wKqznyEqisbcZc8dEbXOLLOZSAI8RObwju11kvCqWWmwqXzwWrKpOjBuZE06w0j7Qaxlxx/sKzU6EC4/27kKoSQHVzQhiUqMUxEvLHuu2TB7hnq6Wc75g7psokqr0RsNpcG4Z1UlYZT6/Neewb4M7iUpraJ84jrhaQOEFBz0ES4w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(42112799006)(10067099003)(6133799003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(921020)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFJpTE11bHUyQTRWL0VJdmRyVlM5T1k3TVBCSWwvOU1RR1B2ZG4zTHlFR3Jn?=
 =?utf-8?B?OUdQaDZHOE1EZWRZZlM4SjkvNHF2cElSMjFNYmdKb0ZlNWtXdjU0TFB1OXkx?=
 =?utf-8?B?TTY5WkJtbzVpc29yZWZnYkRkRnFwUC9ET00zTTVMTmFpTldmZVZOZWYyV0Z0?=
 =?utf-8?B?dW1lWC82QWJsdER1RzJ1SnowWHNXem03aVZaSlQvSEtFTUN0cTZ0Q3dDbEVJ?=
 =?utf-8?B?MDNNTk04WTBUNEI4dUFnV1NsaDNyczRCWkN3QW1XNzJEdFZCZm5HZTN1b0dO?=
 =?utf-8?B?SElkWnpSUHY5bWNHcEpuL3dWZTFzVzA3VTZSRzBhSEZZK25QdHRXTEQxOHVT?=
 =?utf-8?B?MTF6ay9VQkVicmUzZzR0akpnWlU4YlN6aXRQTXZjZjQybElFOWdua1M3VzJG?=
 =?utf-8?B?YkQ0dngrODc1QTlOREZZZnRONisyL1hzc3Q0UEk4RnYvRFJFY0xNZzBYNXJ3?=
 =?utf-8?B?VUtuMHBpaWE4WFEyQVRMLzFoNENyeHJsaGRka1FjYitwMGVuY3lhczV6VFE3?=
 =?utf-8?B?dWVQVUdMV2JvbEczd1NHbjNVa1JEd21XWGRhRXAwMU04d2NvRUVFL1BJVmdP?=
 =?utf-8?B?V1B1c2ZGY1F0a0NWTE9GelcwR1FidEJxUExYeUowbGFIR1h6VmV6V0x1U3lh?=
 =?utf-8?B?dXArQVcxWkFUV0hDditYL1hXNTY4QVNMVDNXT09WSElSMVNIQ2lrQVNxUzY3?=
 =?utf-8?B?VXBseklGQTBQRHpXbkFZVWRFVzJ2S09ndTduWUdBZ2ZxckVIdmlPSEVuM0xp?=
 =?utf-8?B?aUZYQTA4eEVvU01kQ1VRbDVDeGRWZ2xPTUJ1enRMM2VFdnVWT0IzSlF4cmcy?=
 =?utf-8?B?OEtrQi9QelkzWlhHcDZqMWNnUWovVHdZaEZhMUNnSnVldnFKTGdOS21ZSTZC?=
 =?utf-8?B?OGZwNDN5R2ZMV1U3emMvaWhkeTl0eHVmNDNzYWRwTnh4eExpWWFiTXhVbUJw?=
 =?utf-8?B?ZUpCMmhvVGYyWFZENkdBbm5BTEZ1MFpqSU8rdnEwK3M2endsVER3d1E4NytS?=
 =?utf-8?B?Y1pWOVA5ek51VGF5OXFVclRRMTdxb05iVkRCeHg2aW0rVVFKdWxsNlZUMmFO?=
 =?utf-8?B?U2FzcXhMaXNWOThwbEZ5dm1UZlVXcVUra00vNUtsL0MrbDh3U0ZlTlVCQnhz?=
 =?utf-8?B?dzN2T2s2bVNLaVpKMkp6cnpmTlVzL2piVElDWU4zM1FHTVBjWm5IdUNpK0Y4?=
 =?utf-8?B?d2tvYXZuWWQ1Y2Z0QzBzclF0eVQ4UUU3NGlOTU1qUU9UeUR3SFlLbmVybHo2?=
 =?utf-8?B?dytCZEVDRUlnRDAwUlZHNjh5b0hlUHVlVE9iRnVOTWhwemdoOFZyMVRFWjdU?=
 =?utf-8?B?RTlkRmV2Qm10ekRUem9Ub3RTWi9UMEtKQUVZL0J4WVJlVCsyZHZkYWRPYmk1?=
 =?utf-8?B?UG5aRVlsbmNTT2lXbHZvdlNaNFRkRGwxUEtjdjN1b214V2xnTFRta1QyZDNp?=
 =?utf-8?B?SXlPRElMMzR2UnA3dGJIQUpoTnVMUUx0U0VmN2MyUitIQ0xUblRSMm8vVnlw?=
 =?utf-8?B?SHVaR09oQ01aWVk2TzY2elBXQUY2WCs0dGp2amhwUEc0TmNIYXV2dXAweUlJ?=
 =?utf-8?B?Rko5SS9Objl2cDhyQzIxYmRnVVI4dWV4SHBYek9CaWpjbll6cDRCeFJpS1dm?=
 =?utf-8?B?WWsxMnJGclVHWEd4Ui93dFk4SmlIejR1QkV2NkxtQkFYT2oyaE55Ky8rYkx5?=
 =?utf-8?B?MDVJbEpxOGZpb0ZWMlNzeUY0UGpVRUQxTnkyY2t5akoyZndNUm9rOHZPZ2hz?=
 =?utf-8?B?RCs3MmxYNWxMaFBIRTJaYmt6QmtFQ0xYWVZtVmkxUURsYlJjdGd4TVlmWVht?=
 =?utf-8?B?WXZpaGtMR0p0SEdoNGJEYjNaeE5YSG5qdjRPd2JwUlNnTStiR0N6cVc5U014?=
 =?utf-8?B?czk4TU9tcjlHd01xWm16ekdVK3ZrSzQvS1o1dldMWEw4WGNpZC9FS2JrZCtT?=
 =?utf-8?B?WklnSWxsTGVsQ0NoN21NSDdCSUtvZGxleXVEamhlclMxcU1hYkdaelJxTzAx?=
 =?utf-8?B?NWw4SURQLzBweDk2SWVudXk3ektzaDVVTXQrSHIwWGxlRUdyWFN5cjRvclgr?=
 =?utf-8?B?bEpHN201cDRzaUNDZGI2U1pramtuOEQveWNQbkxmZS9mSUNGcnQxajYrWmZ2?=
 =?utf-8?B?YkpneW16bHE3clVXL1V0TGlGYmFyZmRqcEZMSnZZenFLTWFXbXdMcDdzV2gx?=
 =?utf-8?B?TGlOZUVFRmxWaWJwaWZaREtiU3ErclFsY2ZCaExVRHNDbFpRSXRqMENKTDFT?=
 =?utf-8?B?VlU5VXMrbUhSRGpTQTNqM0wzVjVpU1daNUJKZXFBalcyRlptSlJLejBSd2c5?=
 =?utf-8?B?dFpqMmY1cUdoWXA2YUR1S3dnVytMeFE1L09tNXIvMDZ4Ty9YcGpUQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d55fbc61-5605-4b87-a6c4-08df5f576580
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB7396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:41:48.1523 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bHami3/dTInAWHcy+FQgUcT1czjkjGhz5JJK0dND6Ppoluw/GcRiu9IAmhd6RduVRetV8J8fjerLb5uMkRvGzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB9903
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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

Hi Neil,

Thanks for your review.

The motivation for this RDMA refactoring is not limited to Mali AFBC.

On newer Amlogic SoCs, some RDMA control register bits have changed. 
Also, different VPU modules may need to use different RDMA channels, so 
I introduced RDMA channel management to accommodate these hardware 
differences.

In addition to Mali AFBC, other blocks in the OSD and video pipelines 
will also use the new RDMA interface for register writes.

Looking ahead, VDIN may be implemented using the V4L2 framework and will 
likely need RDMA support as well.

Given that RDMA may be shared by both DRM and V4L2 drivers, I'm 
wondering whether it would make sense to move the RDMA implementation 
outside the DRM directory, similar to the existing Meson Canvas driver.

I'd appreciate your thoughts on this approach.


在 2026/12/18 22:10, Neil Armstrong 写道:
> [ EXTERNAL EMAIL ]
>
> Hi,
>
> On 12/18/26 13:41, Ao Xu wrote:
>> Sorry, please ignore this patch series. The subsequent RDMA and VPU 
>> pipeline refactoring will be combined into a single patch series.
>
> I did a quick review, and why the current RDMA code is completely 
> ignored.
>
> Please take in account the current RDAM code using channel1 to write 
> the OSD
> afbc on on G12s with the Mali AFBC IP block.
>
> So if you introduce an extended RDMA support, which is great, also 
> move the
> current use to use the new RDMA implementation.
>
> Neil
>
>>
>> 在 2026/12/18 16:09, Ao Xu via B4 Relay 写道:
>>> [ EXTERNAL EMAIL ]
>>>
>>> Hi all,
>>>
>>> This series adds RDMA (Register DMA) channel management support for the
>>> Amlogic Meson VPU driver, along with the necessary device tree bindings
>>> and DTS updates.
>>>
>>> The Amlogic VPU embeds a Register DMA engine that can replay register
>>> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion 
>>> interrupt
>>> is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
>>> interrupt (SPI 3). The current binding restricts the VPU node to a 
>>> single
>>> interrupt, and the driver has no infrastructure to manage RDMA 
>>> channels.
>>>
>>> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
>>> ---
>>> Ao Xu (5):
>>>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>>>        drm/meson: Add RDMA channel management
>>>        drm/meson: Add RDMA register buffer management
>>>        drm/meson: Add RDMA channel hardware configuration
>>>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>>>
>>>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>>>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>>>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>>>   drivers/gpu/drm/meson/meson_drv.h                  |   2 +
>>>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 
>>> +++++++++++++++++++++
>>>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>>>   6 files changed, 652 insertions(+), 4 deletions(-)
>>> ---
>>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>>> change-id: 20261218-meson-rdma-f12131ce35b1
>>>
>>> Best regards,
>>> -- 
>>> Ao Xu <ao.xu@amlogic.com>
>>>
>>>
>
