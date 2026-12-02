Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD21606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V+iw5DGR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E77FD10E950;
	Wed,  2 Dec 2026 05:27:47 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E52E10E93D;
 Wed,  2 Dec 2026 05:27:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XwMNmfQpNtBk9Ncn5PZt7hveufmd0xA4NyZt7VPyaTCc4FsvJV2pbFvXluDV+8HEw4OjeMA4ZMiUfG01aLubERbtVGOHQ/TPqbF3sE+0ZmAnvkrLZFXFiURJhcimmmyhLJVrWq9bs8yJ9llRbsQVAhNu1+XR8YvSBWLpmBe/YUq2NEaYLOnIPaIO1dg4uzfPchePO6sBDlmKVs4tfI5ZVvNHIzq875qYDWY4OOETThuIlmKqDvLy5ZKYQzBNaLEL+dY8nLr7yehLTCYMbUJhg/T0PnaGQ7qfIxTSjEGqYVysURBfuvVpjX3kLpbh96+LpNbVINZDkgYPwx+q/LsO4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dGd3aj3pF/kKdagmWSfWncqnL77kJkybWdCjVS+H2q8=;
 b=jVdT/RTGpsL7FcU8zkco6QccvDnu7sVk3opwyNOrs/MPr4Es43+nzwq+3MDJStSVImRbx1xDOdAXwpDZQ4hn289AyXmsEgo8aneZPUY529JnrAuVlWfOFcy7XD8nddKx0k2k1EFz99+B7aWwsAeGtdcnCLmV0VIj4dHQGudefhQ2KemP7VDpFZVZ84KI2bVFONGt7JR1eHUjlBHnamJzfIXXVPdGpDaMYT4iDG+df0mDh6lbZalgCLSlozv2gCm+B0L1WtofEvf1jjEJ1suOalT/2wgHu+MVxHQ3i19p7g3CQQT2uh8KF87GZtw0+AolIwP5Tojai1EqvDmQU5VDBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dGd3aj3pF/kKdagmWSfWncqnL77kJkybWdCjVS+H2q8=;
 b=V+iw5DGRgnY5jBoTcj/IVN6L5DTJl1kQL1iyAGxWy/vTWQ8Kl27RHC3RmaevgjY0KWwL5z7Lqbncl1eYbvtH9tRB2fLQHcS2hW6rPOJPsYxk4z+o950ZQIzDR4MjJ+A3Urxh4qJ5SF2ow4K92WpeKHj1bUOLCxXH74qlLdP4+ziWGKpF5eYGk7pVjYVGWmYYooOUXPtwuAEu6Kb+xXyRva/miu38F9KUfk+Y73A7RFVT6cASYxQpenpWqMTDQgXEFBbvV1PzwdgM0ODr1Qgh87axCnLbKutQZ955fVFFwQLzQAoqiXGAKVU77rECP6jkxf1vnOOGgKo+1F0lfROHSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:27:21 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:20 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:28 +0900
