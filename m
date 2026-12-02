Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47532606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pVm5/tAd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3AA710F7CC;
	Wed,  2 Dec 2026 05:28:16 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCA5010F921;
 Wed,  2 Dec 2026 05:28:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sBqE5G9JIuPQ3fQHGIFzG28Md7HPQ7L3rKJr6cq0+MbGw/+ost8Kq7jSckJlOE55X1U8PCoSJKlarT1ts/O/J+kFK9NadXbzVFyQume7bWXmeNNyoEZ6DhfQKqJjGCVduS/iOBQx9V6jX2W04fmKzlsafkpKiWeJaNsQFOshWFQRjvI7WjKbkv4ilSFBXlpZNPFRhzA50qvq5G36Kjq/PUbcWYfNG6iyqlZazuETJTiJK1UJ4UsMmu/jgA27vcqmk1Vp7zKnmdBSocXGzgXo3OHvCeaG9S+2RCBEWKJePFyVvs20xf/84Dr6wsQvx9CukUupGEytmdurODpCW83v3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rzz2nK1vsQ5fYI7QrhdqfJDhq8zlDYS0Nyjeky0lKDo=;
 b=hWOQFoiBcO04RDdcvLZ57SmQuOYh8XyTX+yWyXzsKx5Dz9qt/ViT1O6XAbUTdGEA7AVvhqF4FuYVCqa0kGMl6Uye9hNKoaSCQ2gkW4AxTw4UZVbwHjM5Vqk9vSNUUa/wyTV7XixEV/3BuP4kJRq2Q9sHAZnvUoA2pVtsEVMbgDnTv8nWmZdUs9tpGGPDw1gfGleXVqLjQWercTEL01RaSDkEhh0uu1MqgUAsKlwPEuJM5k9MIplLC6aflAjpChfSW0DLzLA2HyzmxVjmjX6GgM06cPysAbAOJRmkN4mpv382N7fjA628WIfortL8wlVAtEhxYbzq0tPVsHoB7zr/Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rzz2nK1vsQ5fYI7QrhdqfJDhq8zlDYS0Nyjeky0lKDo=;
 b=pVm5/tAdBVQwWW7wqPHQmO+5VZr2jMk+MUq37HmQ38k8Bo5GOsyRfofQD7dHHfyNfaBsDYfOiGWuL+76fx3Q1/gomy8RBCSMU7pNNqGh2F4RZjMQpd96gWsH7DxWIjyRdSyvYIMzTUQmkp73uPpgsn42jGxqoswT/iUU6gnk2w9Mtvw04KfqzyNUJ1XQATM+VzQWRgZN94A1XVCag9dSNYZiQo1KBvSk2zfmxHggJ729LcqhbxpM59wyz/arOPwlJ5hueZujjTHHQOOTY6xxs1GAKDJ2JWI4dec4NWs5kjgC7/d7cZGq3B/Bbkp0yckPrPXE/6QeUHlxv4bwZVD84g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM4PR12MB5819.namprd12.prod.outlook.com (2603:10b6:8:63::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:27:53 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:53 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:37 +0900
Subject: [PATCH 19/19] drm/nouveau/tegra: Add device tree compatible for GV11B
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-19-758af3553ef6@nvidia.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TY4PR01CA0050.jpnprd01.prod.outlook.com
 (2603:1096:405:372::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM4PR12MB5819:EE_
X-MS-Office365-Filtering-Correlation-Id: 99ae233f-05a6-419a-5db9-08df50350334
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|10070799003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: ylfuEriNwGQJ46Jv3Zn8TfZyW8GO/dvpquYiln6Gl1KgG6sqUTig/Y9QEl2RTHHDOTuove49LIPMdLnp+ALcgnLaiDqrsVk+EL0z5z6Gu76RrX2t5q5MBtjkZVQfHqeSA/LIQTNqxZLGmkq/EHMrWxDdRp80JDnhCEUAy4GsAyTmPeIbIfHzoyIbltXZT5rjnLTghkO0JFYmpcTsGhShAZD0yrr8id9z0tzS5kpuYdEaEN2qxpq3naYg8Cn2Kr94/3kS5wyacumUjJ3hPzd+GhxR4k6/wBKGixiLSFO1+fdTXC7UqR7hEBmmX7lFNpy1VvrT1FD83HLP8erUhZAANW5OIh2RTXBT3LsBYQ2jXpNU/BkQZme94iylddRMhTmIYyhp73D8Le9lE4REET48mlAhGGg3kVp8A+g+WnsfEtgHit4SRGl50qk6Le7OE6FjzkrDWaosnyBZgCWYLoq2QKn0uac7tqsH3TRNkGkHgBZsejySqCRKta9hguY6b4M5Bmzo7Nbyh616yX3MqontgM+YfM4WpKajfn2ilspaw6lWzSPYRGI523IUvhmH0IjbA8qiuMbFEdxCAGQDKqY73gM0DOPDd5S2xG28CLharkr7G4XEJtS/AVyuuoEKZMdsz60U3KFWr1fkTPV/SPbHutB80p5IDDP51gfoaXwCz4Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Mkd5b25uQjNPbW52WnlkOXdvU1JyZTNkakVRRW44VnNaakhQRWFoR3kwK1pV?=
 =?utf-8?B?R21JenBjOStGR3RJMFZoSHljeHEwQkhGVFVSZFpFM1FrWFV4dDFVZ3UweHNG?=
 =?utf-8?B?WGt4OEZlT3lWV2JIN1kvMmJKcVkvSUJBWW8xN2ovSVFwR3lCclQvTlM4MkF0?=
 =?utf-8?B?cXlSUldCc3dmUnJidzNJcFg0REpITXpQN0RXSld4a0Q1TGZnT3RrZFppR09o?=
 =?utf-8?B?TWtqK09NQjRsZWo4VG00K3F3czB0UDcwdVJBazFrTFVSblN5dm9Ycndxa3Vv?=
 =?utf-8?B?c3dZUDJ5MU5sN2xNYXNJeG1ycEFiUlJHR2liaTltVytsWVhJWjZzeDdDdjd2?=
 =?utf-8?B?Zy9XMXNXZXpwWi91aXphMVZaai9GUXlrbGpzRE5ZUWs2K2x3d2dGQ255aXNv?=
 =?utf-8?B?b29oT0tTNnhib3dmQTlBYkltam8xMS9Yb29uK1FOMVVTTWh3YWVISFQ0Qm1v?=
 =?utf-8?B?T2RlUVJoazJ6Z2oxRWdvK1ZOYjBEZzNQdXdIVVdORTRObGZkY1c2b2dERFoz?=
 =?utf-8?B?dG5pNVV3YnVDbXhuS1dPMkN2N3piZThFSWMyNTNXOWdlZTNhQ1pzbFF5N2Vn?=
 =?utf-8?B?Zk9nSmw1NG11bXhOQ09wS3BobFl6akdZakRNZGIrSXR2YXlqamVuSXdwOTNz?=
 =?utf-8?B?T0JDVHZSNHJhSEFxZWRUUFVENVY3VlFTN2xwdGtnNEdGcHIrdmJtRit6QWZU?=
 =?utf-8?B?SGdQcUp5ekszSWRNTlVNSHJsNVgremllelM4U2s2bDQ0TllleXFaK3I4Sjd1?=
 =?utf-8?B?dnVQRHFWME5rNHUwQWZMTGY4aG9qcG9RZFltanBpeGJ5cnUxQ1pVNFNkc051?=
 =?utf-8?B?b2laTFFMU3lGRmtheWhITCtCZ0N1eTVSQUw4amhwZTlIVzZIbmxibTZSdTcx?=
 =?utf-8?B?ZmgvcG9TZXV5T1hXSThUdE5BdTRsaHptT0t2YS9oY0FPM3lqZ2p1R2lzejQw?=
 =?utf-8?B?R2ZhVHIyNFFHWXFWN1ZleGZCRi9ydENmR0ZLcXZBV0tlTXIxTTR5di8xTmNv?=
 =?utf-8?B?M3J3c0NRU2tvMVZUbDkrQlBndHREUnFmQTBxTWM4RUNnWGY0WFpuVDgvWnZX?=
 =?utf-8?B?Y1RUZlB0dXAyWkpMMDVuK01QL3BTdU5VSytySHZnTE9XSllITWYwTkQ2aHFk?=
 =?utf-8?B?UlJnelhxbkFoek5OV2swTDlzZjNtckV1RG9nN3JKUUxFbVVET1FSZDFFaU5h?=
 =?utf-8?B?MC9RRVk3NzFTbEJDWFNoNjFMZ0Roa0FPN3NSenRmRUJBN1lrRFl4N3lCZ2Fk?=
 =?utf-8?B?TXZnd05uYnpmQjBibCtMbCswMXFTdEtEZEJtZFZ1TkpvZjJYZkdrTHVIZ2hz?=
 =?utf-8?B?b3JidmMwSWs5OGF5aXEzanA3VTE3SWhXQ3AzQURmdnl5bnF6c2l4Tk5ROHVk?=
 =?utf-8?B?UElIczJNd1RHcCtZUDVVV0phRC94RzY5aTBpMDg5cmpBVldmSWFTUTV5QUR4?=
 =?utf-8?B?VkJCcjcyM1hDemY4R3BEL1NVSGlBdmoyeWVBZTRTUS9QWGVwRmNmamluelNr?=
 =?utf-8?B?OWNlSVcwWnlJUng3MGdtR3FEaE8xVjBhYWUrU0JBOGtUZWRxREh2cFVKTEJW?=
 =?utf-8?B?YzlIUnVrdXJuWHNuU2VvWHFuV29OOThnNS9oTTdJOUZnYlNQbUJZTE9lbjd5?=
 =?utf-8?B?L1FjSG9LbmIvZWdRVTRaVHNlSzJpWXNtODMzYjlPNW9leVVMb2UvMzJzTW5k?=
 =?utf-8?B?Q1pTV2pGM1AvVFVvakFuQ2wvbFdLdmtabG96OGZDdlJhT09nRHNnVTEvSXVr?=
 =?utf-8?B?akwvZkVTSERjaENIUmRTOTBQbmxWblR2bFo5d213SnZSazBXNVhKR25XZ0la?=
 =?utf-8?B?ZkJlWG04Mkk4eGFMLzB6OGxkd2kwU1R2Wko3ZmcwNFlDMStaMXN4M2FwM2Ni?=
 =?utf-8?B?WGdzODl1WFJiUllFSkRFU3FkL3JCOUxacWtuWnArM0NOK093QnIwSmplWnJj?=
 =?utf-8?B?dzBWb0RjenoreHdwb1F2VDJJeHRyT2VOQjBwSHVUcEx6NFN4YkhxbEhEeXEw?=
 =?utf-8?B?bzBIQUc5Z1UweU5CTVA0MHJuUWhXVHZjYUt5VENDNEVkTE5MeStLeG5vTFZh?=
 =?utf-8?B?MWk3NitDanJtZmxQQjJIdGh3WmVjYkpxTFdJUUpTZTgwQjJyQkhXbGVSRVdw?=
 =?utf-8?B?ZTFhOThDQndHbEVpRVJzT2UvRUIweE9MTUIrd2k1TGZSWnRNRHQzTHRITWJS?=
 =?utf-8?B?a0xxOTZtMG5mWk04TkkzWUlUTzVyRXVscjNIS0xIaEV0aXVuckhienZUcGJ4?=
 =?utf-8?B?aXZFYS9LMHM3WlBkQk9jV2tYSXRXaWJYWmdTdWZIRklHL3VUMVQ0dC94eWtt?=
 =?utf-8?B?V05mT2dvU0RJZUZXY0t1M2J1UjRwTXdSbUdHM01JVGQ5YXpHT2QrOXhiWDB6?=
 =?utf-8?Q?6egzMnn3kZHpx+NQwRD6hA+J63kJkSUD9bRhP5ksGzefe?=
X-MS-Exchange-AntiSpam-MessageData-1: qZXixFfhmug/gg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99ae233f-05a6-419a-5db9-08df50350334
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:52.9807 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aRbhdkAUm0CcfrNaO8M+JJgL5IqO58I7h32YCzWQF4KsLZnJ9bVvKVFPlTuiCd1wAsaWTbvq5RQ3yqHzKb91Jw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5819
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

Add a device tree compatible string for GV11B with the associated
platform data. The DMA mask is set to 38 bits. GV11B accesses memory
over NVLink and bypasses the IOMMU, so iommu_bit is left zero for
disable.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nouveau_platform.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_platform.c b/drivers/gpu/drm/nouveau/nouveau_platform.c
index 9ca6272ce809..56a482dae231 100644
--- a/drivers/gpu/drm/nouveau/nouveau_platform.c
+++ b/drivers/gpu/drm/nouveau/nouveau_platform.c
@@ -78,6 +78,10 @@ static const struct nvkm_device_tegra_func gp10b_platform_data = {
 	.require_vdd = false,
 };
 
+static const struct nvkm_device_tegra_func gv11b_platform_data = {
+	.dma_bits = 38,
+};
+
 static const struct of_device_id nouveau_platform_match[] = {
 	{
 		.compatible = "nvidia,gk20a",
@@ -91,6 +95,10 @@ static const struct of_device_id nouveau_platform_match[] = {
 		.compatible = "nvidia,gp10b",
 		.data = &gp10b_platform_data,
 	},
+	{
+		.compatible = "nvidia,gv11b",
+		.data = &gv11b_platform_data,
+	},
 	{ }
 };
 

-- 
2.56.1

