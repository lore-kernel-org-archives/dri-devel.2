Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E813F606A33B
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FScGRzKW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34760112186;
	Wed,  2 Dec 2026 12:08:00 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34A4911217B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:07:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VwHF8DMle/x7AbrKyWVM1/OUNgx/ucgTUbJyiUyH338+2b2gyqXaqWH0a+pIjFf1G6gH614QW/QoP1IGQ1Ar2CGPk2KgKN0STDF+2obqw7vFf6j8HClLxvY57LrHFof4v+9OKtA7ZMaBhTtdHnX50ehWivN4dyj2mgRxmFbC7ECFzNjynBCobZxPOXSwLgxxwWni7qhsfXEoe1+CnV1L5KMKx3gcZQJnDHG9pHyWIsmmRDgKLZXH4pIbrtZYOYRmgwlE97BdqED0qi6P2OZa3KB8Ix6VNv7wmXHA2zVMRfqNw+W/lUYXYZAHYVFtGC6ZN6eoQtzShZM0bLMSXm0RjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FO/GjVXjMPuPYf6Y6QkaqHzfy4yuLn4aKhQmACczh6s=;
 b=UacnceUABHUORkyeCWDy4rKgaooJYb2FgB93j68fi5m+E1rWYVRootkgnL3JDkRmimta4P5d3Nk7WWvHyNHvcrY5LYGusJg6YXJA6n5fYAabHuI6+noAHxecSvTeH77pE+0OijYk4ZCQ5hF6tczsN2D44HJo5kv+RRlVIHlBoQQRorejtPfnBXDWM2IKwuk+GC/Pgo9nfqDY1W5RJQC6ai43TZ3qcqpMonbA0K9qeMec86Kx6NTFgCyaS4BqY+KFNjhs37fkFQIQYP2HVM1xWPNCXV3uS3Bo8X/3b/IXq1t+5ruewZ1e7J0IsB/8IpvZ1Q4Dr4fNfDwcU3MNIQ46Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FO/GjVXjMPuPYf6Y6QkaqHzfy4yuLn4aKhQmACczh6s=;
 b=FScGRzKWD7YOUTO/WozqzoD3kNUCugBJpY1ZkZXgjkH3CSTfyryDDTVUMJ83JY545H9fWFJOYLrbov0Z4Dk3pAly3RhASrvUcGiSEvpLhNVA4RU66TYXTXbbvcLxiK5b9m3yLkwnsydmtfXntM1V0XBo9BaCpubIKq2L78NaMjY7EQJdaBDClKwAXVTH1tQvottSBCq76jwCz3sh1+w0V9qWRTdslrglVjQ4VIZzSWPMcst4VpJCVJZMWmY+gko7jCcTWTkaESwsvI/KfKiceH8ktvsJGjUZvBEiC9ecz3SoOSrNMHGbqVy1BKPgcpFkW0f43U1WEzn74g4bCJp4CA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:47 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:07:47 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Wed, 02 Dec 2026 21:06:36 +0900
