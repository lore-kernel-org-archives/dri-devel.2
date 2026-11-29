Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6E7606A32D
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 02:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OqiDMREQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A94A10E3FE;
	Sun, 29 Nov 2026 02:56:11 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E23410E0B8
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:56:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fphd5SMlz6nhz6XrocxGhWYqWdteVzAJ5d3QnJx/TX5UEKXMybzLr1s5ghKfatb364C+dm6gPr2uuJlIswrV5mHvz6SKLmfMEkJFZNJ7aXKep8ir4gREpuUw2oA00tMH/+1OJIySSuvERoWL+vGhant6PIQ/x/OGZ4LXzsLFRcuCQE938wc4+72jlSHXMRUL+jbxmPdE3xRKq3xvpChVS/03ntiDHTYcRY4fhOe0htWykFDyyWEl7fwMt+aPv4REx9B2yf4sYInvDzQpbB65OgM7bMVUzRKJxpaJfqcz//qNe1+XxVTCWbQwmXXJt3OYq848GY9kBh2vbKnm62WbGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FcJO/AqNevuF56bP4aqM3aC4RXR4jBAczHvZVFQhyuQ=;
 b=qKTDQKXqpcM3xsbi/u+7kZbi5DNcVTvDZt54p+X0Z8RMmb3uog5RyBl8AvLj+nrieWTBFVujNoTpQonabyFJ41D9ZINoW6UTKmeqfsKn9MZgR0lZigZ/C0uINZ0Bh9PsNe9eZyjvZwxq2u1sb16bYE7fNHg9zaa1Z5MS8W+yEnm6yA/mviWkPTlXITNoHW2WQFu7zHiRcMvL292Tr4e0Z4DnuTmSQfj6yWsffEO7jXtMlU4mdszbPOA9gF/KAa6EwTqCLaN6mosiyzpJlOulb04/eMMCiu3WqCWezgCGUWv3InFz2Sve39T29muRumW+5cAy8yu2OYOK8UBW08LMsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FcJO/AqNevuF56bP4aqM3aC4RXR4jBAczHvZVFQhyuQ=;
 b=OqiDMREQt0Nh/YOk039yEVMTCjOMtjVO2o4OSwtdmqYynUJ7VTczhomIoicAcamk5ONGP/RfxQ3cgzo9ervNMcg/H1ZzjZBwimkyK1M+NRmQR9WyNL/2fXvFpc1c+19gJHj1MJGs5bZXUS8FkNIb5FbyTi5+7/zYDlNV1nXFccAOfN37O4ATihSa+Z+Y6urQm5eT1AxFij0j40FvTAgMBxu8uX5L4ykc77jJo031sFWkD0Fw2jzYKveb3BZAurm2ws9Wj84rd/9ebRCteVIba6i6S7FcX9GN0p6e1v9wE6+2DWIQhEBZHYTCEVdcdzMuhSsme9PBqMEaWWjp/g1PuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA1PR12MB7221.namprd12.prod.outlook.com (2603:10b6:806:2bd::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Sun, 29 Nov 2026 02:55:58 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 02:55:58 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Sun, 29 Nov 2026 11:55:45 +0900
Subject: [PATCH v2 1/6] gpu: nova-core: falcon: program BROM and BOOTVEC in
 `boot`
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-boot-rework2-v2-1-622f3560e18a@nvidia.com>
References: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
In-Reply-To: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY6P286CA0011.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::9) To IA1PR12MB6411.namprd12.prod.outlook.com
 (2603:10b6:208:388::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA1PR12MB7221:EE_
X-MS-Office365-Filtering-Correlation-Id: 1681fea5-f266-4b92-e3f7-08df4dc44b31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|10070799003|1800799024|6133799003|22082099003|18002099003|3023799007|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: dXNuILQoqsMoRqMR8HwXe12wvfvwEbgnB52Tf/BhH1hzD25HcUMF7edBo+MO6NuaLkKXvRmcPSyQ/+i92dtlGl2Og3A7Fr1cHpL+CHRDrcccPK7yzIZNblJjCHCqCfLZvSf+cPogD3ymcXpdDH0DsCCv+TA4istz3EVysPdg5BET5OyFoGhV2JJ8ET7vlODT8dqHqwo8Ur2av+Oc9g338IKWWm2g3DRH4aJdd/ySmSuRUTIoRg2mnbTusXqaK9R6aLtkQMhvWbObfNJw9XXQrPmahyIbsgDq8VpT0W2jMAc1YNb3InUdJfGe8mSHULg+IUqD0Ef1FpOsUpS9aRxbEFYN+R0CDO5NCPggmAQTcMmm3G0vRTcGnWcK7HyuarEiUAcw2hRoQ9sl5HxX0SKWgRLdWHn5qskPjnK1cMR9ReEU+4VegQF/iEskJ1UABL1YqONJw5f0f7BPHboK+CJ1+9ea14gUXtp5NAW/4I+X1gXoVibJ8LEftwyRzsgRjvxplPtvkRn++xiM0RF2kb71TrExC4MRklMYWmC1mDhEA4G1QZLYBEdWmBl8qZ30XWcEGLaGs4yKGnWaj6u+6vZ2Q9CNdgfw/dBrS6izB023nzjQUstZBVx53GHFZiiySBI++ISO+H1+oQygq7pICKm5Jj9aIKUyalkDv180uwDNuO0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cTVVZDF5a29JSjh3b1VRdnp1M0JMOC82MThKSjNmTXdQMkZDa0pRS1VUUGs3?=
 =?utf-8?B?empsRTc3OGlQZStSelRSTjRMMmxSOVU1ZTJJSWtBZit3ZWlseEdQd3VPNndo?=
 =?utf-8?B?ZzJKa1BsWHIzaUNnc2IzVmpRRTNSNkphR3RTZmg4ZjNsMGl0YnhvOHoyc0dE?=
 =?utf-8?B?S01MNitNZG9NVENOL0l6M2JSOVowNTRpS0g2bi95S0tVL2lxN1JEbDl0U1pv?=
 =?utf-8?B?Unh2Y1owRmd5TzU1NkVnQ1lYV3hXU2VlMDcyK09VOVhJRUhpSWdDbEY4MUwx?=
 =?utf-8?B?TmJqNDdVR1gwVkxVTzVuQ1ZEN1p5MjNPUjJBdUNGdDNVQ2hNVjcvUzZLWk0z?=
 =?utf-8?B?YlNmR0VTcGExMytlSlVPYTRqQnRONkpMMkhIcUxjVURwbklrSk1OS04ybmNW?=
 =?utf-8?B?OFo0TDZlZWthN2VFRjNGUkh4TUxsM2FmNWkzTlhXSmIweWFXaW1yLzlDNG10?=
 =?utf-8?B?eE05WG00MUhUNDF3QWlrdWZvRC9VcTYxUHE5ckczOVZEcE5WNHhxcnpqRm9j?=
 =?utf-8?B?WmpvVFp1cnF5SW0rQUV3Zkpyd1ZyYlZGeVNjaExGU09HNzROdnE5OTJMNTl4?=
 =?utf-8?B?d1IwZlU4ejdHbmpFWVJiNDEwZ3lVTUZWUTJjWXd6OEV6Tnk3T09GeXBzdFdy?=
 =?utf-8?B?MExVYmQ1MzZ5dDhYeXRxZnlzMWdKQUsxOWdSRWRueHp3TlpPOS9mVG4vcE9m?=
 =?utf-8?B?ZUdwZE4xUUR2R3hCNGMvVHFjOW4rWGEwd3dSRWVhcEJxQ0pNdjBmei93bjNy?=
 =?utf-8?B?cWtYQ0UvRkIwNURNN3hYZlNZUzNKK0VaR0M5VXJBSUFEbEFzMkE1WkJJRXZK?=
 =?utf-8?B?WTMxTllWek1wOEt3VWhIRUFzdTJOVHFGOFpCT3Jjamc2V0ZhcmcyUjJBSlhw?=
 =?utf-8?B?dzV3S1B0bEFiU0pzQURjblU0M3BwTStwWEFXd2RObjJBVXBQN2FzcElsRzV3?=
 =?utf-8?B?SVMxcy9LWjBJcnN2MExsdXViQ2w3cEVVd3VRbjBFOGJNZm9qL0ljOTBhbWY5?=
 =?utf-8?B?RWtyRW4xVVd3NWtiYzdQZkRWemRIS2pTZVM1anhXRVU1UW9oSko1YkdBei9j?=
 =?utf-8?B?YXhSbk82eEJZSjNtc3BjQUlkV2R3a3BRV1VEQVA4OVB5cUdlbHFic2tQZi9X?=
 =?utf-8?B?SGQwNUdnU1VOcDg4dmx4d01LcHd2a1lWejJyckpGSnpQNkRJZVFVRzFEMENh?=
 =?utf-8?B?eUU5N3M3cGNSK0lMSndiTkhoUlBJcHpleU9BeUtUQmVnNTVJU2QxQXdjK1Jk?=
 =?utf-8?B?bHZqcjRqWS9mL2Z0dmRHdjh3U29MK0xtVVJ1clZ0SW5DMTZraStOS01Ta2po?=
 =?utf-8?B?ZVVJQUxXemJSVTlnTmxGWnRYcTZndTRWcHRFbTZHb21MWHZWTlFUSlBHQWds?=
 =?utf-8?B?VXhFaTJkdnY0MEt5aWlSYmtoLzFNZ1dqenRFVGswV2RsOEVTem8wZzRUdFhx?=
 =?utf-8?B?Um1ScVlhMm55YTJRZ3h4N0IvTGpiYURLWHN0MGpyZVJYS2dGYlpWREkxbWtv?=
 =?utf-8?B?T1FUeHBYcDRwRFV1cys3V25XSEwvbCs0UGJZVlR4b09KNjlOV3ZYMnJMR2Ry?=
 =?utf-8?B?K3orQlY0TklLT1NxWTgzYWtlRVdlbFJEQkRXU1ppei9nbDc3c1VCTGxJZkJv?=
 =?utf-8?B?K0lPaWt2TDVnZ3RBem1jV1F6LzA5cXJVcHBwT0Z3T29Ta2U5R3phTXQ5amt0?=
 =?utf-8?B?dngyK1ByZEp5OERMVDg2ekJwRXREMmF0OHFGb0xIMzF2N1ZDWlNWNC9SYVov?=
 =?utf-8?B?dDdHOUFlZU9YdG9xKzZpRWxBbEFpWmFxVzZWZ0U2ckR4TThuLzR2eFpGK2s3?=
 =?utf-8?B?bzh1SDdTRXNTZEdSRThVLzNrSC9FdHk5a0xMaG5KOVdIVUlzeFpzYVliQTZk?=
 =?utf-8?B?RHp1SDA2aktPQmk4UC9yMjZaN1Q3QTJhY1hJUy8xRHRSa3dxbDJDdlB1L1dy?=
 =?utf-8?B?UzJQaGRITWw0RVkxVlJIZENkQ3VGL3pQMTFNVjBneGV0OVVWRmZjYUNMTVBR?=
 =?utf-8?B?aHhIcnFDekRITGJyTFg2dVRSTzVvT1R4cmNZdFQvVGExd2FaR2g4cHQxQkNW?=
 =?utf-8?B?VjUxTVVHajlTVEgyOURra2RvT0llUlRYc1RSWkozbCtkeENWZm5VZVRBNWpE?=
 =?utf-8?B?UGlzSTJYUEg3dXZBdmRxL0x5QzU2enMwZkU1YTlCY21vWGhtYzZHRnNtbmlL?=
 =?utf-8?B?cjV2YVRLeXBhRUNDQU44ajU5TUg0NlY4cW1FOFlWTXZYejVQckZXa0lRUnlO?=
 =?utf-8?B?akJ4cmY2bkRRMVdXL0tra2IzNkwreFlXNHhXN1dibXpMbXdvckJlQ213V2d2?=
 =?utf-8?B?cElURkNQUmZZdHQ5OTIvWXYxSzNmajVJZFN4UGtwWUgzM1NFOUpFamF1OGY0?=
 =?utf-8?Q?NuakiOaZrgvzXi0WF+lhwhgc/7L3+q3Vch85uwqDiew+w?=
X-MS-Exchange-AntiSpam-MessageData-1: tQCARBHRD73/yQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1681fea5-f266-4b92-e3f7-08df4dc44b31
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB6411.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 02:55:58.4611 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W2seCkr6um4m0uyte3WZLuZGQEnYiXemIMHrRXZkzlUPLjH/b4sKQDj/GQZ5YSBePoWECTPbICtiIz6aQM6ViA==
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

Move the programming of BROM and BOOTVEC into `boot`. This is in
preparation to merge the `load` and `boot` calls in `Falcon`. To do this
requires passing the firmware to program to `boot`. A later change will
make the `load` related functions private and have `boot` call them.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs                  | 35 ++++++++++--------------
 drivers/gpu/nova-core/firmware/booter.rs         |  1 +
 drivers/gpu/nova-core/firmware/fwsec.rs          |  2 +-
 drivers/gpu/nova-core/firmware/gen_bootloader.rs |  7 +++--
 drivers/gpu/nova-core/gsp/hal/tu102.rs           |  8 ++++--
 5 files changed, 25 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index 8bcc9240d1bd..7dfe71e4cd49 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -494,7 +494,7 @@ fn pio_wr_dmem_slice(&self, load_offsets: FalconPioDmemLoadTarget<'_>) -> Result
         Ok(())
     }
 
-    /// Perform a PIO copy into `IMEM` and `DMEM` of `fw`, and prepare the falcon to run it.
+    /// Perform a PIO copy into `IMEM` and `DMEM` of `fw`.
     pub(crate) fn pio_load<F: FalconFirmware<Target = E> + FalconPioLoadable>(
         &self,
         fw: &F,
@@ -512,14 +512,7 @@ pub(crate) fn pio_load<F: FalconFirmware<Target = E> + FalconPioLoadable>(
         if let Some(imem_sec) = fw.imem_sec_load_params() {
             self.pio_wr_imem_slice(imem_sec)?;
         }
-        self.pio_wr_dmem_slice(fw.dmem_load_params())?;
-
-        self.hal.program_brom(self, &fw.brom_params());
-
-        self.pfalcon
-            .write_reg(regs::NV_PFALCON_FALCON_BOOTVEC::zeroed().with_value(fw.boot_addr()));
-
-        Ok(())
+        self.pio_wr_dmem_slice(fw.dmem_load_params())
     }
 
     /// Programs FBIF context DMA slot `ctx_dma` with the value that `configure` returns, runs `f`,
@@ -641,7 +634,7 @@ fn dma_wr(
         Ok(())
     }
 
-    /// Perform a DMA load into `IMEM` and `DMEM` of `fw`, and prepare the falcon to run it.
+    /// Perform a DMA load into `IMEM` and `DMEM` of `fw`.
     fn dma_load<F: FalconFirmware<Target = E> + FalconDmaLoadable>(&self, fw: &F) -> Result {
         // DMA object with firmware content as the source of the DMA engine.
         let dma_obj = {
@@ -673,15 +666,7 @@ fn dma_load<F: FalconFirmware<Target = E> + FalconDmaLoadable>(&self, fw: &F) ->
             FalconDmaSource::Sysmem(&dma_obj),
             FalconMem::Dmem { tag: false },
             fw.dmem_load_params(),
-        )?;
-
-        self.hal.program_brom(self, &fw.brom_params());
-
-        // Set `BootVec` to start of non-secure code.
-        self.pfalcon
-            .write_reg(regs::NV_PFALCON_FALCON_BOOTVEC::zeroed().with_value(fw.boot_addr()));
-
-        Ok(())
+        )
     }
 
     /// Wait until the falcon CPU is halted.
@@ -742,14 +727,22 @@ pub(crate) fn read_mailboxes(&self) -> (u32, u32) {
         (mbox0, mbox1)
     }
 
-    /// Start running the loaded firmware.
+    /// Start running `fw`, which must already be loaded into the falcon.
     ///
     /// `mbox0` and `mbox1` are optional parameters to write into the `MBOX0` and `MBOX1` registers
     /// prior to running.
     ///
     /// Wait up to two seconds for the firmware to complete, and return its exit status read from
     /// the `MBOX0` and `MBOX1` registers.
-    pub(crate) fn boot(&self, mbox0: Option<u32>, mbox1: Option<u32>) -> Result<(u32, u32)> {
+    pub(crate) fn boot<F: FalconFirmware<Target = E>>(
+        &self,
+        fw: &F,
+        mbox0: Option<u32>,
+        mbox1: Option<u32>,
+    ) -> Result<(u32, u32)> {
+        self.hal.program_brom(self, &fw.brom_params());
+        self.pfalcon
+            .write_reg(regs::NV_PFALCON_FALCON_BOOTVEC::zeroed().with_value(fw.boot_addr()));
         self.write_mailboxes(mbox0, mbox1);
         self.start()?;
         self.wait_till_halted()?;
diff --git a/drivers/gpu/nova-core/firmware/booter.rs b/drivers/gpu/nova-core/firmware/booter.rs
index aa4458bb3312..a52c965093c9 100644
--- a/drivers/gpu/nova-core/firmware/booter.rs
+++ b/drivers/gpu/nova-core/firmware/booter.rs
@@ -192,6 +192,7 @@ pub(crate) fn run<T>(
         sec2_falcon.load(self)?;
         let wpr_dma_address = wpr_meta.dma_address();
         let (mbox0, mbox1) = sec2_falcon.boot(
+            self,
             Some(wpr_dma_address as u32),
             Some((wpr_dma_address >> 32) as u32),
         )?;
diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index 7a931f22f629..45b088f30b76 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -396,7 +396,7 @@ pub(crate) fn run(&self, dev: &Device<device::Bound>, falcon: &Falcon<'_, Gsp>)
             .load(self)
             .inspect_err(|e| dev_err!(dev, "Failed to load FWSEC firmware: {:?}\n", e))?;
         let (mbox0, _) = falcon
-            .boot(Some(0), None)
+            .boot(self, Some(0), None)
             .inspect_err(|e| dev_err!(dev, "Failed to boot FWSEC firmware: {:?}\n", e))?;
         if mbox0 != 0 {
             dev_err!(dev, "FWSEC firmware returned error {}\n", mbox0);
diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index 751335c97e35..cfc1b99c015c 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -223,13 +223,14 @@ pub(crate) fn run(
                     .with_mem_type(FalconFbifMemType::Physical)
             },
             || {
-                falcon.pio_load(&GenericBootloaderLoad {
+                let fw = GenericBootloaderLoad {
                     bootloader: self,
                     imem_dst_start,
                     dmem_desc,
-                })?;
+                };
 
-                falcon.boot(Some(mbox0), None)
+                falcon.pio_load(&fw)?;
+                falcon.boot(&fw, Some(mbox0), None)
             },
         )
     }
diff --git a/drivers/gpu/nova-core/gsp/hal/tu102.rs b/drivers/gpu/nova-core/gsp/hal/tu102.rs
index 2139279d40c4..80936194806a 100644
--- a/drivers/gpu/nova-core/gsp/hal/tu102.rs
+++ b/drivers/gpu/nova-core/gsp/hal/tu102.rs
@@ -101,9 +101,11 @@ fn run(&self, ctx: &mut GspBootContext<'_, '_>) -> Result {
 
             // Sentinel value to confirm that Booter Unloader has run.
             const MAILBOX_SENTINEL: u32 = 0xff;
-            let (mbox0, _) = ctx
-                .sec2_falcon
-                .boot(Some(MAILBOX_SENTINEL), Some(MAILBOX_SENTINEL))?;
+            let (mbox0, _) = ctx.sec2_falcon.boot(
+                &self.booter_unloader,
+                Some(MAILBOX_SENTINEL),
+                Some(MAILBOX_SENTINEL),
+            )?;
             if mbox0 != 0 {
                 dev_err!(dev, "Booter Unloader returned error 0x{:x}\n", mbox0);
                 return Err(EINVAL);

-- 
2.56.1

