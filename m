Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5C7606A69F
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mBlPPOVC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCD1B10ED9F;
	Mon, 30 Nov 2026 08:43:27 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010069.outbound.protection.outlook.com
 [52.101.193.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69EED10ED9F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:43:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D6+8oZHa5XkAvw6sEs1Cxfmf1cQUkh5oHheqZT0FXD2bdNh9TfjDWrg1TBnNFyeoeiROc3z1DYqF3sPnEi8ZWBxr19+Ny6i5bHGPZp+G984gMo67K3a+4idiXUy/3ozrNWG+jvW4eUquCwBZf5fndEl+bmRVPxNXuZAl1T5kkvyVUPgC9mhUbWssH0IqrmKZkMT0T7GHUJL1zB4mkQtBRjmRH9Xq17X8tFIa5iDnNyfKWmxBxRYugvr30mPbuVuir0BO6OEaZD00hHXRmIrkOpSeZBlSEcxguuMI/wIueKdxEqxE0r9exoXAXOqvutQ8G8hUl/jJbqiiYCiP0Dmiog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tm9Q817HthMtIhVJCl34rLns5fIrsDiGId56lRvW5uA=;
 b=Qj9xrfEgXgBeepZewEK8EgDtjO65RjKwJfmciawRBrt1fT80IgWn2nFUJTDM5otAWJlrnsoGqODmecVVIbJoOjoGmQTxldIC1SLKkQb83juGXM8nzoVSvX2lEjkgSwUR6EA6qqMHczFgZGwAVdtRwuBemAQ7fWmGudle5Klsbh0z9Q1f5DRQqDzwDtQoi3S6BRhrRkV2erfnqH/eq/fLBtULlk9dFWzmh7COKoQQZRuRjaj6rrYTBwLsyt+rrVVzSoZykSi2wegVZr84+9pJ6UmD0WA0LnEafUjfnkc+atmdNeoE9D3bH9E+3Mr8+QlnyuD58hygfI07Nqr3MXqCBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tm9Q817HthMtIhVJCl34rLns5fIrsDiGId56lRvW5uA=;
 b=mBlPPOVCsQrC1YjfWjXkLKQIig2prsixccqU5Qn3U1v6vrJXQCUXCOFuTRnQ2KK6GDO1Wt8/SXUQNcvSn5urQ+VLuQgTB3UMtVaSYVWy+MgWnt5p8UpxKC07uPOSOq3f4/t2fPSnLj2lKe2Y42xXsPdNqSRLEn6GMyGpBFKDf3+X8m38cYZNK/ZMKkM5rs5nMa22spByYz3vBZapC1RAf65H507hUAv0hjqN+7FqYH4tcEz+YikELAN4WanXtnun5TcrqruOGXfTSbsqeSDydCieJpa1M1+O3t78A56VMZLARmPLxk82AmFXOPW758j9SWWf2Df1Ckhg+Z75lfYd2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:42:47 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:42:47 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:31 +0900
Subject: [PATCH v3 05/11] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-5-55aceca8e958@nvidia.com>
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP301CA0050.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:384::14) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: fdb127cc-c8e6-4c8c-3ac6-08df4ebde923
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Q6hCOXRzgyip7G8GymzTorwZArXmapEQhYJuqgTqgGjRrPra5Lv5RMPut0E1rOFCLxGCF1a3rjWSHh2ma8Z8LIEZjKe+OL3LV2y5LGCmIm+Vn4OkDE748UsyEDe+YbaBdDXCOH9+SEllhBNnH41EMcyrhgEeYDbvIRCTEphIvDEYP+FFw/U75XbWnLPO5Bw2o6wNDNaMf5fen1k8T31a2HP9XFdcMOUAlQzRnd97uICQRVnCl2aTzeb6dqQ7zov7YTSj0DYROTHhFnzM4wMe5ApHnhuSq72KtLneOzwazbQCWgZEMASCkGKuwL2gQyreKQVOPZUuHJ6dlhPuaFBDBqthyJwTjgR2zmVR4moFptfCaW3Cx7ZNvskndN3A0afJbkTjinzIp3XZUAbKLNSQPi2jVPMrNO0Nd9bkRiA0be2URxMU9X5M8IammfiBEPkoNx7mh2S+Jaoq0RHz3dFOefuF66ksiNvFjmKCe1a567Uc8aixyyeur6UhJ47+GfBd16TgEnxrpeELYUpJD1S8vsVJHMmrFDeDfJtk4fj552kgw6glZuUOuhXbMovZbNWkQ2qthUTtgy0yJP7hHHDMhTUkKEezzMAaZXdP+DDF4FG7pYLnb9wY4BRF3OWNksbtk+WVlwy8ZvdXeFAqj6dmPNyXotu3gZEgANtFV2kap6k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UHlnNUpscFVFbHVOc2JrN3p1Ymh6cURtbGg2aVlXRWYyRFEwTlBTVmNGcGRo?=
 =?utf-8?B?clV0WjJYL3A2RWhSSlRVWnIvTFZWUjI3SUl2Ri9uVUZqelhGc2V0TFpYMjZv?=
 =?utf-8?B?cWsrc0h2Yy9OWXZ4RnFVR1Y4dzg4alVMT2N6bUFHWDJUbXk0M2w1d2tua05H?=
 =?utf-8?B?cEhEZGswR0FIN1pITW9PYXZnV3I1QXhPa0FkR3dQbmJkajBHTUhMSjJ4WmJp?=
 =?utf-8?B?WDA4ZDB2Unc1MDhqTjVtYzVvc01VdXZHTklOd2FOYytLdlNUakhTT1E5T09s?=
 =?utf-8?B?OHUyeTU0NzdhVnQ2VUdZRVk4MDZVN3RhNFRWSlRtaXJtTUMxZ3BlQzZYdmxJ?=
 =?utf-8?B?eEl4bFlRbVpvd0Q1a25JZ0xORUF6YkhOOThiUVYrTlVldmdDVmczTTRhZm41?=
 =?utf-8?B?T2F6QmRSbmRuZi96WjBzVUJkRkNPSnhmYXNNMVc1eGx4Nk4reTFFV0N0ZzRF?=
 =?utf-8?B?L3Y4Y2w2UWgyVFBvdHRTeUsvS1FGdENlUnFHTmtCb1loeFN1S3duYkIza0Nl?=
 =?utf-8?B?b0NPUThTT3pLTWxSWUdSeWlyVE5aUUZDSzRCZjZTNGpqcGtTK2tPeFJoN2xR?=
 =?utf-8?B?S2VGa1FwRkZjSE1TTDMyMllZT3V6eWpMN3lWMm5pbXFXL01xUUxOT2FYQlZD?=
 =?utf-8?B?WDdxeVRJMXdpam1Cd3M1aE8wOVFvcUEwWHJ4dWNGMTVrK1NiNHE0OTRueDJU?=
 =?utf-8?B?ZVp5aXlmR2lsVWQrVEt0YXRpY3NOUnZvemx3MmNjVmZoZVNNdEF0dEd2QkFJ?=
 =?utf-8?B?czNDNkNtMVhNRm83clUrUVJubXBycStaanhQK2tyUkZRM3N1OWlJaUdacW51?=
 =?utf-8?B?Q0pYQnlxM1FreU53ejFZS3pqSDZ6Ykk2QTNiY0FTb2JDNC9WSGQ5S3JWM2ox?=
 =?utf-8?B?VU92SlJiRGtpYSswNWNEWDVDTUh5U1AyeDlpYURwR1prcWxHQjlTcjZkL2xx?=
 =?utf-8?B?K3RJc2M2WHhCTzMvQkNaODluYXdmWU5JWDVoOU5iQVRCc0RBOEhFSkUyVisr?=
 =?utf-8?B?ZVVEZ2xyNU1mdlRicVlMdGJ6ck9ZalFjMHdVZzBqajB5Z3JvUmpxZjVoMklQ?=
 =?utf-8?B?UUFIMlN5K2JHUm1ScG9UWGtBZ1AxWDJ2cWZYZGJqVjNHczJpQXlIcXNGSGdG?=
 =?utf-8?B?S3Mvbm1qUWV2N1RkSUZPU3k4NkwrWDZOQTV0U3FMK2Z1Njg5aEk0bDNzTlhq?=
 =?utf-8?B?eWVvd004aTVBTDNxTWp6QWlCUm85dm41Zm92M1lxWHI2MFM3K0hRaUlxSHRZ?=
 =?utf-8?B?S2J4UFB6aVZ4MW5zTFZHSHJXWUJ5SHhVL0JTYXlmOERYZ1VCRFZiQWV0UFd6?=
 =?utf-8?B?VmREQWExQU1sUjlSVTI5OERsaUZlRUFxcHoraHplY1cvTC9EVEp2SFk4NC83?=
 =?utf-8?B?NDlFanJCeTgrMTc2M2E0RXAva2lucEFna1RnVFJjbUhWWlZsYUxiK0lDVkla?=
 =?utf-8?B?RVZxZXhNZWxqcGhRNHplQjBKUkFQS3hWN1ZQUHQ0S2lCWUppMmpRamt2S0dr?=
 =?utf-8?B?RU5ZTnJpU0dLc0daeEwvRWVoMk1FN2RMcitpNStjZXl2bThzdFh2WUlLZHVS?=
 =?utf-8?B?WlR2Mzl3ODlSYnRTVnc0TWhVbGNWc0dHQ015UCsrVFM0WWQwWnYvbTg4MzhD?=
 =?utf-8?B?dllmK0c2K1RKdDNNRDBKNmVYaFd6Qmt4Z1pldS9sVGpGdFBjN1JkMStveHBz?=
 =?utf-8?B?Q1hiSWtWaFRvdkRyKytsSHpDSkx4N2dtSGQ0NVA3VUJwUjk0RUJsVlUzSXov?=
 =?utf-8?B?NlZSajlmN2hmVkxGeUVFNXJyT3pKVXBIWmcwT0F5UWYrMGZKTzNEWkY3dW5Z?=
 =?utf-8?B?Sm9vU0dhbzc2MWY1NVFUZUkvcmRReFdMSHQ1UEtmb2tqc00rTml3SmVNL2dE?=
 =?utf-8?B?NGFzQVprRS9Fdy9lTk5jNHo4S2l1UlM5UmU0NVRjWjZzQmVSMEtpeWx1dkRk?=
 =?utf-8?B?WCtHRXVYNm9icXd2WktGYkFzbFR0a3NQOXlMZTlRYTN1WG1oU2RYTjgxL2U1?=
 =?utf-8?B?d0szVDFkdmhNdVdqK0Z5ZG5QcEkya3BUM0M3TGlaaW82cWNlV0RTaWI5WHVW?=
 =?utf-8?B?VGh1OXRTOTBuSDVJUjYxRmhJUEJ6c2ozRkxzVEFnT1NITVF4S05YNVZXV1Y2?=
 =?utf-8?B?RVNvakRZWlVLbVh2ZGUzSlE5ZGlqRGFHTUNXMlVaNUZMMWdvTm5aNzQvRzk4?=
 =?utf-8?B?T3M1dU5GWW40Zy9kNUZRS2pZMTAzWWxUbFphdFdzY3lNdm5tbkpwMXFYV1RJ?=
 =?utf-8?B?NzdUUWY5dnNDSzVMSGh3RTB1KzhhcjVDYVQ1TFRWcVBmVlJYQXRNMm5GaHI5?=
 =?utf-8?B?QTZjNXcwS3VEZUVVZFdOUFFrK3JmZ1dZZVhOZi9Gd3JGWm9ZZnp0S2svbUpv?=
 =?utf-8?Q?DzuDOiIW3WoxYIIwGzlfj8utG25w19WrqtmdYN8GPLclQ?=