Subject: [PATCH v2 4/7] gpu: nova-core: falcon: select the BAR2 engine ID
 for DMA transfers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-falcon-v2-4-33ed73a20796@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCP286CA0028.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:263::15) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f24e01e-031b-4921-b202-08df506ce07c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|23010399003|1800799024|261102123227099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261026121527099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: NRZ0aPKtVXY+ktpprTu5oNK0fhTRH7u8DKddQHgcmKSfeSk43wkdDtTfQg/3Vg6Pto9Xrqv65tRLgC8DVBygXeHsYGfHQpUFIC7SxXt8PcYlulYU4iIOPxsx51kYDuermXRDlt1/9A7vhXRlZrB+TlbDfjIbYUsYZn/aMbGTltl+WNvynzYeof3g7SqI8jF8Lw5v2DM61fSrWu2rCT+XOzmrBDsJ500S6epdG9z/cnQqS6fHiCRu9VUMn5Illb+d9Zap1wNGEE8RV5ums8ZflZnpQemym1CRmWN6eFOsxQ1H+gB66u8eYGJmb2Xc9BOoF7hea6vaWQAwS4Xr8F77PGvFzaS/5FpozeiEXGTeENtLlFTMkl9GFhlDbVJTFaq27vkD6a2TW64YsOpzuJr5BJgW30JYkOymbVttZ9iMlFyKwa2gDZ0cU/h9ioW9SnbUFvbCCytZoJpXyWyFCH/gWkxQErbgfAsiza4zTVW8efxEhd7DX5ME7WlI/ysHnuH8zjtlE9M8prqd6z0NNLGETeKZE40QtcRdcR1JylueSF+vWUb8sSUgunoTETW+zajRUZloA7twZypegN5BgfTyHOw8R0Gk/42Y6Xdh6kbNUtp0f2sgphR/1T5HTlVNVytmc5xi+gkR10IRO+6uyf4pIAE7MCzARo3rTruDpn/qgqw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?akVVdjFQVGozeGRFR0lxczRILzBtenplUVpNWDlFODE1V0s3MUxBT2Q4amxL?=
 =?utf-8?B?RTllLzJJQlFnbDZBZUNYb2tTZjFMRmhLUUd0dzVYZ3FKTkppOHF5ZmFxeGVI?=
 =?utf-8?B?VXlaZ0tEWFBnOUJVZVpTRmFTakVmZXNHZy85UlBScWpFVGxjQTZWa3JqMk5s?=
 =?utf-8?B?Ly83akxBWm5kb1A4WW0yV0ppbk0yWk55MnZidG1McWVXRHBneFA0c3BtdXpu?=
 =?utf-8?B?TElQN0RPRlBxQW9jZWpsTkRDa2MwODRBa3RDMkgyNU9yblhxaEtJd01nQ3pu?=
 =?utf-8?B?MnNJU2dQR3BTLzNIMXFHZzVPbmFwcUoxRjdxQkVuaE52cmQxSWluSzhiSDdx?=
 =?utf-8?B?Smo2V3dlQThGeGg5WWkvbHN1NWlNeURwL0NJWWF5WUtHQ2JhQzI0N3FPWjE0?=
 =?utf-8?B?TkVGVzlNeGk4MVJNMXExUGpMaFZYUjZxZlVrQ0xoTkkrcy9XTnN4d2NsSThw?=
 =?utf-8?B?aDlQamVnSDN2VndKMkN2L0ZHbWw5QXNVTC91US9xc0pPUTJDcWRtWVZZL2JB?=
 =?utf-8?B?NzRmcEJsSmhSVHJPZzdKcDRQbHNoWWcyM3ArUzBSV3pXcTdtVGU4OTk1bDRo?=
 =?utf-8?B?MVl4d1FxNFZhSkJ4YzBIcEg2YkJoMEsvbmlHSXVqMEZNM2ZoY2huTXNyNWpF?=
 =?utf-8?B?clN6ZUJmQkdSZnBCVldBVTNqS3BTR2dqN1BxMi9IaGJzcW52Sm85SUtIRWM1?=
 =?utf-8?B?RUQ1eDlmQzQ1aDZ0ZVdMNUVQbE1ITUYwUVJua0c2UVc5TGdjdVpDQlU2Z0l6?=
 =?utf-8?B?aHQ0bHdyTEZ3ejhLWkpNNldKZFhiU0U1czZYU2FoVmlnZVRyQ2dvNi9oQldO?=
 =?utf-8?B?NXlmcnFhdU93MkUydnRXbHFiNlR4L0ZGWmtlSXVJU29EenA3TXZNN2RvcHY0?=
 =?utf-8?B?QUpZMXh2cDkvcjhkL3Z0TEUySXdKU2g5a3RkZnlwQWlJdCt5a1BLRjI0cVh6?=
 =?utf-8?B?dlp6YTY4SUxhMzlVUHZ3UndvN3VCMURzQzE0OTZ3eG1HckkvZ2Y1VlVOWlRp?=
 =?utf-8?B?VXRDZGc0bXAwbkIyUEVZYUhJSTdYNkNYZnNFK3BwOUY1R0ZVVGpsdjI0M1Uw?=
 =?utf-8?B?clZPNXdvcnNuNVdwcjg5ZVJsTjdPYjdHVExPYXQ2QXRSeWFLYjEvcUxqMG9G?=
 =?utf-8?B?OUt1WVE3aDdLZW1PSzdvdEE4b1BRL3dFdiswUk9MWFFUbFNLK2tNYmY5dWtH?=
 =?utf-8?B?Wmd4SUdDdzduVUl3a2lRUFZRN3IzRkhIeDIrdDNnK0NDRytPNFdGMklTTkUz?=
 =?utf-8?B?Njd2TEtINEM3Zi9UYlVSd2FHdmdrT1RMVVFMOHNIK0h0cmtBNjYxRzJUZEl6?=
 =?utf-8?B?RG9sYko1UGRLRi80bXllOXliMmJ5Z0RNOGhiSis1eDVWd3grb09XanY3RUJR?=
 =?utf-8?B?UURxcE4zNGJWdFB2enp0MHRlU1BYSFE4QnNvMHZpREZCVzdUdzYrcmRqMTRl?=
 =?utf-8?B?OE9meWhzSjVlU0N6OHNaYmxNUlN0R1BGYjFmK2dHNHV1dlg3TzByWXlXanlt?=
 =?utf-8?B?eGFhdWc3bGhMMWdUTFdSdWQ4a3cyNlowMFUzTllLUTdRaTFERkdnY2hDQVpr?=
 =?utf-8?B?ZjlYZ3o2aWdNcHVLVmtET1VCaTczZm41ZXJRRmo4YXlNMnV4T1JQK2IxMWtF?=
 =?utf-8?B?WnQrTkJRNGVnbGFEMWJiaStaNnlOSXNSdFBudENidDdQOHRNb0MyeFYwZlUy?=
 =?utf-8?B?dVFQTHRKR0pKSEFaUm4xUEEwVWUzb3NydkgyQUR2VVBVcmgxQisxS0ZRdUFS?=
 =?utf-8?B?THVIemM5RFRhTEd3SWJTVEJDa3hNRFNVbkNGQkYwV05OM00xbjhieC8xSlMv?=
 =?utf-8?B?bzV1dnlIai9KKzVEbFEyZ2F6eUllZ0pNVUl5OVVVU0NlQjlpaFlCdWlVK05w?=
 =?utf-8?B?Z0R4aXB3Vjk1TWN4Z2RjbzlFZFc2UE91S1ZHdW5udnd6VFRkNHNTWWVhdFE2?=
 =?utf-8?B?YXdiY2pqOW5wRTRzY3kwbmZzNjg3Qi9BcERub2Q3Nkg2YTdZQUphQUZpOCsv?=
 =?utf-8?B?RzBVVWh6QXRDUHN0R3d1NWxFaHk0OFdoaUpVVzc4ZHBubmo5czNoNzVCTmpX?=
 =?utf-8?B?MVZyQ2tMTG0xNUpySndxelZCanlQUW9wd3JMcFVBMGxTb0VoQUJTOEhBYnQ3?=
 =?utf-8?B?dndHVm8wc21iUDd1bHdwdS9Cd1lKSEV1dTIzSEhTa3Z6Vy9uc0tGNjQwMFFT?=
 =?utf-8?B?Tk5NNGRQZmlPQ3V6RW1Qc09YbjFtNW9LT1dabXlDR0l2YWZxTXd4WWVlQ3hW?=
 =?utf-8?B?M1dDT05oMWtNUFpmQmZxR2RxVXdsYnBDWTFFcTB6N2xTM2IvZ2VaSE85MHRN?=
 =?utf-8?B?K0VQZnlrVmtXVVdlZ1lKMU1OamN3T0FEcXBmN3NZTDhRUmF0cCsvYWZnQ2Vs?=
 =?utf-8?Q?LdqeTkn8PV7WzgTcR2mSP3WSrZK7oGS1NLjFePti2xcpX?=
