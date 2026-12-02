Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AD2606A329
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pDUyJ9uN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D12DE10EACD;
	Wed,  2 Dec 2026 05:27:36 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 123F410EA34;
 Wed,  2 Dec 2026 05:27:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hT4nSEQNlfsma6Zofp7xfm8gH0qWgWQDm7N9j6e4s78zwZn3di6zaubsAzSsEi+2ePGqQLigY9NnBA8ABWULSzfkfQ7CXoVfWSvV6j31ehUPkTHLBDA74b2NjwN0eaOs608akVrQxZbjRW5PblTfNPAS90WtoZ7IFuBPaa/ARqHhtBXw8cvEAcLoIrQ6EiP/IqGhOCIQIMHFuGTz7XVD11pjqSdhhux7KcIzjfoe4bgkmaZ4vfEvTllnlVZPIQIEh9Mta+5h+8Y3VawoHu5Bm85RmxVH4E6J89EyN7TXPpgnOH9EZIL7kzrwBf3xqs5jLGSAu2WUHNr6Hye5m50G/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=00rkhld1HrK0y/djnrwY9CcYUkyQdvwgD9shohKFXxQ=;
 b=yxnP8hHUfuV30SXtNpcP1ryyxKbNIHZJlOafh4p3zawBpb4N6a/UwjGHCyeGXnHUQYyLbLkahz2YqYsjdiAfKPxE+57FO3Juaw+5ChZ+S8vRUa8VAcVrakxQyTn0DeP0dhqVDUBPsG8RdaTQ0yJoeq1cpOJ6sMMZ49bCPmcXWNITh7NTGpwSsFw6YVlWvGiN0ITEIr/zfjGEFRJoQIDL5RsVk+cN5CjnWOjj0l8RD3lthZnpUX+XSwTF6coebf0v8r3jV+EoZv3+Wp91TfUMhZ5zGwBLcIk1ZLjDramr+Cj/HUwDrCWLK6vk47UQxvefrZk26LfS3lTkIMn2K4nXtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=00rkhld1HrK0y/djnrwY9CcYUkyQdvwgD9shohKFXxQ=;
 b=pDUyJ9uNgIWoJJkBi2Wf9G3PuU6S68/GfPGrdYER0iRdI+Onyn1wuZkvvDKcva+bDy+yHmfGaEMzhdFMNcDCUmAGnFKXDlc7LgTRUa6jRohTc7/aALJwf5v6Hb9Q6s+zNK9dviEGZOE8ZyiF9M/qaT9iQSjp30fFiRyqstRKDBgT6K9dWKyct6MaAaUwHolvZy4UKlh5i/lDr9L99DWpenjZRPrMYe7dnEMGVHQq6xb3hn6hDIgbIxGygDbABZauvXt4QdAaHXDR50D7zHzSMP5fhbcCjWgMY5ad9nLp/6Vg4bY7cvyVI0nWIAnzuKF81Pvyxwi5wsA7ffjHoxJTVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:27:13 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:13 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:26 +0900
