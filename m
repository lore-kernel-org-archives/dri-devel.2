Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11595606A6A5
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pVd4Pu0x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AD9C10F612;
	Tue,  1 Dec 2026 08:16:14 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC4CC10F5D9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:16:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EKwsgbdc3d/xd/KsYYJcHb1eK7U5SQAcRYHbIvt4DM8OjnR777caHz9mA6yoNsXC52mF3Jp50GisGIiGpBLsGFkDOK9QVW1WlIvOE0v0VON6MiV/yrcqM5/LXWlSOxlDwwRWHK1Z0IMOEa44mfx+JAKssYv5IMTqO6EnP59kN5ioIV11uIOfYj/TCqCS5FYQBBrY95k7F0qs+WRXhcWBHvzCRQ99tUn7pBdJlECsNipGndliyCiM/oBoVm/DEadQf/erhqFTUrKBUqRi0qWVZ1zd/agDU7IdAvUkbs5gVRoJZVa/h+ytrtAurNaW0xrowpqJrXB+/0XI7B1SnqKueA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ui58j42vhXUkyQV/KF+e0tE684tYmMENkUrhXF+Wjng=;
 b=M436E0SHZKFOjANPncNdgJJEwK/FzNtCR2XR9dxiiSpz0+PJnb0OW3qNR/kIO2EYDldHSbCpp9uadVK1aXw5G/LJhWr+3c2u7GzgM/FNdTmDOKIXM8jSiHshaPG+Xb+Z/39DmhYkUxF1INzOuseF0d0S/ki4IX7gKte2ezZLd3L8qh60AemhuDPXOBW5zpnLIg+Im2J3UcaOzP3ykd6HTAaCYHNCMp25xEokGIhxXuugFT2JoRx+R99Wrz6+2V+rKKnMMd1SJ0KDXrQh/YmbOxlZdjn5dI1cKper3tFjRsLwdevWbR73Aw6M52DOua4//x3zbJ0FfCwpDJ18UhrFnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ui58j42vhXUkyQV/KF+e0tE684tYmMENkUrhXF+Wjng=;
 b=pVd4Pu0x8zr2sDIfxoga00AHgFBjOfwxLOIic/XRS0QrkTWvO1LlrKmBNscsPLJrQ4ynNUq+q8n5AEtPgQdU/OHO8BwU9jmghIIF2hsmj0NgK/PVayls+/emCvfrSMUiHNWQ4ZdZGX+9WI4HHLQbfTT3387BwJHuhLQ6acIjqIwGDwbKw9e5z97fwoOjEbXyq7KiAK4XzXGQDL//GtcDfPdsZo01XduW1iSCPShJ9iWX62h0trL1KgpEa9J2Mmd1tFTqheM4+zoOLwWdss80Zd4neEnbgjr4pDXTe3HFzyH2Zn+WvOtXLZMy2KHmIwffLPk+XM1kXQ0jSWmSCrZFOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY3PR12MB9606.namprd12.prod.outlook.com (2603:10b6:930:102::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:15:59 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 08:15:59 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 17:15:48 +0900
