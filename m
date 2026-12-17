Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2F6606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=MaVmMXJM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E51E910E02B;
	Thu, 17 Dec 2026 06:44:36 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010037.outbound.protection.outlook.com [52.101.69.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F299D10E02B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:44:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KJbb8adT8cCq840CX+riqiE2Iu6hZFNPF/9k7sPTemtMA0wo9RTew5jTv2YW5lST+WoXN5+y3eZvlBQCg7OLzNBwP/RbvN8APhdONpxmEZgX7FIWGptJBHQk6OqJw3ITbKSqG+3cIJZaQR6VOhNq8AmZxhw8rwq3RW1oRGsYiOvuMHswiSGQk6t0WRQvAMiTS6EHqfJa+ScgItq+lSGb1dpf1WDQQxdp/5E+njXgiOPq22kMU1N+TJMXZ6TQehtiMR8H+z/I/eu4ap/zQMUUAPQH/VTWo1uVpVnbkIEQPWptsH+uoomfs4zgH+bxcvlDR2GrhevA7m7bGH7etQuLHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yoI4NEKAphqlQXwP8Cv/6s4c+vB7DfRlYz4AzVmG+78=;
 b=jjOPSXtQsobo8NhqmTxFxIVUp3wvpBm5e54B9gJ2pm+7CdeptTVHk9AMdef7bvazDnm/0MvjEp2KjiITTHb9kwFPQpdQ8UgH6wDYePT1QAaNbATPnoaxCQs6HEntWxhZ6YYaTJuRq5L4hdIZpis70rlLWg6qzj0L9K788D2cHAMnGobdk9/Hu6dz+QMgo5NoT2+3oXmepT5hOes8i3GHzis6N0NAaGOjgYc3g6hmjvpSycx7hOahUl7Rq4hQbT+0SSLeQYWedjPbbg/4XoHvZEzuE6slaCJKtoUqYsiQxMcZDqugOcZxmxgPgpRqz9j429gEo6pVCbBKv6ehGOJl3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yoI4NEKAphqlQXwP8Cv/6s4c+vB7DfRlYz4AzVmG+78=;
 b=MaVmMXJMJ6Lf2g+hJARCade5RjBQarrNkp/vBK2nmXKw/VR0tgxzcIsVANw2D7eDwxVEAZeKRX68pbWDXO+n9cMhrkmQsUBEOVdhN8zYbGOI75nz11Ct7BS7HiI8p82E6B6SMjcWzbFBhzwdVgM90rhRPPo9x1Sr1Jbg0Nh8Jx4lwDB918zX82R9NwQpNNr7hh+YFw+vyzNCTJFf+QZZl8KkHzMoPUXfTKW/XMKgKkN5+lh+p21JyfMQVeOTuim7PztLcoVfKLjuPgkT3Off4gqB+UvsfYLFQew58fbcdUB8e5/19r4TncujSzeCmS8FdRj4gEU33SzxarlLeFejpA==
Received: from PAXPR04MB8350.eurprd04.prod.outlook.com (2603:10a6:102:1ce::6)
 by DBAPR04MB7256.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 06:44:26 +0000
Received: from PAXPR04MB8350.eurprd04.prod.outlook.com
 ([fe80::d055:3f14:4cd9:8c6a]) by PAXPR04MB8350.eurprd04.prod.outlook.com
 ([fe80::d055:3f14:4cd9:8c6a%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 06:44:25 +0000
From: Guangliu Ding <guangliu.ding@nxp.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
CC: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 Xianzhong Li <xianzhong.li@nxp.com>
Subject: RE: [EXT] Re: [PATCH] drm/panthor: Serialize VM operations with MMU
 suspend
Thread-Topic: [EXT] Re: [PATCH] drm/panthor: Serialize VM operations with MMU
 suspend
Thread-Index: AQHdiIr06+xTw1mTQk+pv3W9utJ2NrdWEqUAgAEQLOCAAHdpAIAEPuuA
Date: Thu, 17 Dec 2026 06:44:25 +0000
Message-ID: <PAXPR04MB8350C594A3C98D7B4E0BBB20F35D2@PAXPR04MB8350.eurprd04.prod.outlook.com>
References: <20261210-master-v1-1-64ce344db99b@nxp.com>
 <20261210113316.74cb43b0@fedora-25.home>
 <PAXPR04MB8350178CA666B1F60BC73B24F3532@PAXPR04MB8350.eurprd04.prod.outlook.com>
 <20261211105448.4af81356@fedora-25.home>
In-Reply-To: <20261211105448.4af81356@fedora-25.home>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-14T02:45:02.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: PAXPR04MB8350:EE_|DBAPR04MB7256:EE_
x-ms-publictraffictype: Email
client-request-id: 6d8b39de-d9aa-49ce-b0bc-570edc1f1e8c
request-id: bda99842-d106-4ebe-1cbc-08df5c093127
x-ms-office365-filtering-correlation-id: bda99842-d106-4ebe-1cbc-08df5c093127
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|19092799006|23010399003|376014|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|10067099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006|4143699003|22082099003|18002099003|38070700021;
x-microsoft-antispam-message-info: DlbLO06e81+Kj4SZiGg6OPiAe5Wstjk02QW4WDUKO2YCX3cpgKDRmt0W6H62/4hNVXao7Cc3g/rmVRTPvaHrqPTDnVkpggXfl7T0ElswYYNyWTK7+PNd+gXaW0jt001lWr04qSa72IsZDKJihL4jWmBDJngUE9QmmE9SbNM7xLfjAQhugRM5NbhitOi08dkcjTfwbMVCnQW4XVHtxvpmJPSPxgBHZzYJjBdF0VV+8UcIbOjQdFvjDKlSy47kma3vUWwjeTlxCT6B6sFrPmu0qVPhmn7OsFbm0jjaerFQKEtU7pg+mCgyLitg7uuWiHM8JvLX/m65/o9GlB0xu95agLmSu1KvRHTfvWKziUSGe5T1T7coZuPnzdX1vcANU8wXtG80xVEDOMxbWdS/K10SixeYCmoNAtwqf8tg4QXKkWZDyT7A0f4aqM5X0Ewhu9EDwIgpT02J7m0+hWaPYsHt6hL+EJFuST3NWQZ0Vol/aep8QUZqTCvZz4WLJazOdWhSrZ+GL66PZJKKhdYvN8BDfRfMX0HZ6uK0IjpFJPjVTxFoFr0lOYo01f9yBvE2kvc6WKdcP1YYMkkcADpfUT9FTnL4j42DuCRohSpngWjXnCByvK1ofrb1CyR3dQ2kNCajtAxAVxBipHP162VOFdo+P4/AYrFdoYd7/SuKNHBT2qjfZcbQc5YIVQWp/U2SWwZR6VEx6iGHMn3J6OhDwg1ZEGOucPq7qCJSNgv0gJd4A6M=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(19092799006)(23010399003)(376014)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?JZiNWXQZ7p2Ca+7D9irYIL0SZK4PsSppcarrfaIzhKsVq3GFtMqXKH1oqVzd?=
 =?us-ascii?Q?Qyt6BEwa1auMzd2VWB08rSJYJvEepTKFBcUWX0ubUYJ3wIk2HY3GQOuttXhn?=
 =?us-ascii?Q?1qAQEkrdZAnxmNHn0jPbjHuzYsBUeYXCNDEaIlJAmYb7d3mKPKmVhztU/g/2?=
 =?us-ascii?Q?RQ/5Ew6c+2qEw74aJDhxunWvtVdIXBQ8+CIavVSDc31YipHPVZcgQFoAf4o8?=
 =?us-ascii?Q?1X6Wv7UFh0ibNX9aDppKDE3/HxGTvR5wEvXcZ9yash2mOoBGF32rvzk5nzl5?=
 =?us-ascii?Q?hsB/4Gl0xPcTb8UNkV2e/kEoFzdzlKub1F0NcKgcxuC6fgxQALpvA2zaskni?=
 =?us-ascii?Q?Kn+dr7pcAtF/c+aDvBDuYS7GyIQ4pF9grMK54/57ggWctWOS3WhKBcNvMBCM?=
 =?us-ascii?Q?6PFm1m7le4QPcZmh8FCWYeEU4kCIgCCKhUA7D4gnSYwilzvhEVMlsn1pcqNs?=
 =?us-ascii?Q?E2HXuDLb/XqOcc8CK3FhMIMnk9bSR+2Uu6u/r5NEq+g2nopeB6/IJbOhWmOY?=
 =?us-ascii?Q?7aeYfEp4LATCv6/68xeLm+jLdRkKcR0O1b7mECWxMB/0VCB2LwVbLjiMBSGK?=
 =?us-ascii?Q?X2xhh6KmO7l9+aNy+HCREGEWlWXsyiWJbaB8J2cZO7DCTM+pl7q5T1/UcMUm?=
 =?us-ascii?Q?l1jEIylgMNa+y1S2TaVUl085ZG0oztDJYoVH5KhLTLOmbKl1Thm0vJD3Pz7T?=
 =?us-ascii?Q?F+NjUMoPFBMvExHkin6q2DMGGxy6SKqCOGW9eb4D4QxEOqW5vUOXGSy+zY7/?=
 =?us-ascii?Q?aZNVVJWnvQ+fjSijIAXshHAmwnmIoQ3JIaZaBQn0WkWm3ZgN8NjMpm1LBlwv?=
 =?us-ascii?Q?4uMxjvmYlcth0MQjIHSHSRT8gAK9VGML6gkCLfvmgXMVRrzK3rEdTV025Lg1?=
 =?us-ascii?Q?hcOCFIK6rhc6LzIkH7gIMgYEb2HJ2hb7Fkl3lbMMEcVvCOu+yolZxSg59PVE?=
 =?us-ascii?Q?MsmxSZMWlob1TcYT6+8PrjOIU/upNp0l9rl5HHIARiCPPxm6jLPDtgoJOVHV?=
 =?us-ascii?Q?pWsFfzkMcbWlXZmn+LTg/2mA7DAJNh3hAGksn3OPyn1Q4uc8E5wSlI2ksj7z?=
 =?us-ascii?Q?wLOCLGg/F/lwKqnRTD9O4DftjPx+gNlJsm15xW2rQqxa0+RDgSuenGx+FZxo?=
 =?us-ascii?Q?ViaBKDQqKXDVcBynj1WVDkWoP6Wn49Sttw8GtcybwhXfkphYQjHGdBsI5uRT?=
 =?us-ascii?Q?dBWlCxwgjbyfFHWJoeUoyM5+7QUFvbUbXMr6SsxL+qTYTTUpyDSaSuH/tr6C?=
 =?us-ascii?Q?2iGyJhhn/dr/XUO0jrdyi4jpnwRLGdSBfjJfUBHwW0zhSxZKB9ypH6DKA2K+?=
 =?us-ascii?Q?To4auajOUxqCC+z12M9G3C/U7d887xpE6gUPxZE0nSm8nlIvW5raMdNPpMtK?=
 =?us-ascii?Q?BiUUVUPZVYee67YooknyoJ66M75N9xvI/pY4llebKv7uElQOCFvXVvdv2fZa?=
 =?us-ascii?Q?fE4HHCTseJimBjUKAAT6LPDH2UI8w6eVmuCi1tlunRV3SSqK9mXCz123SlNT?=
 =?us-ascii?Q?nm+Y/r/QQMQuXQx9F11ZMCpuJDauLnDBo1GNrRzLsOXNVIcmhMx1sc5prrts?=
 =?us-ascii?Q?wzWcbYpDF63fZcrg7tdhNerPDBDyoL2+0WkCwdagogdn2Az23s/2DtvQC1tG?=
 =?us-ascii?Q?0IpMputkNtiY2QuBcbiDULFAyVFnJVRpQ2ZFQpU2ni4/6maI7imanP/HpC4v?=
 =?us-ascii?Q?AGdibaTmaABhj1B2uD4pc9NLv4flOyw9oBOkDVnZvptGiUZEQU92lY4l7x35?=
 =?us-ascii?Q?yUb+PNJXlw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8350.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bda99842-d106-4ebe-1cbc-08df5c093127
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 06:44:25.8789 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NnR3pBxYPWBprmyx3oFOvs+I9qv4XtabrI0mMRuhepqWh9OZl6tlVRIhpTp6ggTRQwBhPWaGy4R6gZS+AzKPEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7256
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Boris
Thanks, Boris. I'll investigate further and try to reproduce this with targ=
eted tracing to
identify which path issued the first timed-out flush and why the map hit an=
 existing entry.
I'll hold off on v2 and follow up once I have a clearer sequence of events
so we can discuss whether the extra lock is needed.

> > Hi Boris
> >
> > Attach related log when running vulkan cts on i.MX937-frdm, G310 V2 GPU=
.
> > The CTS log shows a cache flush timeout first, followed by a WARN in
> > __arm_lpae_map() during synchronous VM_BIND and an AS disable failure
> on the runtime suspend worker.
> >
> > [243385.858886] panthor 4d900000.gpu: [drm] *ERROR* Flush caches
> > timeout
>
> I guess the first thing would be to figure out why this flush request fai=
ls when
> a page table update is in progress. AFAICT, the as.slots_lock guarantees =
that
> the VM eviction (as_disable()) and PT range flush
> (vm_unlock_range()) won't happen concurrently. The rest of the PT update
> logic is mostly about modify the PT from the CPU, so, unless I'm missing
> something, there's no reason for it to cause a HW hang.
>
> > [243385.866239] ------------[ cut here ]------------ [243385.870960]
> > WARNING: CPU: 3 PID: 6580 at
> > /usr/src/kernel/drivers/iommu/io-pgtable-arm.c:370
> > __arm_lpae_map+0x4d0/0x520
>
> This tells us that the map request was done on an already mapped region,
> which would point to some sort of corruption (drm_gpuvm internal tree not
> matching the state of the page table?).
>
> > [243385.881746] Modules linked in: overlay wave5 mxc_jpeg_encdec
> wave5_ctrl coda v4l2_jpeg at24 snd_soc_fsl_sai snd_soc_fsl_asrc
> snd_soc_fsl_micfil imx_pcm_dma snd_soc_fsl_utils flexcan can_dev
> snd_soc_audio_graph_card2 polyval_ce rpmsg_ctrl snd_soc_imx_card
> snd_soc_fsl_mqs rpmsg_char snd_soc_dmic panthor moal(O) gpu_sched
> drm_gpuvm drm_exec mlan(O) fuse
> > [243385.912882] CPU: 3 UID: 0 PID: 6580 Comm: deqp-vk Tainted: G
> O        6.18.54-2.2.0-g7ad456843c63 #1 PREEMPT
> > [243385.923738] Tainted: [O]=3DOOT_MODULE [243385.927306] Hardware
> name:
> > NXP i.MX937 FRDM board (DT) [243385.932516] pstate: 60400009 (nZCv
> > daif +PAN -UAO -TCO -DIT -SSBS BTYPE=3D--) [243385.939552] pc :
> > __arm_lpae_map+0x4d0/0x520 [243385.943816] lr :
> > __arm_lpae_map+0x11c/0x520 [243385.948080] sp : ffff80008ba93650
> > [243385.951468] x29: ffff80008ba93660 x28: 0000000000002000 x27:
> > 0000000000002000 [243385.958679] x26: 00000000fffcc000 x25:
> > 0060000000000f44 x24: 0000000000001000 [243385.965577] panthor
> > 4d900000.gpu: [drm] Failed to cleanly suspend MCU [243385.965889] x23:
> > 00000000fffcc000 x22: 0000000000000003 x21: 000000018952a000
> > [243385.972602] ------------[ cut here ]------------ [243385.979609]
> > x20: 0000000000000000 x19: ffff0000e46b6c00 x18: 0000000000000000
> > [243385.979618] x17: 0000000000000000 x16: 0000000000000000 x15:
> > ffff80008ba93950 [243385.979627] x14: ffff0000e46b6c00 x13:
> > 0000000000000cc0 x12: 0000000000010000 [243385.979636] x11:
> > 0000000000000001 x10: 0000000000000001 [243385.984345] panthor
> > 4d900000.gpu: [drm] drm_WARN_ON(panthor_mmu_as_disable(ptdev, i))
> > [243385.991534]  x9 : ffff0000ec1b0e60 [243385.991540] x8 :
> > 0000000000000001 x7 : 0000000000000002 x6 : 0000000000000000
> > [243385.991548] x5 : 0000000000000034 x4 : 0000000000000002 x3 :
> > 0000000000000009
> >
> > [243385.998822] WARNING: CPU: 0 PID: 37954 at
> > /usr/src/kernel/drivers/gpu/drm/panthor/panthor_mmu.c:1782
> > panthor_mmu_suspend+0xa4/0x120 [panthor] [243386.005955] x2 :
> > 00000000000fffcc [243386.200003] ---[ end trace 0000000000000000 ]--
> - [243386.203218]  drm_gpuvm drm_exec mlan(O) fuse
> > [243386.227223] CPU: 0 UID: 0 PID: 37954 Comm: kworker/0:0 Tainted: G
> W  O        6.18.54-2.2.0-g7ad456843c63 #1 PREEMPT
> > [243386.238512] Tainted: [W]=3DWARN, [O]=3DOOT_MODULE
> [243386.242947]
> > Hardware name: NXP i.MX937 FRDM board (DT) [243386.248158]
> Workqueue:
> > pm pm_runtime_work [243386.252255] pstate: 60400009 (nZCv daif
> +PAN
> > -UAO -TCO -DIT -SSBS BTYPE=3D--) [243386.259292] pc :
> > panthor_mmu_suspend+0xa4/0x120 [panthor] [243386.264787] lr :
> > panthor_mmu_suspend+0xa4/0x120 [panthor] [243386.270272] sp :
> > ffff80008c213bf0 [243386.273661] x29: ffff80008c213bf0 x28:
> > 0000000000000000 x27: 0000000000000000 [243386.280880] x26:
> > ffff0001ff033328 x25: 0000000000000008 x24: 00000000000f4240
> > [243386.288100] x23: ffffab14b430a230 x22: ffffab14b4309db8 x21:
> > ffff000085805800 [243386.295310] x20: ffff00008404b800 x19:
> > 0000000000000000 x18: 000000000000000a [243386.302521] x17:
> > 3539333961623830 x16: 3030386666666620 x15: 3a35317820303030
> > [243386.309731] x14: 3030303030303030 x13: 205d383136393739 x12:
> > 2e3538333334325b [243386.316942] x11: 203a353178203030 x10:
> > 3030303030303030 x9 : 3030303030203a36 [243386.324153] x8 :
> > 0000000000000001 x7 : 205d383136393739 x6 : 0000000000000000
> > [243386.331363] x5 : ffff0001ff029408 x4 : 0000000000000001 x3 :
> 0000000000000000 [243386.338574] x2 : 0000000000000000 x1 :
> 0000000000000000 x0 : ffff0000853e11c0 [243386.345785] Call trace:
> > [243386.348308]  panthor_mmu_suspend+0xa4/0x120 [panthor] (P)
> > [243386.353802]  panthor_device_suspend+0x11c/0x154 [panthor]
> > [243386.359288]  pm_generic_runtime_suspend+0x2c/0x44
> > [243386.364071]  __rpm_callback+0x48/0x210 [243386.367905]
> > rpm_callback+0x74/0x80 [243386.371473]  rpm_suspend+0x10c/0x56c
> > [243386.375130]  pm_runtime_work+0xc4/0xc8 [243386.378961]
> > process_one_work+0x150/0x298 [243386.383051]
> > worker_thread+0x180/0x2f4 [243386.386882]  kthread+0x12c/0x204
> > [243386.390193]  ret_from_fork+0x10/0x20 [243386.393851] ---[ end
> > trace 0000000000000000 ]---
>
> Just to be clear, I'm not saying the extra lock is not the right fix, but=
 I'd like to
> better understand what's happening before taking a decision, and those
> backtraces alone don't help much.

NXP Confidential
