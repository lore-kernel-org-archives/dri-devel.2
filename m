Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28605606A33E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FkHVSrpQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F22610EDA9;
	Mon, 30 Nov 2026 08:43:33 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010018.outbound.protection.outlook.com [52.101.201.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D71310EDA4
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:43:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cfnZcbEW+VCGZp8AkGEsqps+bDARZAkJxoiooFfdEx+iFWyUzo0uAlacbP2ljKfBFkHlXtyQK9QLTizCwj4Uc1DNiyFm+MR9AHQR1gI2Lru3LzgJJCDTAxmAkiwmvBvBN0+ilxCpXCvhWtDa0fOFQwSimvGLxcs9TzAyB1jccJeyI+EpBHD56NXSYflmft7ahihuxqjeULxDxSKwSYJRLgPJ0NSCgQ2CK8ouP1UEngANkOxIFDEdm5L3qqAqW1YR0q6VVMXEhdW46PG0/uWfRl0FMzYr2M5AssgJpWkQUtR++5bnF6d0gaLhmMQUnUISflvSPwVU43DL+aFjeUCTow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ui58j42vhXUkyQV/KF+e0tE684tYmMENkUrhXF+Wjng=;
 b=yyB24Yi1YNdoHI11ShvhBcJQ6TvJSK14cVeLL8cZSwUvOamC/p8RQ9Rjf+VzLHOARTwcHwWpCsFRLdQOYPGyk+EN4OuA6rF5BLWk5R90NgcMWfVDS+D/jsqsfacQXCFbNK+Kf/o/A1V8PGh8FVTKpEs0iN5l73RyraK5COlI1FxhA0xPnw7EPjv2fn6lhCRjmGDQoYBHg3Q6Hd7Vvij7YcLfotdkosKpuGJkTc3OS/2ne0oe8Mzfav/FSLfz3rcN1Z/6CDHogLODgxJMOrhi3zpdcGFoDJ5SW2EdoiuHaC5g38s5Ja8uTyTESLwSHAGNKm0dRr/eQDwo+PV9B9LuOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ui58j42vhXUkyQV/KF+e0tE684tYmMENkUrhXF+Wjng=;
 b=FkHVSrpQ6KPptoynjeThZ4d6XWFzsT+iOiVUuRbGJRz3RejCfkGzLRh0IXbL4MOxCmQUQgVHd3qNRtZP2YKzimusxiuDb7HHByPOZ3abD4xXn4jKmclNu3I2ucLkM00/ep0Jvjt7hnVgM9tYvjOS7LMC+2DxLHlBOBYJ7lZkKEVuMeAiY7xWG1mLd7w7yy4U4TQF220oYpiiswdFKG1s6LbFQhRqT9OmM8su23iketPpCS+N82L0qjQuHMAgqzDPOivzbzAA58qpNlFRcdreIBSQicgOpkrIk30gu/OvhOE6e1cO6J4Nm/3XBMN1AoNsAow2X1rBNOH0lAzAj9aivg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:43:05 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:43:05 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:37 +0900
Subject: [PATCH v3 11/11] gpu: nova-core: firmware: tlv: add method to load
 the file referenced by a TLV
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-11-55aceca8e958@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0185.jpnprd01.prod.outlook.com
 (2603:1096:400:2b0::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: 0609c4bb-df93-42cf-a4e3-08df4ebdf35b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: c+5a/G5LKnqg5KRE7wzLlDuxD5Y4anSH/QxPPZgJQ+sFcOtjJ0VRpDJ6qJp1ZbT9LPdoFSWH0cWv6zbUcyAC7LfG5IjEFYjEw8rGtkpDPTSGHfiMqn+5m4EGzYFcNeSPVUP35KeEwm/aAiM0SthsjUd8zbKA052nUjaJR8skl78PLe9j51LEbZgv4bWZiJw6Rr9L3UCQGM+qYcgS7Jy8ve6HZfXdbUECb/Pd/aJyzLRPgjerHbKX1MzBGaetQAmknQBMhVCfcDOH7IH3WwFNyJ/Ch0UCItlI+zEKtpWRYruoibEWcQjia+2oqPnPYgXaQeMbKIg5DcZIILHBqybD3WMqAJHcYw2MzWqmlHjTUbuRF9kbeHEIfOCDFtQg4UkYt6ELiZqd4WqdZs6BSytrOp2yC1cC1/Jl5n6POGliwuTBcyyZBzXWYcTrWxU1KASIq+LNsM5BThPL7yhQqsfWXzGIs2twN2t4LZYfZS6bP5xJ5Pu1NWv5CAyDn/nyP0Hny7+5twqYbwQXRIERWem8x1BYgLIhljTBZtZXb3FHPw3+I6XPMiB3kRxFILtc7b3aswzSGV0T5rsFBXSN5kFg/uf6wKXjHaABFnVEXkqkgtnpJc4+sIy57vrhYHqUfv+gkY3JMoRFeVUa7aAt0vORzP2tItVoW0dwiNazybJOXlI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWg5SUFmWXZQeHRGL2NhdXFmSUJrWitBcUhNMm9XbzB0SmlmbFppUTlJL2xS?=
 =?utf-8?B?a3dYeWRJMHdMcFJWMlBYZVhlWi9nbWlCMjkxYThaS05FTFdCZjdnUHhmcy9p?=
 =?utf-8?B?Q3VieUpkVzBycHM0RTdacXRXYW9yZzRiWVlQcnFRWm1YZk5DUm5yWC83cGZv?=
 =?utf-8?B?Z0lLS1p2Um9uMGM5SVFSQktZZ2twcU9xUEJnZU9JSU9WNVJ1cU5kdCt0L0F2?=
 =?utf-8?B?eWlNNTBYbmRCc1ZMOUJFT2RNSS8vbTM5MS9VVFVHS3gvU2x6QTJmQk1VcUYy?=
 =?utf-8?B?UG9OR0NIQ3MvTWRLUUJab2trNzRVUFQ2NitXdSs5bVNaa01nV0pxWjVYb3V4?=
 =?utf-8?B?QnVzdnlCaUNoeE5sZ2lIbzhKNk5rbmd0Uko1RUI4bGpVVWtoS1RHR3BQWlJz?=
 =?utf-8?B?SE5zY2F5bm9DWlhnNjV0THBEYThBREhvV2JGK25PM2FKRVhoekhMZEo1UHZR?=
 =?utf-8?B?ZG1BMkw3OE1XdXQ0Y0diQXlSU1ROL2RiK1RyUGtyNk4zWjVUWE1EazkxZnhP?=
 =?utf-8?B?c05NOVlsYkQwRXFMNkZwcUpLVFMzMkEvZXFKZDlGaVQyR0YrQXpEb1JWODFN?=
 =?utf-8?B?Qi9jVWpKQ2k4b245a3E2ZG8zeWRYS2F2TVZnWTc5cnp4TXd4aUdLZ0thOW8z?=
 =?utf-8?B?TCtGVlhLMHJwZXhSa3BoaVV2ZFRlQ2srRVcydVhDeXM0Ky82cS9LaUw2aFBX?=
 =?utf-8?B?Z0ZBZGZHQ3p6MnVDaEswZG8vR1h0Zlo4L0F1OURJOVNNQzJiQVlYMEF2TnBM?=
 =?utf-8?B?Ky9GeU81Q05WUnBrY3Q0NFptWkYzRklMcmg2cTdWZ1lRWnc2bC84K0EvVGYx?=
 =?utf-8?B?ejUrQkdMQnNzaVFEb3Zla0hQM2JEM0V2eElIMVBrYWhRVWxveVUvenJFVWZp?=
 =?utf-8?B?UDJxajR4R002Mk5iV1BHckVCT3oyMkhZQzd5MXBPdFoyc3l4alBXdmZnR0dn?=
 =?utf-8?B?M1AvdFN6Q3BlZkZFdWQ3bXhDVGRTSncxYmMrNnZCejJkRlhWdUI2UFlqTlZw?=
 =?utf-8?B?ZE53Zmw5RnBFU1VzOWVIcXJRSExwRlZjODJvaXB5c2RqWWlOSG12ZHFmSFpn?=
 =?utf-8?B?bXBiNEZKV01sUktuWTNuNmNJb00zSm1zUCtaTVh4R1FXVDZvM2IwRkhTSTdX?=
 =?utf-8?B?L3U5NDNHN0dvYnI2d3RLbWpWOXFyaHlYT0F4RlE3d1V1Q0p0RUZuQms1eVNi?=
 =?utf-8?B?WWxhWmw3OU9MSkxnaW9UbGJaMU9tclNQUkZ5Qkk5NFh2OFl6eC9LbTBrOWll?=
 =?utf-8?B?b0hNdmZtTnBOQjVoSjJoLzdRS09YWU9BeGlTZzkxS0wyRXQ1SmJOT2pQZ0Fa?=
 =?utf-8?B?TmkzakFMWkZnY2RlYmdXdFdVZjFMcXNHMFhVRzlUUmpqVXhKOUIvd0hERmFL?=
 =?utf-8?B?TGhvYy9RWTlGNFVKVWZFVHV0clVrTXZwTVJ5WURzOVFkSFVSanp5ZTUxc0JR?=
 =?utf-8?B?dEswMjNIMlRrMUtWOHhPTm9lU2xjTlRGVWRjVzA1WmxULzlSU2NPSFhOeWtr?=
 =?utf-8?B?RVFZNVJRRHBqK1UzTWlQZHA1V0NmenhxUU50dXhVL0ljR2xXd2FMbTVrWTZU?=
 =?utf-8?B?M2gyaFF0azdWV09KMXVhSlY1N3JuZnN6a1l3Qkt2WGFXQSt5MURJVEZ2QXJT?=
 =?utf-8?B?QTdBclJ6dVRNcWdGV2hTQms5eElMM0FpTDdyc250Q2Z1blFoSXBQOWVPbGsr?=
 =?utf-8?B?aytreUdjcTEwTm1HTDFiSVV0YUdldzlkamtocFZGdkVyS1Q5MWczeGVqajRp?=
 =?utf-8?B?QU12V1FHRy94UmZDQ1BwdnFmdjR5MzRwVlZZQnlrWnovYTlHZVpVbjJEVG5E?=
 =?utf-8?B?QU1iS2N3cnRkdlZlNlpIb1I4VEQzREhDZG9tQVVTNkdXd20vWW84TXlQRG9V?=
 =?utf-8?B?QmRadVJPTzBicmdYNUpNNW9CUWJmY0JSSFhRWXBUczcwb3lTcjdBUENzcEl0?=
 =?utf-8?B?NXM2bFJqc1I5bFlNaUlvQks0eWp0U005eXNOckJBSTdNRm5GMnpYMmFkSlZT?=
 =?utf-8?B?Q1VjYmFkUDlSeXZGQWRTeXo4czZBQUdtVmxocHFydkorb056MDgyUFBzTkZP?=
 =?utf-8?B?UjlycTNFZzZ3VFp1Wm91SVNWS0hiWjIydVhTeHRzazhtSmw2akQ3Z0gwS0dY?=
 =?utf-8?B?QkJhM0dlYTFhTjE2KzQ3cVhuRlR2dXhtYUdJRG85WlFLU0dvcllVOGlheG5C?=
 =?utf-8?B?QWlHVnhhVTcrZS9KY0NzcmJXVVdZakFHRVNicnBmdjV3VGl4czl0RE8yckxl?=
 =?utf-8?B?TUJFZDJDQkY0NXBHdlRGRHlybVZhZUVBaWoyN2pJR0s1RGg5WjJYZjh6Y1Zw?=
 =?utf-8?B?dVNuay9EWDMrSGNWMWZ3cnFhS0o2TVN3UWs0Yk5UOVRQT3cyaVhXcVFSallD?=
 =?utf-8?Q?zX7viLPQrX7Vl1xzyQ5DzY0FOPu0LFPDFNqcjvEC3GDEC?=
X-MS-Exchange-AntiSpam-MessageData-1: dpenfA0NC4zWWw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0609c4bb-df93-42cf-a4e3-08df4ebdf35b
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:43:04.9631 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kAqw2TYv+xEih3NZ61Rn5g/8dN5fQ6nUSUAY1mO0A/WlZz+u9r7H7SDnnjikTWATyiba+MqbjZfbC9Z0I1ibYA==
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

The GSP firmware TLV names a separate file in its FILE tag and gives
that file's length in its SIZE tag. The GSP firmware wrapper reads the
two tags and loads the file itself, so no other loader can share that
code.

Move it into the TLV parser as `Tlv::load_file()`, which also fails with
ENODATA when SIZE is zero.

The r000 ucodes loader will be the second user of this.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/firmware/gsp.rs | 15 +++----------
 drivers/gpu/nova-core/firmware/tlv.rs | 40 ++++++++++++++++++++++++++++++++---
 2 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/gsp.rs b/drivers/gpu/nova-core/firmware/gsp.rs
index 341a8b19aa38..a2db7b6ba131 100644
--- a/drivers/gpu/nova-core/firmware/gsp.rs
+++ b/drivers/gpu/nova-core/firmware/gsp.rs
@@ -6,9 +6,7 @@
         Coherent,
         DmaAddress, //
     },
-    firmware,
-    prelude::*,
-    str::CString,
+    prelude::*, //
 };
 
 use crate::{
@@ -20,8 +18,7 @@
             Tlv,
         },
     },
