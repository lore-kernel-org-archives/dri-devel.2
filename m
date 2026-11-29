Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBB6606A6B8
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VUBouLsb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 104B210EBED;
	Sun, 29 Nov 2026 15:11:34 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010020.outbound.protection.outlook.com
 [52.101.193.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F110210EBE8
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:11:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N3+GKh2NH9Oz0ZFShVUi6cblrwBwODkIPbLQAvGg5PJWNxS2v/d7xW+Yot2S1sZMKuLKpryubCeO+QhhDlFpZ/mEUjXFv+zPpqdHxaEgu5/gpUn9kgsvpEa/LPwalGiX8w09UxOUjlqgf4BfddA9MQtEUkN26KH6gFQ+z3/s67Y+VBBbebMXALppiAJ2BgNoN/Wa6g2cNu/04VqVLIgm3M1Rjgs5W5XBuMIILzwo8SAZSZgL7mamFH648MFLcgXP3OPSt2thGHuQY6iU+7A/FT86Q0Mj2CfdkuAPHzgVlnd3RvUqd+t/76JSMYW8xd3d7/xzyJj0RZinI+y/kU2dxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7yZ8Uk/imzmj8YoCqq3nnQqHOKRXU6SGUT2osWC2ICM=;
 b=Mz3704bt8tXy/YkOXXGVFgyi3EShx+U/62CVbO/Eq16ba3vC2tC/ee7o9qBNRoSar+MI161bEm0GwEvmKtTY1Nm8mXA/oGliEZFK5pN+NaK0so2CsAkvgSN6hbKIvcuI6FLC5SQhV/YqzylPJUrzl8xHdGJ5TUOoICpd4PIMDGWxKqZ1MTWv6VO+8AcwD0rbnUmfy5/I63UAAQs+lM2xEkYI7Cv7XiKR4PMKiZ0VYFAWjdbFfv0NDCU8apMIIH1CviabF1B3X3e0iEUMGVyU5JVMdJcE4OvlV4g5WpJQKqkEI+6RQrd0nOG/K803sMdRJOIoxFaKp97bQfAWnHWe7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7yZ8Uk/imzmj8YoCqq3nnQqHOKRXU6SGUT2osWC2ICM=;
 b=VUBouLsb4xUBaIGXfrKTWvxkPetd1ZWAmMuqPWpAL/0FY342gYAKnMwdToZTPfIEGZlFAAVUrGwHMTDuHuzt3CPm/n1gnuRMYce7DX86PjvHHaS0zVq8h56HmofM5/Tb3nVc/MeSRX2HWc9WeynZvMA0uHVJDxB/ey+4uin3Mz/riC5Qc9+E4fKgXU1VqiZl070lBaASTVxn19vt3ufFEKia/2g91v+ZOGJ9R46QtiSz0rFQNV+JVKO0udRhjkBz+PqZUPZ+lJMCaLkBikMax6YzK/P8N++CKwuujQlFDKZMKNWe6SBTHmbrtEfyj4uwuMsVLsWb8EEXcfxfIsWnCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:16 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:16 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:02 +0900
Subject: [PATCH v2 03/11] gpu: nova-core: gsp: return the static GPU
 configuration from boot
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-3-afd079026a61@nvidia.com>
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0018.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::7) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: cdfd2f89-a1f3-4d2a-90e5-08df4e2b03b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: vWDdG/oXoFqXSF2tn72YzAvzmjEw6+OjvcTzFIMZxCqPfQBBm8GXvVnh11UpJmaX69hZmzQ7qTtEXTmX9H5scFZegWHPisoSWtdiGEE8Fyy+W7vpiWRFj9Y6yR7iJEToK0zqJMqD6E4/OrHWkhSgba4BBvodIR8apcwUoweZSpJwNLaUNarxqCEuUWhB4wzHJFJGc/6cz/U5OZEQ/9ZjAOGUB1DBSS81rbFXGHwUJqAj+kLSGs/wEOKMKoWWsPuVa9eRVbZ7FBhNx4nGnFqacIsfXDZTzgHvqaAKGVDKyHtOPzWOjajvCj6UqwaeYctGbFBV1dSn5mg3iv/zeho9nOE5hqi+4l+tACCEJiig7E6vFRCxDg217DQ9khsF462VkOQMEPid8jBezjAdvaQTNobh3n1EQj5n1X3iD6RivXDQb0/GT0clQf3GOuPto2CDop6PFewCaQQUcnBAXrNPu58uMKAO5Mc77o6WDooJWHzuWUk4wFZOJ1aNea/Jj0s5RVZFovA9YOSoft8bIZnk1RXgBSl98C21hIQaC4Q7Qied4fpLwVuSFYH6+Nc0nXitZFScDgdDFobNFIJFldJunW/IvjAD7ghwMwtnI7ZGN27Pkntku3BlNjaMlhPoRyKaD06i8jo9R1UZAPSxYYXJa9IRNHgSwxKY2TrCn0/PFQU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZG1NZk1Lblk3RWtEbXhMQU9tZWpZN3drZnRYd3JSQnZ5UTlFcEdZcWZscE9K?=
 =?utf-8?B?cFp2WWtPZ1k5YThUQU92Qy9jVE1RN3RxeHdEYmwxRjNXSnJxQWx3Sjg5eWFK?=
 =?utf-8?B?WWJpTW8rTExEWHRBdWEzT0ZFK3hGemdINVg4OVI4d2FGTmxxVlh4RFBkTXN6?=
 =?utf-8?B?Y2RsT0x4NnA5TGlTYTQrR3I4RUhwdklhaWw0QXZxdENZenlvSEluVjU5dVNo?=
 =?utf-8?B?eFJwampHSUY4V3ZyQVVRcWZvNDJ0dlB3ckYyM0J2alczUlRYWmtyQnBCMXRn?=
 =?utf-8?B?NXNJbDVaejk3SERvNDEwNnpCTitxR2JRNE11NmxWUjJDWVJzOEV1b2VpSnJj?=
 =?utf-8?B?RkJ1aGIvNmlmbmZoMy9GN3ZRRG5mb3A1cFVkc0dZa1RaOEJkdUxZMVIyemdq?=
 =?utf-8?B?a2tkQitrTGRRVVJTdkp4NUJ3UjM3Q3gyeFdKcXFjb09VUUozRmJ2bkxMbGpo?=
 =?utf-8?B?THNkR0lLZVlDVVc3R2ExajBMNU9uOTBIM1VQV0Q0ZHhySmdRZFRZQXBIVXhY?=
 =?utf-8?B?d3dRZ1Y1L0ZheGNtV2piOTRCL3RoNXdpdlNqc0EvcVYvS0xINVJMcXNVMDlH?=
 =?utf-8?B?QWZoREdXazRndGhKME9uQUcxK1RzY1VQd0NkSGlpV2V2MVBCMnhpZEtFVWtn?=
 =?utf-8?B?UENOK1RqbkRsWlA3Skc5eXhoNitpbXdrUEZlRTZ4bzNEcDlaZUZPZG1qRXVG?=
 =?utf-8?B?aDVjc0lBd3NabzhWdUVGdXpHY3BTVk5jajY0SHhRd2pRMWpnOC92dTE5NG9X?=
 =?utf-8?B?dTYrS2RPNlpZTEh1NjJVQlVYUHZNbllXNzFWWUMvV0N0WWs1K0tScEZTU3Vj?=
 =?utf-8?B?cVN2QkVjenRhS3g5cm1BNlJ6cWhraFFwd3NYeW5LcUw1T0g3blVoZkphZkVW?=
 =?utf-8?B?M2ZDalNTRnM1WE13SWNkbVlSbzlvMlcwbWxPZnVsZmNVbnE5RXRSRkdFbnRU?=
 =?utf-8?B?cUIyZnkybnNlQ1RqWU1sL0UzbG9lSnVxWktOT2p5YlhvZzg2dlhQMEdUS2Zo?=
 =?utf-8?B?NktsUHhNeE9wd092V1N4S0dQQ24xZXI5RTFCck5uZ29EYnFwTVhOSncrblJ4?=
 =?utf-8?B?N3MzSlZSVWhHNFhJZHpPVkVDRXZ4eHR6WmRvbFJ1dEFtaU5DOVREZDRmRCtr?=
 =?utf-8?B?ZVJZM3d4UnRpWE16SklCTVBRUVRTcU9DTklxOVBMeGQ3anVZYlRaQXJLNzRZ?=
 =?utf-8?B?OXpYOExodFJObU5SY1hQcmxraEhkRHdVM29sNzZEQzlQT29qL3VLMnl4ZEts?=
 =?utf-8?B?VkdrWjcvNU5hd015b2pCS0NCQmNMWEZVOWdlUHZWQlN6S2xhV2I5cmE3SHNZ?=
 =?utf-8?B?eE5TbWdCTGMwc3JyYS9KMExJZWxwMHBuZXZzQ0pISzM5S2UrdFg0REpubHBE?=
 =?utf-8?B?dDNIdXZyZmV4ZzVoL28wREYzRVJyM21iVkZSR0E4dEhrUkVuRkhvbWhjUTIy?=
 =?utf-8?B?Q1lVaU9LZWYzMCs5SENBMWEzTWhlWWxIbkwwUnAreTUrZ1FLa0MrRFdFellI?=
 =?utf-8?B?aEdqL0J5amxaYlRIWEJia1NxQncwRUc4a3g4VHpldDRUb01CQ0s1WlArZExQ?=
 =?utf-8?B?TnJHdEdFa1FXcUswcm8vTE9FV0RxeThWcncwQVpXckNmcnFVVGhsTUtWMnpa?=
 =?utf-8?B?OFhyMzJJUktuNHBEVDZNVUVvMlQ4dUdlMk54OCt5b05CdE95R2w5SUROZS9k?=
 =?utf-8?B?K2lLNUhVSUNUR0o4ZTJ5TUFRVFdJOXhWWHZjRHltMHhreEFDNGV2OUcyNmZX?=
 =?utf-8?B?SE1RbDM0dTdJcy9NK2ZJWlVGY1ZHUTFDTm81T1Nza0ZHUXRGbEU0N21XVFhO?=
 =?utf-8?B?SGJUN1pCcnNwWnI4OVhpOXNWUlI1cWZCK0tpRTJ5eFRKK3I0UU1sdUQrb1FB?=
 =?utf-8?B?Ri8vV0Z2d2NLbURpcjM1OHBTSUZOWEg5b2ZIQklNWDE3YW52bG10bmlCTk5I?=
 =?utf-8?B?SG5sRWxNMWlsQ2dkMG1RaTJUMTN2Zi9mb0Z2YmN1dzI2YTZuelNVQUdtTXV2?=
 =?utf-8?B?Ym45N3RGRmlmNnBoRExWMEwrRFBBb3RnTVNKbFNSZnYxa004d2QyTU11cWho?=
 =?utf-8?B?UjhvUThIcHIxQjRCbERXbU1qY295dVZ5bWF5Y3FmK0g3aDY3WCtibXpLcGFl?=
 =?utf-8?B?bEIwNVNyb0g3Ui9DWEh2QTRXYkNnZ0RCR1oyclNjL0t5ZjdNeWhkS0FldE5N?=
 =?utf-8?B?L3Y4a0xFQy8xVlpjT3Q0dmgzcWx1RldxVCtibkdhUTNsN0FzWHVGZzJpZjF0?=
 =?utf-8?B?WjM3S3hNVm55Q1M5R0dhTjl5OFgvSGwyT3BFeXBmc0gwL2VucHJvZFZXNzZx?=
 =?utf-8?B?eUVDRHpJcS9qK3pIUjh5eEZHWERyR2laRU4yRDBSTFdjZExnWVJISE1wMTZi?=
 =?utf-8?Q?I4HMiOGfiEtSNPqG7zuI50NNh3kH+lK2nhcaAhVLXru8D?=
