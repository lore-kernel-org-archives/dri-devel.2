Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0D9606A6BA
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XQJrfwFI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FD7F113675;
	Fri, 18 Dec 2026 12:38:21 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3436D11366D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:38:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n9fZULaWTFOjMp8B6lSqu1QsmvexEHmXzfb6VFQuCVMELKd/S8MQk2XXP8Z6m/UqC8k499NckmLzZ7CTGMxuHigY/3ZiYH8ePfX2xVvRcRGdiI0KNrzvrnpBbnybXCXB9b2p2FokAEVh7YtkcbmHGD0+clJdBdRfhzGW/9yxxS8Z/tgGJM29Gqse/9TVKtCdg+tzoCTORCCQK24rwfkDPr0RUAllTJMmZvnYXlcIstSalBtsBpMHPfruIaK8bKLkSRpAuJa5wURYEVBN05boW+H/ixIxfg3nCbO5T5HiXU38pcp+wkmiukvDzTCEQP3XurrPyYdyKrCRpoISiHThAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/6nWM82IMKZmAlNEjqSsK79x9pOyVe85uFAx5qyCz6w=;
 b=SNF9I/nsWbJmCGZbn1g+/Q8icLNqyYLP2lkZ7oFdeaH3ka4dCcSTDuVph4+tXcuhdK7c7z08CHJO6RboPE4FyMNvLC7l/2OKcYLpu/JJ3v3IwltyTV83Eg8U4xlPSqQm/tX7ytgNP1CfGVQQhI+ynkU41VGRiw+VD6KFzA+MFt1UN3EgJg+Pr9WBZ7GlTpwGovhg9/JOIkwDf4xlboHZcfDbX1tei+p583xWIciIKTMZNV9xTQKVVe5eMrDfsRajZtMEQCnSGr9CjX2gq1700jqtFC6HqVFjhKSnyrzbvROebXaZupWNdivYtvEywsc/IZAVUjX8trCjBe2f2OTMwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/6nWM82IMKZmAlNEjqSsK79x9pOyVe85uFAx5qyCz6w=;
 b=XQJrfwFIpUuU/OiPR+tkP/KD3FiDCD2aj/W8iM3oBEz3hpqbRe0dTuCxLDS8DUhfYaVbAgSS6wbFmmV1Ec5yvJ9OTaUPUfop30FaPJFphsYAqmmjZYUECmYO+OMna3GCKrlpL3lWmL8WiIyRdtiAJ9604RJsl7NMhy/ThMTO07RMC695HIpmuQVAwFrli98Vrf8ydaMTwWtBB/JQBiVzBQTxSuBrqIBm1FbMpCpFXkCZ8kikcImNWI9PVCrI2sQ2u7oU8QRILTiWlqYRPYasvLsF7YneRZZgdmbBqUStGDqGQ5eErb0RixcmUSmP1vrXYG6fZ7sSQibiff4oGzUCyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:38:05 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:38:05 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 18 Dec 2026 21:37:43 +0900
