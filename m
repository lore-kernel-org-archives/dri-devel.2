Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2D4606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qZAi4Gxu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAAEA10E1E7;
	Wed,  2 Dec 2026 05:26:53 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98E4A8911A;
 Wed,  2 Dec 2026 05:26:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DMZkXOSCJ+fOQynjIn0fxkiEDs6x4BEtAQ2IUvwi4y82A4Uv3hzdD4gKL6IhZKVpQhn2XUjyrAoLSEkn03ToPoXbmUvEhOjGnDj4FlkPg8BK+FVtXijSDYhX/oXIZBxFfokeKzM1jWl7qK3f/6Z+OJ2MOgu1XeqnsCX1HsjXX/hW/F1cWnZYIlRJgAZukTdQnteGFIkLO0Hh7No0Jyi353cRzsUIcqoPi5MvXQisGY0c4g2VoCci1+Ss/I2uKSQ9N2uJO/263t1vDMWNhWSOrxMvkHzsKeEUD99XeE06pMVA5cmfNEB3uJYynz1/UuUSlME7vz7iAMNmEEZjJmK9tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XrauhfzblxIRZuzCcwfzlflGSwqQqmfVkW8MHffnH5k=;
 b=wgAX2SFxgDbrD/doOdbWnXriTjt4D0LTw1pGnMhcjO8utdjCqDZT1TGs1gXHwwqcQyhCk/3Ja/4c3//btn4kTCZFEuHFaj5n9wXufktrGYET/ZBJUs7cgGPucC4AH31UA/27zFoTxtxkN/7+IStBmNMRiyHHzjLeqEH7nMidkeM76gijNwznDfiWqV/kDrkGEADOW3ErMz0ZFDEfLsPE1/BooAhp4vt5ieLuXUkK5b842DxiZsS+WSZGVrnU2USxFCSf+tPL3hsDCDfSekW02Wgi+LrclxaU8qOLFoMaqyw+NxNZbBOKU8mpDW/tNnzv3VO0acQ5ARz2idRIQqc5ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XrauhfzblxIRZuzCcwfzlflGSwqQqmfVkW8MHffnH5k=;
 b=qZAi4GxuLFauR9LxtJSYxQ+c++3FPJWLX3pBxarui+ioUoeXclMo1TkiZRYc+UkgQJVct2R4xYE/Mm4mkoCBk7CfclYyck8d7JHcI7LxVBjRK6s59yHaPtRaBL2WnystRPY19AQdCfYmcAH4jyLWrjl3OKBr/hnOqCbdEdQXRi0s51SL0eJ0tiSOM4tvJXieAG+FsTclQkQhp9L6f2CDWuJM5mqZbSQQQkmdlkSMBxlQw97zQsxOVlJegsGV+Sg3ErLYDQpI1Xdg8aBMCMJucsxqV3zE/eP+iow6DaTsZb85wwNd0WuX4LPI1vd9GgxQYH5QiVYR29o+SiIQ7dwdvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:26:43 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:26:43 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Subject: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
Date: Wed, 02 Dec 2026 14:24:18 +0900
Message-Id: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2OS4rDMBBEr2K0HoH1l3yVIYtWqzvRQOyJZZuBk
 LtHSWb5oOpV3UWjtVIT03AXKx211WXuoL4GgReYzyRr6Sz0qL3So5Lzsh8EuzwfSmUZC4VYOFp
 MSfTO70pc/96+79OH255/CLeX5D+x0m3vQ9snJjI0krhcr3WbhuwhMRiLZFUMmH0qBl2MYHNmR
 qOQXMmR3yrY8NL/TYM3akyAgXA0XjsMzAXYAiXOxKCVgwAuKXF6PJ4MUmrc8wAAAA==
