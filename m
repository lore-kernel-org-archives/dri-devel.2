Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC25606A69F
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sm6rG93l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0D9310F610;
	Tue,  1 Dec 2026 08:16:09 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8813610F5D9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:16:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gCC1r+Um25ZDJbbQw9zV8SEIfyFHWP42hC2/WRxVSXU5jQsED2jLQYvwB+yNRZeo5X9W17t2V+/NXC33YgEyPExvuV1BF+DtVoiCvBE9BrNe1+tu5IDJd9caLIGa9W8m1VNS/1N4zWIFHzO9dowou5FhcIgwrt1BsqP7XmCZkkC6C1E9CYgQS8mM2IpEk7W6JA3+tSadB8iZ6h6S7LQ4t2ElLtigZjTt8//OaGDS/EuUlhOG8f4oi8K8HSxkhgaIvLCPAQzj+FE5POCgdX3BSKA9XWb50XnRZIcb+3b6G69YIxPMxjpaABfLXJUHq9ebBljRLdrOoy4dS7Qc/OzmLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lEkE8TTkF2Ugcd7TtEtrRuFJi82HA6YZmN1gKOhK+tQ=;
 b=m/5IIlOkZBsliA0w1ceboDtzt35rw7PIhulNjS6xL1QvkikjY5in+vpj133eDpG1YPczrIxXCMFXagQtKC9RXWlm94Ye11p4z/1MZiCCQOGvv22O5XJVBFAuaNuraaMbnuwcXSfhrIE1p63G+5IMSaHN/NKckbVYQE0j179wrk5djfCtTCowtSAny9evFj2ice6VTmnrgMaHt/Sygrp+l8Qt47mF3LH3PMT3Uc8sgwn1VuBZYO9LLAdLf5AxgWxgIh4AwKVGOQX1UTMgwQ+jlOUSrv6+G9zXTEorle53jRZ4A7QeCpdIedVG1UIWt2/izjdTbArY+mk8EcSk4VeuGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lEkE8TTkF2Ugcd7TtEtrRuFJi82HA6YZmN1gKOhK+tQ=;
 b=sm6rG93l7kjHzF+AVAHG+7Mhq5yqFUzqqS1fmxAA+IvSRlY1D9xWj0MKkbHGeIFcPB5i1I3ehAOn4MEuZiT78fSfq+itqYQVWeiJT0PZ1WAs4ETM/uscVIKTNzYN4T+iJJFz11k6SUbY+a3xkTbxPg5BAbCGVAbJ8gwplpf6bM84QxJd2w6Kgs7xBt+H8lV7AUvtSeF33vwvX/jFJVE9TLo2+nNQZXXsXhug9W1OKAev/BK3XhGxKU9AMZ1I/21MkgCK/9C8m8hKHOh9q6rivuRPCKA+Qt1Bdw+YSOckx1V2t4Vuu4h4pJv9u4hJoba5S6PUTkEYs96lEvs9jjNc0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY3PR12MB9606.namprd12.prod.outlook.com (2603:10b6:930:102::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:15:55 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 08:15:55 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 17:15:47 +0900
Subject: [PATCH v4 1/6] gpu: nova-core: gsp: add the r000 queue element header
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-r000-staging-v4-1-de45770a47a1@nvidia.com>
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
X-ClientProxiedBy: TY6PR01CA0017.jpnprd01.prod.outlook.com
 (2603:1096:405:3bb::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY3PR12MB9606:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ce10a6d-cc0e-449b-2365-08df4f83526c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|261009223327099003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: bloMtHtMBuVdSfaWxthAlYNe82ht0SMzn8F7SPMpE8ki058ys10/Gl7UEcrLhP0BJVMJzjmL43eEfZMt8N95enaEvv0hYw3R2LPTJmCQ0+JJ1A9ZV97QDW43AOxeTYriBy3hYi8pkhx4vX2ZPAByQPkLJRV+iXVMfjrS35VZw5e1esGo/T3UUd/RiW5ojKN3klmjzEpwu3ixa+5wxBWhEVz22LjR5u4rG5aHUgW5rTV+Ed6/KdLM8SujnzAW6Q4HbRneimcxrEfR8D49KVVaFCFWpRIHQoRj69Kl1KhJo6ilSPUAMcZacXDzKbvLyuSy90IPmbvZ6NxonYekV07NHtXlpn67TtLKU6MN0fDA2kL0jfcAF7bz1aOx9+98+F3MOoi6hAQfInUi2hSW0Rb+q0Ubd3RznjKwp2xMtBovr8BeCZFv/zNApGnlhqeB2E6bn/mWI542m40/VFJOAiWQLOpnNWJDCF8lsfoyM/NjWkLB/i+Il0Jq+CWWJSPXXoSjflKRkx/VGvubiE6SEu1uNGiruWX7UUg2WEhQvvmJzM4WjInXw6JOh0dYgJSz0BCzMpjtGCFANCeCTMos02Cuxo2MdZt4eymmoNnbHUOaR0JgumEPnWaPoObfojLCIb0MFh3ih0pcxHyTbOkGnF8ah0gyREkBit9tvwGnLaRK2YQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?emkzM1NkUVVlTXN5TzIwTk5naFpwWm9ITWQ4L3ZOT3Y3OEt3TUc2emU0ekVL?=
 =?utf-8?B?MzBVa2VndW0vVzF4ZXdtc0pheW9xWmZuWUsyTUFDaUZkeFByNWdRN1NJUU9I?=
 =?utf-8?B?bm0vaXBoZDNETlc2c3doOWxUSHp5eVhCT0tDUzdJREJXZkVyVGFraWZiN3pp?=
 =?utf-8?B?WnJiUzlhd1NHRTBEQ3RtMVJTRnFXSGhhTXFkcU1qWnpESVZCVDVacDFVRTVJ?=
 =?utf-8?B?dHEvV21TdU9hKzhjS2c0RjRsNUs2SDVYbk9QdzY4ejBGOGk3ZVlZQ2hoWHZJ?=
 =?utf-8?B?ZVRveWduTWNXK1hnenBBRWdyVGQvd0V4T2xITFo5eGhKVDJTd2lEd0wvTkd1?=
 =?utf-8?B?TmphRDFKeXJKdXNhTXVUMG9KdDJFQWFNU09XR1p6NEJtaE5XZEVac0JndzFY?=
 =?utf-8?B?dzdhakdmREhVU1VOZEhkV1ZheDZ2ZWdlR051YVlQYWl5MlZoMUpKTm5yV2JP?=
 =?utf-8?B?WVNFSmMrenNnbUJsRjV4TVRYUkxDV2oyZGQrdm9RTDFrYnEyK2d1d3dock85?=
 =?utf-8?B?UkN5enJJZFE4RkQwYnJ4OGJxRVEyZnNmdHU5Yml3T012M0x6THMyOVRLbmxT?=
 =?utf-8?B?MndTakNTYnV0WFZtWkJ0Y1pLb1JBU3M4elEzeVUzOHFtUmd0ZU9LdUQzSkJi?=
 =?utf-8?B?eGlJUFZ0WVh6ME54b0RFbmdsdUxVUEp0L1dIQ1FzaXdORmRPN2ZCL1BYZXJ2?=
 =?utf-8?B?d3Q0QnNOOFc1bzJqdlBxK3g2eHYrd0dQZXV4aFJpSnBnL2VRZzBlZmtHMXh6?=
 =?utf-8?B?bVN4UU9nQTZobGRRWCtZVFV1cURXc0NGcDhkL0pwOURGUFNOTVJKOFozR3Iz?=
 =?utf-8?B?djJ6RFZzazZpUVd0WTlyUUYrWU5LVmcyTFZRVFBidnNIWENyWEl1UXg3UVRQ?=
 =?utf-8?B?aWlrY2tNWDdZMHlqUjVkZUltUzJJTjFwREdxNTljMTQ3blBIZkpTMUpQRnhh?=
 =?utf-8?B?Yit1SWVNajk0eTRCaWdDaUU1ZCtvTGFjaTlZcVpJYnhodDV1T0hhL05Ca1Nj?=
 =?utf-8?B?THJTMGNTd3pTTTFSaC9pTXdqc29NYkxPUFZtbFIvaUVib0hnNDNLSlI2a3hq?=
 =?utf-8?B?OGN3K1I1SC9CanoxaUhCN1RBcWJiNzZ0ZWYvNWh4SmVwV1RPWVJXUm5xNFE2?=
 =?utf-8?B?NHVqWmlqQW1CbWNxTnVSOUxoVWNPMzM5ejhhSEFGSE9DYWk5MjJuSkNiYU5K?=
 =?utf-8?B?UC9nTXkweitLbUhhemZxbWZCZVpUTTFzVDhyK24wYWswS1B2UzRVcisrSzNG?=
 =?utf-8?B?T3EvNjdjWVoyelowOTZHYlpQdXg3S0hDMlZhOTNLeHdhRkdjUklScXBnbkZQ?=
 =?utf-8?B?TXFDVm5vdmJVdWtISk05M1BjV0xVTUwrZVEvcDhUeWc0aVVkQm9jNmNzSi9h?=
 =?utf-8?B?L3dsWlNNVTRxRFdQbmhqTUM4UnM5ZnFJTWZ2S0VMc0g4dTZoaUpuMGs4K2Y0?=
 =?utf-8?B?ZHh5VHJmVjRsVUxaU3FHZU8zeGZCeWI1QU8yMG9lL3hORXgvbXBqdnNqU0l1?=
 =?utf-8?B?czNieU9QaEV6a2k5SWJEOFlpam1sM0I4WVVhZStiaDA5MUQ3eG80WFJKeTc4?=
 =?utf-8?B?WmZkTzhJbGFxMWlQRUlWS1AxUzQ2cS9ZK21nakNwQ3dtSitQalJ5LzZoa3F2?=
 =?utf-8?B?WUxuQmp6YlM5RXdqYVhtL2lCUU5qMW5GR2pmQmdwRVdqNm9BUlAxRFNJdGVm?=
 =?utf-8?B?YXBZT2F6dVpvQjd5YlVUcWRmQXkvYnpudDVaZGVBSnBUd0xHaERzWlkwandj?=
 =?utf-8?B?WVg3ejdVLzNaMDd6eDgrcHVVdlhPS3UrcGlVODNmYXFtelpsdG0xVkRoam4y?=
 =?utf-8?B?NUdSa0lxNFVMcjJHekIyQkJFZ3BiRnpiSDM4Y1dFV1YwN2RrMTJTbUVxVG1L?=
 =?utf-8?B?SDYwNmpXWEtLdHo2MjNneG9aVk1Cc3QyV1c3RHpldmFxN3lBK0dQNGtNYW9X?=
 =?utf-8?B?bkMzQnlBRmRBYk9ESjQvTkpzTGpESXB3UFZyTXpud3dsVEhIQ3R4NVRPdzB6?=
 =?utf-8?B?dng0YTR1NWxQZkM5cUVFUU5tTThaQ3JIVi81dDQwQzhFbUVkVE5OUEJaRnJh?=
 =?utf-8?B?UnU0Y3BrZ3Ivb281T3YwdmswVWFIcXc1cmhCcmt3OTUxTktpSVVzQmNpcXBF?=
 =?utf-8?B?SDJBN2pheTQvUVF5ZmkwK0xWNFFCSmZ1cHJCeTJqZXdiaWUxSGVkK0ordHVT?=
 =?utf-8?B?d0pweHhTRWtoSmJFaUE4TjJqWWhZRWo1M2h1eTU4MGNkT3o4U3ZhMk1IV0Rp?=
 =?utf-8?B?cW1BSCtCNENvUGJZU29EbDBVRkRTN0YzMjJXdHBZdXNLRFg3OGNwa2dTUWJP?=
 =?utf-8?B?NFQ4VUIxVjVVVmE1NEkrNzg0R3NiUk5CQXhYMDYrMWFJTDl4SHZ4ZFlXNWQw?=
 =?utf-8?Q?BBYImz4045kuNlXR7Xw3V4Fbg+gq+qqGmFOB01CD0r/ea?=
X-MS-Exchange-AntiSpam-MessageData-1: oCgL1lgyFf2Wrg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ce10a6d-cc0e-449b-2365-08df4f83526c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:15:55.3278 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZvVgz2R+XtYWX7vlIUDcSTo/GGFT/7uf76enS3XRn/o+ie1DB4jtvkZYyRkXlOPuOaIpbzWy8Rxw2X2KFK/X5w==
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

The upcoming r000 firmware uses a new queue element header that includes
MCTP and NVDM headers describing the type of message (RPC or GMC) that
follows.

Add that header as the `QueueElementHeader` type, along with the two
NVDM types that the GSP queues use and the MCTP version and NVDM vendor
checks that validating it requires.

The type is written out field by field rather than wrapped around the
generated binding, as `GSP_MSG_QUEUE_ELEMENT` keeps a 16-byte encryption
tag, only used with confidential computing, in a union with its last two
fields, making the binding 16 bytes larger than what the GSP expects on
the queues. Static assertions check every field offset and the size of
the type against the binding.

The header has no user yet: it replaces `GspMsgElement` at the transport
level in a later patch that switches to the r000 firmware, and is built
as dead code until then.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs                  | 177 ++++++++++++++++++++++-
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs |  97 +++++++++++++
 drivers/gpu/nova-core/mctp.rs                    |  27 +++-
 3 files changed, 298 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index e3b8f77b1869..86cf62edec2b 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -33,6 +33,11 @@
     },
 };
 