Subject: [PATCH 10/19] drm/nouveau: Allocate Volta USERD in host memory on
 VRAM-less GPUs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-10-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYWP286CA0024.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::9) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d08d3c4-7d5a-4169-24a5-08df5034effe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|56012099006|11063799006|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: ppFMcu7NzpoWsDM90lCc1jF3Um199iiRLux1X5vafdYMtnys/CKBXrwEVtdVaW+NePoVaQlJSkaMSJRe3QEOOIzIdnqjbrbyHKqtiZ/pwzlbFCA0wjGygJXa3xFjwK/ceG6ZnhmFQB/PponAVheb16x6ibejf6l/bZbesOlh3q+h/PwEfyDpryD/negncPrQR69RFyTJb0uy53idAnfAb+DNellPVwbrI6jVsQj7vZ9WdtRc1WzTHhQDmLF6G467GRA3IZQ5olZgh3CBRgkb1C4GsA0a/OxvEplljUWjPWcoMegRx03RJ5xuJSrpfdqtycYGoONJncH+GTZTnmO4ZIBL3Mu2U1mIXgR+NJ/dDoH/FUefQ5dEbaq8HwSGr9P168BHSr02AqeyxMLnLOenAmNnHvR651sQKM0WL9eFqo4dL9lEHVHY9u3rwB5C0Lo6P9yRLEG9iNuS8bl6KhMBBClCDnS0nTXDHMIWHGUcQRdHC0q+DoUf7G0SOuP67u4D6ucXs1EWnv4MNGkeIDzzpZTgm//Wsw4tTkSnVa6GU4bSFGvs5cU71JmPebAP/hPxtbttNfcMJpU8RvFs0D4ormWFVG7+/rMFqzDVmiJiPkZMUyvvZNkOitWTWV+lxVVcX7kXKrm0k2Z2bn220q/w7fwIgnOn5vJ9LwrvG92I/mg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UXdycEJyM1hYUlhnTHVzYzNuRW80dkh0WjZBV01ZVmMvQnM4M0QrbFRHT2dh?=
 =?utf-8?B?OTBDb21vV1VTeGRtaTFnbUZ0UTgxUTh3L296M1FiMFp3eUtFeFRKZzdNMlND?=
 =?utf-8?B?K04zdEsrZXlqWVhqT2J2TVBQRm9jVC83QjVvTW5zbGg4NnFDZUszN2RiUjk1?=
 =?utf-8?B?UThXekJGQ3d1UENjalo4YVRvcXdzRlk3YkNCMWtaTVdrMzcrQmFiZExTMXFq?=
 =?utf-8?B?dTdhQzhjTFZ5TFlwZGg5UTZpNkhYdG8wVWo3a0xsTVAxd2tMQ1NkR3gxQnk0?=
 =?utf-8?B?ZkVJcDJSb3l5K2YrOFNzMVYzWVpqVUNSaDdCa0l0UmR1Slp4YVNhK05NenF1?=
 =?utf-8?B?Zmw2L3F1MkdVRDlUaUs3ak5GdTMwOE9EQ2xsWGdENjJ5RHZJVE02c2lFZnpH?=
 =?utf-8?B?TUt4L1V3YTFRWU9mNDJmRCtPbVVuNHgzdDZqU3pnZVpITFVBZTZyWjBRWGRp?=
 =?utf-8?B?SEtXWW5jeWxsQnZqNXpMT0tDVkdZZXVaK0drZTFVOC92VnZSa0hndVJzZnBy?=
 =?utf-8?B?NEpFWFl2YWVjeDNYQ1M4M05ZVk9QK2dyNmZLdDhVb3pSN3ZUZzJDb29zRzFV?=
 =?utf-8?B?L2VmK29jMVF3bllOTHM0MlR0dkM3ZnFLeWNVNXk3VDJ1Q3laQWsvOU9yRldS?=
 =?utf-8?B?UWFncmIrL1RwZWQ3K0JVVXpOMjJiUk9yWlo4RDl1Vm5MQ0k4NHFzQW1Ub1Nm?=
 =?utf-8?B?UitwVUpDaGhkK0F2ZVUzY0dqK0t1RHIwdDNycTVlYVRTV2tJUFpOeW1aUjdr?=
 =?utf-8?B?dlJ5cUw0MHhseGluQThOMWlRVWxnUWQveVF0ZEhIbnRHU09uWVI0RVU5djZq?=
 =?utf-8?B?Z3FYQWZSeFJxWkJSVThOdm13U1F5VGpnQk1uZDBoK2hJckl6NkJSMWc0Y2U0?=
 =?utf-8?B?czY1ZDNyQzcraXpLUVdoMXFzRnpDbmVUQlQzaDY1aW5oQllqckNKRk9JYnNh?=
 =?utf-8?B?WHBLNmVDNHpnb2I4dy9LZ0xUdjVzSndYRkVscUcxLytGT2RKR2ZaWlpGd3p1?=
 =?utf-8?B?WUU3ZWpUQ1ZGS29ncnRrQmZVMHJOV1I2ejl0VksrcVVqQ0c5UFVxaCtkakxi?=
 =?utf-8?B?ZGJFbEZPWk44YWNzL3poYmdRaTFlQ1lSNDQ2b3orMWtmVmRDdTl0YjE1YjlW?=
 =?utf-8?B?NDh2QmlXcDVnNE8zeXNqWE1mVWVYZFNVcEFwU2JHeXdRNU1tNnM2cExzYkhP?=
 =?utf-8?B?dS94VEpqUXZkSVpPeG44NFNJcnVGQjNjeDBCT0twejJuVTk4dDloSXAyZFpm?=
 =?utf-8?B?OHpWOHVVZWh0OEdlUWtqZVZub1hkMDA1eWxCS0liY203NlVuT2ltc29RRlpr?=
 =?utf-8?B?K2c4WHdPOWlqRWRQbi8xOWhSTkdjaXF3Y1lWcmhrVUMvQnpZRE9rbW9ROVJS?=
 =?utf-8?B?WE0rY1V0UlJZNmpzZFV3UytRL29kcU5sZ1MrdEhuZ0tEK09EVHpKRDZxYVJM?=
 =?utf-8?B?TGtoeG9mNkh6ekxWUlBmM21jdGlrVHV3RDdOVE5tbkVvKzR4amxRV3ljTnZp?=
 =?utf-8?B?cHJVNU1sRUljeDZzVWZuRDdsYnppQXFXSXpUR0hhdWpwSmJ0U1B3SGxabjho?=
 =?utf-8?B?bjdlVUxja2hWOTJyQlJOb3pzLzBxR1BDRG1seUJjbEMwdUtpTW9hdi9VZ1N1?=
 =?utf-8?B?b0w4RDZoUmdiN0NKeGFKdmc0Y3JMWXpRMzR2emg3aDFQcXZFdlJLVVBVUTkw?=
 =?utf-8?B?N1EyOGJHZ2RMRFRLV0h4cldPOWJ6NDMzb1FxaThZeUpYRytidkRZYUxDZ2Vq?=
 =?utf-8?B?VzUyRDVBVDNWVDZ4Yjc4dXRTQUFlTFRXTzhCM3I1cWt3VTk2aUhhMXZTOGpy?=
 =?utf-8?B?Zi9vT3FzdFJiOGVyRXFlT2IwRldCU3p1OVFERjNubHRIdE12bThZVGRmeC82?=
 =?utf-8?B?L3BtRm1sa0cvSlFDamo0TUErYXFWenlzZnhxc2taM3kzMXdBNGNxcHlBK2M3?=
 =?utf-8?B?N2JQUTdpYmtsaDNES0FOUEgzT0wvQ0ptTm1zQlhvd05KeVB4aGFkU05VUnBU?=
 =?utf-8?B?UXpINGI2RzNZOEJWci9Od1J1NU9mejNLcXhiSnJBYjB1dHVaTXM1VkJSTG9F?=
 =?utf-8?B?ZHJYQWhZZ3pQYXg3QldabWdMMFMwM2dzUkhMeVR1ZlBhUk1FSGUzbmgrOHhE?=
 =?utf-8?B?YkZYUEdmdVRoRTNqdC8yTGk2c1FZbGtqeEtud2YzMFFROS9GeWFlZXhpVVZN?=
 =?utf-8?B?U2hLTXFzOWgvOU1GNkNJVGdzNTRQeExMY0JaNEVRVnZDNE45MTlYNXhXR0dn?=
 =?utf-8?B?L2ViVFRFNElmUVd0VmZlRzd6ZDJLc3pWWm9tMDFtTXBtbDZtVkxkeW41TkVH?=
 =?utf-8?B?ZHlLZWtIOTg5UHVsTEtrdVRnN2hId3hPMmJkeU9pRnBaclhnWVpPR2d3WlhU?=
 =?utf-8?Q?1eqO+WgKkm7xHvkuDbwK/Ezlecu+BhNbYWumHm1ilhdiE?=
