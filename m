Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2CE606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W2PFIHrz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5352110EA66;
	Wed,  2 Dec 2026 05:27:27 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A207410E386;
 Wed,  2 Dec 2026 05:27:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ivA+duceW0oJMsU1S1W6Yc3WKsGXUT1yw3fpYAv8gBj/k/SICee4I5ix4oFK4fXSNFM/bsuvG+Sa4GAV/TbwfBNUhTR/3bS4/0A18wDEbKPGvEAHwPpM9GFLv3dgot0ayUgOsgEWcWOtFilo3T9jJEjITaAol72IIlkC0wenWNrce0gqDrN928UBN4axWbKDRHg5hRju6ehFI0sWwJL+7i1TrTGA1eTXIUYa1UK4GbNfXWNwzH8SAtrf+dS3B/K3DPAlKm3nLjrkvKwbCpWSz3EhbT7Ndh/mpWwofy6MMSnxqOCjb2HpAzRd86mSWN6JJfHw7nxWAYHvKZ0rb0PQSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1rqHZaS5R5qPAiLgN5WEbKo4ageUJZAToX4IE45n9dI=;
 b=ron8udpeALel1n+RHtPwnxPyibGcpqzbDlOZ5Df3o9nbL/13/vi/URnYjNiwGSt7JmzgoTLxTCq1geVxOz6OMJld7LjYr+dbO8HZyWBgx2gqimYG/C92cVmMTw1RksjmNJpZv2DgtGpsytAMb26bR6xd1ZNIakZg552FA6rlXNe+TFExDJyu8VdnmHtDcwGFwp3ER3/yz71U+vDq5HhqeIv2qRvBr9bBPmlANsqSJeSgnTfFiQcLHFKBNMsxX1xcq784X5cgnqoW3i2CFQZNu8ONklF+5yN+6l5mWpJq4RXqFQ0go1azmpKrAU8KQbvbPsyqtPI9jzpg8ethNdwzwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1rqHZaS5R5qPAiLgN5WEbKo4ageUJZAToX4IE45n9dI=;
 b=W2PFIHrzTIxPlReMHIePhFmhEQrNLG/NiLvHMWR7Kwi8MSs4xlsp168jRRKFfbOw9oBmM9uO8hMT8o9u+ebO0Gh7SqDKyglrj07d4B/ayOGcm/JTJIig4ncsovrdVs120X2dTLBe1UrX8rD7af7HPV73VLe8NmYqmOw1M4kvFtmJTTjRcLp2rzarehLBIGnBwqYjRopzTMrPPPZ/+bpN+PZB0tWcHW6KwGSdzuizkNasowW4bFlzbXVA15sx8Ikg0JjvbXArDrVa7nCBbPEY0zi3ZIAhjSw+9NGGdK566vrWy1ICTA3MfDRMhjiaCVoT4kv2xm3xZozE9d0eGbF+GA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:27:05 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:05 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:24 +0900