Subject: [PATCH v4 2/6] gpu: nova-core: firmware: tlv: add method to load
 the file referenced by a TLV
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-r000-staging-v4-2-de45770a47a1@nvidia.com>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
In-Reply-To: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY6P301CA0026.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3bf::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY3PR12MB9606:EE_
X-MS-Office365-Filtering-Correlation-Id: dbf74106-575d-44d1-ffc8-08df4f8354a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022115727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: cv93nBKTSQPga/qLb01kKjfbCGUOMe0zNhROJNIFuJZv3Hmp4gZOohnsVY5eMawBJXT+4YV+oD2N0BBaf7ODFVzaXJ7e3OOSEmFb7BqkWjLKy4RZ4rqr1sKP9KV5ZgRr8CtSilmksTB9b5ToCwA8u+QQJympFedkRSUqwArKVUzyINBk+XS3tkUdkOfj8yQlmZ3HLC76TR8WhJ6mTr/Vo63ulCjG1kFjvYWaqMtFfFFDAtHlsdjfXIzm1+YqtSYcQ43OFZCHMvGR8TCvjV5OUBQ+xd+s29W3XQALnfY4pzML7mXQjbgNLDdVAOpWpK+EJoVqDGyv83IY0T58DPvu0ZQVeJd3+/QD//7wJJu/cIVfaLp76SgPWeRbXmFuGV7t4z3obZSkbgGv8E8xo8WA0P5aMw13wV90zg5lT3L7Y6orduWioxaFR+6/+FwxHlumTb4WuAILH5VUekg9jfNoh3AQan5RdrSSKHK7MQgQKJHrSNFPk0NpMTSNU4BUVSiKBJfnci/+CCqNgUlO9vCvt+6ilHygkwRkZuRZ3/Izwintz+C1z75HncKVZwp9kXTbnhC7UTzM1arVLe6mY2Q+ZJzmKF+s3TXdM6sLk83KMYWSN+gUrkEoO14fBY13vQS5UedbLIl6xIdb2ggkOuF/HpCNFKX0OxooklV3hR7ga0o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022115727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bG1TamtFYnpSQ1IvSmNaQ2RDYXBOYTBMdkg5a3YyY0dYZ3RMcE9ZdklRdXI5?=
 =?utf-8?B?M1RORE95eUtZemdneVBPdlRabWh3TlYwTmQ1WEhTaS9SME0zamsyamxLWVRX?=
 =?utf-8?B?cUx2QjVqUVJIM1ZJTU92NDJVcVhPSW4xY0RnMGVlTmhXK3NvNDBVZXlmZmty?=
 =?utf-8?B?bUFJdHh5T3JUcmRFaFZwTVZOdlJLdlFrTFVCVkcvRmZLdnRqN052bTZ6U3NG?=
 =?utf-8?B?VUFNWGViSXhDOXVjZHh0SWwzdUZSdEtKem5nTVVwMDF1WHJwbEI0YVltQjFs?=
 =?utf-8?B?U0REemdtVTVPaFB0NktyNFUzMjRBWlNQa1RGYnN0c1QyZkhjNjdUQTBvUTNj?=
 =?utf-8?B?TFZKRGtoamVwcGtCeTRwNS9mNHIxSHFBaXVwODNEaU1EamZwUUhJTUpHbmc0?=
 =?utf-8?B?eDlUVm5NZmpEc1pVRzc2TUVTOHMzUnNmL3djb1d3MXd1UDRCT1lqVnZQVmtD?=
 =?utf-8?B?Qm1LNnZSQWRLUGVyN1BwTzdNTHA3NGZNY1dmMnc5bzVxaStnbFNvazZUSkxy?=
 =?utf-8?B?SE13cWliMnpSVzU0Qm5Pb2hGTll2a1FEeWh2L25vQnQ5R05BL3NCdDZKT3lW?=
 =?utf-8?B?aTM5UTZyemppK1NQTEJFRlI5UjJLajgvUkhpVndxcjhoRlhHOUEyQ0hnWlZp?=
 =?utf-8?B?NlFON2hvUkw5TkNmamk1aU1lLzd1VkhFSXZjNTZWZEd2RnVHMnhlMm9yT21T?=
 =?utf-8?B?Vm5GK2l4MEFYdlIyL0VKNCtOY3I5elF3NXNTd0cwdTRLbzI1VDNiVHJuU1ZW?=
 =?utf-8?B?ajNNaDJseDJwd0NOQmRlVUlIVDdkQUZnYUtKLzRGb0hhT2Zpb05Ba1lydWFK?=
 =?utf-8?B?TU82TmZncWNOV09iVUh3QXcwMmhQYWk0MkVtQUJNQ1lFY1ZoMWtNOHFVdUhZ?=
 =?utf-8?B?b2RkN1pWeWpkUExwYXA0STNNaE5jMEtLV211OWtaY2s0NkU1emppenNuVGZN?=
 =?utf-8?B?YkdkOGs0VHBKMjkvZ2hjRzFIdzdmOTNGVGJJZW92WC9UVTg3dWRjdGpBTHZY?=
 =?utf-8?B?dWErYUZUcmI0eVRzR0JvNko2azFHVWsrNW1weW90RWNIbEdMSFlxdWdBVHho?=
 =?utf-8?B?SXNhckF2THNqN0xyVVZpK0w2Ukwva3ROWjh1bXhjS0kxYWZGSVFSSzJHYjlu?=
 =?utf-8?B?c0FjU3hYZnFvSEZHUFAzck9hWEVaaGZZa2wwZXhOSktHQU1ydnBLSWo4NmxK?=
 =?utf-8?B?c3paTWdwcTUzajBuNUxjV3BGQXF6dk1hcmcwZUlGeUJTL3AxVVYrdzdWZWtJ?=
 =?utf-8?B?YTNmaFN3RGZmY3lnTGdhWlRWb3ZvMTRMQVlDaEV4RzZaVVl1bzJsYjFNazlY?=
 =?utf-8?B?VUMyeG5nbUtoalRqVUtpQ3psM3c4UFhhdmNZVDlnV0VVSWxJc25rL3hmUGo4?=
 =?utf-8?B?SkNOMkoxaWZDU3pHWlYxUmhFYm5aTWNnUk9uZEd2L2hCNE9KSDBZRTJGZkxk?=
 =?utf-8?B?b2NvSS9heTBOMHFuY0ZpM1NkSG9IL0wxSmFIS3ZORURnRHBHeWZPRSsyQm8r?=
 =?utf-8?B?MGlEOGQ5bjhKOURGelZhWkdqZTAxcTJIQTRGaHN5N3BUMk56OVkxa1FHQVBF?=
 =?utf-8?B?bTJadWhoeU10TGhEeEx3TVcrSjdZTmcycHJyRGo5VVNsT21ES0RWTWlnWmpM?=
 =?utf-8?B?VC8xNmRsSE1kMnR6djVlUm4wbTY0UVYxbkQ5NGswc3EvVnprTFVPdHFjeU41?=
 =?utf-8?B?cTJpaG0zdWhEMUwvZ2NEQUFaeUlNbllIdldBWjhiaEhVWVBMdnp3dkpQOHhW?=
 =?utf-8?B?bVBvRkZMUjR2TmQ1RmVHZ2xrTW11R3pkcXdrOTNXdUVKQ1BVRnNBOCsxQVNI?=
 =?utf-8?B?aDRWbW5MekJ6QnAzK1RYTWd3cFlOMmV2Sm4wOFpTN3FUdkF1eUN3eXFUZkZl?=
 =?utf-8?B?V1BRZ0t1UlFvOXFXSXNPUW9xRHVJK2lPNHZuYldsZnRRcG1ZZFZEVWhKTkRp?=
 =?utf-8?B?TXRpUjREYzUwODFNeW1oSENrc0hLc3VCcmtYNTdOeFQ1QWN3QnJLK3FKYTc1?=
 =?utf-8?B?aTdxUUp0R0Jpa0VBSWl5Njlka2VaaEh3SGl2S3VSaFZsY0VjZWZXUkY1RUJo?=
 =?utf-8?B?OHQ5dWhBUDZTdEl1UmQ5ODQ3UnlaOVMrNno5WFVkYXNTcTZkUmIvQnlERk15?=
 =?utf-8?B?SHdwMjB0VWlMK0hNc0l5MGpia0VxME9NRWtHVktPSG02STF4QkIzK0NrZVkx?=
 =?utf-8?B?TnFKdTNMSVB1K3E5V09mdVU3dzhteTVQZlVZVml1V3VsS2dUODZtclRYQjZ0?=
 =?utf-8?B?M201eHZybWN3RnFMdk11aSt3dzFlemtuNXBNUDBqSXk1K1E0cWdNQWJXRDV3?=
 =?utf-8?B?NmNQQk1PcDBMOG5yUUw0SnRPRnZvcGVqMDBMQm14dnJxNFJ1blczbFhqei9o?=
 =?utf-8?Q?rPZyjAwyCEBmKHU9GrXGiALmESqaNPUdCXsLWR62LqZhO?=
X-MS-Exchange-AntiSpam-MessageData-1: CeEOx3MQPe5h0w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbf74106-575d-44d1-ffc8-08df4f8354a8
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:15:59.0817 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5w671HwUsizf1yuseNCYsyNzc9+mZrTXvH5me6SLBfS93Kr6qfs2unjlqFBGV3sMzSNK3EnoyR2VJVr64udKQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9606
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