X-MS-Exchange-AntiSpam-MessageData-1: IJiNYhCZes6Q/g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d08d3c4-7d5a-4169-24a5-08df5034effe
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:20.6223 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yqmOULwHH78JXJZ1CRU60AHZ8HdylanVBN2FovpXCb81fVcZ2Dsb/MkYWWCgihFk5f+jd4wNprUNLH7+Vh1pCw==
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

nouveau_channel_ctor currently allocates the Volta USERD page in VRAM,
but GV11B has only system memory. Request coherent, CPU-mappable host
memory when the device reports zero VRAM.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nouveau_chan.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index f142f6310596..a96475ca3d02 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -326,8 +326,10 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 
 	/* allocate userd */
 	if (hosts[cid].oclass >= VOLTA_CHANNEL_GPFIFO_A) {
+		u8 type = device->info.ram_size ? NVIF_MEM_VRAM : NVIF_MEM_HOST;
+
 		ret = nvif_mem_ctor(&cli->mmu, "abi16ChanUSERD", NVIF_CLASS_MEM_GF100,
-				    NVIF_MEM_VRAM | NVIF_MEM_COHERENT | NVIF_MEM_MAPPABLE,
+				    type | NVIF_MEM_COHERENT | NVIF_MEM_MAPPABLE,
 				    0, PAGE_SIZE, NULL, 0, &chan->mem_userd);
 		if (ret)
 			return ret;

-- 
2.56.1