X-Change-ID: 20261201-nouveau-gv11b-8de78df84c99
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>, 
 Thierry Reding <treding@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYCPR01CA0197.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::10) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 9caf78b3-36ae-4dad-8582-08df5034d978
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|6133799003|261009223327099003|261009221227099003|261009221727099003|261009223027099003|261009220027099003|261021121427099003|261022105027099003|56012099006|261026140227099003|11063799006|261021123027099003|261026121527099003|261022075727099003|261028144727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: cDsCPkQ9RPPD4eHaYf8HflB/hr4tkLDJcMhaNHIoWgiISEFDsNa35AXFzzv89cb5aEEJU4Bnmkbvlpjb7nseimR3zCmVcHKMONSX+44BDO4eHBd7e8zjLP+xA+d4glqMtkoyoqMziHsLHQyvl2k9Ql8NFfrqD2YZzTq2RqUl6Eq0OKAyzkoBema9El1LXbQdWUwQ7Aue3iiOjRzfCh94tHIUMZbVC2I/49wS7zqpyeTNXZVA8xgH5c0EQGNyKk6LXO3p3zkU/vJuiz76hjvOgF0iZJ8E4LiGwHhQRGx78mtcKgqnyrR4vzLYIF9qvvgdJRCdPun4YKOJgfnIVM0MinsX7oQQ37p6HJyvEnMKNOvJY47CPoOaBDKYXGwox46Zo/PqYMb2mLWv1Z824McaJE/15nSGmDB7ZEV1AN5Kp4IbFQdUDGF9r38Flf9Tk72UiJnp0uJUzrLDtK70nfJRM5VWT4DVgSUcU+GR7ZV9VCIQL0rNKw5QgONb3sb6lm422HFN5m8XtjKj7DLs0PtjfY4wKKndKbvXWtnFmypjI/5DUtt1rPk3KgNWl9RFB/d6NUsMYJy84PUF/AggVFhgVPT8+zxJyTtzANdF1aX7o3IdYJfuqhcveCs/duf7uBDWIx1PAIIoooRBOQgzoj+u0R75UrphN74PYInsBYv1QG8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(6133799003)(261009223327099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009220027099003)(261021121427099003)(261022105027099003)(56012099006)(261026140227099003)(11063799006)(261021123027099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZXZvcXVkczlCS1JGajlQSmhDL2YrekRsVk0zOG8venY4M2pRclBQSXFtUVlr?=
 =?utf-8?B?a1lWT013YmpIdU9JY2lrTWpXN2t0NjdqM0hVMVZxWU5qcGV5TGNkVktzQmU4?=
 =?utf-8?B?NHMvS0ROdVBHWHlvK2tNSlpHbFJOZzBQeWc1cGpvWUN6cEtwSllTL0RmY0Vy?=
 =?utf-8?B?Vnh0YnlHbkJ0MFFPTVRBdkhmV3BxSTNOMHk2c0dQUG1DcXplUUE2c1JiYUl1?=
 =?utf-8?B?YXM4RW5BOWl2ZzlOZEcxOTE5VFIwejV3ZmxZSUxGVTkwUk1TU1dNQ2VXYXVY?=
 =?utf-8?B?eFpxTEJNd2dlb2w0OFlHSE5JOGlJTC96aE5jZGZEQnZpMjlxSDdaUkpBaS96?=
 =?utf-8?B?Mi83Qzk3K1h5MG92dVFMUTZxcnBuQlJJSXA2Zkg4NkVlTklHU0VrY1NsM3ZF?=
 =?utf-8?B?dkFhRGlJdUVjZFdXWFF6d2toREw1bllvTmhHY1RhU3plaGhiaEs0bmxpSHJJ?=
 =?utf-8?B?by9ReWpNeDdFNVZKRmRzK1lwSDNhL1c3NUxmak5lOTJCdGZYNTJudCtuVHpL?=
 =?utf-8?B?cXRZWDBWd3M4UGMwdGZrb0FjaWFzL282WHZERWFLNTJKNEFiTGZXZW1XcHF4?=
 =?utf-8?B?UmhjbTd2Tit1T0RGN1VBNlNGNE5mM2NnVkp0clo2MEthWXEzb1B3UlBVcjJv?=
 =?utf-8?B?SER1TFZVMVluUWZTVTZXdjBJZEN0UzFjTm5CelE2aS9MOXZaZnFzMktCOTN0?=
 =?utf-8?B?L2t5Y1FZOE9Pblc1cXFMREx1clJkTU5YWnByelg2QWlQTEJsOE1XTU9SMzZS?=
 =?utf-8?B?emdlL2xjUGsvYndzbEtFVkR5WE1ldmdxaTBpV3ZPTEViSlU3WXRVbUNoOEEy?=
 =?utf-8?B?Q3pNZ0JSNmIyTjJBenF4RjFwMFJ0NHJObmJIVEIveEFxR2lFUUVQaFNPYkVN?=
 =?utf-8?B?SkhyeWhERTYyMGV4NEFLYnZOR3BnZXZkNUFZN0pXb2VsbmREeXYwVVg5akor?=
 =?utf-8?B?d2M2WEZmOWkwaVlNQ21zYUw1RWpoS2x6dFAzbFhuVURKQjRiNEJtOHlEVEJx?=
 =?utf-8?B?SzZ5THpjZFEwNnU4ZFdWSHE2bWJVR29RQ2UvcnZFRkZweGJwK1NFd3NwVTRs?=
 =?utf-8?B?cEpuSDYwQlplTFUvTncwSXRSdngzVVUvalVHZGNKRmNmdUJRU1JpOHJmRWpi?=
 =?utf-8?B?VlFFZElDanl5d2xDNDhwSFNZWG54c09ROGhGNU05VDFzVytKNVhhSVRyYm05?=
 =?utf-8?B?bVVrcHZ3VGNMbEZSY2QwRkVrN28vbnpRdkoxei8vNjVxaUxlWXJEWmJQV1RC?=
 =?utf-8?B?NkY1SUgwV094OUNDSHV1TGRDVUJoemdtUHQ4UCtBWDZxNTFCSTBnbk0rVisv?=
 =?utf-8?B?WGpOa2IyVVVnOEl0Q3JoTlhJamlUR0RXRXp6SzFkbG1ZVFlhc2VXSmR1ODFy?=
 =?utf-8?B?bk4yV3pDZ29GdS9VQWF3YytMSEpvVDVzakJFdWVKeXVVUkIxbkVTNmp2RUhW?=
 =?utf-8?B?aXZUWVZXbTNpYm51eFdvY0lSSzUvVUx5alViSnl2L3RvNW5CT1VuZTYyTzNv?=
 =?utf-8?B?RHU5M01EeXBoa0JidVYxakhrN1VtcDFpY0VUWEZRc0Q2L0l0Ylp6RXRocmp6?=
 =?utf-8?B?Y3Q2cTVWcGhvZEpqSVlEYWl4TXE1Z1RtM0lhRUV5VFdjZmw3L0REWktUTzJH?=
 =?utf-8?B?OUM0YlNxMnE5VFZKNFR3Y1hiT0xSWXBXZTh5bHNiV0wrUVlMcDlHRjhYcDZW?=
 =?utf-8?B?UWFGQlpHcXB5WjAyQ2J2dVErNHgxd0EzaDY3cDgxZVdKRFpRMWFxZGprdFBO?=
 =?utf-8?B?SkIxaTRRYzJsM2dOaWFiSkt0UUN6dndWRFJPcG1CK0JBRHJ2T3laK3h0ekZ3?=
 =?utf-8?B?cnJaVEJjWUlEdVVvZ2RrTFEwYjNreWIwU3M4VUJaa3luWVVmWTNhU0VRRFJt?=
 =?utf-8?B?UFJNam55WitIcjVhempmVjBjNCtNYVFzU2dlcDZ3NHdGL0I4dUNKTi95NlRD?=
 =?utf-8?B?bU81ekFhZUZCeGdnY0ZjQVAwdzBKWUlSZmNwRmJpSzNvSHkzTWkyaVpuWm1y?=
 =?utf-8?B?YnZaTDVTaENjbnVaaE5iYVhubWpxbGo3WjZ0cklzRnh3ek8zdUVlVFRsbFJr?=
 =?utf-8?B?UyttVERBa2xyK3RXTk82UHVqRjBUZHEwWjBJUUJscGV1R3U1bEFxbWswc3N2?=
 =?utf-8?B?aGFDbFg1RXVXcS9xanFZTW9sdm5ZMy91RzhUM2RINkJzUmJTN3c0cWUybkYz?=
 =?utf-8?B?c2ZkRm93U2R3UUREQ2d5ODllVVhvZHBJR3lPeUMyRVI1ZFhRcnlwK2hyTFFl?=
 =?utf-8?B?amY4RHhYK2grV1lybnczZTQ2M2lidlJLYlAvci9zT2tjd2JaSGhMWFR6M1lo?=
 =?utf-8?B?b3Y0Q3FISGlGTEZVVUVZM0VSRmdvdHhmcys4M29aZVYxZDB4UFk5TnIzNVI5?=
 =?utf-8?Q?Ujcs/kSN4Q8ROZ1Bg14P5fwpWl4ZchU8SxLKKfoauWtLY?=
X-MS-Exchange-AntiSpam-MessageData-1: rs+1U2a/9RYZ+w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9caf78b3-36ae-4dad-8582-08df5034d978
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:26:42.9891 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qt6ES70qa7I4TWTCub6AEE08vAFLZNsEfPOy3ZDA+rGiTLizLsFlgWSOPr1Orx0yLjHG0jTw8KIiiEfPoW8vKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN3PR12MB9595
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello all,

This series adds support for the GV11B GPU on the Tegra194 SoC.

- Patches 1-2 fix GV100 fault decoding.
- Patches 3-5 address programming of non-VRAM aperture IDs.
- Patches 6-10 update CPU coherency setup and allow use of coherent
  memory for USERD.
- Patches 11-13 are related to GV11B having no CPU-visible BAR2.  
- Patch 14 adds the GV11B chipset and MMU configuration and lets the
  Tegra suspend and resume callbacks skip devfreq on GV11B.
- Patches 15-17 boot the ACR loader and PMU firmware, and have the
  FECS/GPCCS/GR setup.
- Patches 18-19 complete the Tegra platform configuration for GV11B.

Tested on Jetson AGX Xavier with vkcube.

The series has a runtime dependency on Sasha Levin's Nouveau fuse-clock
patch (6/6):

  https://lore.kernel.org/r/20261016160700.3831336-7-sashal@kernel.org/

For now firmware is available at

  https://gitlab.com/cyndis/linux-firmware/-/commit/d8f2e44ba9ab4902eaf50adcaee5f0716bb08c5f

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
Mikko Perttunen (17):
      drm/nouveau/fault: Mask off instance aperture bits in GV100 fault-buffer entries
      drm/nouveau: Add helpers for getting memory target's aperture
      drm/nouveau: Supply aperture to FECS context methods
      drm/nouveau/mmu: Set cpu_coherent flag at runtime for Tegra
      drm/nouveau/instmem: Use the coherent aperture for DMA-coherent Tegra allocations
      drm/nouveau: Use coherent firmware mappings on coherent Tegra devices
      drm/nouveau/fifo: Allow coherent host pages for USERD
      drm/nouveau: Allocate Volta USERD in host memory on VRAM-less GPUs
      drm/nouveau/bar: Add a GPU-only BAR2 address space for GV11B
      drm/nouveau/fifo: Map Volta copy-engine method buffers in GPU-only BAR2
      drm/nouveau/fault: Support physical addresses for GV100 fault buffers
      drm/nouveau: Add GV11B chipset/MMU/devfreq configuration data
      drm/nouveau: Add ACR loader and PMU firmware boot on GV11B
      drm/nouveau/gr: Wait for FECS watchdog timeout init completion
      drm/nouveau: Add GR firmware and context support for GV11B
      drm/nouveau/tegra: Separate DMA mask width from the IOMMU address bit
      drm/nouveau/tegra: Add device tree compatible for GV11B

Thierry Reding (2):
      drm/nouveau/fault: Widen engine field
      drm/nouveau: Program aperture field where necessary

 drivers/gpu/drm/nouveau/include/nvkm/core/device.h |   2 +-
 drivers/gpu/drm/nouveau/include/nvkm/core/memory.h |   6 +
 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/engine/gr.h   |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h  |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h  |   1 +
 .../gpu/drm/nouveau/include/nvkm/subdev/fault.h    |   2 +-
 drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h  |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/pmu.h  |   1 +
 drivers/gpu/drm/nouveau/nouveau_chan.c             |   4 +-
 drivers/gpu/drm/nouveau/nouveau_platform.c         |  11 ++
 drivers/gpu/drm/nouveau/nvkm/core/firmware.c       |   4 +-
 drivers/gpu/drm/nouveau/nvkm/core/memory.c         |  25 +++
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c  |  28 +++-
 drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c   |   2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c |  11 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c    |   4 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h    |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c   |   8 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c   |  15 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c   |  28 +++-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/Kbuild      |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.c  |   5 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.h  |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgv100.c  |   2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c     |  15 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.h     |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c     | 113 +++++++++++++
 drivers/gpu/drm/nouveau/nvkm/falcon/gm200.c        |  11 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/Kbuild     |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c    |  11 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c    |  71 ++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/priv.h     |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c    |  15 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.h    |   2 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm107.c    |   2 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm20b.c    |  28 ++++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h     |   1 +
 .../drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c    |  12 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/base.c   |   1 -
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c  |  19 ++-
 .../gpu/drm/nouveau/nvkm/subdev/instmem/gk20a.c    |  17 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c     |   3 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/gv100.c    |  17 ++
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/mem.c      |  63 +++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c |  35 +---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmnv50.c  |  42 ++---
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/Kbuild     |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gm20b.c    |   6 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gp10b.c    |   3 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c    | 185 +++++++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/priv.h     |   5 +
 52 files changed, 726 insertions(+), 121 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261201-nouveau-gv11b-8de78df84c99
prerequisite-patch-id: 63109ac7ec03625c7ffdaf4ae9fbefa215a7a591

