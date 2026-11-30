Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D35606A699
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EYudlkA8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17F4F10E24B;
	Mon, 30 Nov 2026 09:29:27 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E3C210EDFC
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wsSAJbmb4+G/eVAHM25offc6NrPL4Sv/HOVL1XSSVS9EBxewCMmk7BeWGX65lHkUsba/QSdmUpVwcpZ3lniSsOc6NxBiGID8ZVII00ycjwg3bHKt79/TUuAoQaF7C9bgjvngP3TWIWOIiYtQyqeLwItewqbkok0AUNgja7uqvMEFRJn+TQnQQ3nSYQBHdmOYF9B2ZH16ZBVPogEiMbtrKyQBuJdXImPddkYL2G7DDC5V44ARorjbN8dATQm19+uSbCAzg9TMBMB8FVAl036IIRoHQsTOOG4Del7D+php/mjqd+QbAn1o4xqzo98VryBHtTrWtba71WXXyAn8K7AP5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0B0pa8PpFtbaOZodOLA1agwoP9vhG6VZU8tfCKH4yOw=;
 b=XH+Ncbhr21AIcO2eIbl13LHaCoOrk9p44Gn+wPyJb2F6csyBhUN0nAS/wOpqmGsa8m6nFmk4+nYjxEGbmDCTjbtWzOjPieuoDPVA5QbaHEizDFsX278WNF6sqVmY6rkIIU3//EBD3WX9N5vcamS+2BbE5qK/BLxcmdwDA+VuRmHJ0D/ZoiKSMWAdA5To6whiVNf3ZJYr0FGL8QqMAvqDLKQsuZZBjZpaxZAYsqsHzbp8ygX6RXyzggqYA34drsu95OvWnypm+nMBMWyJNxCkAbVbh9qYtodw+8yGSoCEeOHaKbWyMjq7c7Z+3ubPI4OUYflbiGhDT5S/982IhWXPPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0B0pa8PpFtbaOZodOLA1agwoP9vhG6VZU8tfCKH4yOw=;
 b=EYudlkA8RnfICAEpHfEEPAijp8S4ZwmX5jVmeNDparpH6tZoDQWJ6raU5znYzNUtTlVdDMFJpxq4pwU7VxTvDu3nHcy3YrauN9nPQCdGUqrwU6Ec5luCbupX5s+eXtU/Je+wbCDLs7dqedG3AG2h+T5gOHnM5q/3F0SCdqIh05y6X92TKQNiRhj94mnNeOZ7U+ZTxX9ZZOFdD300PiWwPctGfDOMZQ0svtnM2I2gB79DULP2cYGuRjiDqLPmOYXILhlxOIfSVVicgr/ikKmxEKIwUIDG+ESOJz84HVSJJmVYvi0wCz6U6IrxjmlVQ6c3DUWTDo2VEtv11xI2KeVKkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:29:03 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:29:03 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:30 +0900
