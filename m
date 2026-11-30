Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA15606A6B1
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I0TXz/d6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CB7F10EE21;
	Mon, 30 Nov 2026 09:30:35 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7FE610EE06
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nA69qjoeokXt0nmqJ1ivEdTYLl+uo7NdxVfoJnBZ2mAtwqVgbxKVxhJ5pAOdGyeo4C5xpPF5co3TX40uEz/VXLu0qasawJIEQL3soChuNbl7gQKkyi5T25fP3a5ws1sOhNXdg4eu2QhYD6ybwGcqvoyMsaaFTs4gln4B5EL+wBG/szK6r2ICLZDKNs15OkkFQUuWDremDUyHjPtOx66PKv89sLU8mRHjipKoVzxQqb6gkDE35bVXIpQeP0M2+9G2ekOwzfBTZuked6nqBLZwDp3gIaiLnxJCya0cgHbCX2ur2l4Lq6ooOoV7ID12+vwVKL/omzehmLaJzA1/4zXu4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2PYRVpfpB9WEWjBJ8L7A4Q4aLPrntfY50jbJTMJWgsE=;
 b=wTUn8JiQlxCv42vTjMJxxLL6MecQoHjfU9xqkiLS/m8IjnaFkb16Pq8njCEem9eFsInriFJih8vEtjN6kRQpAadmpsKL8m1tcAGchTG0bzHD4smeh20Kkxl3NjIliJYU3WTIXc6KlM+FSSkqaObNsFDRMltiBWWwE8TEbCV/p0SUv1QKu0UAkUOnDF53bQE13E1kc6wqEeWbwvD84I5ryPoZBNtNFtyVaWlU7nxbBvCFa6w0oDqN6q65LTg/Q5pT8ZDIy9QMej5bn9vTq2pYiZkkAdarymxN4PRNtj0+3NtUWyX8b/QAVpK50400xGTXw1ALWHZ3dsH6M4kCJyRVsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2PYRVpfpB9WEWjBJ8L7A4Q4aLPrntfY50jbJTMJWgsE=;
 b=I0TXz/d6sCp4hY9mQGLtpn6Qs1vdQoY8XXPVG8YFRW8o13AUqoCRtpoIKP5sv7qVAQ4UwSBunPgLOaYV4Qdc0dGqnrxQ8bubzco9TXiOdv4HDo0pvGdbdE28nT2tTCAIzBHi++EVlHPiH4VWdGSoXOlQnb9/tHqDG0+aXiRKwBf+E6qNZfKl/x8j7V9ut0GEOqVuwvocxt5yRi2CcGud+ZBWqXsRaUAOO8okE82b/Z6iv0rEE9BBlfcp7Zc1IpLEfawIJpBVSdNyuMLBTUzho3R9rAKAbUEawbdqTGoAc9ROKHV5wzSmUgMVYDirgLyuCQIsBQPmQuVtFIW9K5z1rg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:29:30 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:29:30 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:37 +0900