X-MS-Exchange-AntiSpam-MessageData-1: 4BkxMOSwwq996Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdfd2f89-a1f3-4d2a-90e5-08df4e2b03b1
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:16.3356 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: retAVVv4hXLn6aR49CYIP1Z0p4RqV7ttqtrdQGC4OLPmLZ6JNvzT3fMhcQxmBV4Bxt/gsG+fJHX2JGu19whpLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB524589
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

With the r000 firmware, GSP-RM reports the static GPU configuration in
its reply to the GSP_INIT command that ends the boot, so the boot
sequence holds the configuration when it returns.

Nova-core fetches the configuration with an RPC command after the boot,
once the interrupt handler is registered. On r000, the boot sequence
would have to keep the GSP_INIT reply for that later step to read.

Return the configuration from the boot sequence, together with the
unload bundle, and send the RPC command at the end of the boot sequence
instead.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/api.rs      |  2 +-
 drivers/gpu/nova-core/gpu.rs      | 36 +++++++++++++++++++-----------------
 drivers/gpu/nova-core/gsp.rs      | 13 ++++++++-----
 drivers/gpu/nova-core/gsp/boot.rs | 15 +++++++++++----
 4 files changed, 39 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/nova-core/api.rs b/drivers/gpu/nova-core/api.rs