Subject: [PATCH 06/14] gpu: nova-core: falcon: load the firmware image in
 Falcon::boot
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-6-cb94f87b5674@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0023.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::15) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: 9291dd2c-b2a4-4cf5-b6f8-08df4ec45f7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261022115727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: k/n8iOMs4piFcbq1abFPtXFHMwBuSCX7XGz2fF2ZpPimFgl/EUO7oSmhpZhB8O2n5LvwWS6c+Y3DrKlIuHu9X/mCNeeZWZj54rpu42CBgXWCZfyNfAu+zUzBrP13dX/Wz6svDLigcRDnrhL6ND+BZ4p7RcB+jPHfMmb760IfcjvLdgftQLc0oVCcWV5xWJDOy+Cmw/SqQRLSVDrLfp2mBZw4jLrr2EsIgcmHwoB6ezQmlrHPsG5pR9xOL090JveVDvlLihpsYzb1a/99vlqISx4jAOdWx98sZ9PekAlDE7eOwasPK7xDEkaYfKZOLQdBUYV2XsONXkv3MIv5ZFMcZGtZW4MMgPZ9i3ro6ILZbGce/gh5znCBRsb5rh/nGBIUoRmu5iT+lqEFcjpKZPIfwrOb++PKkZ4qhQTVJWuuaq7dDXxSAC3ZyuDmffJzLY4/KcgLp+L1/+QQ1MysQiZO6ARk+3zEFcc/kZH1aQmSaCXEugdiryhort/gID93iw8IJNYMO6E/5VyuQ4pBj5elwvxoxQoyi54kX/GVpVaxyJO+RDP1HWiodcaLWgUDtTQOn/Qa2fzYg236x+f+tZTdvZBJMjdQwT+VNmGATypPiBpQz+UNVrMwC0r23rw/3llzldOrtRnmAlswGr3oO2m3JZunsJNEWVEPTfP9pnJOM+M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022115727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2RRZ3BnNDFwbWNhS25PNmF6amttZjlmSGk1bkY2dEp5YjMvOVVTRWNSdThn?=
 =?utf-8?B?VUdpOWRUU1RKd1ZqYlZOQ2oxZ3dYVkViUmxZeEltY0d3TC9sZzRVMjVMcDBz?=
 =?utf-8?B?ZE9weU5jMVVFTWF5YVpPcWw0Q3BkMnpESC9FcnlHYVZvMVNqLzR0cEhFZWFN?=
 =?utf-8?B?WUVaQVpLZnk2MDRWUlE4ZUtGR3EwQWhKbnJDb05LNTFsODA1bTBxUzVOWnF5?=
 =?utf-8?B?RDQ2dlZpRUVleFRWaHJiRHgwUDNNK1ZiNy9pUC9mUG4zYlErY2tZYlNhOFNY?=
 =?utf-8?B?d0FKVlp4UlhpVmhuSVBuZ1ZueTUxYjQrWWRJamRGL3hISndCeURBWmlUNHZo?=
 =?utf-8?B?dVV5dlJ2anBUb2dpS2swL3FIZW9DeG9uRWk4ejdZb3VueFdhUDJjSFhYcTBW?=
 =?utf-8?B?MXZkT1BsUGR2Y3FWYXQyLzZ6ZERBR3V1NGxUbTJCNm5KQVpZWEsyRXhNdVZl?=
 =?utf-8?B?QktvV0pzUW11clhRT2NQOFhqQmU0Umx4eG8rRTE3ZWxHUkZCVGR0VjZ4NDVj?=
 =?utf-8?B?bzhWS0MvNjZiVFIrelBrZmNtdE9WY1J2ZkJHV29VZ2NWb3MrSUFoc3c1OHgz?=
 =?utf-8?B?L2FDaGVIS3VjWXdaNUtLZmlhem5WeVRic0RDd3Uwekh3VUppL1JpYXRoY05U?=
 =?utf-8?B?MWVQOHJaWFhyRGtoc05uT2tCNER3bk5oTDVlTlV4L1dJaGtnYUowUVppRmow?=
 =?utf-8?B?MEo2dDlWVkJTL1lSSlM5YWtxRG43WUprdTJjOXNvd1NqYkRONnhYb1VLWC9I?=
 =?utf-8?B?R0hwWmtWNnNGNTNDa2tHU1FqRnJHOEhOQWV5MVIxRFByNkxqT1BCYk9LNEw5?=
 =?utf-8?B?ZlVIQkd2cDBTRkFHaExDZDZ4bk1nS1hwYU1IQ3lVVCtoZVZRTDF6cWVxVlF2?=
 =?utf-8?B?UDlPZE10R09nY1hocWxpVExiOE1iV25mRGJvK2VJSjR1akorMkxJNDRsbTh2?=
 =?utf-8?B?SFk2SmdUSEFZbVRCSjNoNUZvUmdSOU9taDEzeXFVTEowZUlEWFZIS0g1YkJX?=
 =?utf-8?B?MjZOQnMxSm1VdjVvekJoRjlNQk5acUJKdTM3dlJtTWJBQ1JDY0FPOUVYajJz?=
 =?utf-8?B?NHVpZ1RSWWIxSWdRV0FKQWRjL3BvODlyaW1jcnlGTWNmR1ZlODNESVFwbXhl?=
 =?utf-8?B?T3J5dFFtclR5Wk9QVGMvSjBXdzdZNWhWcVlvVHV2aXE3U1BSNmRuSFdVaWkw?=
 =?utf-8?B?YXFUeHJOY2J5aG8yK0lqRWpUQkh1b3RmNkdoWE04N1NQVS9CV2Erc0tia2ho?=
 =?utf-8?B?eVM5S3hlQXpSRUowOHVyNGNwTjNtMmJVQ1R3VFh5Mm5HdmkzVkZvdXRNbTE2?=
 =?utf-8?B?UU9mbzRxREJUM0hTK2RIT3ZPR285ZlNoWFZXUmFPWXgzWkVtZWFNN1B5aHho?=
 =?utf-8?B?Q0hxQytwcXN3NWV0MEg4YS8rRk5JWjFEMjViTThUUFp5bUZBRE0xc1hkQ2hT?=
 =?utf-8?B?ekxHUEFodFFBVkd1OUdVOG5IT1h2ckdzYld3THVWeVF4aFZ1eWxOelh5Q0hW?=
 =?utf-8?B?RGdyWll1UnVTbm1jVDA0cTVRSWpsZ3lyNEZCTmtucnJDUUhoak11RVVQdno4?=
 =?utf-8?B?SmZKMTlBY0VXL01UcWRRWVZIQm9jenBMMnZFb1lPUlM4TFBTa1NIWjdISUhx?=
 =?utf-8?B?cFd5QzNLc0JMVFVrY29waEhjOWhPbnducHFLMlE4TUF4akx1RVRaOFhHemMw?=
 =?utf-8?B?SDh6RlVhcWlZREdzMEYwOW1SN0R0WGg3S3pveWN5azZtUFU1cHI4ZFJrYTFP?=
 =?utf-8?B?cDBDakNqdnZZdHR3RThJSUhyZlphZWxidkY1VlpxLzdldmoveWtFU3RNQVZV?=
 =?utf-8?B?ejBIRGpWKytkRTRoTDNWZ3pwRWttKzFVOG56bjZGbDd4WnhUaEpUcWdLTi9Q?=
 =?utf-8?B?YUNhU1l5bDhQTFE0QXBlTUJ0Nmx0eE9OMHJuZkNwZDNiVTdieHNZRUlHaHJa?=
 =?utf-8?B?ZEhNZjFtTjR3bnRkdE1lVEFqT2hzNXpuMHJSNE11ZkJhQ3M5U0NQZkR2bm53?=
 =?utf-8?B?VjMzNlAyaFhwVzR0UU5WMFYxcVJuaDZhZ2hpNTkyeWFUOGk3YVB2TkFuVG03?=
 =?utf-8?B?TDR3dmdOR1YxVkNjM0l4Y3BTQysyR1lFZWFKK0tiYlJkZ3h1UTVkVmMvZ0pF?=
 =?utf-8?B?eHNmSWZNSko1ZG1hbGJzaDJCS0JmWU9VM2ZMbVNyaXZuYktxZXY5bktsNFpW?=
 =?utf-8?B?UTI4b28vMmkzM1gwSENmS0Nhd055RGJQN3lmZkNFbVZvY1RaTmdlcjJicnov?=
 =?utf-8?B?YzNoNHRVOEdrKy9jY29sRjFUQWorOFVDR05NYWw5d2RpYzF5SWU3MmpmVlNh?=
 =?utf-8?B?M0JkSzVYQXRIQjBpZjFHYTlxTmdEMzkzSEpFTkFTZEdMTkxzdm9MWUV4WW9H?=
 =?utf-8?Q?DXFCOSzNumAjuPDLVjyyGSBGYZYclsrKdVUgJz7RUFmkf?=