-    gpu::Chipset,
-    num::FromSafeCast,
+    gpu::Chipset, //
 };
 
 /// The GSP firmware image, its signatures, and the GSP bootloader.
@@ -48,13 +45,7 @@ pub(crate) fn new(
             let tlv = Tlv::new(firmware.data())?;
             dev_dbg!(dev, "loaded gsp firmware v{}\n", tlv.get_string(b"VERS")?);
 
-            let size = usize::from_safe_cast(tlv.get_u32(b"SIZE")?);
-            let mut fw_vvec = VVec::zeroed(size, GFP_KERNEL).map_err(|_| ENOMEM)?;
-
-            let chip_name = chipset.name();
-            let file = tlv.get_string(b"FILE")?;
-            let filename = CString::try_from_fmt(fmt!("nvidia/{chip_name}/gsp/{file}"))?;
-            firmware::request_into_buf(&filename, dev, fw_vvec.as_mut_slice())?;
+            let fw_vvec = tlv.load_file(dev, chipset)?;
 
             let signatures = Coherent::from_slice(dev, tlv.get_bytes(b"SIGN")?, GFP_KERNEL)?;
 
diff --git a/drivers/gpu/nova-core/firmware/tlv.rs b/drivers/gpu/nova-core/firmware/tlv.rs
index 7b879f13a61e..0c2cdd2e5a04 100644
--- a/drivers/gpu/nova-core/firmware/tlv.rs
+++ b/drivers/gpu/nova-core/firmware/tlv.rs
@@ -4,6 +4,7 @@
 use kernel::{
     device,
     firmware,
+    fmt,
     prelude::*,
     str::CString, //
 };
@@ -13,15 +14,18 @@
     num::*, //
 };
 