index f800ba6c4183..a665eabc44c2 100644
--- a/drivers/gpu/nova-core/api.rs
+++ b/drivers/gpu/nova-core/api.rs
@@ -41,7 +41,7 @@ pub fn of(adev: &auxiliary::Device<Bound>) -> Result<NovaCoreApiHandle<'_>> {
 
     /// Returns the GPU [`GspStaticInfo`].
     pub fn gsp_static_info(&self) -> &GspStaticInfo {
-        &self.gpu.gsp_static_info
+        self.gpu.gsp_static_info()
     }
 
     /// Returns the GPU [`Spec`].
diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 590d81f4e479..e4db5ce47316 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -32,7 +32,6 @@
     gsp::{
         self,
         cmdq::Cmdq,
-        commands::GspStaticInfo,
         Gsp,
         GspBootContext, //
     },
@@ -341,8 +340,8 @@ struct GspResources<'gpu> {
     /// GSP runtime data.
     #[pin]
     gsp: Gsp<'gpu>,
-    /// GSP unload firmware bundle, if any.
-    unload_bundle: Option<gsp::UnloadBundle<'gpu>>,
+    /// The static GPU configuration and the unload bundle that the boot sequence returned.
+    boot_result: gsp::BootResult<'gpu>,
 }
 
 /// The GSP event handler's registration and the enable of its subtree at `TOP`.
