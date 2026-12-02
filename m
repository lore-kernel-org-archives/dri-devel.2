Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A87606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=frBm2PfP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47F4310F637;
	Wed,  2 Dec 2026 05:27:22 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6820510E950;
 Wed,  2 Dec 2026 05:27:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GwOCHfMcyYqvPvOpd4b9foW1xJQzgTc3sdMMu6G+RQZnf3Jz+JvoGZbU5KyM9Nkme1NF0Sf1IB4xlqwzJZjmXcW+CA+GRgGuM35syaEeYaC0YfebcVhZEy66KgMfgg8gphaCM/6BOKpQwBPn93S66BO1Zcc44DrM1lXfzLOB0HtFEI5Oy5TWhi16yGBnKeeze6c3C6IPjO59RDCGl7dxAWydba3hvriBV0cT8vC9ygk45dlXjCIH7yjs/wf3HoXlbvHk9/f7ZCd1tU81HNKoQ6+/3Zpp8hZAl1I0qpccGVZlc6/nkv3kG43KqBtf6mZU2eoyJ16jIyRaKSEOawl52w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xnEuUgkzfCrlaZv9CpYyX7eQ5VS3xOzFFB8xuo82nN8=;
 b=NJTGJk6dmwL5RW75nsrsiVPpTFeS9QlRs+nGQlKVd4J5zUWxQzvAWpMIa/CL/Z0gop0sGnGAfjS76a5fQoQG7ulaeuh86XO4Anw6rY32G2pHg8KjIgdigE1ksNvOgqwCXgtkAIwJfNo3pBqwwiiAf59/lW7q8WZQHZtqVl6F1QyWvl5dDA7WpYiyhJqd5XxdrtVsRSFuY7tOlkaWQhFZBD0ARWS4dPxcMn8jJfXOQv2PbpHCbNUauJzzhdBfmO+qhJ9bfZ9thE35m8aOrCvNnLqRl1y2s7muN3YEIodGfwszptzGiIm5oBiDm5WxlD+uo/QBb/M1HBFIQb9SDtfhEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xnEuUgkzfCrlaZv9CpYyX7eQ5VS3xOzFFB8xuo82nN8=;
 b=frBm2PfPTQNo1oC85u87Idtw/0GzYMVkKWVZUo/k6rfterZMMoRkhFi4S70H3qXP4ObHZjb8YA11+POVVvis3GsbS5x2p1kRXD6NdbhnCwaM/h4R/n7JtK6yQLlJruH2+XfW6R1u2rYBIigZZ/O1kTmid1umkbNm8ig8mTMFRajcUmLxpTEaPFnLQra8oRloMwb5FzSBoGRPnMdu1FeHz016L5tCqJ9nD788VjuEiLKo7k9B77N6UJt/NVPsgV1DxnbFi+KwO3dpIBsw3sc/sZyig/J1VQNCyt2o3IiBGx53ChV9QdESus4IdHGcG5Dp6RDCG0O9YCAZgqTqSeyysg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:27:01 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:01 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:23 +0900