Subject: [PATCH v2 5/8] gpu: nova-core: gsp: cmdq: reject GMC messages with
 inconsistent lengths
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-r000-followups-v2-5-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0129.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: 47ffef0a-17e0-42a0-73db-08df5d03c33c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: im4YN3H7c+gU9ckp3qjxXm+7bbnsJ6DOD2yUx8OM8iy5gpp5JXDZWj4AxefnQ9jl7mSFQuKRyeAWnjA29I6B03MmUAYK6EmY15vSeI8ZDbOsqZ22cZHssU/jSD1RHTF3FXWau0TTeptCgVkYHMEwAtMOQAdJHdPD8VFjwrsvNURy1IPKqvwOVP9zg/xu3RGm2OfrlZLGX1NbFj1Y3BVd54H7oaCdGY0brk/dcfORoOFqd17ZlOIlhNIaR9YzmFLPP0VW1IyiRs6elEMIaK/IW+DfhNJXgu+W1QgFI1970dSPREo2fINi+8o2kdKh68AX9YB4BIbBDzwFxf1blg0A2b+5BXQENaF0XmVuEwajiu1klKO7D6OfsyAjt5u75vgmi4k+KJsAcyNeTbAQRMO+l6Ecb7XoGQetN0TWRWbnlqcNmf/tWe9cj2YzlugnKi/PZzO6XFCRo7MyJ1gGp9dH+5fyX/OgpSt9B92Jo8cpHtGqB2t9k+iFLEx5WAGzBnwn1z2LTYsIWFvskLOBeBMhh8PiXhw8dZ8ewX2qrpp3hjepIHA7r4kKj2evyVXY/1RBQVgpvESDPgrXbngPnommM8X0vyhbd0VfhSsurldwonSn7ehz2aYYethByn6krGGlxx4zCztlT3qEQiqy0RFzQvm16Y0iMgiJi53on9yHiDc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SGR6K0hCbDBSYWR1OEtEUjVVQ1V3VUNxNlRGdUNKcDBKV3ZYYlA3bmZVT0ps?=
 =?utf-8?B?amNsMm9SZXRST1dqV3dPb1NBbjkxQ3hhSi9oMm4vUktoOEtXTHNpams4SGJt?=
 =?utf-8?B?UnRFbzRtcFg4WWZmTTk1d3czazFxZUxsOG9vVzJSR1p5Z2FxSkdDMGVEWFdq?=
 =?utf-8?B?TU11eGJMdTh6YlE3dGZ0THl2d1dtMzExSjZmdlBXQ2trRkhBUmVZOWNudjFx?=
 =?utf-8?B?OU5NVThuTEs1WFdiNkljNkJlM25EZElwZHVpQ2kwRnVoT3crVi80dTcxM2xv?=
 =?utf-8?B?cXJvYk95ZTZkYkZQVHp6c2tGMkNlWHFucThFZG1DeGw1cUVKc2dXY3NVQTh4?=
 =?utf-8?B?eVVtVE5pTlpsTHFKNmEzcE5zZXowZ3BEVUNZSzd0NmFTUTJlbjArMVp6SDkx?=
 =?utf-8?B?QUp2VnFNdldLRGROOGx0UXMybmVaOHVDckxGWnFQeFFObDA3TXZHN2cxVnF6?=
 =?utf-8?B?SUEvY215aEFvWDExQTJBNXA3SktJTUFtU09QZnlqa3hqWVNiTExNck1IdC9Q?=
 =?utf-8?B?MjM2WVd6MXQrQ0Y1R3pYRWdTZlJhWGt1MzhNd1p2NzlndWhuMysvZGRma3Ft?=
 =?utf-8?B?RzdNR0FMazlzT1Z3S2RWY3BocXgrZ1RoaVVWbUpyM0JpWVVQZ3FtdTk0TW05?=
 =?utf-8?B?TFFiMHdWM24xZHN0aHlhUzhGb0lsbzZucTc0d2doY0F3Tm11aFdFbUR2SXM0?=
 =?utf-8?B?YkFiZHBJTlNzc0U5RkZKZlBFRFc2OVV5aXBsL1U3OGI2SlFLL1p1KzAzNER5?=
 =?utf-8?B?azA1K2tBZWhuZ0pRa2hjVXpJRlBmWUZMcjRVOExTdm1ISWJnVk1VRCthNjEv?=
 =?utf-8?B?RjEwYTRJQVRldUVwRjNwKytMbXNhRnRjWGF1RnNyK0szdGxTbEpHS0I1ZnBa?=
 =?utf-8?B?SFpleVZXSFVWQ3YxYXJOWXRpK1huMlVHaGV5UTQ1WmFTSFI0OHRqMkQyOWZy?=
 =?utf-8?B?L28rR0lscmxuaSttVmV4SHQ0cHRLRWV6dkNNeS92a3NjRUpHOGlkR3A4a1g1?=
 =?utf-8?B?VHM2bE5tY2p6TjdvakNCcXd4bUlUaWNGamxPNUgxckZoNE8xL0FHWXc4UVUv?=
 =?utf-8?B?OHZ4ZzR6SkNONnBqZHl5cUVyVmpUb1k1aFUxM2FzcU5GOGtrZk1wSUZrOEMy?=
 =?utf-8?B?R0U5S1JrcXhteFJzandkYnptK3dEMjFWT21iL2JPY1NLTTg4WEpKak04MjE4?=
 =?utf-8?B?RWFMT0dBWDRYaWlaWUpEM0lrVmMzV3ROcUVTWXdsamIxZ2xSOGxTSXZsMDZM?=
 =?utf-8?B?d05YZkQzZGM0R0h2WTdtbnc0Z1hPcytWMkVLMDQxL1ZzSVByQm95K3ppY2tG?=
 =?utf-8?B?U0RLNWRvUFRrcGFmeDZqbmJCSnBGTmNhRDVpdGVOMXhaWncya1JRYk9KaEdk?=
 =?utf-8?B?TFdlczJ0SEVCcGhOQlRRdzdZSSsxWjU2Q2sxejhxK0JrZ3QzaUdxRHV3dmpl?=
 =?utf-8?B?QUlGcHp6dTg2d1E1d0ZJbmhrR1JEZ1U2cnYzZVdTaGZoTWllL3BNY0lkZFBS?=
 =?utf-8?B?SHZRSXhCV0xNaDhMZmdtR05yUzRuMEd2aGJScHo0Y29HcGNHQ01jcEFKcG1K?=
 =?utf-8?B?RC8reFgxNHN1aHVBY0NOZlN4TWxOY09QSUlBSEFkQjVuVjF5QWw5eVlBejZv?=
 =?utf-8?B?VjI2OVJFbXZRY3JtUldrZTB2d0tLNktnZHVKMFhlMVBGR3dhN2w4YTEwdlZW?=
 =?utf-8?B?VXpOelpuTU4xTVZrd0tkTytTRWRGTmdHcEtLVWxERzZ1ZDNaYzNkWDA4TnA4?=
 =?utf-8?B?dG1teTg2bkFwQVJENkx5TGNtM2lqWlc3cmJBWlp2NU1HOWt3RzhsRTNBVGpj?=
 =?utf-8?B?SnlEQnJudExXYTQ3RFRJcm5JbGM5N2dvVjMvalNmT0pBZG9pVjlzTEtZbkhh?=
 =?utf-8?B?QlV4U0lickdBby8rbWV5R2JLcDZVOW5OcXUxaFpieFNKVUt6N1J2TFpaenR1?=
 =?utf-8?B?aGh2NFgrY3F2TGEzSXpKWjhBeEZUSk9vYVNCanRrNWFtY0xXN3c3TjZEcTJh?=
 =?utf-8?B?R0RNRXo0blhUVDRnN0xNNkY3WGhwNDdSc2FWVFJkbjFiNTRwZktFQVRyVmVY?=
 =?utf-8?B?TjZ6YklkTDV5STFvSmNvcnc4d2JQeU5mV0h5K0d0N3U5SXRQaDNjSkVneGJp?=
 =?utf-8?B?ekYyTHFGWDhRR2t5cmFGNkd2aTJNNkM1eHZRQ1loRGtBREExYjVDOWdyeVVm?=
 =?utf-8?B?NTFITC8vak5YRXQ3ZzU4K0l0cDFnelArMGt0bEdub3FrdWI3Z3VkUHpWQ1hi?=
 =?utf-8?B?N25BSURtbmlGY0VxMDRLN05OV0NuNTcrUVlVd2pOdTZvTlp2UGc1SXh3cmVC?=
 =?utf-8?B?OEpDamtpa2NrS0tzZ2M0QXpUS0E4QzMzdnNyZzNuWGp1M0doVFdocFdvSTUx?=
 =?utf-8?Q?dmgFcAtp4zbAsjRLgl0fwxFyAgGL+LVVto+U9Jhy3A1ki?=