Subject: [PATCH 06/19] drm/nouveau/mmu: Set cpu_coherent flag at runtime
 for Tegra
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-6-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0034.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::11) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 60cf4573-9b6f-46fc-f98a-08df5034e6b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|6133799003|22082099003|261009223027099003|261021121427099003|56012099006|11063799006|261021123027099003|261026121527099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: POVdPYHP2UptVgORljSH1OD5QNLXS2ccYioB9MlBFCgXU28k+xlcN1DZx1CeCV6sqTN4lhnOkY4jf0qIBXIQPOZ9E1TfNATOz5n18aHOqRgx7fDLHy0nWcMThwT0QokOYkajrBhAIcK9aln7wlDekKqoW75bEbe/yfw5UFVVwc/5AgoUM+DuPa7E3aZaPMmLnagfyzyJbRBEu3P6kZ6kpaS/1FbHMoAHUqlJElDWi7Fy0qDvIcGqwybMAzt0qQL90TpgQT23J7MWxvVG7so4ZnAY5fMLXBFnrbUtEcUPTGgd5SunvYrPGOBXw8fwKu0YD3lNsF1bheeD6X5zBZBJ2/1p7u6crXsCyk4Vn8itSyXO5m0iPqdDFgJYAigEKSz6lca0BjrtRrHklja57PujEVGSbbq2IFdV6Qgb0CFlvWKSSI7IGaxPFC25JYDgAg3tjAfKmQKvXUaqQokNcEpj2nsw8+PMiNk7oyB/ISSX/4+QOS1qpDmIARGOfY19/DT0VqbC4CgbgYY0aOr6w3WwcsT284bzN50wfscE35JY8ww4M6uoVWMx/ybDbvbAnz6qquXUX7sVr4Evx3VpQrJDIZVVT0sFC/aFuvL4uqaCufNA5ALFt4aZvKuaq++nBnyNv6+55dr790Lfc5mAKpcZkCxJm+S3X8xmd/UZiSDRGJ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(6133799003)(22082099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(261026121527099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UVQ0TTVWcWJXUzJVQ040d2E4ZWEyTEpaMjFpd09INkhiZXoyWnZUclZyKzB6?=
 =?utf-8?B?SjdPSklRSUVoOUcxeTlEYXcwUXlvczlIdzY1eGlvTUw5SitPNEhaNm11czB2?=
 =?utf-8?B?YW9RQkJOUVdjNmlkRnpaN3Exa1d0Z3d2VnpxOFFONmp2U2VJVi92M1NyNzNq?=
 =?utf-8?B?aVI0Rmxoc2t3UXNRb3ZmNSt5TVlGMDRRbkJrOEI0MUFZa0pOeW04VWk4blYz?=
 =?utf-8?B?VEVNS0hEYlphS1NQQ1ZGd0dmZ21GdGhjSEs0ZDFIUGg3a2g2SEtiVlR4OHk2?=
 =?utf-8?B?TGl2OGk4Nm9QaitGbnVqaWM1U3ozaUFuREg4OWx0ejltS3BseXg2SFFFbitS?=
 =?utf-8?B?cEJQK3E1SHJPTmxCbmE2TnluNTArdkNFMHhrcmxZdDcwY0c0NDFGRkF6UjFP?=
 =?utf-8?B?NTNWN2sweWx6L1NBYVZZNytkbzNCalF0aTB5OXBpU3VhSVNSeVphN2NHZ1Rm?=
 =?utf-8?B?Yi9QY3FjcVN1QnJjaGYyaVlSTGgvZmFrKzc4WnVicW1HYUJPTWZ0VlFpQWJ5?=
 =?utf-8?B?UXRoOUFwMkYxa21EZEp0Mnh0aVBHdmduaVVvUDN2WTVmTmM2TVpNODFieEhV?=
 =?utf-8?B?cWptSEozbk9EckI2ZXRwNkJOWE9YTDdQVDhGelZ4YVlJQ3hXNDMrcmtHRyt4?=
 =?utf-8?B?YmhpbFhHdnFyaGZjWVhBRkFLSk1RVzlwWkFmcGVSOFhkTmREcUVVRkxxYkpL?=
 =?utf-8?B?M1dVNmxoNTNHSFZMNzNnQ2YxNVJDYmNiNGlzbDFoQUdaaVR1NENodWV2VHBJ?=
 =?utf-8?B?aHkzeS9mUzVxbVUyaFdqbDBFeGs1QU5LNXI5azlUZk1GRUdDa1Z1dDNKUU1l?=
 =?utf-8?B?T0laeVJoQm11dXMxSE5Jb3c4R3F6Tzg3ODNyLzZLd2hYSUlhNW1kRUliMFZP?=
 =?utf-8?B?dzJBUHdHYUtQZFNDNzNOL3JYWEoxWDZCYlNYZnEvRzJoZCtYVWNiYzdoU3Vr?=
 =?utf-8?B?VitDVGprOHJOUEhkTCtMTmJWVG04cWdlWUpvSUtyU3pHTWYvVjFrbVJxZTRE?=
 =?utf-8?B?RmcyU0tkUVQ4Ykt4azRUdDRYMzdQVWY2UHJIaVBIQVZXQ093OUZRU0RtZGRp?=
 =?utf-8?B?TWp2RFc2VVI1eGMxamZ1ajV1aCtNTnhYNHJzYmpQMXRVdlc4Q0h2a1lGK1pp?=
 =?utf-8?B?RE5YK2Zta1VKZnpwZ1dDNHdEcmZiZXJqZ1BzSGNUaTcvT1hUYU1KcEpWSzRL?=
 =?utf-8?B?cWdtR1hSYzFNVzdMdU9VNHlVOEdUeklnczM5L2hjaHN5ckVlQnBkdVliVUhi?=
 =?utf-8?B?RThCd0syMlllRlo2UmFhZEJhR3g1M3dDV2V4bHVZYlZrMHhkTWJQRFBFVGo4?=
 =?utf-8?B?STlKcnMxVWNobWFGSnBKTUJ3akRBTG1FOTdJcWoxUkJEYUpXOVFpeEo1N3pY?=
 =?utf-8?B?bzVtTFI0bGlxVG9vRGhmbFFZYmNtcDlFY1QzY2U1ZWVScHFlV0FZOUMxWEJ5?=
 =?utf-8?B?cmVIMGZ3bG8xTTQ5Z1VIMWNBaElRZW9nUG5mb29XcmJsYW42MitCSkxqdmow?=
 =?utf-8?B?NVNYb3h1aWRvMjVHRkx6cEk4ZmQ0RS9LbmhKVU9qWTR3SjBya1gxZlF4bHRV?=
 =?utf-8?B?Mk96WnVIRGlZODRNclJsbld4MVFrd2RoSS9YZnlrcmZOeHd0SFpaZ3V2cmQ1?=
 =?utf-8?B?Q3dnUFpodE10M1hTYVo1ZWdXWXNXSWg5cjJkc0NlcUhjNUsrZDQ5amN4cUVE?=
 =?utf-8?B?U2ZNZ2xXTmVUZ3ppTGUrMnBhU21pdDM3Ykx1QU44ajlSVCszRFBwWU45VWM4?=
 =?utf-8?B?ZkNTZUMwTm82eGFuZW15ZHpjaGhPeTVTaUozSXJBR1RaZ1NTUjJPK2ladVJR?=
 =?utf-8?B?eEc4QUIrTjlkdHBIRVkxeExyWUluMjFVY2xONHJtOENxY1BUaU1XNm44aGpU?=
 =?utf-8?B?cGtva3VMSGVPLzMrOG9ZRVYwaDliMTR1K09VdXNVUmFSL0ZZQnpVOGhaMUtl?=
 =?utf-8?B?eWVZVEhRUXZNTmdGWDFWN3oyQzMzQlN5YjVBSE5GMlFXUHo3UGJkUTFXaU9o?=
 =?utf-8?B?UTlhTm5yUkZ3b1FpS09TS3ZadXlsZzVZNVMxMnE0UnlvOXBZdDQwdWhzUzhv?=
 =?utf-8?B?UzZSSHVSMk9GUkQxRFdPbjdjM2MzZVlzZDZlVCtFQ291RkEwN2xHNC9WdXNx?=
 =?utf-8?B?R2ZyaUloNHMzQktqMjVwQVp4RDhGREhhZzlYOWpWaHdzQXl6MXFZZ0NNcWsy?=
 =?utf-8?B?Y0JualJJQlIxaG9wY3N1bG1zYjhPS2pYdUxqNC9mMWxDN2E2WE1JMkJQSVB6?=
 =?utf-8?B?QktmSmNpUWdOUUJWWE9EVHd4TXdjSGpRUTdSQ2twdDdJSkxIVndKbFduczVR?=
 =?utf-8?B?MkdzZlRsNHBqTlo0YXYyYkZrQ3ZPQlNvcDdTdXpIQThUOFJDMHAwTjZTdW5U?=
 =?utf-8?Q?hR+ZyRbdYWoFohvmtSLjWcEP8s+qTFCdJooi16KItwCWR?=
X-MS-Exchange-AntiSpam-MessageData-1: p/U84TLPU4d3kQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60cf4573-9b6f-46fc-f98a-08df5034e6b1
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:05.1049 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uLW0YhhH4HFkIVxtnXCYGkV1KLxcbzivYckOWZ0HD9TFPiEsy34UaPtgyEeg/4ZDTUjgjWPEisrmITY2XZRwgQ==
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

Tegra GPUs from GV11B onwards are CPU coherent as described in the
device tree. Move the cpu_coherent flag into nvkm_device so it's not a
compile time constant, and add code to Tegra initialization to set it
based on the device's DMA attributes.

Other platforms keep existing logic.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/core/device.h | 2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c   | 2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c | 6 +++++-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c     | 2 +-
 4 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/core/device.h b/drivers/gpu/drm/nouveau/include/nvkm/core/device.h
index 954a89d43bad..a880e8ee7bc6 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/core/device.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/core/device.h
@@ -18,6 +18,7 @@ struct nvkm_device {
 	const struct nvkm_device_quirk *quirk;
 	struct device *dev;
 	enum nvkm_device_type type;
+	bool cpu_coherent;
 	u64 handle;
 	const char *name;
 	const char *cfgopt;
@@ -98,7 +99,6 @@ struct nvkm_device_func {
 	int (*irq)(struct nvkm_device *);
 	resource_size_t (*resource_addr)(struct nvkm_device *, enum nvkm_bar_id);
 	resource_size_t (*resource_size)(struct nvkm_device *, enum nvkm_bar_id);
-	bool cpu_coherent;
 };
 
 struct nvkm_device_quirk {
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
index 248623b91e29..96f66285555f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
@@ -1645,7 +1645,6 @@ nvkm_device_pci_func = {
 	.irq = nvkm_device_pci_irq,
 	.resource_addr = nvkm_device_pci_resource_addr,
 	.resource_size = nvkm_device_pci_resource_size,
-	.cpu_coherent = !IS_ENABLED(CONFIG_ARM),
 };
 
 int
@@ -1694,6 +1693,7 @@ nvkm_device_pci_new(struct pci_dev *pci_dev, const char *cfg, const char *dbg,
 	}
 	*pdevice = &pdev->device;
 	pdev->pdev = pci_dev;
+	pdev->device.cpu_coherent = !IS_ENABLED(CONFIG_ARM);
 
 	ret = nvkm_device_ctor(&nvkm_device_pci_func, quirk, &pci_dev->dev,
 			       pci_is_pcie(pci_dev) ? NVKM_DEVICE_PCIE :
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
index 74b292659ee9..c04006d38c64 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
@@ -23,6 +23,8 @@
 #ifdef CONFIG_NOUVEAU_PLATFORM_DRIVER
 #include "priv.h"
 
+#include <linux/property.h>
+
 #if IS_ENABLED(CONFIG_ARM_DMA_USE_IOMMU)
 #include <asm/dma-iommu.h>
 #endif
@@ -245,7 +247,6 @@ nvkm_device_tegra_func = {
 	.irq = nvkm_device_tegra_irq,
 	.resource_addr = nvkm_device_tegra_resource_addr,
 	.resource_size = nvkm_device_tegra_resource_size,
-	.cpu_coherent = false,
 };
 
 int
@@ -339,6 +340,9 @@ nvkm_device_tegra_new(const struct nvkm_device_tegra_func *func,
 
 	tdev->gpu_speedo = tegra_sku_info.gpu_speedo_value;
 	tdev->gpu_speedo_id = tegra_sku_info.gpu_speedo_id;
+	tdev->device.cpu_coherent =
+		device_get_dma_attr(&pdev->dev) == DEV_DMA_COHERENT;
+
 	ret = nvkm_device_ctor(&nvkm_device_tegra_func, NULL, &pdev->dev,
 			       NVKM_DEVICE_TEGRA, pdev->id, NULL,
 			       cfg, dbg, &tdev->device);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c
index df86214183cc..7c45efdf3952 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c
@@ -304,7 +304,7 @@ nvkm_mmu_host(struct nvkm_mmu *mmu)
 	 * done through BAR1.
 	 */
 	type |= NVKM_MEM_COHERENT;
-	if (device->func->cpu_coherent)
+	if (device->cpu_coherent)
 		nvkm_mmu_type(mmu, heap, type & ~NVKM_MEM_KIND);
 
 	/* Uncached system memory. */

-- 
2.56.1