Subject: [PATCH 05/19] drm/nouveau: Supply aperture to FECS context methods
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-5-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0203.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: c8e08cce-69d3-4641-a004-08df5034e472
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|56012099006|11063799006|261021123027099003|261026121527099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: P1pHurMu91lfh3aITFe2LkZXE6AvMBV7uBwgolPjIEZS5LxB27rSmB1w8KEGIYxkzygwN6ayl2JyXzuG6ogEr0R0l0AiZd8xZh/MbhzNvDNbfIiGBMluAnWaiQGdNr3XzITGhTLRcIFxMi9V7ex9h1NDPKroqlB/v7/XzM0YWyGezf2RoYTTBueXjmH8wYHDkJq8aENmG/SfOhV2SjsPgdCzb6zJY3qC8O4wrmUN+SO1G3Rxv+Aipzipe/dgKHx3hKOjOYALJPrNHcn8j9iyAVXW9KU+a8ihu2JN4r8oO/tILAuxi3YKjalG1aSmrzQmm3gdvWjJi9ac3O1tZ2/VxBYsReyww8MeH4qjNSccyJHwsb3iDy7SD+D0z800hlS1DUeXWubHB8SCCHQeWeARbsJYZF/mYCMD7ORd3nVOG22C+omBsxpHQdmCcGdgRjopSzi35cL9TxHA++P+zSSgcbF/J0eNZzvo+v8RjjAJFgy4VSDz+tD8Cb1EJAqJyvABpty5GeCgfdOwBfk8YD3fG4YttkJsQJYUrsOghDbgirQZQTuy0/KYljswa6403lUpM6eavO3KyAEUAgbzb75WuELsR2EV8mRfyzvSwUh3DT8ahPlR722gr2iyoDXbHPLoXSgjlo9o9CW2GknZRgFGS7orMu36mKrL4GPrfmNqBv4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(261026121527099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TUdQQkVVdjJGVFJ4UVVHck5pdUE5Sm9wYldQb0JUS2xVYzNjalhPYUVpa0Nj?=
 =?utf-8?B?cWF0ZjhhTnF1dkxxemplQUxpVlowZDhjMURNbHFNSTZpT2Q5aWFxeHNRQzhs?=
 =?utf-8?B?VFFVVGdoOFMwL1JTazA2a2xTQ0JYS2R2WHl0cVZzS2ZJMmlxZVJKVHBwdmg0?=
 =?utf-8?B?M2JDM3B1N2dqU29iVVEyYUxaNytWSGllS2VKVHZMNWQ5TFhTNjYzTitvdi9n?=
 =?utf-8?B?NTJXanZDT2JjSmc1VGY0ZzZHbDFrMWV0OVdoYnh1ZzdETGlFenpLTXFFSnBk?=
 =?utf-8?B?QVJpL0xLKzBkdFpCcUlSbFg1R3Q3dU96Uzl5bk11WURiZmdpYWl0U01UcWZB?=
 =?utf-8?B?VXZCcGpzcGZpYTM0VERjRld0Z3RKcHV5V28xdmQyK1RVRkFNOGtqL2hVMnRY?=
 =?utf-8?B?Qlp4Vm1sWDYrUGpyWXM2eC80eHkwTjB2TlVDc3oyK2c5Z0s3K1JMc2tYKzNM?=
 =?utf-8?B?U2lDL2U1ZE9GUlB4eTE4ck50YWZ3MmRQZkFwMmhpbFhZOGJGSmxMaGl0TTJa?=
 =?utf-8?B?UTFYbjJsNkFFMW5zMFVhMzRZVlAwemdZeDF1czNFNHgraC9qelllTWNBR1Rp?=
 =?utf-8?B?bzA5SGZPMWpEbUpoeVpJQ2FLOVBvZklxdFdZaVYyUHN5UXI4MEdYdFBtTUpR?=
 =?utf-8?B?eE9la2ZTT1ljdkhLZDMyenlHZHh0c0tEZHJDcWhZTEk3d1E1WlRLdCtLSkVP?=
 =?utf-8?B?RXFJZVJYclNoUVZrT3pVMVJHSnVCQ2tmNzFJa1VGajZaWHpvZVhBaDZ3Zk81?=
 =?utf-8?B?ZEJvVTVqMFU2cUh0M21HaVFyTHQwN1ZVUGpPSjlqd0MvdnlEcmt1T21RTXc1?=
 =?utf-8?B?dWxyNmZsQVczYm1HeWdOVTBORm9ZYytXYzFuODhIVmsySVJBNVd3ZmdyQVE0?=
 =?utf-8?B?Z2tSSXRoYTVKbDduTG15V3FjMDJ6Wm5JUk51OTh1MlE0dWJHTXpSdFhqVURJ?=
 =?utf-8?B?WmVVYmVXSFdmKzlWTzFsSVZMM2JENzBibEo0bWFOcExUWlorUk5xRVkrZE1s?=
 =?utf-8?B?eXZVUUh1Q1RrczdIb3V3N3l3cEF5bSttR2V3anNRUFFkd21lVjdVS3hUQnFq?=
 =?utf-8?B?LzFlMHI5QWRNWXMzbDFZdktRVGVsUmF2c2xLYWxON3RSUzVJSWNzVkZILzQr?=
 =?utf-8?B?UmtSUFYvdHhQTTRHc2NsOFUwSHJtSndOTCtJVWFqWTF5SVBiQThIdjNsa0ht?=
 =?utf-8?B?Y3hwaFcraHBrM3FOckJyRlZvbE8vNDFwYkpwbWpEZitLek12OGYyTjlJMEpX?=
 =?utf-8?B?alNBQ3NmWDVVN2sxSldkZ2Z3cmxlSnFjNncwOXlrNklSejRYbElYWXBrTFh5?=
 =?utf-8?B?OWhob1hyNmRkRWMyZnJvbFpHUU0rbTdTVjc5cnFaK1MvV3BEejIySFdRTE5i?=
 =?utf-8?B?N29waFA0b291U05kMHdqRkJ2akttOU1QYk1CaWhFTDhUS3RLTVNCd2ZlMTFH?=
 =?utf-8?B?bTAySjU4OWdZZHo0bFk1U1dsbVRaZTNFSGY1U1NrNkM5Q1BGV29JYVVnSUZO?=
 =?utf-8?B?aEl6ZWlkZ3ZFb0gxRHY2eE44NEZ6T2RVNnNwYmdHa0xadm11Sms5dTN3MGNR?=
 =?utf-8?B?NmlaamVUOXZLTUVlR3V1SEpQa3Rxb2xxamEzMjlRbTRzQlloZHRZaHF6K0gx?=
 =?utf-8?B?Z3dMeDVqUnNJbEZzekJMNy9WT2RIazB6VmhDQjlTUWg0TVhSclZtRGF1ME0z?=
 =?utf-8?B?S1pQQjVoclhvMTVubEVaUGI4OXZhMmpuL2dwUGpBeUlacEpLTXBTSnpKSU1k?=
 =?utf-8?B?YVNqbTF3ZjhMVEtwa0ZnTkRQMk5hdldHNVJGUVJrSVVyVFdMWFJiRVVGd2kx?=
 =?utf-8?B?emczMVc3UmQycDM0WkpTOGczUVFYazA5L1Y5UUVsR3B2M1ZoMWdScVlUcmxs?=
 =?utf-8?B?K0V2Y2l4eGgxWm1SakNkRkpYVnBtQUZ1UUFMYWVoK1ZQQW05eDVmQ1gvVEZi?=
 =?utf-8?B?d09SMFg2NjhCZDBEM0lHcTlMNTh2bjNSQ2tvcTBXcitVY0dSMWw3OElwekdh?=
 =?utf-8?B?akUrQlJ0ckowb3M4N3haUytMNzkxWlVCZCtVRERRaFQwTC9Ta21RQXhJK1lM?=
 =?utf-8?B?c0VQOEtOczFSMWpyRDJTNXVNVE1ndVJkSlBzVEdGL3VPd3dvbmp0R21QQVBz?=
 =?utf-8?B?VHJWbHh0OVNoZlBiSUVnV1pOZzMyZzVINzZRc2xHWEg0MHpDSng3dnUzd1Yw?=
 =?utf-8?B?dVN6NXhXV3V6RVlPS2FTLzZiUE9DR1pJQ3g1eHlMODFGcVNVeXZOZ2I1RWRX?=
 =?utf-8?B?QjRlWEV5Rk41akJLWklES09LMmlXVHNNaDlCOE5zUEkvUXQvLy9mdFFidnRN?=
 =?utf-8?B?MUM3NnFKMWJWNDFKZDcxNWhaKzErZysxeGNqNEQ4c2dUSkNLbnE4MmZwU3Vs?=
 =?utf-8?Q?w5QEbFfsrKcxB7Aoa6VlZF1hv0cxCEtEIr97Tnl7aUnUo?=
X-MS-Exchange-AntiSpam-MessageData-1: sQC6U7UbfG+sDA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8e08cce-69d3-4641-a004-08df5034e472
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:01.4061 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K4UcwlrsPtXlEvqAL1lwkD7yrzV3tnn5IB3gzHlWbHhoZSwucGIK2W6QDS2iNT0MQHC3+QQULqTIdl3BBNtm4A==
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

Set the instance aperture bits when invoking FECS bind_pointer and
wfi_golden_save methods in gf100_grctx_generate. This is needed for
non-VRAM memory. VRAM encodes as 0 so the value is unchanged.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.c
index cb390e0134a2..3456cc136c17 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.c
@@ -1440,6 +1440,7 @@ gf100_grctx_generate(struct gf100_gr *gr, struct gf100_gr_chan *chan, struct nvk
 	struct nvkm_device *device = subdev->device;
 	struct nvkm_memory *data = NULL;
 	struct nvkm_vma *ctx = NULL;
+	const u32 aperture = nvkm_memory_aperture(inst->memory);
 	int ret, i;
 	u64 addr;
 
@@ -1492,7 +1493,7 @@ gf100_grctx_generate(struct gf100_gr *gr, struct gf100_gr_chan *chan, struct nvk
 	/* Make channel current. */
 	addr = inst->addr >> 12;
 	if (gr->firmware) {
-		ret = gf100_gr_fecs_bind_pointer(gr, 0x80000000 | addr);
+		ret = gf100_gr_fecs_bind_pointer(gr, 0x80000000 | (aperture << 28) | addr);
 		if (ret)
 			goto done_inst;
 
@@ -1528,7 +1529,7 @@ gf100_grctx_generate(struct gf100_gr *gr, struct gf100_gr_chan *chan, struct nvk
 			goto done_inst;
 		}
 	} else {
-		ret = gf100_gr_fecs_wfi_golden_save(gr, 0x80000000 | addr);
+		ret = gf100_gr_fecs_wfi_golden_save(gr, 0x80000000 | (aperture << 28) | addr);
 		if (ret)
 			goto done_inst;
 

-- 
2.56.1

