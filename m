Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC974606A692
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UXXROjz7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3358410F7E5;
	Wed, 16 Dec 2026 02:29:34 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3529C10EC83
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cszsFRbU7RpQ5UBJNuJ9xKkzh4KlBiACoxDKra3DF5csgi51CrORzxj77iRiR4hxeWD3c/D33ZDySN9HlDZX96ysrZkI+SqTej6twOW1q+q3tNLIUh1CzMtfWVxPG75XSLVUMoN9bArw0yINTWzNlPGbANjurDTTsvePe/SGvHTGu4IGeSUtHEDr3Qd5yNbDR0R80Oz8XzzoPabpl0AFA/Sl8ogEmPDakD1rmQwCLub7gnJNB+/a1bVQKzcZ8xMFeH6LVQpWTrjaIelyGuN3HUajIZcrAN6HXvIjIonmXcL0yNBxrwq690B70GY2ch4+RNmS2k3uzywmqtl95Om7iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xwy7dpTgy2PGaAnpBeYRsid5olGnCuOLS9mrVWpe+2M=;
 b=lLj2shxEGrq63/R1m+CbocdjGRQPkUHjL42gtyE4+Iiey2y4177Dyuth3Xw/FAfiWUi9154ziKgH+tQpVBj1zGqPGYYHIZjHQgQ9aW+Vqbt8bFUB/aA6FgpOvenI8OmY+4vosXRMOJqwzV9HiPnOrn+OT8axTESJqWlarq2WEfMSdobkQDcNROqi1rTMPDYGlXqdiTxkVEJ9jIeJ/GTeHw4qFConS+KY8VY+shRZ7TxdIAdGQo7c2DrGNDm6x4r3e7NKJZJ1jRvBr+SFNL5DKOvPnThFIQTWR0S1lxTLRW+RYxPiAizA73zOK2yLLjh3ooNEHIZNt90Wa0xL5KGllQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xwy7dpTgy2PGaAnpBeYRsid5olGnCuOLS9mrVWpe+2M=;
 b=UXXROjz7QqKM2rE/tPn3cyj2tpFhQbNTE/EHIMCYNgb74g2/RxbK+Jcvvphi6vxX2bnHyfEkmjLTYVBEv3G/Kr+Rqqdcb6WXV397SkQeM3I2n5mERLNi1b0VpWVWj9KiAskvhVemLIAy3Rjm+yQMflqIErFInNNGbJQ0b4ump8MGatCFAubr/H4J60z5//ek+tZwOXFjKKe8uHGJ4DEXEfoWmIZDDJhd4ugocMF16COINQxla/tObjCtWNprvgXp6wTPviPdHMwL/TAJ7lWY9A7s6O4hAYaMTiIi3UUDwEd7XrZcLdgAjO334cbnYTvFtGGPuB7AFmfvTx+zvUPVyA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:04 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:04 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:43 +0900