Subject: [PATCH 13/14] gpu: nova-core: gsp: add the r000 load-and-execute
 bootloader handler
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-13-cb94f87b5674@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCP286CA0125.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::7) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: 80350bf6-6c5f-4894-a942-08df4ec46f40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|261009221227099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: cIoSsUIyIz4Wi0XGHJ3EwwImrYlB+EJbb+Nu1TPQuTGNgMrcURvld3Xrk19XqPS1WUNDvNs+EPeYjbdXZ1XE4tPHQzouIxiPKbPZxiB3qJgW46xSB2aqy50JkxN4/StYhp1oMUkho3OHgZZhd1cMCw02fxDQBj+O+pSb5Z/eSMk+Z57CI1pq92daCgv6Grgg+sutsliKtPVpoUmNyZnuH4CPd3K+Fv3Ar+yxVzLWcxeZGOzOnRMKjZZgwZKV6MUss+p7wxzUz3LM6UYbD9kk51fVRAQrKUzJxce8AurpZOUAMKXi/iCEmwV8EtFjTZ4kmLC8uu6t7eHLSDAx+bSwxlSU/VS5IjXVwFLynM9lj7P27C2y+A5R2nkMxUceDo6EcsBeIfazF55FCE5UXqu8bij5AFCFmtwxbmX83AS1x/fz/2MmToHFvsMqaBsgFURb8Atxran4ZKadDZJHO/8eujWfwVC+JlOlDdRac7T/2Ox+ACIbDQ8XF5FGnojyU/ayJRXLybyMeAi0p7ApaujXx/3bscMFXlvlEZKUpBHc4VcO04bDCbWasSm3mUEX36Ofggu7oUnvRE929ntASfRcdNspR9uAdNDod3BOxznBXg1shO8aTZkwoz6VKlaGJ4WCBhASK7OgcJlezNZqX+IunJEGQjaBZFfGpTjTdXLi5UA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZmxiZmN3SFhkVjJaNU9nTEFROWF2SHlxcjdLd1dweUZhNVloSm9xWmF2cVBG?=
 =?utf-8?B?YUZnbHNaZDhHWVFGWUVaVXd1a0tRNTdCclJqVUU1UFZkT1hxUGFXMWE1T0xi?=
 =?utf-8?B?eVFTVzExSk1KOG5OQnBYNEhYQkdxTjVpUkUvbXJ6UFJ4UVg3OFdSbmVHUmgv?=
 =?utf-8?B?ZEhtRlhWMi8zQlcxMysxK3puK24ybFJDRndTS0FORUJqSnhDOS9UZW5zZDMy?=
 =?utf-8?B?T3ZETEV4UlJuMGhncGE2UDhVZHlJUFArZWZwZHpld1JHVTNoY2JnME91VzFD?=
 =?utf-8?B?bi9KaWJTcDlqckpZeVA4RHZCQVBsT0ZiT0RER1d0MmV5d1pkMW40SGU1NTRa?=
 =?utf-8?B?WWZoMTFrRnpmaHFEZXpuTDRMYkRPL1M3SFVXeGVXemp6V1VGQmxUUDhDMFlj?=
 =?utf-8?B?NXdtT1F4VW5wMEgvYVFRWFordERPM2pSZ29jTmtmZGxjb20zZFYvcFRVYW05?=
 =?utf-8?B?Ym93MHBRVDMrQTUrMThTdjVpY212VnZiR05qMXRGNGpQalN2M012MXptaEgx?=
 =?utf-8?B?RHE4akE0K2NTM2x4QWoyREtGbnhUZVVmQVhsUHE4bmUwb0g1NG5iZno2MUN4?=
 =?utf-8?B?UkdCbkt4TGlUSDFFbWxGWkVqbElESjhqaUczdTZvNzNSWGtxSVdXaUNrbEJN?=
 =?utf-8?B?d2xVcDJkQ2NRNzk3d0kwN25DZS8yQmxNdkltVzI0WXpXd3dNc2xQUlFYd0lO?=
 =?utf-8?B?NWJnMit2RkE5azNydisvSncwczlNM0xrUW9pWW51NTZPaThxVjJpMHdjcDFU?=
 =?utf-8?B?YzRFTndDRHlVYnJCZUN2L1dLS2xWS3AveE9vNXVSbDhBdENiUmgwbXhjUlpx?=
 =?utf-8?B?dzk3UDhYTmM3cnQ3OUxvT29oaGRyNjJrVDY3ZGdIN3pLYUoxbjZpTG5tMXZh?=
 =?utf-8?B?UGFWNzh6dVVsaXE3L2JVdTFlWDAyakFJREVyT1dBZHBKTVRBSE4rbjUweGli?=
 =?utf-8?B?TS9FcElJeGdKS2dWMlpTMFFkSzhOUlB1OHJEcDFJeVYrS0dnZHFHejZZRklO?=
 =?utf-8?B?Snc5YnMvN3czZjdVTXJwZHRpVDl3dzcvK2I1MVBEZEpmQWdsSFlKdGJhRHZI?=
 =?utf-8?B?YldqcEpDTlNpL2NGUGNxb29mUS8wMTMwYU5ZNUs4VGp3UmhmOWZadERKbVZy?=
 =?utf-8?B?VzE3R3RlMUgxaGZCMXRLbmwwbW01cTk2L2JJTU92WjYxcVE2NFVXV056WmRo?=
 =?utf-8?B?OWFxZ1hxY20yWGp5anpDT0kvOUdYOFVDb1kxM3hHOG84c01sUEhXdkdFS1Vv?=
 =?utf-8?B?a1N6endQNWxXOFB3QTVTUll1S2lCZzRUVnFwdVNIcjlQdDFZZlZzeTZuQnk1?=
 =?utf-8?B?VFZLVEU1U24xYUptaVd5MFBUYlNCTncwMVA0eWF3SFNvTnpRRm5mRmp6aTRj?=
 =?utf-8?B?bXhVZU5BaWwvOHl0RWZ1YnVVa3ZGL0M4UFNqMjEzUk4xN09aM25VMmU2Vnhm?=
 =?utf-8?B?Q01JTnl0eEFsekxIc2ZBTW4xOEhRUjRSMGhXWU5GYXpyVmcxVHJ2aURVLzRZ?=
 =?utf-8?B?TTVTSE1lS3IxY0hwZ3czMVpkNkp1R3hoN2xTdzUzNmoyQ1VscVpFNUIzZHpj?=
 =?utf-8?B?Nis5MDZqU3JEVnByejcrbVlicExuTG1Gbm5WbnFYZUZaZTdlOU1NWWovQ1Ev?=
 =?utf-8?B?NHlqTXFISFJzS0tnSlBHSG5NbmZ4aTd4eFpWdU5TRi9XNnhEL1JySFNkODgv?=
 =?utf-8?B?ZDlzdWU3NllRbHpONEVNODhCdytDQWxtZlVTeU4vQ0Z2RmU5Z3pnekx4UDNH?=
 =?utf-8?B?aVVubnFKMGwxbjk4cmdQNzhJbTd4SHA1RXhCc3Vxb2NVc2JYWTRVYXpiNXlr?=
 =?utf-8?B?dVVaRjg4SlplWEY4U3ZITlAyQnJaZDl3Nmp6VGVaem9wK0hXWFl2TjRrbW1M?=
 =?utf-8?B?Ym9iT0ovQUpCRklGcThJT3MzWWxCWlJQQ3RkOEtISndldytrVi9hTi8rU1ov?=
 =?utf-8?B?bm9YM2dxRWxGY1B6Qi9aUVdqc0RZeWJwc0p2akY0dC9ZREtuRkJqRDRZZzl3?=
 =?utf-8?B?N2gwQnRXNVBWdkxyT2Eyc3BkZW9IaWFjcmNDQjV0c1N5Q2d5UzZTK09LS2Zk?=
 =?utf-8?B?ZkcwRzdETlp3NXhNVmp0cXhyVzY2NEpJNXp4b0g4MDZlSGFXVVRjY3ZFblRp?=
 =?utf-8?B?VVp3eGMyek1OQVdtWDR5OEpCUjRJUGFEelJkMlpEMkQrdXhuRzd5VnVhaEVj?=
 =?utf-8?B?eVppM05FMlhWSTVmK05kQURZZm1iRTArR3o3ODVobnE2cGR1V1FkQ01iOFM0?=
 =?utf-8?B?R04zaWVyUGx6Tmxwd3I4UWt1dDlmTXBGZkZLRHB4Ni9ubnM3QjY5WDRmaURj?=
 =?utf-8?B?Y2xCQS9OL3pmUTBDV0hXcHBZR09LWE1IekE5QTRrSEFPa3NWcUU5bm1zUmFt?=
 =?utf-8?Q?b7UGaMzMIc5bnRkjqJY+ATmknsfMqeuCe7B2q1HYxQF8k?=