X-MS-Exchange-AntiSpam-MessageData-1: Wbgn4YTk4S7Uvg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f24e01e-031b-4921-b202-08df506ce07c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:47.4948 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: avcPu2S2PQg2vYwRcEfd5kB+HOR3fY6A06+aJM1vZ5+Fw/EDyvdF/yCOBS+hUq5XrL3Aq4qBCgFxCCs0rEpkRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460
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

When Open RM loads a binary from the framebuffer into a falcon by DMA,
it selects BAR2 as the MMU engine ID of the transfer, in the falcon's
FBIF_TRANSCFG register. Nova-core's definition of the register has no
field for the engine ID, so the DMA transfer code has no way to select
one.

Add the field, and select the BAR2 engine ID for every DMA transfer.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[ecourtney: select `Bar2Fn0` for every DMA transfer, as the enum doc says]
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs | 14 ++++++++++++++
 drivers/gpu/nova-core/regs.rs   |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index 0a375394f71a..bd0885be3ffe 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -160,6 +160,19 @@ pub(crate) enum FalconFbifMemType with From<Bounded<u32, 1>> {
     }
 }
 
+bounded_enum! {
+    /// MMU engine ID under which the falcon's FBIF issues a DMA transfer.
+    ///
+    /// A kernel driver should select `Bar2Fn0`. (Only GPU firmware selects `Own`.)
+    #[derive(Debug, Copy, Clone)]
+    pub(crate) enum FalconFbifEngineIdFlag with From<Bounded<u32, 1>> {
+        /// The engine ID of PCI function 0's BAR2.
+        Bar2Fn0 = 0,
+        /// The falcon's own engine ID.
+        Own = 1,
+    }
+}
+
 const PFALCON_REGION_SIZE: usize = SZ_4K;
 const PFALCON2_REGION_SIZE: usize = SZ_4K;
 
@@ -482,6 +495,7 @@ fn dma_wr(
             .update(regs::NV_PFALCON_FBIF_TRANSCFG::at(0), |v| {
                 v.with_target(fbif_target)
                     .with_mem_type(FalconFbifMemType::Physical)
+                    .with_engine_id_flag(FalconFbifEngineIdFlag::Bar2Fn0)
             });
 
         for pos in (0..num_transfers).map(|i| i * DMA_LEN) {
diff --git a/drivers/gpu/nova-core/regs.rs b/drivers/gpu/nova-core/regs.rs
index dfe7944cf1e7..050054a2b23d 100644
--- a/drivers/gpu/nova-core/regs.rs
+++ b/drivers/gpu/nova-core/regs.rs
@@ -18,6 +18,7 @@
         DmaTrfCmdSize,
         FalconCoreRev,
         FalconCoreRevSubversion,
+        FalconFbifEngineIdFlag,
         FalconFbifMemType,
         FalconFbifTarget,
         FalconMem,
@@ -291,6 +292,7 @@ pub(crate) fn usable_fb_size(self) -> u64 {
     }
 
     pub(crate) NV_PFALCON_FBIF_TRANSCFG(u32)[8] @ 0x00000600 {
+        16:16   engine_id_flag => FalconFbifEngineIdFlag;
         2:2     mem_type => FalconFbifMemType;
         1:0     target ?=> FalconFbifTarget;
     }

-- 
2.56.1