X-MS-Exchange-AntiSpam-MessageData-1: GWQoh315gk9fLA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9291dd2c-b2a4-4cf5-b6f8-08df4ec45f7f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:29:03.4803 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 99z8kuqFinhT++8wWl8RVbo+4CGKv7gwTwG/tXw5sjR+XIVY+lCuhR/egP+ei9hdXXFrlry5iQwP/4buNpC4zQ==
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

Remove the separate `load` step for booting falcons. This `load` step
was always paired with `boot` right after. It is simpler to merge these
steps and also statically prevents trying to boot a falcon without
loading the firmware first.

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs                  | 9 +++++----
 drivers/gpu/nova-core/firmware/booter.rs         | 1 -
 drivers/gpu/nova-core/firmware/fwsec.rs          | 3 ---
 drivers/gpu/nova-core/firmware/gen_bootloader.rs | 1 -
 drivers/gpu/nova-core/gsp/hal/tu102.rs           | 1 -
 5 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index c2fdb9e0f123..0a375394f71a 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -577,9 +577,7 @@ fn load_dmem(&self, segment: &FalconDmemSegment<'_>) -> Result {
 
     /// Load a firmware image into Falcon memory, using the preferred method for the current
     /// chipset.
-    pub(crate) fn load<F: FalconFirmware<Target = E>>(&self, fw: &F) -> Result {
-        let image = fw.image()?;
-
+    fn load(&self, image: &FalconImage<'_>) -> Result {
         self.dma_reset();
 
         if let Some(segment) = &image.imem_ns {
@@ -649,7 +647,7 @@ pub(crate) fn read_mailboxes(&self) -> (u32, u32) {
         (mbox0, mbox1)
     }
 
-    /// Start running `fw`, which must already be loaded into the falcon.
+    /// Load `fw` into the falcon and start running it.
     ///
     /// `mbox0` and `mbox1` are optional parameters to write into the `MBOX0` and `MBOX1` registers
     /// prior to running.
@@ -662,6 +660,9 @@ pub(crate) fn boot<F: FalconFirmware<Target = E>>(
         mbox0: Option<u32>,
         mbox1: Option<u32>,
     ) -> Result<(u32, u32)> {
+        fw.image()
+            .and_then(|image| self.load(&image))
+            .inspect_err(|e| dev_err!(self.dev, "Failed to load falcon firmware: {:?}\n", e))?;
         self.hal.program_brom(self, &fw.brom_params());
         self.pfalcon
             .write_reg(regs::NV_PFALCON_FALCON_BOOTVEC::zeroed().with_value(fw.boot_addr()));
diff --git a/drivers/gpu/nova-core/firmware/booter.rs b/drivers/gpu/nova-core/firmware/booter.rs
index 159d647e4293..20935e4de9d1 100644
--- a/drivers/gpu/nova-core/firmware/booter.rs
+++ b/drivers/gpu/nova-core/firmware/booter.rs
@@ -187,7 +187,6 @@ pub(crate) fn run<T>(
         wpr_meta: &Coherent<'_, T>,
     ) -> Result {
         sec2_falcon.reset()?;
-        sec2_falcon.load(self)?;
         let wpr_dma_address = wpr_meta.dma_address();
         let (mbox0, mbox1) = sec2_falcon.boot(
             self,
diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index 143f79a559ee..e267ed77d158 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -402,9 +402,6 @@ pub(crate) fn run(&self, dev: &Device<device::Bound>, falcon: &Falcon<'_, Gsp>)
         falcon
             .reset()
             .inspect_err(|e| dev_err!(dev, "Failed to reset GSP falcon: {:?}\n", e))?;
-        falcon
-            .load(self)
-            .inspect_err(|e| dev_err!(dev, "Failed to load FWSEC firmware: {:?}\n", e))?;
         let (mbox0, _) = falcon
             .boot(self, Some(0), None)
             .inspect_err(|e| dev_err!(dev, "Failed to boot FWSEC firmware: {:?}\n", e))?;
diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index 1095b8acfa78..a598eb451665 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -221,7 +221,6 @@ pub(crate) fn run(
                     dmem_desc,
                 };
 
-                falcon.load(&fw)?;
                 falcon.boot(&fw, Some(mbox0), None)
             },
         )
diff --git a/drivers/gpu/nova-core/gsp/hal/tu102.rs b/drivers/gpu/nova-core/gsp/hal/tu102.rs
index 80936194806a..2c95d178b020 100644
--- a/drivers/gpu/nova-core/gsp/hal/tu102.rs
+++ b/drivers/gpu/nova-core/gsp/hal/tu102.rs
@@ -97,7 +97,6 @@ fn run(&self, ctx: &mut GspBootContext<'_, '_>) -> Result {
             }
 
             ctx.sec2_falcon.reset()?;
-            ctx.sec2_falcon.load(&self.booter_unloader)?;
 
             // Sentinel value to confirm that Booter Unloader has run.
             const MAILBOX_SENTINEL: u32 = 0xff;

-- 
2.56.1