X-MS-Exchange-AntiSpam-MessageData-1: 5ScX+Hbg0hlCwQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80350bf6-6c5f-4894-a942-08df4ec46f40
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:29:29.9410 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CXj/+8/5882e2J90r+r4MAoydUc0Zv0Ono+TJHIOn21ATZ0xlZONqMq2ig1zwavbo7U5GyIPRoFL0LcjI62H5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999113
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

From: John Hubbard <jhubbard@nvidia.com>

On Turing and GA100, the r000 GSP-RM requires an image to run on the
falcon core during boot, through the generic falcon bootloader. GSP-RM
is suspended while the image runs.

The driver runs the image on behalf of GSP-RM, in the following steps:

1. GSP-RM raises a load-and-execute event, which carries a descriptor of
   the image.
2. GSP-RM suspends the RISC-V core.
3. The driver waits until the RISC-V core is suspended.
4. The driver resets the GSP falcon, which selects the falcon core.
5. The driver loads the bootloader and the descriptor into the GSP
   falcon.
6. The driver starts the bootloader, which loads the image and starts
   it.
7. The driver waits for the falcon core to halt.
8. The driver resumes GSP-RM on the RISC-V core.

Nova-core has no handler for the bootloader's load-and-execute event.

Add the handler, which performs steps 3 through 8.

Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[ecourtney: zerocopy derives for `GenericBootloaderParams`, no `unsafe impl`]
[ecourtney: derive `FromBytes` for `BootloaderDmemDescV2`, no `unsafe impl`]
[ecourtney: move MAILBOX0 check and resume to `handle_load_exec_event()`]
[ecourtney: module doc's FBIF sentence moved to the HS binary patch]
[ecourtney: move some methods to be impls of `GspBootContext`]
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/gen_bootloader.rs |   2 +-
 drivers/gpu/nova-core/gsp/load_exec.rs           | 140 +++++++++++++++++++++++
 2 files changed, 141 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index 7e53f287ca2a..b4631cf9e76c 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -46,7 +46,7 @@
 /// This has to be filled by the GPU driver and copied into DMEM at offset
 /// [`BootloaderDesc.dmem_load_off`].
 #[repr(C, packed)]
-#[derive(Debug, Clone, IntoBytes, Immutable)]
+#[derive(Debug, Clone, FromBytes, IntoBytes, Immutable)]
 pub(crate) struct BootloaderDmemDescV2 {
     /// Reserved, should always be first element.
     reserved: [u32; 4],
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 6d832cb9ec24..4dbb27dc03a1 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -29,11 +29,16 @@
         Falcon,
         FalconBromParams,
         FalconDmemSegment,
+        FalconFbifTarget,
         FalconFirmware,
         FalconImage,
         FalconImemSegment,
         FalconSegmentSource, //
     },
+    firmware::gen_bootloader::{
+        BootloaderDmemDescV2,
+        GenericBootloader, //
+    },
     gsp::{
         cmdq::gmc::MessageFromGsp,
         GspBootContext, //
@@ -172,6 +177,88 @@ fn handle_hs_binary(&self, params: &HsBinaryParams) -> Result<u32> {
                 );
             })
     }
