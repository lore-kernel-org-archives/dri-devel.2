Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D20606A690
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W9nw2Tlf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBF4410E39C;
	Fri, 11 Dec 2026 06:10:22 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C23910E39C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JXyoukcud4CyjYZN2kUS5NrE1f2v00oY8VmkG3TGdtGYyugGgFC8lZckKz9ugZwsGgr3Hyp6UN8AHnhycDKUAVPylhE/NeLhNXBI27JU68KhConf1zhVSBMDYgs97q5LrpTgmp5bQhTrhkIadxSROpWLwm+Db7rw3UZAmaa63pTtJCt1Qzg/qPPU4WrsHg9BzgeHKaiejvFtQCHlmHbH9HbqciYMawSEPPmoDaGM2ZYbpSlAj+2MfGHWRFDyO458fBSrSTX+T6iQ76uFCqC6gqBKwTewjq5Fybw/iKf2QuM2B6SR0U9Sln9x+1YuJcUBfo8IZPGdrvITX+xhtm7IZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LS2fyyJpWIUqGb5SJ6f50H9mkxqZrL1GMPhMudT5jvk=;
 b=ZIqCz7QXbpulQRD4rtI2/2c0v+I1sLc6d7CbfkPvLcM6xpw2mkKPzHNrhCqzo23o3c6ILOAIasc7isuRgG/LZU6iy/5Ap7Y4d3wSHgaYklHp88wqJs47W/HXqr5n014IOI+qbrmv9ap9tZFmDRqjaBTLAshARwPKih1rW6YGZ+7DFzsQvcfmQZShBQ2AP7WJIWRiU2n+G2yK5IE3BF1y865ARB0fMssCOl35Tgk9CVXAY4ApTkYAKY6sAJnMqI2TlcQErj2k4gSke9VSYpSps4OcpRms61xfk2z4OzlMWHPv2EJw9rpSu16ogBjseAcggZ8DPbZMHjFC519u0SCuHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LS2fyyJpWIUqGb5SJ6f50H9mkxqZrL1GMPhMudT5jvk=;
 b=W9nw2Tlf9C3UD3iV0Is6VUCHXENnza/2ns6MxBHUGVl8LfEp/ZvNOfTxp1sW+BMLw6N5JVGBgLskqgc4X68bC/0qbK1tuQUveCnd5EOidtExiWYNuUFCdYfwwg5kVOwhOBNlGzqjQflq8vsmbE99UzDaCnnkWLvneGbVa+eB2pZbrIJjUJL5MLo+mx1OrjPdHxcIlEQTL2bf6nmcUDS57JmQ2KF+8boqU79DiA58NYTLUEPQV5PrauIwYnB5uAAZGeqxQ/BAXnyEtFsoBm5Dft9xtsvC8zsSN79aSBzBhHvJ6oYKqNzF9BVRFk3IiJZFQgUC9qTdHTAc6bOw/EM2Rw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS2PR12MB159464.namprd12.prod.outlook.com (2603:10b6:8:40d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 06:10:05 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:10:05 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:36 +0900
Subject: [PATCH v2 07/17] gpu: nova-core: gsp: add the GSP_SUSPEND request
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-7-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0116.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::19) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS2PR12MB159464:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c1412ba-9957-4431-54fe-08df574d6660
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|22082099003|18002099003|921020|10067099003|260925021911599003|261021121427099003|261009223027099003|261021123027099003|260925022911599003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|260925021311599003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: NzlVwp5Ve0EKCL/2qaE/H8k4xzuRGII0SHdLuBAzt7HsirAT8q4dpkCoOwqFY+lvVlIvmAva0oXrlVxp3N4gjsAOYbhqkHB7GYKAQfcSGeG5quWzQpmysVw3tTZ57ff6/YowUQGaYnBlmmiccOSt8MhzkRsIQHn1C2G2litb3u4BV2XWCFkDEK7nmqKa1XRl6bQ8LWcdd0v00bJoARwUEir2lPBeQgBqtD66Q+KOPGKy2LesUKbYtFb36jG7RFEoelWS+UbjghNCJ4VBeD025cj5E85K2CYVv/p+LCJhyFVRPZYHc8Vnx3k9tp7eNhxpNhdG5cQLr4za5UENScq5zdR4MyiCCIXcp5/IwCSenaNRiItF4CTmIgGRSA8KIX+SvZa0goNsJUMVY22dwPIsmBiKvLhH3p3o7zXrKsxdmKxIt2ERe56Zi4tQw+e5flPdQ+vn6t2fD5TO7enXrtRoOQmY5yyeNp/kHNh/B+Re1mQnqXBHz66DizxQxLEqXJ2ljrXiynhur0vE4tV4ZkR5HP/zCqSoHHmZMMoF6fsYWi71Z1mLLW/gzU/+4LP5+djkJoTSsrz1bKy7KhuQwX7fHHli7MGovZyPRsJuPfuvz1RgmrCPx5M8EyAE3EtG841EOtohofT49D0oU999tR/tRE71+Ealn84m+o2/obJHSLexk5KeHIWMMco9WUiu3+6FVW5wO3FpsOPc4n3wSkFGMA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(260925021911599003)(261021121427099003)(261009223027099003)(261021123027099003)(260925022911599003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(260925021311599003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ejY5ei9xOC9PT0cwMXpmL203aDliQTVNaU4rQ0t4UW1zSDZDNTMyNkREeUcz?=
 =?utf-8?B?OGV3K1ZvMENNNVVETy9OQ2VTaUZ6U3FkeGtzRUx0YVNWN25XVmYrQjRFcTBU?=
 =?utf-8?B?OEdNdHdSZWlZSll3Smx6aCsyNFRGeThSYWkxdDZOZUhSZ3NGUnZMR2J3L2RC?=
 =?utf-8?B?OHVFQjBFbngxekNwanJBMGRsUldDeW01WnArdXQyUi94Y1M2S2lpV3ozSTdw?=
 =?utf-8?B?ekE1cWNXQ0g5eURza3hFQmFMdDFMWVF0NzRLUDVIeXhDc3krR3htSDd5VTJC?=
 =?utf-8?B?QndlV2ZCazErc0JVTlltb0s1QTFSU0dwVHh6K2Y2R1o5Zjh1K05jS1R3WHlL?=
 =?utf-8?B?YmFZRWxCckU4MDZURGpkbDZhcHU1YytiMkNJd2FnVjZSS2U3ZFE1eC82MkZo?=
 =?utf-8?B?NnJsVldEQWgzUFc1ajVscTRRWEFZRnNqaCtXNVZ4K2p2OFBObE5NbmtQNVNP?=
 =?utf-8?B?UHYwNW5zTmwrSHpocTJIUTQ1V3hPNnFST2xtaTJwQUdHejJqTExVaUd4RGZs?=
 =?utf-8?B?RGdwbFZJVG9VKzdPVVo0MUlOeTF1dHdqWXRjSGRPNTBlR0xEODNlK2pwZG16?=
 =?utf-8?B?ak83SFdGZ2I4MHFqYUM5ejR3T1Y5blBQa3ZvL0FIUVpTa2VheWJIdzJvZU1j?=
 =?utf-8?B?d1Fqb3pRcE1hMmhuN0Z5Y1k4T1hzS3c3bkVRN284cUxFem9LNGVYTUNnMFVp?=
 =?utf-8?B?VXh0UUN6ZC9HK05uc2xhNFVON2w5c3RDbkx3Um5GeXd1YURjZE91TG8waG03?=
 =?utf-8?B?OWtsSGY1RjV5TXlZUk9ybm1YVU5UWVJ5dU5rZXUxdjlPRU5DZGNjZC9hQXU5?=
 =?utf-8?B?c0cwZ0F2VDRHOUZXVyt0bVFlMW4vMlhBeDVrWkFkdVlFaTRJcm5LSnkweFds?=
 =?utf-8?B?ZEZSZ3gxSkRiV25IMUgyYitSY3g2MkFiNjdXK2tQY1dmejF3bWsxVmxJMVR0?=
 =?utf-8?B?NTVDSUhFZFhkME4zaW9qL1RyMXcrYU5PMC9kZ3BmaVNaYjMweUg3VnZiMTNH?=
 =?utf-8?B?TWIwQmRhd1pjRXVDVXVoN1hLVnppSGREZUtzWEFWV0pndWhWdW1FeEJPNktx?=
 =?utf-8?B?b3R6SHByTmIwdFR6eEtzVG9kOFFyUHYvRzk0R2FOVTNlQUZaMXdvSVFLaEhJ?=
 =?utf-8?B?b0kzNWtSbHRtMjlLSVhybVQ1TWIxeFNJM2RsVWtUS0JSQjA4TWdFeXhQT0N2?=
 =?utf-8?B?TU1Ud3JKQzltMHR5UjZ1UTBZRlNrQjJFL0srRWZDSGpRV1dVa1ZXN25CQVdq?=
 =?utf-8?B?cnZkK0xUOTRHMWVUYXZmUDAyN0piczhqbkdodlNwYWUvUFBndjF3cjZtQ1dZ?=
 =?utf-8?B?N2NMcjlpS0Y5a2M2c2xsTGVDSExIREVqOTBUa3VFWlhmcFhRQmtsY0pFWVg5?=
 =?utf-8?B?bVJqUDRCWkRoTEUzZ21LYjErbzRSK1hEeDdmYzF4WUJ5QURBakR2VHg5Qy9a?=
 =?utf-8?B?VnI2Q1hnWWNwYXUrSjNicWk0ZHd0aXU1dWxWUlFTRDhFbmtoVzl3TTVMRzlY?=
 =?utf-8?B?dUs5U0lwNUNyb0FaaGtMY3ZXRUN6WHAxMWtRYWJabWtMYTFpejRkc1R0YjBq?=
 =?utf-8?B?eHErM2xrZEc1NGJ5MEQ1aDJvUGdjTUNGREl2Y1ZSaWpmMGxpMVJXcUZkcnJl?=
 =?utf-8?B?b2lXQlkvZmpidTVZV1MzcFZOVWJDVSs0OG12Q3NlL1RmN0piS0EyRkhCOVdt?=
 =?utf-8?B?ZWZlUTkrb2h4N0NDTk05RDh4SFdFR1RnM0x6RmUrd2RCWFlMR3hOWVVJcUdY?=
 =?utf-8?B?cnZFUDgrdytkSmZMdUxMQUViN2RHUVBxS2MzR1RUNFBhcENRYm1zaTdhQ01Z?=
 =?utf-8?B?ODhua0N0VFVjdVpSS3FMaUxGb3JjSEVJbTl5bndJOGRZSjg3WGRrUHdaSlNY?=
 =?utf-8?B?ckFrWjJ5aFNSNjRKS25NUWVleUFOZ3MzR2J5RFhWZFh6bml2M29sVU01QUZQ?=
 =?utf-8?B?SnlqRndSRHN5eHR5SkFmVThVSDJ5Z3liQk0xbjdvS29GZU1LZVAvRmgra0FF?=
 =?utf-8?B?UEJza083SDFEazVsWlFqVjd5ZVRsQ2NxdkRNR0FpcFFDWlhxVHlkd3NpOEFq?=
 =?utf-8?B?VitWd0NDV2N2TDVXVUZNenB6ajlhUXVUU283UXNOSnB1N0tXWVdaQS83a0RZ?=
 =?utf-8?B?dWZIK2RWVVJmYTdiL2NtYzRESGxxTlYrMUhWWFozQVFaWmE1eXVhS25TTkVW?=
 =?utf-8?B?K05hTTlteEVteG55T3ErcExMOFowaUlrOXJuSFVJTXQrd1NURC9WcExrejRW?=
 =?utf-8?B?WjNhTXZFeFFRQ1dVOEtWV2NyZWhaVnVvRXcydktGWGNKcmZVSUI2VGtoMFBm?=
 =?utf-8?B?ZXFFRzYxTHpWU2FGQ3Vtc3lZRC9ncjI4eDZMK0FYdWYrUFJlL0lUSFJkeVJk?=
 =?utf-8?Q?y4S8qNPeOzlnnnyJB9lnRV9l93Gz8h4Zgnv3Kn6GFBRp9?=
X-MS-Exchange-AntiSpam-MessageData-1: gIftSxEGN6M8AQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c1412ba-9957-4431-54fe-08df574d6660
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:10:05.2878 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7f1JjMPJEh5ASSZ1niij6UyOQvntWcLnvxhPNIQY/HrDsXdAtBmsyHc+rQKUm1Rvet9Zoi9mVC6azwUImSh5Pw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB159464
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The r000 firmware suspends GSP-RM on a GSP_SUSPEND request, a GMC
command whose payload is one word of flags. GSP-RM sends no response on
the message queue, and reports the completed suspend in the GSP falcon's
MAILBOX0 register instead.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[acourbot: use bitfield and drop the FromBytes/AsBytes impls.]
[acourbot: set GMCAPI_GSP_SUSPEND_FLAGS_HIBERNATE for Level7.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 46 +++++++++++++++++++++++++++----
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 19 +++++++++++++
 2 files changed, 59 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index a2aeadeb9fc9..3f9518230079 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -15,16 +15,23 @@
 use crate::{
     gpu::Chipset,
     gsp::{
-        cmdq::gmc::{
-            CommandToGsp,
-            MessageFromGsp,
-            GMC_MAX_PAYLOAD_SIZE, //
+        cmdq::{
+            gmc::{
+                CommandToGsp,
+                MessageFromGsp,
+                GMC_MAX_PAYLOAD_SIZE, //
+            },
+            NoReply, //
+        },
+        commands::{
+            GspStaticInfo,
+            PowerStateLevel, //
         },
-        commands::GspStaticInfo,
         fw::{
             commands::{
                 GspInitRequest,
-                GspInitResponseSchema, //
+                GspInitResponseSchema,
+                GspSuspendFlags, //
             },
             GmcCommandId, //
         },
@@ -101,6 +108,33 @@ fn init_variable_payload(
     }
 }
 
+/// The `GSP_SUSPEND` command, which suspends GSP-RM.
+///
+/// GSP-RM sends no reply on the message queue. It reports the completed suspend in the GSP
+/// falcon's `MAILBOX0` register instead.
+pub(crate) struct GspSuspend {
+    level: PowerStateLevel,
+}
+
+impl GspSuspend {
+    /// Creates a `GSP_SUSPEND` command for the given [`PowerStateLevel`].
+    pub(crate) fn new(level: PowerStateLevel) -> Self {
+        Self { level }
+    }
+}
+
+impl CommandToGsp for GspSuspend {
+    const COMMAND: GmcCommandId = GmcCommandId::GspSuspend;
+    type Command = u64;
+    type Reply = NoReply;
+    const MAX_REPLY_SIZE: u32 = 0;
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        u64::from(GspSuspendFlags::from(self.level))
+    }
+}
+
 impl MessageFromGsp for GspStaticInfo {
     type InitError = Error;
 
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 78d307d75622..e8a67b95fc7d 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -279,6 +279,25 @@ pub(crate) fn is_power_transition(self) -> bool {
     }
 }
 
+bitfield! {
+    /// Flags of the `GSP_SUSPEND` GMC command.
+    pub(crate) struct GspSuspendFlags(u64) {
+        /// GSP is being suspended as part of a power management transition (S3, hibernate, etc.)
+        /// rather than a full unload.
+        0:0 pm_transition => bool;
+        /// Hibernate (suspend to disk).
+        2:2 hibernate => bool;
+    }
+}
+
+impl From<PowerStateLevel> for GspSuspendFlags {
+    fn from(level: PowerStateLevel) -> Self {
+        Self::zeroed()
+            .with_pm_transition(level.is_power_transition())
+            .with_hibernate(level == PowerStateLevel::Level7)
+    }
+}
+
 /// Payload of the `UnloadingGuestDriver` command and message.
 #[repr(transparent)]
 #[derive(Clone, Copy, Debug, Zeroable)]

-- 
2.56.1