+use zerocopy_derive::{
+    Immutable,
+    KnownLayout, //
+};
+
 use crate::{
     bounded_enum,
     fb::{
@@ -51,6 +56,11 @@
         },
         GSP_PAGE_SIZE,
     },
+    mctp::{
+        MctpHeader,
+        NvdmHeader,
+        NvdmType, //
+    },
     num::{
         self,
         FromSafeCast, //
@@ -830,7 +840,7 @@ pub(crate) fn msg_length(&self) -> usize {
         size_of::<Self>() + self.rpc_header().rpc_length()
     }
 
-    /// Returns the number of elements (i.e. memory pages) used by this message.
+    /// Returns the number of slots (i.e. memory pages) used by this message.
     pub(crate) fn element_count(&self) -> u32 {
         self.inner.elemCount
     }
@@ -896,6 +906,171 @@ pub(crate) fn function(&self) -> Result<MsgFunction, u32> {
     }
 }
 
+/// Header opening every element of the r000 GSP queues.
+///
+/// A queue element is laid out as follows:
+///
+/// ```text
+///     +------------------------------------+
+///     | Queue element header               |  QueueElementHeader: MCTP magic, element length,
+///     |                                    |  MCTP header, NVDM header, message length.
+///     +------------------------------------+
+///     | Message header                     |  RPC header or GMC API header. The NVDM type
+///     |                                    |  selects between the two.
+///     +------------------------------------+
+///     | Payload                            |  Message-specific data.
+///     +------------------------------------+
+/// ```
+///
+/// This is the `noEncryption` layout of the `GSP_MSG_QUEUE_ELEMENT` binding. That binding keeps
+/// a 16-byte encryption tag, used only with confidential computing, in a union with the two
+/// trailing fields of the queue element header, so wrapping the binding would make every element
+/// 16 bytes larger than what the GSP expects. The fields are therefore declared again here, with
+/// their offsets checked against the binding.
+#[repr(C)]
+#[derive(FromBytes, IntoBytes, Immutable, KnownLayout)]
+pub(crate) struct QueueElementHeader {
+    /// Always [`Self::MCTP_MAGIC`].
+    mctp_magic: u32,
+    /// Length in bytes of the whole element, this header included.
+    ///
+    /// Under confidential computing the GSP pads elements out to whole queue slots, so this can
+    /// be larger than `nvdm_payload_size` plus the size of this header, but never smaller.
+    mctp_payload_size: u32,
+    /// MCTP transport header of the element.
+    mctp_header: MctpHeader,
+    /// NVDM header of the message.
+    nvdm_header: NvdmHeader,
+    /// Length in bytes of the message following this header: the message header and its
+    /// payload.
+    nvdm_payload_size: u32,
+    reserved: u32,
+}
+
+// Static validation of `QueueElementHeader` against its bindings type.
+const _: () = {
+    use core::mem::offset_of;
+
+    // Offsets of `QueueElementHeader`'s fields
+
+    assert!(
+        offset_of!(QueueElementHeader, mctp_magic)
+            == offset_of!(r000_00::GSP_MSG_QUEUE_ELEMENT, mctpMagic)
+    );
+    assert!(
+        offset_of!(QueueElementHeader, mctp_payload_size)
+            == offset_of!(r000_00::GSP_MSG_QUEUE_ELEMENT, mctpPayloadSize)
+    );
+    assert!(
+        offset_of!(QueueElementHeader, mctp_header)
+            == offset_of!(r000_00::GSP_MSG_QUEUE_ELEMENT, mctpHeader)
+    );
+    assert!(
+        offset_of!(QueueElementHeader, nvdm_header)
+            == offset_of!(r000_00::GSP_MSG_QUEUE_ELEMENT, nvdmHeader)
+    );
+
+    /// The `noEncryption` member of the union of `GSP_MSG_QUEUE_ELEMENT`, which holds the two
+    /// trailing fields of [`QueueElementHeader`].
+    type QueueElementNoEncryption = r000_00::GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_2;
+
+    // Offsets of fields under [`QueueElementNoEncryption`] within `GSP_MSG_QUEUE_ELEMENT`.
+
+    const QUEUE_ELEMENT_NO_ENCRYPTION_OFFSET: usize =
+        offset_of!(r000_00::GSP_MSG_QUEUE_ELEMENT, __bindgen_anon_1)
+            + offset_of!(r000_00::GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1, noEncryption);
+
+    assert!(
+        offset_of!(QueueElementHeader, nvdm_payload_size)
+            == QUEUE_ELEMENT_NO_ENCRYPTION_OFFSET
+                + offset_of!(QueueElementNoEncryption, nvdmPayloadSize)
+    );
+    assert!(
+        offset_of!(QueueElementHeader, reserved)
+            == QUEUE_ELEMENT_NO_ENCRYPTION_OFFSET + offset_of!(QueueElementNoEncryption, reserved)
+    );
+
+    // Ensure the size of `QueueElementHeader` matches the `noEncryption` layout.
+
+    assert!(
+        size_of::<QueueElementHeader>()
+            == QUEUE_ELEMENT_NO_ENCRYPTION_OFFSET + size_of::<QueueElementNoEncryption>()
+    );
+};
+
+#[expect(dead_code)]
+impl QueueElementHeader {
+    /// First word of every r000 queue element: `"MCTP"` in ASCII.
+    const MCTP_MAGIC: u32 = 0x4D43_5450;
+
+    /// Creates the queue element header of an element carrying a message of NVDM type `nvdm_type`
+    /// and `message_len` bytes, message header included.
+    ///
+    /// # Errors
+    ///
+    /// - `EOVERFLOW` if a length does not fit its 32-bit field.
+    pub(crate) fn init(nvdm_type: NvdmType, message_len: usize) -> impl Init<Self, Error> {
+        try_init!(QueueElementHeader {
+            mctp_magic: Self::MCTP_MAGIC,
+            mctp_payload_size: size_of::<Self>()
+                .checked_add(message_len)
+                .ok_or(EOVERFLOW)?
+                .try_into()
+                .map_err(|_| EOVERFLOW)?,
+            mctp_header: MctpHeader::single_packet(),
+            nvdm_header: NvdmHeader::new(nvdm_type),
+            nvdm_payload_size: message_len.try_into().map_err(|_| EOVERFLOW)?,
+            reserved: 0,
+        })
+    }
+
+    /// Returns the length of the whole element, this header included.
+    pub(crate) fn element_len(&self) -> usize {
+        usize::from_safe_cast(self.mctp_payload_size)
+    }
+
+    /// Returns the length of the message following this header, message header included.
+    pub(crate) fn message_len(&self) -> usize {
+        usize::from_safe_cast(self.nvdm_payload_size)
+    }
+
+    /// Returns the number of slots (i.e. memory pages) used by this element.
+    pub(crate) fn element_count(&self) -> u32 {
+        self.mctp_payload_size.div_ceil(cv!(GSP_PAGE_SIZE))
+    }
+
+    /// Returns the NVDM type of the message following this header, or `EINVAL` if it is not a
+    /// known one.
+    pub(crate) fn nvdm_type(&self) -> Result<NvdmType> {
+        self.nvdm_header.nvdm_type()
+    }
+
+    /// Validates the framing of the element.
+    ///
+    /// # Errors
+    ///
+    /// - `EIO` if the magic, the MCTP version or the NVDM vendor is wrong, or if the element
+    ///   length is smaller than this header and the message together, or larger than the
+    ///   maximum element size.
+    pub(crate) fn validate(&self) -> Result {
+        if self.mctp_magic != Self::MCTP_MAGIC
+            || !self.mctp_header.has_expected_version()
+            || !self.nvdm_header.has_nvidia_vendor()
+        {
+            return Err(EIO);
+        }
+
+        let element_len = self.element_len();
+        if element_len < size_of::<Self>() + self.message_len()
+            || element_len > GSP_MSG_QUEUE_ELEMENT_SIZE_MAX
+        {
+            return Err(EIO);
+        }
+
+        Ok(())
+    }
+}
+
 bounded_enum! {
     /// Commands of the GMC API.
     #[derive(Debug, Clone, Copy, PartialEq, Eq)]
diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index 552299c98169..959e397c26aa 100644
--- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
@@ -30,6 +30,49 @@ fn fmt(&self, fmt: &mut ::core::fmt::Formatter<'_>) -> ::core::fmt::Result {
         fmt.write_str("__IncompleteArrayField")
     }
 }