+
+    /// Runs the image of a `GMCAPI_CMD_EXEC_GENERIC_BOOTLOADER` event on the
+    /// falcon core of the GSP falcon, through the generic falcon bootloader, and
+    /// returns `MAILBOX0` once the image has halted.
+    ///
+    /// `params` holds the descriptor of the image. The generic falcon bootloader
+    /// loads and starts the image that the descriptor names, per
+    /// [`GenericBootloader::run`]. The handler:
+    ///
+    /// 1. Checks that the descriptor in `params` has the size of
+    ///    [`BootloaderDmemDescV2`], and gets the FBIF (Framebuffer Interface)
+    ///    target that `params` selects.
+    /// 2. Waits until GSP-RM has suspended the RISC-V core, for up to five
+    ///    seconds.
+    /// 3. Resets the GSP falcon, which selects the falcon core.
+    /// 4. Runs `bootloader` with the descriptor and with
+    ///    [`FLCN_ERR_BINARY_NOT_STARTED`] in `MAILBOX0`, and waits until the
+    ///    falcon core halts, for up to two seconds. The image halts the falcon
+    ///    core when it is done, so the handler learns from the halt that the
+    ///    image has finished.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if `bootloader` is `None`, if the descriptor size in `params`
+    ///   is not the size of [`BootloaderDmemDescV2`], or if the address space and
+    ///   the cache attribute in `params` select no FBIF target.
+    /// - `ETIMEDOUT` if GSP-RM has not suspended the RISC-V core within five
+    ///   seconds, or if the falcon core has not halted within two seconds of
+    ///   its start.
+    ///
+    /// Errors from the reset of the GSP falcon and the run of the bootloader are
+    /// propagated as-is.
+    #[expect(dead_code)]
+    fn handle_generic_bootloader(
+        &self,
+        bootloader: Option<&GenericBootloader>,
+        params: &GenericBootloaderParams,
+    ) -> Result<u32> {
+        /// Expected size of the descriptor, in bytes.
+        const DMEM_DESC_SIZE: u32 = cv!(size_of::<BootloaderDmemDescV2>());
+
+        let dev = self.dev();
+        let gsp_falcon = self.gsp_falcon;
+        let Some(bootloader) = bootloader else {
+            dev_err!(
+                dev,
+                "No generic bootloader for the load-and-execute event\n"
+            );
+            return Err(EINVAL);
+        };
+
+        if params.dmem_desc_size != DMEM_DESC_SIZE {
+            dev_err!(
+                dev,
+                "Generic bootloader descriptor is {} bytes, expected {}\n",
+                params.dmem_desc_size,
+                DMEM_DESC_SIZE
+            );
+            return Err(EINVAL);
+        }
+
+        let fbif_target = params.fbif_target()?;
+
+        self.reset_gsp_falcon_after_suspend()?;
+
+        bootloader
+            .run(
+                gsp_falcon,
+                &params.dmem_desc,
+                fbif_target,
+                FLCN_ERR_BINARY_NOT_STARTED,
+            )
+            .map(|(mbox0, _)| mbox0)
+            .inspect_err(|e| {
+                dev_err!(
+                    dev,
+                    "Failed to run the generic bootloader: {:?} (mbox0={:#x})\n",
+                    e,
+                    gsp_falcon.read_mailbox0()
+                );
+            })
+    }
 }
 
 /// Payload of a `GMCAPI_CMD_EXEC_HS_BINARY` event, which describes the HS binary to run.