+/// Returns the path of `file` in `chipset`'s GSP firmware directory.
+fn gsp_firmware_path(chipset: gpu::Chipset, file: fmt::Arguments<'_>) -> Result<CString> {
+    CString::try_from_fmt(fmt!("nvidia/{}/gsp/{}", chipset.name(), file))
+}
+
 /// Requests the GPU firmware TLV `name` suitable for `chipset`.
 pub(crate) fn request_tlv(
     dev: &device::Device,
     chipset: gpu::Chipset,
     name: &str,
 ) -> Result<firmware::Firmware> {
-    let chip_name = chipset.name();
-
-    let filename = CString::try_from_fmt(fmt!("nvidia/{chip_name}/gsp/{name}.tlv"))?;
+    let filename = gsp_firmware_path(chipset, fmt!("{name}.tlv"))?;
 
     dev_dbg!(dev, "loading firmware image {:?}\n", &filename);
 
@@ -198,6 +202,36 @@ fn iter(&self) -> TlvIter<'_, 'a> {
         self.iter().find(|b| b.tag == *tag).ok_or(EINVAL)
     }
 
+    /// Loads the file that the `FILE` tag names from `chipset`'s GSP firmware directory.
+    ///
+    /// The `SIZE` tag gives the file's length, and the returned buffer is that long.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if `FILE` or `SIZE` is absent, or `FILE` does not hold a valid string.
+    /// - `ENODATA` if `SIZE` is zero.
+    /// - `ENOMEM` if the buffer cannot be allocated.
+    ///
+    /// Errors from the firmware request are propagated as-is.
+    pub(crate) fn load_file(
+        &self,
+        dev: &device::Device,
+        chipset: gpu::Chipset,
+    ) -> Result<VVec<u8>> {
+        let file = self.get_string(b"FILE")?;
+        let path = gsp_firmware_path(chipset, fmt!("{file}"))?;
+
+        let size = usize::from_safe_cast(self.get_u32(b"SIZE")?);
+        if size == 0 {
+            return Err(ENODATA);
+        }
+
+        let mut data = VVec::zeroed(size, GFP_KERNEL)?;
+        firmware::request_into_buf(&path, dev, data.as_mut_slice())?;
+
+        Ok(data)
+    }
+
     /// Return a slice of bytes.
     ///
     /// Returns `EINVAL` if the value is empty.

-- 
2.56.1