+#[repr(C)]
+pub struct __BindgenUnionField<T>(::core::marker::PhantomData<T>);
+impl<T> __BindgenUnionField<T> {
+    #[inline]
+    pub const fn new() -> Self {
+        __BindgenUnionField(::core::marker::PhantomData)
+    }
+    #[inline]
+    pub unsafe fn as_ref(&self) -> &T {
+        ::core::mem::transmute(self)
+    }
+    #[inline]
+    pub unsafe fn as_mut(&mut self) -> &mut T {
+        ::core::mem::transmute(self)
+    }
+}
+impl<T> ::core::default::Default for __BindgenUnionField<T> {
+    #[inline]
+    fn default() -> Self {
+        Self::new()
+    }
+}
+impl<T> ::core::clone::Clone for __BindgenUnionField<T> {
+    #[inline]
+    fn clone(&self) -> Self {
+        *self
+    }
+}
+impl<T> ::core::marker::Copy for __BindgenUnionField<T> {}
+impl<T> ::core::fmt::Debug for __BindgenUnionField<T> {
+    fn fmt(&self, fmt: &mut ::core::fmt::Formatter<'_>) -> ::core::fmt::Result {
+        fmt.write_str("__BindgenUnionField")
+    }
+}
+impl<T> ::core::hash::Hash for __BindgenUnionField<T> {
+    fn hash<H: ::core::hash::Hasher>(&self, _state: &mut H) {}
+}
+impl<T> ::core::cmp::PartialEq for __BindgenUnionField<T> {
+    fn eq(&self, _other: &__BindgenUnionField<T>) -> bool {
+        true
+    }
+}
+impl<T> ::core::cmp::Eq for __BindgenUnionField<T> {}
 pub type __u8 = ffi::c_uchar;
 pub type __u16 = ffi::c_ushort;
 pub type __u32 = ffi::c_uint;