X-MS-Exchange-AntiSpam-MessageData-1: /AwvIBHax3VUsA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fdb127cc-c8e6-4c8c-3ac6-08df4ebde923
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:42:47.8464 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C+v31uZiSgLHvFEMUo/hu7GUjVFK1zz7A8bjepzZbP35x1KJoTEycJvmCqXAoTYwCtp2fEjPqvHZzQXa3uWsMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821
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

`Gsp::new()` names each log buffer in the init argument array itself,
which requires the buffers to be visible outside of their module.

Move that code into `LogBuffers::init_arguments()`, using a new
`LibosInitArgs` writer type to fill the arguments while transparently
keeping track of the current position.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs           | 57 +++++++++++++++++++++-------------
 drivers/gpu/nova-core/gsp/logbuffer.rs | 21 +++++++++++--
 2 files changed, 54 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index bf0028e52e3c..28bd76626cf6 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -98,6 +98,38 @@ fn init(view: CoherentView<'_, Self>, start: DmaAddress) -> Result<()> {
     }
 }
 
+/// Writer for the `LibosMemoryRegionInitArgument` array passed to the GSP bootloader.
+struct LibosInitArgs<'a> {
+    buf: CoherentBox<'a, [LibosMemoryRegionInitArgument]>,
+    len: usize,
+}
+
+impl<'a> LibosInitArgs<'a> {
+    /// Allocates a zeroed `LibosMemoryRegionInitArgument` array for `dev`.
+    fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
+        Ok(Self {
+            buf: CoherentBox::zeroed_slice(
+                dev,
+                GSP_PAGE_SIZE / size_of::<LibosMemoryRegionInitArgument>(),
+                GFP_KERNEL,
+            )?,
+            len: 0,
+        })
+    }
+
+    /// Appends an entry to the array.
+    fn push(&mut self, arg: impl Init<LibosMemoryRegionInitArgument>) -> Result {
+        self.buf.init_at(self.len, arg)?;
+        self.len += 1;
+        Ok(())
+    }
+
+    /// Consumes the writer and returns the underlying coherent DMA allocation.
+    fn finish(self) -> Coherent<'a, [LibosMemoryRegionInitArgument]> {
+        self.buf.into()
+    }
+}
+
 /// GSP runtime data.
 #[pin_data]
 pub(crate) struct Gsp<'gsp> {