@@ -393,8 +392,6 @@ pub(crate) struct Gpu<'gpu> {
     #[pin]
     #[uses('tree)]
     _gsp_subtree: GspSubtree<'gsp_resources>,
-    /// Static GPU information as provided by the GSP.
-    pub(crate) gsp_static_info: GspStaticInfo,
     /// GPU memory manager owning memory management resources.
     ///
     /// Must be kept declared *before* `gsp_resources`, so that its components are dropped while
@@ -425,7 +422,7 @@ fn drop(self: Pin<&mut Self>) {
         let this = self.project();
         let device = *this.device;
         let bar = *this.bar;
-        let bundle = this.unload_bundle.take();
+        let bundle = this.boot_result.unload_bundle.take();
 
         let _ = this
             .gsp
@@ -505,7 +502,7 @@ pub(crate) fn new<'a>(
                 // This member must be initialized last, so the `UnloadBundle` can never be dropped
                 // from outside of the constructed `GspResources`, ensuring that the unload sequence
                 // is properly run in case of failure.
-                unload_bundle: gsp.boot(GspBootContext {
+                boot_result: gsp.boot(GspBootContext {
                     pdev,
                     bar,
                     chipset: spec.chipset,
@@ -537,9 +534,9 @@ pub(crate) fn new<'a>(
                 gsp_resources.gsp.cmdq.drain()?;
             },
 
-            gsp_static_info: {
+            _: {
                 // Obtain and display basic GPU information.
-                let info = gsp_resources.gsp.get_static_info()?;
+                let info = &gsp_resources.boot_result.static_info;
                 match info.gpu_name() {
                     Ok(name) => dev_info!(dev, "GPU name: {}\n", name),
                     Err(e) => dev_warn!(dev, "GPU name unavailable: {:?}\n", e),
@@ -557,13 +554,12 @@ pub(crate) fn new<'a>(
                         info.vram_size() / u64::SZ_1M
                     );
                 }
-
-                info
             },
 
             // Create GPU memory manager owning memory management resources.
             mm: {
-                let usable_vram = gsp_static_info.usable_fb_regions.first().ok_or(ENODEV)?;
+                let info = &gsp_resources.boot_result.static_info;
+                let usable_vram = info.usable_fb_regions.first().ok_or(ENODEV)?;
                 let buddy_params = GpuBuddyParams {
                     base_offset: usable_vram.start,
                     size: usable_vram.end - usable_vram.start,
@@ -574,13 +570,14 @@ pub(crate) fn new<'a>(
                     bar,
                     gsp_resources.spec.chipset,
                     buddy_params,
-                    VramAddress::from_raw(gsp_static_info.total_fb_end),
+                    VramAddress::from_raw(info.total_fb_end),
                 )?
             },
 
             // Create BAR1 user interface for CPU access to GPU virtual memory.
             bar_user <- {
-                let pdb_addr = VramAddress::from_raw(gsp_static_info.bar1_pde_base);
+                let info = &gsp_resources.boot_result.static_info;
+                let pdb_addr = VramAddress::from_raw(info.bar1_pde_base);
                 let bar1_idx = crate::driver::bar1_resource_index(pdev)?;
                 let bar1_size = pdev.resource_len(bar1_idx)?;
 
@@ -594,6 +591,11 @@ pub(crate) fn new<'a>(
         })
     }
 
+    /// Returns the static GPU configuration that GSP-RM reported at boot.
+    pub(crate) fn gsp_static_info(&self) -> &gsp::commands::GspStaticInfo {
+        &self.gsp_resources.boot_result.static_info
+    }
+
     /// Waits for GFW, the GPU's boot firmware, to report completion.
     ///
     /// The driver must not program the GPU before then.
@@ -616,14 +618,14 @@ pub(crate) fn wait_gfw_boot_completion(
     pub(crate) fn run_selftests(self: Pin<&mut Self>, pdev: &pci::Device<device::Bound>) {
         let this = self.project();
         let dev = pdev.as_ref();
-        let regions = &this.gsp_static_info.usable_fb_regions;
+        let info = &this.gsp_resources.boot_result.static_info;
 
         if let Err(err) = crate::mm::selftest::run(
             dev,
             this.mm,
-            regions,
+            &info.usable_fb_regions,
             &this.bar_user,
-            this.gsp_static_info.bar1_pde_base,
+            info.bar1_pde_base,
             this.spec.chipset,
         ) {
             dev_err!(dev, "self-tests failed: {:?}\n", err);
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 398d6525b133..bf0028e52e3c 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -157,12 +157,15 @@ pub(crate) fn new(
             }))
         })
     }
