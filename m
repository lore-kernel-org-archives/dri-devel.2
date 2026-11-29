Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBDA606A325
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 02:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MuAyZsom
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AF2C10E2C2;
	Sun, 29 Nov 2026 02:56:04 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3365D10E0B8
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:55:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ciyi6q2kKQyM2qvxQyQW79En0fagnCZjeNXHT6hs/ISlLK1qPBBtDp4tS3ZhO5LSz+RUaM0QCg4DbQPlEoLZan5aOdd2ZVFJ/AO81jLOXFDJLgtZhaOa/QctQuHiPkA29usFA7kdbGr/HRsBxvLEcVpRgYYm/xiMNuo/hKI25eGsTdfbYh0jagiNBhT/7HXHwbf7reolGmbT0ub2XifWZ0YRcsKwV9bRjPwEU0LEhta/AXI72NP1uTqJ8p58pQNGnF/J+cucRsDSKWLD84iaMWhJE6t7zCtRvA9IkIHfLoXgCOMPzH2LrDoVdkiIZuzXgUzQ8X+hzZsFQeG+9R9B8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2bLfQfeQSx7TY8KmnV42/1ixFZlOsG9oKu8hkOxPZwk=;
 b=FuVgEWmPAXLvR712bJuwl2cvzr8ffmtf+zdSM+mxDAdKhqsYyno4XVMja4IrN0fqEYXeiWSQz2o/lqryhWOPqVkpJZ9SlFSeeUDLUzMiLnN7o2sX6XwH1G8/2TMJAsUqJLjzVfbdFlxFZQR/FjI2uR+GgC3+j71z/vSCmS/4NwqcV1EHlnMbvXXQbNDN9XHL/xCEYWbh7RKjOgQqVsvN74aYJYv3YRl/g35UPiJcMPbI/UXtWo2q3cODkHUzWku8YmU4Tta11sRYLF+p51tToKGvHL6nnP+VmXc6F56SrBeWVgjt3K1NxbKMngadVTDY5TFywQxKstbRL2C2W8dB0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2bLfQfeQSx7TY8KmnV42/1ixFZlOsG9oKu8hkOxPZwk=;
 b=MuAyZsomvbhR9FYCUHFdbgEugqxAgZce+/zha/ajmqIuxI4JFm296ga3NlW0Lcuc1KHsqZRvdGQNVYQzooHVEjWGm3X9CClfU6NAkAH9e7KG9HHqugeKvScrGGnJ5Lf+y47h0Rxyltw9D9/QKB34vNNoSDzYHHCCi/LoNZV2BpM8vxhNknTvknVwNr1Vjrg6lUu+Y2+IbYLaC434HZnTX3sZVTC2k8xd2M32yzDFHNjDrToHaPOngRN62PIqlrHxf64Nlhkebfr1qoZnCNztFzZyXo0uhDJ3VkEjlCd4V56DTRlKcS+yLeqdFsnMFMpca8AGYsu1d6dZq3KHnDLJIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA1PR12MB7221.namprd12.prod.outlook.com (2603:10b6:806:2bd::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Sun, 29 Nov 2026 02:55:54 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 02:55:53 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Subject: [PATCH v2 0/6] gpu: nova-core: merge `load` and `boot` for falcons
Date: Sun, 29 Nov 2026 11:55:44 +0900
Message-Id: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WOy27CMBREfyW667qKHcdxsuI/EAs/ruFSEbe2C
 VQo/14T2HQ50syZ84CMiTDD1Dwg4UKZ4lyD+GjAncx8REa+ZhCtUJyLntkYC0t4i+lLsM4q7LU
 JajAIdfKdMNB9w+0Pr5yv9oyuPBnvRsKfa/0prxpYk5G5eLlQmRpjg1WytaIbJArlUYeguZdau
 270WvTS277TCE/6iXKJ6XdzX/gGe2uq/5oLZy0bR8O9U25wTu7mhTyZz3oLh3Vd/wB0kWSrBwE
 AAA==
X-Change-ID: 20261125-boot-rework2-3b6e58af67ae
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY4P286CA0080.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::12) To IA1PR12MB6411.namprd12.prod.outlook.com
 (2603:10b6:208:388::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA1PR12MB7221:EE_
X-MS-Office365-Filtering-Correlation-Id: 407853ef-349a-401d-8ac6-08df4dc4480a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|10070799003|1800799024|18002099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022115727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: FGGaQkLLxk9Vg/pKmRHF19+522k5xGaECq1v6Hc/NWKNuDxUiaiuN9lq6OWoqGwjx0QBR9/fZg9zS4Pip+Tb0yGHNt85XoVU4eNlhKuYxHBE2ZE9lV9xwJea6eWbTtnnBFx9bJ+8VUQktqhH2YlSV0lIcripwhfdqI2cbg6+WrZVWeFPYV4JGSXQnLti/S2gqFb0ZP+5OCoXoKryIH7tM1zvSiOEwq2M8uH6y3Er+p0yIrO55IYHQnxLd3p3jcGGZjUKLdHGXzvvdMLOgn3OyHJQGnICYtvjhjww97p69AopXyF46IEK3uLeonPlVLvhbhxjvxKg4tiF1TWwFKKoY7a6d6XJCslZv5tbQ+qqhRjn5pWRY+VPYP8BnBwnHALFWvu13l41KmS2d8xYOuAW+uBysUnsB1LijxXw6/gp6HyaUrTnnMy2qDrOySLCrtTXWBX5quM4EMpZA3qy19teHs1y8SkWIB9lSZOw8rUwp4yUT7cDRasJKT4SmGJSYPFHYwHxoIB5pC4rJpvt/ttDGoF4CQz9/jbGz6jGxzVp1CjpsnMdm8cvJ9XBhgNdGSyGcSdexjHYf+ezL9L11lGyRh/+NIBoPS14mOWZ59q9pBUW6vjegRifIBzfhnE3X/02eUd50AikfDq7YYmuy2LZF26NZ2ECtEwHdj0m0VBbNA4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(18002099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFdqWjhQRHpTNjh6Y1krRVR5eEtNazBwa2R2S0NwZ01yZlhhczdjcEk2SW5Y?=
 =?utf-8?B?M0RxdWtKNzlnOFJnd1M1dUhnUUx4THJDdDVRMkVyMkovNjNTZnJwUm9neXRR?=
 =?utf-8?B?d1FsSVZpaU8vV1JFQm9FKythdk10anNTdzR0TE9HYUxWaUhPVytiaElqRG1l?=
 =?utf-8?B?UjJadm9JZXdmUlMxTDBHRGNjRTlqKzRIZWd2cERTRUJOMnpRWGRCVFJ2b3I2?=
 =?utf-8?B?UTB4T3RGWjcvOEtmTytrSVE2ZzRHR2xQZG03Zm5qZHZFTUZQN0hUWC9BVmNq?=
 =?utf-8?B?TnB4L0ZUMzJBQXBSQi9QZHRkL1NxaGR5Ynk2eW5UODZNOEZCd244dVJxVkVm?=
 =?utf-8?B?Nno4OVlvdmlCYjF0S0RXOVg2Y0I1TTRnL2h6anN0eGY1Ri9wS0V2QmNhbU1j?=
 =?utf-8?B?QWpZYVE1TVNFTkdhdmE3M2VXa3R0NnRBaFBNYjN0bHo5UCtPUGhDUUpjQ2Ft?=
 =?utf-8?B?ZlNLYVFHRENvZmpFR1RSSXRJYUY5SnpEcUUyV2J5WDh6R0k0ZDlJT2xzYkRq?=
 =?utf-8?B?M1oyVmNwZWJ1TnFFZWF6YXRWSlBjNjgydFRFYjN0TjlqaUJocUs2alBLS0hn?=
 =?utf-8?B?UFdZZ1pYSDNnbTVqNnovRDBxL0NLOVFFdGNEVld6eVNmK2tWY1FzM210Y2ty?=
 =?utf-8?B?eVFZWlpWTHltWDc5ZGsvTFpoZzZSZ0lSdWFmbUdEQ2ZGamlha1VWOU1PdDNM?=
 =?utf-8?B?UXZtalRYUk1hY3MrYzE2N2NHWTVRTkt1UGVKN1JWVmV4cjhuUTBnUkxXVUJE?=
 =?utf-8?B?MEtSMGNVYXB3NjFFN2ZnUzd5dTlrdElSaTlNblVwalBYNFZnMmtRMXl3T0Fk?=
 =?utf-8?B?aTV6YVlVUEhhYlpoY1cvQmN4aUNZSXBENk53bVNYNVJUTElEVkNVekM5MjRy?=
 =?utf-8?B?bjBTcXVLdk90VFZBYS9XYSt2R1pYSnJhVnZaN3lKZ214RWpqVkc1WkhQMWxa?=
 =?utf-8?B?MzVCZlg2bk1tM0dZekkwcUJaUm9VUGZJdElRWS9VSDJtZk9la2ZoR3llNXd2?=
 =?utf-8?B?djdpaDRBb1RZakh4cm5MN0FwQk5OWGdNUWVDNlRxejMydzQ1elZNaHZ3T3gz?=
 =?utf-8?B?NXplMld6T3FRaGZrY2xVSkpXVmRWSkEvZ2JuUUluSHoxVW5YTWJPNkRERC9P?=
 =?utf-8?B?UWd0NktOZTF3emUzMU1Dd1ZuRXhFYjMzNFlVbEhiZWdsalI5a2t3MnZ0NlAx?=
 =?utf-8?B?TTJIaEJ4dEx3TlVQSlU3N1U5ZzVYNlJRLzFzOW15NXQvaTFiMXFWdDdnTFcz?=
 =?utf-8?B?U0U4STFZU3cyejFucDRpVWJwbTJhdlovY2RYc3BvNkptcUdaUXduR05NQ05S?=
 =?utf-8?B?bGl2dCsreE54OG5ZelVsSUxIL2RyckZoVHVEZFlxMGoxN01yY2Zkd2JMK0M4?=
 =?utf-8?B?KzhQUWN1ck8wMVN6c0hKemVMajRoUU9zRFVydm5BUHpDVU16YnR5bGFoTkJz?=
 =?utf-8?B?Q2xJcmxDS3FtZWYwUCtGNzVLeGp2REN1eURQb09SbHh5MlIra0pnNktLQXRX?=
 =?utf-8?B?d0pvWEhMUldYeGU4RHdSaEZYQ3RVdUFCc0xrTTc0OXFNWVplSVlYblhxeVg0?=
 =?utf-8?B?YmtsWEsrVUVWeGpiMCt0c3BSakUxK2ZLOFM4L1Nsc1EyMC9qaDFORXR5d0dp?=
 =?utf-8?B?N2Z3SnRLT21ZM0dwVEJyQ041UHFiV1BORk5mbDVxK2N4SWtFbFNsMDF1S0tU?=
 =?utf-8?B?WUNLNzlHNlZ4a0RZVWhBSS9qR081OTF2R3QwMzhZeHM0NDRDT0VNSjk4b1Iy?=
 =?utf-8?B?SXVEbDNmTURIZEZCSldOM2F2ZmVMTHlsRGcyUnhZYkZmbGsvYlYyV1FLTEJ5?=
 =?utf-8?B?T1orZ2hjaGlUbnhFQzk4a3hZK1I4RHFRbGpTMklSRFZWWTQ4VGZaak1TVmtW?=
 =?utf-8?B?elo2emVzNEdHZ1kyL3N4eVRwWEQ5VlZZNVhLSU9RNUhMQjZnazhTS3dKYmdp?=
 =?utf-8?B?aVJpYStTTzNSalFvTCtZVHlFTVordnErQlFUMmJMRVBCaVAvUmJMd1VsMEd0?=
 =?utf-8?B?QWtsUTdlbXlGblNmTXRmOHl3Vlk3SlNSOGtJSWx0WEtaZjFVOHVZQ2Z6MFVm?=
 =?utf-8?B?RFpXWjF6SGFGeXRVeXYxeGFQUzZyaCtZaE80ZXdpc0Y2YlU5OHdUR3NIVjBI?=
 =?utf-8?B?T0ZxTTRxa2pYNWU2VFdRRS84R0x1d29XVnRiQmlqanZHNGFyby9CeElsVFBx?=
 =?utf-8?B?Vkl5NE93YkdxRXpNeGNDUkRzeTg1OTkyWFh1K2tlbS9TM2FVQlJyV09yL3lK?=
 =?utf-8?B?QzhIWHM0UFM1ZG1LY0NIbXZGRWd5QmF1eHgwZmNyWFpzTmhVTjNIL2Y2OFhv?=
 =?utf-8?B?bmNPeWYwNXNpbjRiZU9wcFVzQWxrR3RhVzRXVVd3dnlHQkRmQnZSdzZYdlBU?=
 =?utf-8?Q?fSjdE872VjWbwxvNTNwzdNOdQtpmKaFLpTYLbAzsmzAFg?=
X-MS-Exchange-AntiSpam-MessageData-1: 2PeX31fUCpw83w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 407853ef-349a-401d-8ac6-08df4dc4480a
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB6411.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 02:55:53.6000 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lCQhP4XeWv95ahclz26Z7t9+O+pGGRkreVxsCGHudRuxFCQg47rVAuCecj+PPXGN+r3jmysLUgncDMuhGi1uLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7221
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, loading the firmware and booting it is split into two
separate steps. Load is always called in combination with boot. Rewrite
the process to basically look like:

falcon.boot(<the firmware you want>, ...)

Additionally, add a segment source for firmware already in the
framebuffer (this is for HS binaries).

This simplifies running HS binaries in the r000 load+exec boot process
[1], because they can be treated as falcon firmware binaries directly,
without having to call into the guts of the boot process code + make fns
like `dma_wr` public.

This is not a pure refactor, with this `dma_load` uses two `Coherent`s
(one for imem, one for dmem) instead of one. The extra `Coherent` is a
consequence of splitting the storage vs transfer method more
orthogonally. I don't think it's consequential but jfyi.

Tested boot on TU104, GA104, AD106 and GB205.

This is based on drm-rust-next.

[1]: https://lore.kernel.org/20261120044704.165223-1-jhubbard@nvidia.com

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
Changes in v2:
- Drop the patches that were applied to drm-rust-next
- Rebase on drm-rust-next
- Remove `FalconDmaLoadTarget` instead of renaming it to `FalconLoadTarget`
- Fix the framebuffer `base` doc and link `MEM_BLOCK_ALIGNMENT` in
  patch #4 (Alex)
- Link to v1: https://patch.msgid.link/20261126-boot-rework2-v1-0-99a1dc6c7cc4@nvidia.com

---
Eliot Courtney (6):
      gpu: nova-core: falcon: program BROM and BOOTVEC in `boot`
      gpu: nova-core: use correct offset for imem in `BooterFirmware`
      gpu: nova-core: remove some dependencies on FalconDmaLoadTarget
      gpu: nova-core: falcon: separate staging data for DMA from its location
      gpu: nova-core: falcon: add `FalconImage` for `FalconFirmware` trait
      gpu: nova-core: falcon: load the firmware image in Falcon::boot

 drivers/gpu/nova-core/falcon.rs                    | 425 ++++++++-------------
 drivers/gpu/nova-core/firmware.rs                  |  74 +---
 drivers/gpu/nova-core/firmware/booter.rs           | 120 +++---
 drivers/gpu/nova-core/firmware/fwsec.rs            |  57 +--
 drivers/gpu/nova-core/firmware/fwsec/bootloader.rs |  49 +--
 drivers/gpu/nova-core/firmware/gen_bootloader.rs   | 103 +++--
 drivers/gpu/nova-core/gsp/hal/tu102.rs             |   9 +-
 7 files changed, 344 insertions(+), 493 deletions(-)
---
base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
change-id: 20261125-boot-rework2-3b6e58af67ae

Best regards,
--  
Eliot Courtney <ecourtney@nvidia.com>

