Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7C4606A337
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 02:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Mu4c3DRM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A9A210E464;
	Sun, 29 Nov 2026 02:56:19 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B68610E436
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:56:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dq8LImHykoeoP0SajzJtgnmL/KZTR7T4ZOOhSXQi+KVWLIals17e0uPBI33VgCnUSjfnMQ3ddiRM72Mdqqh/i0lpDIGbO/wMPoZ7L7CHjNGmc8TPKO2oG2uvtXtxEEdM89B2e7X2Vp7vWzrN+ZihCetNt8YBnJmunob+HThEUCCwkmFE1pZkbfHZYiGLs7Xk3dJis25XfcAs30/TwR0vhOP3s94xwtrzRSR35VVPr4EF3QD9Z0VxHRYXAU6aHUut0eEZBBT4lruDMaj4RPXe1tGOpccA8PW0BaLZEy5n1pOljlY2ApyXWvcGqjsDdydaguXOOyfoqZT78To5PntsqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N1WnzD0l7Mep7DN+sVHWdLFgVUjithx697ma9U6XMkA=;
 b=BkTxQYZT6L197M0B6Vl7NO8kyQ0DBs/M5hkT2SjDPt04ORQjrveNdJt3Uik+Uk8SsGixzMJIXL5mqJLGzt3zHYUCSuoStS8DXl7D0sXmbVi6qhLMkKnVCKrBJDIb74gWJCK2SEc5gxvCzLVVlwLwUYzh6JRYJrn9QYzlKyxxhe5gOswBMqyDzG5n8+UrSKnupoutKNP6viEAqBbhww5HdVmPjXYAvHtRFkCqwIjbo1yzOvEXPWPyMijHMb5Wgzyd+BqhlB6JLgOwYKKT6gOhgA1yCTN4rp8s+9HvoHTgYJb86uK3erDSU2m1p0shONxguWpdhUIcR/EBLW8zNYrE/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N1WnzD0l7Mep7DN+sVHWdLFgVUjithx697ma9U6XMkA=;
 b=Mu4c3DRMcnnjVyXG9aeb9jXwTVQ+cIxVr+BaKop7IpMOoP7CKfkaGRhjxDOLXVGC0y0Qz3ju6VOy1nLms2LP3yU7uK6RvynOIlqhtjyLLfQgeZqYlin9tYyGpvqzIKPCprq8M9pHl/1pnfDq9nbtuTK1hrWxBvFhvBDcrmL8FlfA1ovmgKNaHU0YqzWCIUZc/4I2Y71xWJQzAifPebsiqdqVjZzdfoYHN0Kha2JeqjTr73EzlqWllIufY0ycV3Sna9NBLveXVplgqxrFQikaJAfhp4/QK9sxHB0v6/wS446TEGdJvLoFsGeGo01NsPl84T4r6MbaFefQGykJvfWCmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA1PR12MB7221.namprd12.prod.outlook.com (2603:10b6:806:2bd::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Sun, 29 Nov 2026 02:56:03 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 02:56:03 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Sun, 29 Nov 2026 11:55:46 +0900
Subject: [PATCH v2 2/6] gpu: nova-core: use correct offset for imem in
 `BooterFirmware`
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-boot-rework2-v2-2-622f3560e18a@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0230.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c7::10) To IA1PR12MB6411.namprd12.prod.outlook.com
 (2603:10b6:208:388::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA1PR12MB7221:EE_
X-MS-Office365-Filtering-Correlation-Id: 57a2d8c0-f103-4bf1-4d98-08df4dc44e15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|10070799003|1800799024|22082099003|18002099003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: LRj/jjrtKLRfQSqFfHqeDLWh19eAF+HDlgqlBJz/pB4d3b+ns4UgafshBKloqwTzSioJ/8V5PFPnitNp9ligNUuVQaLgr60SiC+/bpJMiMDMNfXCxyH+a+NQhZnOZNmtHjfDeI+KgVxV2Nyac4LMqNocELxSOzH49ji5w8/xar5Zz5E5TXRmfBZWw9IEuO3oQu08+0XsTIZOW6qap9U3ATTg433AhC0N2upgobgjJCYQWwstOFJIs5951vToOFsimra9mh57xOfynFiYN8kh4dSOQC7WRKbcAYlzQM/J32fbV09Wokww2nEYdddEV2NH4hDQerzeOyTUS7uuRKH/u9KJmmNnPUFgWFXxIYrcYO2l1GvmnJapQH61zrEIisXs8nit3vn0jEJVgU3QNJcELVrM7bAQlpjkhxgu5bGrKounyRLi4lJMA+VwJU1VLpqt060dfc76PBSAInxUOTJwj82mSo9W7F0ZwYGEQuwn03jUCqAXfHxBoPvkH8D9jtSuFmsE2787UZZ2WIE78sZVF96tkmZD6RkDcV+/MK+g85DXZfsx3b2baSRt9dT/HaeBxc06cZAOyCYKuqCG5h0r6Afy0MW+AayULF3FZoAtBAlyPpkpx9K2shoxhKNro2Z358xD7HER3BO6Wt4sKNZBsB9ofHaU24SZ5G5muHTIIfI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TUFtTEhrZ04vQ1o2V3RiZFVOR1ZWR0Myb2hSZHdjUmVGR3dFd05JMDB4Yk9V?=
 =?utf-8?B?SktjcjYzdDRSTnIwLzYrQ3FObDhvNTNZb2dTc2VBU01vOFRhV1BIOFU4cmov?=
 =?utf-8?B?bTMwTXRxcEVaZUgrSEZxRHc5bHkzSEhuVUVobjZPaTE0ZUNaWWJkWFNmR2dm?=
 =?utf-8?B?ekxySlo5R1JEdVphZCtHTUtkUy9NbEpoN1hlR1dvbS93bGV0VlZDTXBuRXk5?=
 =?utf-8?B?dnJsbGZUYTl4ZDloTkV5NWVuQkFaZjNCWDhCUDNiVFZYVzU4SmJOYjhHRmpO?=
 =?utf-8?B?a3N6QWdtVWN5a0hiWUZ6YnVtRHFtZTVFZUdMWmxBbU5McC9pQ1hOYk9KMjFv?=
 =?utf-8?B?cWJOUUo0RVpJTmdqbHZNSUJTZHNvNy9IQUZHZmhGMVhaYnF3MjA1dVJNaHY2?=
 =?utf-8?B?SjdXTHJxS1oyZS9LNmRucFU3UWdMVXdVT2V4TzVna3ZyWEpzNXEveTVxeUM3?=
 =?utf-8?B?RE0zeUZRNTREL2JxMEhVU3N0YTVsYWpyRGJUZHN6NjhGbFgwRlBwNTBWU1Na?=
 =?utf-8?B?V3JXQ29CSHkzV1Q4OGZ5UFUwOWN5VVFlMERXRGJYMGEyWGh1bUJCcmU1eHVv?=
 =?utf-8?B?RDBVQ1c5Q3FEYkgyTEg3UGZGbzZQSkFoK2VFRnQ4RzVNcERrNjhYbVpFYmRS?=
 =?utf-8?B?RnlSdC9BZzBXVHFYMytTcUQrNGZIZHhjZTdnYmNXN1RzaEN3UW5sODYwUUZW?=
 =?utf-8?B?dDBSYUZ6dmx0ajdaMThBZEpwalc2VndOU1EvTXJjOHZldFpGWDA3bFFZd2Ez?=
 =?utf-8?B?Qy9EbTNxTzBMM3lzQURTQVMwNE5PRityZnBKcUUzZnJLMHpIUGZsdkZLSGhw?=
 =?utf-8?B?akMveGhZOUt2QUp2NVVhS0hueUorZnZtWlJMNzdGMldIcitWOWkrbjE0MUxj?=
 =?utf-8?B?a1FtR3BKaUdiaTU1aG82c09EL3FLcFNGUUNzamF2SkpNc3VrSjVSNWpUNDVq?=
 =?utf-8?B?Q2NXRHY2MHlROVhpZUVveURKeGw4V29zSFdhc1hjLzNZM3haNG53OFh2aUh1?=
 =?utf-8?B?Z3dYbS80NHFUdkxEdTRUZG12MHZJNXkvKzhmZUVCUmRnekJZbEp2TGwxWU5Q?=
 =?utf-8?B?blBPdE9rQUFRNUx5SWlsaXAyTm1OLzFlNzlnL0Z3RTZuNnByM1U1UUF1YVlt?=
 =?utf-8?B?TmNHenJ0bHM5M1k2ZnhrVHJQQkl4R0p1WTVHd1dUTzh6TjJWSTVPNFNqRkRW?=
 =?utf-8?B?VTNkaDhhNVM0SmVKS1YyT1FZSnhpb1BKeHVOWU44S1BsTzFjODRBNXdYbENL?=
 =?utf-8?B?cTMvbEpjZlh6emFTZmlKSDFTZm9LSnhlVGNpcTd2L1VKMTJyTGxKZ2pGV29P?=
 =?utf-8?B?UWZzajEyS2tFTk55b0pQWDdCOXZrOHpNMUFnQW5qczFOdjd4akRNVVJYcHQv?=
 =?utf-8?B?MzF5eGpwTDNidGowcXMwbmUvTmJLTDRqd25CVzg4aFJOS3NYTkJXMlBBTWlZ?=
 =?utf-8?B?bTE4RHl5dDlFTkVmc24rTC9KaEQwWDVUWWVkcHJXSWpBdXhGa1lFbkVHakxY?=
 =?utf-8?B?cVVIamUzK2t4OC9BbC9qMTU5SDYzOXoxL2ZoNzE4OW1QMWlTVFNhS0RMRWQ3?=
 =?utf-8?B?ZStVMXRvSVRpNXZBOGcvOFZVTldNWDVTS0RLaG9aYmZGVmgwcWszajYzU2R2?=
 =?utf-8?B?MWF6R214Rm91R3c2VWJ5eHVabVBpTUF1eTQ5cUFZekIyUzdzdHhRTk81YnlJ?=
 =?utf-8?B?cnVkVXVEZ2I2eHdZSlNIa2NkeDk4czVOKzBBTGtlRURnS1pCaXlOWTRhNXp4?=
 =?utf-8?B?eXordW0wdUd3eHBpYVd1cS9YSllBMjl0cFdheDJ1RFZDcWlNTHVlbWw4NFFs?=
 =?utf-8?B?L3VwNVNtOFRSckFtSEwxa3QrVC94dXd2YXU0ajVZQzZQeFRVVjVUSjArczk1?=
 =?utf-8?B?eUYzb21oRjFRSjRrQmlJVVhYL0FMNDJxUWNBM0ExWmkyQUJic3BlaEVJVDFB?=
 =?utf-8?B?ZEszemJHZVZUUnVPRlVyc0lHWnc2OFhiMDBYQVcvMXZ0ZUJGNUU0U25wOGhr?=
 =?utf-8?B?VmdabXZJMEdlamNadHRmMGxnZzdBVWpJTERKMERoV0dTSW9tT3ZuTWJoeElJ?=
 =?utf-8?B?ckwxTEVNWjBDaTFjNWljb0JpNnZObm5yOS8xRkwwdjBhMVkvTGpyNHNlbytX?=
 =?utf-8?B?U3Q3djRROFBCeU9OTTNWbzgyZTRPRitHMzRvekdITmNQMUpSWlVxY0NOcWdW?=
 =?utf-8?B?SklaV245Y2hxWHVSazkwUlRhOC9QL2ZwcGdNc3dZZEptRHBrbHB6bmMvdUlq?=
 =?utf-8?B?RzlnOEZhYmozSGs4SHVNQlZGOXoyYnpSNDR2eE5ucnZ1ZE05QWZsd0ljeG5H?=
 =?utf-8?B?bUkxdlJXcG5rNlpSWGVOdFp3am1UWnN0c0pPTGpIdi8wMGpJMWRZYmpMUWph?=
 =?utf-8?Q?2pQsmVrfwtKepz3FCiMRI6kXwaizMo4egiZmyK6WTg/Tu?=
X-MS-Exchange-AntiSpam-MessageData-1: pZFArAbVkRIZFg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57a2d8c0-f103-4bf1-4d98-08df4dc44e15
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB6411.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 02:56:03.3403 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K06YJgQmO6KTSEwZ5okmjrHo6qtJyrpmdxBGk8RVvWxbwNBNH5a3220DPtajFL60Q+33EtEEo3WcJRpTq4plWA==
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

This is zero in all current firmwares but conceptually it should be
`os_code_offset` not zero.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/booter.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/firmware/booter.rs b/drivers/gpu/nova-core/firmware/booter.rs
index a52c965093c9..7a0163a00285 100644
--- a/drivers/gpu/nova-core/firmware/booter.rs
+++ b/drivers/gpu/nova-core/firmware/booter.rs
@@ -152,7 +152,7 @@ pub(crate) fn new(
             (
                 app0_code_offset,
                 Some(FalconDmaLoadTarget {
-                    src_start: 0,
+                    src_start: os_code_offset,
                     dst_start: os_code_offset,
                     len: os_code_size,
                 }),

-- 
2.56.1