@@ -131,27 +163,10 @@ pub(crate) fn new(
                 cmdq <- Cmdq::new(dev, bar),
                 rmargs: Coherent::init(dev, GFP_KERNEL, GspArgumentsPadded::new(&cmdq))?,
                 libos: {
-                    let mut libos = CoherentBox::zeroed_slice(
-                        dev,
-                        GSP_PAGE_SIZE / size_of::<LibosMemoryRegionInitArgument>(),
-                        GFP_KERNEL,
-                    )?;
-
-                    libos.init_at(
-                        0,
-                        LibosMemoryRegionInitArgument::new("LOGINIT", &log_buffers.loginit.0),
-                    )?;
-                    libos.init_at(
-                        1,
-                        LibosMemoryRegionInitArgument::new("LOGINTR", &log_buffers.logintr.0),
-                    )?;
-                    libos.init_at(
-                        2,
-                        LibosMemoryRegionInitArgument::new("LOGRM", &log_buffers.logrm.0),
-                    )?;
-                    libos.init_at(3, LibosMemoryRegionInitArgument::new("RMARGS", rmargs))?;
-
-                    libos.into()
+                    let mut libos = LibosInitArgs::new(dev)?;
+                    log_buffers.init_arguments(&mut libos)?;
+                    libos.push(LibosMemoryRegionInitArgument::new("RMARGS", rmargs))?;
+                    libos.finish()
                 },
                 logs <- log_buffers.into_debugfs_scope(),
             }))
diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index 5455d990ffb4..8ae80fa682a3 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -20,6 +20,8 @@
 
 use crate::{
     gsp::{
+        LibosInitArgs,
+        LibosMemoryRegionInitArgument,
         PteArray,
         GSP_PAGE_SIZE, //
     },
@@ -90,11 +92,11 @@ pub(super) struct LogBuffers<'a> {
     /// Device the buffers belong to.
     dev: &'a device::Device<device::Bound>,
     /// Init log buffer.
-    pub(super) loginit: LogBuffer<'a>,
+    loginit: LogBuffer<'a>,
     /// Interrupts log buffer.
-    pub(super) logintr: LogBuffer<'a>,
+    logintr: LogBuffer<'a>,
     /// RM log buffer.
-    pub(super) logrm: LogBuffer<'a>,
+    logrm: LogBuffer<'a>,
 }
 
 impl<'a> LogBuffers<'a> {
@@ -108,6 +110,19 @@ pub(super) fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
         })
     }
 
+    /// Appends the log buffers to `libos`, under the names that GSP-RM looks them up by.
+    pub(super) fn init_arguments(&self, libos: &mut LibosInitArgs<'_>) -> Result {
+        libos.push(LibosMemoryRegionInitArgument::new(
+            "LOGINIT",
+            &self.loginit.0,
+        ))?;
+        libos.push(LibosMemoryRegionInitArgument::new(
+            "LOGINTR",
+            &self.logintr.0,
+        ))?;
+        libos.push(LibosMemoryRegionInitArgument::new("LOGRM", &self.logrm.0))
+    }
+
     /// Exposes the buffers in debugfs, in a directory named after their device.
     pub(super) fn into_debugfs_scope(self) -> impl PinInit<debugfs::Scope<Self>> + 'a {
         let dev = self.dev;

-- 
2.56.1