X-MS-Exchange-AntiSpam-MessageData-1: jVPO3gt0/XkMug==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47ffef0a-17e0-42a0-73db-08df5d03c33c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:38:05.3165 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rS9IW9gmkPviPCdvwisEyaaj+2kfYlz0eqNzyicopDroV1VBnw9EiZa8J7D9bJfBgFPN6CHBF5MJbnu3fBtb9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB028288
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

GSP-RM writes the payload length of a GMC message twice, in the queue
element header and in the GMC API header. The driver currently only
fails when the element is too short for the payload length in the GMC
API header.

The two lengths must be equal, so fail with EIO when they differ.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index ef1684ad0271..cfcf3944b1db 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -209,13 +209,12 @@ pub(crate) struct GmcMessage<'a> {
 }
 
 impl<'a> GmcMessage<'a> {
-    /// Validates the GMC layer of `element` and returns its GMC API header and its contents trimmed
-    /// down to the GMC payload.
+    /// Validates the GMC layer of `element` and returns its GMC API header and its contents.
     ///
     /// # Errors
     ///
-    /// - `EIO` if the element is shorter than the GMC API header, or than the payload length
-    ///   advertised by the GMC API header.
+    /// - `EIO` if the element is shorter than the GMC API header, or if the GMC API header and
+    ///   queue element header advertise different payload lengths.
     pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> Result<GmcMessage<'a>> {
         static_assert!(
             size_of::<QueueElementHeader>() + size_of::<GmcApiHeader>() <= GSP_PAGE_SIZE
@@ -240,10 +239,23 @@ pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> Result<Gmc
             payload_size,
         );
 
-        Ok(GmcMessage {
-            header: gmc_header,
-            contents: super::trim_message_slice((slice_1, slice_2), payload_size)?,
-        })
+        // GSP-RM writes both lengths from the same payload, so a difference means that one of the
+        // two headers is corrupt, and the driver cannot know which.
+        let contents_len = slice_1.len() + slice_2.len();
+        if contents_len != payload_size {
+            dev_err!(
+                dev,
+                "GSP GMC: payload is {} bytes in the queue element header but {} in the GMC API header\n",
+                contents_len,
+                payload_size,
+            );
+            Err(EIO)
+        } else {
+            Ok(GmcMessage {
+                header: gmc_header,
+                contents: (slice_1, slice_2),
+            })
+        }
     }
 
     /// Returns the GMC API header of the message.

-- 
2.56.1