Subject: [PATCH v3 08/18] gpu: nova-core: gsp: add the GSP_SUSPEND request
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-8-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0291.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: 65f9987d-4d7f-4e4e-7749-08df5b1c5a76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|5023799004|11063799006|3023799007|921020|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|261009223027099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: NS8Gr0bSqv87w1Kgsmx7BDwd4ZwN+pYwhdo0GRIYPbUj+og5uA6nXD/h4FzeVHaJlMzo5nRBq3buC0hBQKzZIivspuTT41auPdWzEo/+lERns8nHdIVidj06H4tOhKHhROPlv2qy/kF2tp92uXHj8m6VP2/P8p2AzWfNjEvNUpdi3R/tH1qPThLiYeQHqy6mNPi8KlEcsoq01B88zi1Dv4ntde+kCoCl+OioOcfGdR8T+1XjeH8rkpGbL2XqjruaHUNa8OppGpppGDVk9RPRq05J9tOUXVm+et2GFiR+2gFve7sXdytuLwCHQZIrtVFWlOBXemWmCOpgzN1D8huN8tPKNEL1R/WJJEAuVy189FyamSdUiHHQ6SZtOITaL9SCRFpFbOMI8PGV/m6Dr4n3QrNXEb1CPXjADFC8r9tAHx5XFzitHjEjOpgWXdrJHpjYLnGl4TptvgxW5ss8B8GtsKTKngZb8OqnuAWSxlDDLospOUwLzWZ+ufnAiD1AG7vcXqR8Q6ERz60WvtCAu3DrGOPpmtN7E5H4CBaLgceuUHQdwMywyOOBDXGls1HBKrhvQi+V+kzXgVN8u2l/1V8TBxEuAOvWb1Ovtz4L57TenxyDrWLhQtgpg3ODMBJaN0oWUc9H45lGQGPt9WLaDxaMD/CpKZE/wIsGIHJWOPI6SHQT3/gXZVFO5QSJ2LAtEUq6CHAIcJbZprl6EX2DkThL8Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(5023799004)(11063799006)(3023799007)(921020)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(261009223027099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0M2VUd6cGJBQ0FEWFFtT2NrMHJuYlppKzcwdGJna0pUWGM2Q2ZnRkl4bEkw?=
 =?utf-8?B?eDJzWEFiME5oaFYzT0Q1NUFpSTg5Ly93L3Q4YlRNckpEeEtGMWVCZ0ZvZkpk?=
 =?utf-8?B?M3Jka2R2RmsyRFVOcXplTEM0UTZjQTBranovT0VZVUx6UzhHNXlJcFp6MUZm?=
 =?utf-8?B?UW9VVldjWmkybEM5WUJ5Z28yUW11azRJaWN2cnJ4V0R3UThQenAwWUJKTUVR?=
 =?utf-8?B?d3JiREF1b2ZpUDV1clRMMXdpbjQ5Yi8rS0NSN2RDTjVCOFQ1TDJNS0ZZRmFJ?=
 =?utf-8?B?d3hNRTRVMTN0Q0paWjFWMitBdlg0UW1Ea0pob2VCaDhzelZlTUtUTE4rWUl4?=
 =?utf-8?B?OTUydGhwNk5TbUErRlJZYnVJbS92Y0NhRDdNQXh3ai9MYWU2MERxTWNUNGZY?=
 =?utf-8?B?L2NnWXpLS0Z1ZzlpaWMwNjlWRTRrcnpIOHh0ZFdzZDE1c1gwYi8vamFJaVNi?=
 =?utf-8?B?bE8rNDNLNkh3NFM4QkZnYWt6M3pYOWpYclQvYVpNZlM5OWRZK3Qvc0VpNlZ1?=
 =?utf-8?B?c3g1Qm5pSFV6THhWSW1yM2c1SnpPcmsvall3V1UzUVBVOVdXOEhBOFRKalBB?=
 =?utf-8?B?dHZEYUZqR1hIbjA4bUFubkk1RHpsYXZmL1pKekFDKzlWdGRHYWVrUXdpbnhU?=
 =?utf-8?B?SGJXVVpjcXByQjdhQk9qQUtUYXJCcHlkUzRkQ0M0WVRXajhxaFBlVml1OTZB?=
 =?utf-8?B?YmdXalVmUTAzNUovQTlaR2VOajRuRVVNRHFlSGRYMVkyb1BtL1A2RXBCT0Qv?=
 =?utf-8?B?U2dxaEhHMzlKa0lEVlhwcjBsZ2gyZ1JSeUQ2ZGQ1WGxUWmJJVWVZZGhKYTlW?=
 =?utf-8?B?d0JuTUs0ZC96aFQ1MnYxOHZZRFhHZGVaeDFjWUZRYXpvU0FDMmtwTFY5Tjlw?=
 =?utf-8?B?NE01Y0lLRWNyQ1dSZThXeENob3NKSWNjQmVac3JMaUY0b29EdDJqL3RxODBa?=
 =?utf-8?B?NDduUjFIU013S2xSMWNmc0NXc1VsSUtHOE1tK1ZQUHAxVDZzcklJckJWdkQx?=
 =?utf-8?B?M1ZXOTRYMy91MzVRR2Q5SjdxclZXa2dMbzVGa3hJdzc5OVZzNjR2ck5oOGI5?=
 =?utf-8?B?YWwyRFhLbEZTVG9IbDNaMEpYREN1bm1kMzZ3L1gyZXVQeU5UcGFCRjRkL2tS?=
 =?utf-8?B?dENZMUFTZzR5MDhwSXZKY2JRTTRaeERXWHgrYUsvQTVZdm5GbnNScEZBbUxP?=
 =?utf-8?B?TlovTEg3eG9rUDRvZTFoTFBGTVpQQWhZNExkcHNjQjM0dStrRFJBRmc5Y215?=
 =?utf-8?B?WkxIZmw2MFFvejdHbzZkNWJlVWtxTjB4NFd4SG01aEZyVjdrR1BNSHVEeE9m?=
 =?utf-8?B?RjF4bytUYTJTVGxjYkdOaStsYnZuR2tuOXQ5aC9HeXozQTVoenQwcGtqWEZr?=
 =?utf-8?B?VkJSREZMMVhWWmFxNk9WOTVzcHMvekdVVkVxVHE3YUh1czRSMnVETUUvbVVj?=
 =?utf-8?B?cktWb3JrVk9rTllXSTVKUFBiN0k1SExaRlMyNjhiRUNTdGJRUWMxWWJCemJP?=
 =?utf-8?B?WDczUVNOSUZsSVNDbkVxaFZRaXVBQUtMVHAvLzllbGprVU1iMkNPZ1RHdzQz?=
 =?utf-8?B?OGpycm1ySm1rVUhLMFppeUtOeW9veHFUREcxNHFIRVZzdEtqbTdjVnAxd25w?=
 =?utf-8?B?UzNzVGZIUmpYd0p3cnJYUzhVdjhVSFNKVkw4ZVBKUVpJNjBIVFdTK1NoSXBW?=
 =?utf-8?B?RFQzaVBpVkZjd1FaNWhTRGV6K2dXU1VKNGZQZnRmbm85dmxDejRNc3VQZmpF?=
 =?utf-8?B?RE43TmtkL0JkTStkTkN6QnZqNm5Wem52NkdJaXVMZUE1enp5bTRTR3FtbWlF?=
 =?utf-8?B?Zlc0U05NbHRlRk1kR3FhQldPWkZ3RjVpUVhidEJQcXFNanl0dUh3OGZHaXN4?=
 =?utf-8?B?SDFKalU2ZTAzYkNVeEgweHJvdGNZUDc0R3RjVkJaRGk5eHBVRUNhMVE0RHlS?=
 =?utf-8?B?Qlo0Z2kxRjYzVXpKbEVrYldodGVRTForeWpPLzVWZDA0bDlZM2ZtY0Y2M2E4?=
 =?utf-8?B?Tzc5TDMzcW1OS0pyVkR5WjZadFg3bTlPMHdFTzZOMGRQc2RrUXhzSzV0eTlr?=
 =?utf-8?B?RG1VZUlOU1AxZHlwMzFZaEh1Y01MZVhWSmVFcGlKb3pOSGZNbmVBbDRuVFIy?=
 =?utf-8?B?U1BZU29Tb0w1aEdlSmNoTkVyMWhnU1gxUFJFWU5EZE1xVUdBR1U4L3BBRi8w?=
 =?utf-8?B?QnlieDBEMEZNWnhuMmZPdmdaZU9mQ0xMNGppdlF4RTlQckNPajh0VU5mMEwv?=
 =?utf-8?B?dzhEZGJNWkhHcGdZYXg1MDFYUmZ1QS9VemQyaEtCaklsRnlvT0pxaDUwU0pp?=
 =?utf-8?B?aUp1cXFseENyVFFSa0JudFE5dGh5cGxaMlZkdzhiU2hYTG55SHh0Zi82OG1v?=
 =?utf-8?Q?2/640jASFXQpaW+3ekCYnWQDayMwYSEuXGZLMu5VRK7Vb?=
X-MS-Exchange-AntiSpam-MessageData-1: MkF1LE8HJTkJ2A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65f9987d-4d7f-4e4e-7749-08df5b1c5a76
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:04.7061 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jGky5+CuIdGAYBtUL4a6j5rjOJ/QvVpnRiG/gv2i3nHyOu3zWAOfHFnP1w9fDRTupO4GK9i3ArB4sX00Us0I7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8073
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index d2ca6437f19a..137c051d2d52 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -280,6 +280,25 @@ pub(crate) fn is_power_transition(self) -> bool {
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