@@ -39,6 +82,60 @@ fn fmt(&self, fmt: &mut ::core::fmt::Formatter<'_>) -> ::core::fmt::Result {
 pub type u32_ = __u32;
 pub type u64_ = __u64;
 #[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_MSG_QUEUE_ENCRYPTION_TAG {
+    pub authTagBuffer: [u8_; 16usize],
+}
+#[repr(C)]
+#[derive(MaybeZeroable)]
+pub struct GSP_MSG_QUEUE_ELEMENT {
+    pub mctpMagic: u32_,
+    pub mctpPayloadSize: u32_,
+    pub mctpHeader: u32_,
+    pub nvdmHeader: u32_,
+    pub __bindgen_anon_1: GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1,
+}
+#[repr(C)]
+#[derive(MaybeZeroable)]
+pub struct GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1 {
+    pub withEncryption: __BindgenUnionField<GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_1>,
+    pub noEncryption: __BindgenUnionField<GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_2>,
+    pub bindgen_union_field: [u32; 6usize],
+}
+#[repr(C)]
+#[derive(Debug, Default, MaybeZeroable)]
+pub struct GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_1 {
+    pub encryptionTag: GSP_MSG_QUEUE_ENCRYPTION_TAG,
+    pub nvdmPayloadSize: u32_,
+    pub reserved: u32_,
+    pub payload: __IncompleteArrayField<u8_>,
+}
+#[repr(C)]
+#[derive(Debug, Default, MaybeZeroable)]
+pub struct GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1__bindgen_ty_2 {
+    pub nvdmPayloadSize: u32_,
+    pub reserved: u32_,
+    pub payload: __IncompleteArrayField<u8_>,
+}
+impl Default for GSP_MSG_QUEUE_ELEMENT__bindgen_ty_1 {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+impl Default for GSP_MSG_QUEUE_ELEMENT {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+#[repr(C)]
 #[derive(MaybeZeroable)]
 pub struct GMCAPI_HEADER {
     pub command: u32_,
diff --git a/drivers/gpu/nova-core/mctp.rs b/drivers/gpu/nova-core/mctp.rs
index f62e79f56b05..e1331337f9af 100644
--- a/drivers/gpu/nova-core/mctp.rs
+++ b/drivers/gpu/nova-core/mctp.rs
@@ -13,6 +13,11 @@
     prelude::*, //
 };
 
+use zerocopy_derive::{
+    Immutable,
+    KnownLayout, //
+};
+
 use crate::{
     bounded_enum,
     num, //
@@ -28,11 +33,16 @@ pub(crate) enum NvdmType with TryFrom<Bounded<u32, 8>> {
         Cot = 0x14,
         /// FSP command response.
         FspResponse = 0x15,
+        /// RPC message to or from GSP-RM.
+        RmRpc = 0x25,
+        /// GMC (GPU Management Controller) API message to or from GSP-RM.
+        GmcApi = 0x26,
     }
 }
 
 bitfield! {
     /// MCTP transport header for NVIDIA firmware messages.
+    #[derive(FromBytes, IntoBytes, Immutable, KnownLayout)]
     pub(crate) struct MctpHeader(u32) {
         /// Start-of-message bit.
         31:31 som;
@@ -67,6 +77,11 @@ pub(crate) fn single_packet() -> Self {
     pub(crate) fn is_single_packet(self) -> bool {
         self.som().into_bool() && self.eom().into_bool()
     }
+
+    /// Returns `true` if this MCTP header carries the version that this driver uses.
+    pub(crate) fn has_expected_version(self) -> bool {
+        self.version() == Self::VERSION
+    }
 }
 
 /// MCTP message type for PCI vendor-defined messages.
@@ -74,6 +89,7 @@ pub(crate) fn is_single_packet(self) -> bool {
 
 bitfield! {
     /// NVIDIA Vendor-Defined Message header over MCTP.
+    #[derive(FromBytes, IntoBytes, Immutable, KnownLayout)]
     pub(crate) struct NvdmHeader(u32) {
         /// NVDM message type.
         31:24 nvdm_type ?=> NvdmType;
@@ -93,10 +109,17 @@ pub(crate) fn new(nvdm_type: NvdmType) -> Self {
             .with_nvdm_type(nvdm_type)
     }
 
-    /// Validates this header against the expected NVIDIA NVDM format and type.
-    pub(crate) fn validate(self, expected_type: NvdmType) -> bool {
+    /// Returns `true` if this NVDM header belongs to a PCI vendor-defined message from NVIDIA.
+    ///
+    /// The GPU firmware only ever sends such messages, so a mismatch is a sign of corruption.
+    pub(crate) fn has_nvidia_vendor(self) -> bool {
         u8::from(self.msg_type()) == MSG_TYPE_VENDOR_PCI
             && u16::from(self.vendor_id()) == Vendor::NVIDIA.as_raw()
+    }
+
+    /// Validates this header against the expected NVIDIA NVDM format and type.
+    pub(crate) fn validate(self, expected_type: NvdmType) -> bool {
+        self.has_nvidia_vendor()
             && matches!(self.nvdm_type(), Ok(nvdm_type) if nvdm_type == expected_type)
     }
 }

-- 
2.56.1