Subject: [PATCH 08/19] drm/nouveau: Use coherent firmware mappings on
 coherent Tegra devices
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-8-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TY4PR01CA0046.jpnprd01.prod.outlook.com
 (2603:1096:405:372::18) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 16dd93e4-e0ec-41b3-66f8-08df5034eba1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|261022105027099003|56012099006|261026140227099003|11063799006|261021123027099003|261022115727099003|261026121527099003|261022075727099003|261028144727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: ajCrmkBwXKa2FMTlINVmiUQ0Sufb4lvAnKTfco5hPv3/hFYuUNDVEVPFIKEfajx9X6YHExJt0qjgdQpQ6JdQG65nGmHDu4xq6OEUpC/8NUV7x5OHDinuqtMLiTpx3SZ6N5CK49owldokcltbnGPEGAVrIl/FhYJb3ZsC2IpAav/IxBUAbNq3CFUB01kFqtLCCHLSs5LQBiBeenh17BQKcghliLqQtBLhVzZwGORN+YYa6jRWrjW191uY2nR44a7+jAGzwHiJapBpY2EBsLI8bBA2GINoJkypVwMLFSvlV6+0gNUk7jGFz2OQAQ+EeaEdKhyZhyYZtU/Pnsbj/y0FzSEnIdJ3JdxE2Uxjln6OBAZLwiiOv/Y4IiLlNQXkU9b/sp6dkDw6p0FHx68+GP8sWHnYKj7zifclusr5mhT2UlJtj1l4KQHrza8jq1JMoHOvof8KZ0ShMywMv6HXygqvGEVK0n+579F0D+QEh8Fkf9j1FMT3+kLWH0JNQ288gHaGzj2rsouijjAb4qqhQAU4t5adai3k02+V9YM5miaHHXoYrZshDJdv/OGn6PjJNQFfENmEerd/HtzDF4Fp4s7fTK3WFhraCoPXNLOqQ2O9mEyUL/Vc3+LzKU2upVysUn0vnUuuvPnIiWIE90mJvOBK0hn/OEZ8t6QvfOx7parZTE8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(261022105027099003)(56012099006)(261026140227099003)(11063799006)(261021123027099003)(261022115727099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TUk3SG5OdmN4OUhHNlc4N0lXelFXSG1WbUhZS0F4YjRPTmR6TWdMWmxnaDBF?=
 =?utf-8?B?ZDdOZTNEVk9aMFM5QkpwT1JlM0dkVmxaaU5oQk5wUEh4ZEhPZDlLdlVDYUVC?=
 =?utf-8?B?bnNGaU9HUXRrc08yTlBlZGNvUnpFeFo1TlhyZ0IzcFdRblgyYys2dXQ1cDBk?=
 =?utf-8?B?c3VJekEwcFBTWjA5Tzd6YVdmRkhSQ0I4QkZLUmxTNXBwUHVYWTFRZ3BQVUV3?=
 =?utf-8?B?ZUFwajZycU9PazRyUU1VWW9ZWC9VR2J6OUlobFVGRitaTmxkbmVwWFE2YkE1?=
 =?utf-8?B?cC9mSUtUL1M2N0NCb2h3WU8zdDVBT0VUWVNOTWcyZnlzTW14aE5NOS9SOWxa?=
 =?utf-8?B?NCttam9XNUlDRGhQTnRvQngva0hPQzR0bEsrQ1piRDk0ZkdyMlQrYmUxRjB3?=
 =?utf-8?B?czdwQThLNmNPNVdJZXNja3FYTW9FdlZpTmM3WTlIak9XMHluUHMyNmVUZlQ4?=
 =?utf-8?B?RDNLR0g5NjNlN2VvV3dhRXF4NkxkOERQcHQ0Nk5PTGQ5Z3BydWJlREhXNnVl?=
 =?utf-8?B?K0NzRE0wN2FnbTdpMmlzd3FTS1BJMlVWZTY0cmFrTFIxdmJLTDV1WGV4bVcx?=
 =?utf-8?B?WnZJa0M0dlJmdEhrdnpnaW9JakZaQ1JWUUJXNEdWNG5HSUN1L3NlWW1oSWcr?=
 =?utf-8?B?TmZ4a2hhNG5melk1ajRuaS9SVjEwT0RUUTZaK3J4d05TKzhUTmpIWFROSjBw?=
 =?utf-8?B?ckhMMmVDdnU0V21rNEZmY3YyVWZvTDZEVjc0TXZVYWFwNE04cUdMaWdNQm5t?=
 =?utf-8?B?KzBWMlNoc0YvcWZ4bEpGV2RBd1pIRUpQVDdNUFp1ZzZicnBKQXZkS3M4WGZh?=
 =?utf-8?B?REF4SUZVbTg2Y25vVEhIdUwxUHRTUVlaZDAxakF5SDhkV3NyaW95RkFDS2Mr?=
 =?utf-8?B?QmJDeHdmMFg1ZjFaa3cvRk1obHdTRjMrTTlXa1U4SENYTVlWWFVBdHk0VVFQ?=
 =?utf-8?B?YTB0OFg3ZzJCQ3NmSVllNUlSOHpjOUtZTFQ2a0RCeGUxTkN3aGQvNTU2eTZa?=
 =?utf-8?B?U2xUSlNyS1k1d0ZEbG90QldWV0dyZUpnTnRsL25peVlGQ3gwcFNNMHdsaWcv?=
 =?utf-8?B?Nm9icWRmTE1PSW11UTNYUXlOek40eEYwTWJGc29RMnlRQW1sdm5sTy9PbXpL?=
 =?utf-8?B?N2pYaTNVN3NiKzZlY3A4emhDbjF3aXVzWWtyVW1EZDJUTmFBV1dQM0x4ZWFy?=
 =?utf-8?B?TXRrZjZ4VmZpaDRMREZ5aXY2UVY3TFcrMmVQZVRKd3ppOVVDdFN5U0JvKzZj?=
 =?utf-8?B?VytidjN6Mi9hM29BTlBkQ0VWOVErblpzZVZVbnJUeER6dEZXaHkxL1c1ZFZi?=
 =?utf-8?B?SVUxb051RXRXanRicU9BQVd1MUhweHFnQkthMGVtVzJ1K09KRUdNeXpBNS9K?=
 =?utf-8?B?Z1ljbFRQWFhnWkQyMkZEaE1OM2t5Kyt1UlUweUpXYzR0bGx1VFltZ0NYcXdX?=
 =?utf-8?B?SU9oWnNQS3h3L1dpT1Zlci9Kd2RQYmlYQlZLWXNFbUlnSEI0Q2gvSjMxYW9w?=
 =?utf-8?B?SWpma0pGT0xpVHZXRS9KQnJQd1lBV0FOekZ1L2MwRURsMHgyR1hIcVJ3Sk9L?=
 =?utf-8?B?cnllWFFMTGJiNEFENzVUY2ZrV0NVUThvb0dBR1hDdjNtK0dqTis4cnIwTlEy?=
 =?utf-8?B?M1VXTWNwZUp1Qlo4R3krSXU0cW9KRjI5a3FnZUxYVmtMRXBZVVhOOVB1b0tK?=
 =?utf-8?B?a1FEand1UkR6Vnp5c3doV282WTZQUFVtek9zUDcyYkhXYjJENlBISUpiUExH?=
 =?utf-8?B?L3ZtSGhaLzU2dUp5Q1BsZGVZMVZWbzBRNWZJYlZOQXFwRDRFdGNqL1FLRytB?=
 =?utf-8?B?eTE0Sm5XTTlnRFh5c2s4VjFKY0dCOXNjdlhEaHJnTStRc1VDT2RHTkRYME1t?=
 =?utf-8?B?b2VoOWJEK0dsLzhuUlRZdzk0K2pHa21mUG5BTFpVOG5MbVZUT1dYeGo4eWlv?=
 =?utf-8?B?b2RyQlR1azVNTlNsWEdNd2pwbnhkSWFzTE8waFc3QU5tY0ZhQkVoYlZYWUhV?=
 =?utf-8?B?bW1LK2oxVmxwZmFKZEJ6YnZvcWp6UndNYnZycWlPd2lWOE1ZSXRHdmZMUHAw?=
 =?utf-8?B?NDU3bGR6UktBUmxtY1Q4a1M2SWt0YUk4M3RvR0RTZ0taUXhDaEV6NTFoNUxw?=
 =?utf-8?B?OXZKRmJLRDhxdnNXSC94enloQzZMdWZWUXFMNXRtVk01MTVXM2wzQWYvMW9r?=
 =?utf-8?B?UnU5U1ZqcEFRbDUyNlo0Znd5SE9uMklqQVpjVndlMXA4SjVaSEZaMmRVWVN6?=
 =?utf-8?B?czBlYnQ5NURkOGJ6MnRPeTNjMjJZdU1TZVNRcmVPUGozYTc0U0RZVUNFaUN1?=
 =?utf-8?B?NkpLMllXenp3cmxyRFo5MEJadUFMZVhSLy9ub2VvQ1pCcXBwUFFsaGlNUDBD?=
 =?utf-8?Q?fFxQriGXQFaktmpj4If9w/ZjyTLYS0V5cCoYWwJQLWKF9?=
X-MS-Exchange-AntiSpam-MessageData-1: Qox4xhWpn0gS2w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16dd93e4-e0ec-41b3-66f8-08df5034eba1
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:13.3984 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PWDI7dCaEo9l8JscC1rmozXV3CMhwLS86SHqLnicOJYFfg16/rola9AM4i4iAVVdZWFE9JUqRpfjAAjnaVD/EQ==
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvkm_firmware_mem_target currently uses the noncoherent aperture for all
Tegra devices. On a DMA-coherent device the CPU can cache writes to the
firmware image, and the DMA API does not clean those writes to memory.
The GPU needs to use the coherent aperture to observe them.

Use the Tegra device's cpu_coherent flag to select the firmware
aperture. PCI devices continue to use NVKM_MEM_TARGET_HOST.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/core/firmware.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/core/firmware.c b/drivers/gpu/drm/nouveau/nvkm/core/firmware.c
index 0af01a0ec601..c9ed08c19fa5 100644
--- a/drivers/gpu/drm/nouveau/nvkm/core/firmware.c
+++ b/drivers/gpu/drm/nouveau/nvkm/core/firmware.c
@@ -169,7 +169,9 @@ nvkm_firmware_mem_page(struct nvkm_memory *memory)
 static enum nvkm_memory_target
 nvkm_firmware_mem_target(struct nvkm_memory *memory)
 {
-	if (nvkm_firmware_mem(memory)->device->func->tegra)
+	struct nvkm_device *device = nvkm_firmware_mem(memory)->device;
+
+	if (device->func->tegra && !device->cpu_coherent)
 		return NVKM_MEM_TARGET_NCOH;
 
 	return NVKM_MEM_TARGET_HOST;

-- 
2.56.1