@@ -291,3 +378,56 @@ fn boot_addr(&self) -> u32 {
         self.imem.va
     }
 }
+
+/// Payload of a `GMCAPI_CMD_EXEC_GENERIC_BOOTLOADER` event, which describes the image for the
+/// generic falcon bootloader to run.
+#[repr(C)]
+#[derive(FromBytes, IntoBytes)]
+struct GenericBootloaderParams {
+    /// Descriptor of the image, which the bootloader reads from DMEM.
+    dmem_desc: BootloaderDmemDescV2,
+    /// Size in bytes of the descriptor, as GSP-RM defines it.
+    dmem_desc_size: u32,
+    /// Address space of the image: [`Self::ADDR_SYSMEM`] for system memory, or
+    /// [`Self::ADDR_FBMEM`] for the framebuffer.
+    addr_space: u32,
+    /// CPU cache attribute of an image in system memory: [`Self::NV_MEMORY_CACHED`] or
+    /// [`Self::NV_MEMORY_UNCACHED`].
+    cpu_cache_attrib: u32,
+    _reserved: [u32; 4],
+}
+
+impl GenericBootloaderParams {
+    const ADDR_SYSMEM: u32 = 1;
+    const ADDR_FBMEM: u32 = 2;
+    const NV_MEMORY_CACHED: u32 = 0;
+    const NV_MEMORY_UNCACHED: u32 = 1;
+
+    /// Returns the FBIF target that `addr_space` and `cpu_cache_attrib` select.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the pair selects no FBIF target.
+    fn fbif_target(&self) -> Result<FalconFbifTarget> {
+        match (self.addr_space, self.cpu_cache_attrib) {
+            (Self::ADDR_FBMEM, _) => Ok(FalconFbifTarget::LocalFb),
+            (Self::ADDR_SYSMEM, Self::NV_MEMORY_CACHED) => Ok(FalconFbifTarget::CoherentSysmem),
+            (Self::ADDR_SYSMEM, Self::NV_MEMORY_UNCACHED) => {
+                Ok(FalconFbifTarget::NoncoherentSysmem)
+            }
+            _ => Err(EINVAL),
+        }
+    }
+}
+
+impl MessageFromGsp for GenericBootloaderParams {
+    type InitError = Error;
+
+    fn read(payload: &mut SBufferIter<array::IntoIter<&[u8], 2>>) -> Result<Self> {
+        let mut params = Self::new_zeroed();
+
+        payload.read_exact(params.as_mut_bytes())?;
+
+        Ok(params)
+    }
+}

-- 
2.56.1