-
-    /// Query the GSP for the static GPU information.
-    pub(crate) fn get_static_info(&self) -> Result<commands::GspStaticInfo> {
-        self.cmdq.send_rpc_command(commands::rpc::GetGspStaticInfo)
-    }
 }
 
 /// Opaque bundle required to unload the GSP. Created by [`Gsp::boot`], consumed by [`Gsp::unload`].
 pub(crate) struct UnloadBundle<'a>(KBox<dyn hal::UnloadBundle + 'a>);
+
+/// The output of [`Gsp::boot`]: the static GPU configuration and the unload bundle.
+pub(crate) struct BootResult<'a> {
+    /// The unload bundle for [`Gsp::unload`], if one could be built.
+    pub(crate) unload_bundle: Option<UnloadBundle<'a>>,
+    /// The static GPU configuration as reported by GSP-RM.
+    pub(crate) static_info: commands::GspStaticInfo,
+}
diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index 9d5da5b165ac..a45f2b21a2ab 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -27,12 +27,12 @@ impl<'gsp> super::Gsp<'gsp> {
     /// user-space, patching them with signatures, and building firmware-specific intricate data
     /// structures that the GSP will use at runtime.
     ///
-    /// Upon return, the GSP is up and running, and its unload bundle (to be given as argument to
-    /// [`Self::unload`]) returned.
+    /// Returns, with the GSP running, the static configuration that GSP-RM reported and the
+    /// unload bundle for [`Self::unload`].
     pub(crate) fn boot(
         self: Pin<&mut Self>,
         mut ctx: super::GspBootContext<'_, 'gsp>,
-    ) -> Result<Option<super::UnloadBundle<'gsp>>> {
+    ) -> Result<super::BootResult<'gsp>> {
         let pdev = ctx.pdev;
         let chipset = ctx.chipset;
         let gsp_falcon = ctx.gsp_falcon;
@@ -84,7 +84,14 @@ pub(crate) fn boot(
         // Wait until GSP is fully initialized.
         commands::rpc::wait_gsp_init_done(&self.cmdq)?;
 
-        Ok(unload_guard.dismiss().1)
+        let static_info = self
+            .cmdq
+            .send_rpc_command(commands::rpc::GetGspStaticInfo)?;
+
+        Ok(super::BootResult {
+            unload_bundle: unload_guard.dismiss().1,
+            static_info,
+        })
     }
 
     /// Shut down the GSP and wait until it is offline.

-- 
2.56.1

