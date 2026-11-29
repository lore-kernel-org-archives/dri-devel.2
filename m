Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3E3606A334
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Hvb4AFXe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEBCE10EBF6;
	Sun, 29 Nov 2026 15:12:08 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010020.outbound.protection.outlook.com
 [52.101.193.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 177C810EBF6
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:11:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CKVONYeDZtUxAFnnGdW2/LhtYvbCV8QKiapnO56pMUek9eSCKkpThrXHKufb1REc4KtMTxIAdE/sppef80ivSAuTCfUMqNNVR8qipAkKschLc1kcEulBVJ8zsNoHO1GhcZGRKHWh/sIuHeGLhqjSQV6FbP/XCIuP4hOr6BnA22NFs4RW0Qv503PjUGotfz83GsKw6xbI+kYTgNKfY+kHbH27wv4DTn+omnMxnIX3nAW7xmZsa/8aegXyaSxgc6AIQE1lHCdPnvQn78PEx8KX+TDEii7/PDEgqDdgz7Ze5Mh1O1z0ewIPmOmA+e7HbMkJc2f2rqVZkZ1DhiQNOjeqNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M4meOiGHSb3FWKQazk66VF0QJhj3esSIvZjRCMmwSl4=;
 b=AApTDyuRiYbUObnrE8A079KrlwHRJOq8MZym6ejSkmhJ7dTCskDoGgmMuAEdr55lwAPisEtls9pmIkiZcZaFSph1FrErImZcQNGbxNeBxax3hnBhAT73mbY7jf0N0LJ3xu79SnBiTN4tuTz/e2qI+Wygj7mqMmXtEHdHwhyHyT+ZRjAcS8eiSS63LK+Zz7iov7Zw806LAW5UHFqP4VymF29Q8/QI2p8JI3gWwUZeCtwfhnjbHCYIiPfj9J1eMeHBOYC60aNW1iCSHGToOgDONKJOF/axOP4684mKQh0nG4T3CDvFBA12YQKACLwc5+s7mhN+nDM1CIzUD37+CPWedg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M4meOiGHSb3FWKQazk66VF0QJhj3esSIvZjRCMmwSl4=;
 b=Hvb4AFXeGuuneCoVQM5f1AhlsnFKxsQMpAvNFrQmolpHGk+ikAOWXc4vWXoY/C2PTTILO+ci6xF1rHsENZSP0EnILzpm5di8TpVc85pYcOlXAKHyzuIfGjZCZlYXGAnqnXDycNif0lhGs4F0p/DAFJDSlXd+tYvyHALVVy9ZYj7pbIA9Npy+s78Aoq9k8zg+BnXZx9a3XDwahN4wkUU4TvxLQyZAS1m90yumhbXu/bCrFlbTkpED0AfxllaYCHxP3Pd7shU1gV7d2bN5eP0QO9OrukzcYzBMavlvY4xPMb3wpFr+5zbwdp04uMKLdlz9WMaSM3TKorh2Jo5vxcncuA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:36 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:36 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:08 +0900
Subject: [PATCH v2 09/11] gpu: nova-core: gsp: compute the msgq entry
 offset in MsgqTxHeader::new()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-9-afd079026a61@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0026.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:263::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: 7822fac8-7d36-4699-99b5-08df4e2b0f5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: dDefrGPAw5mVvijz42BeproeSc3mrPySN4vfT0xmp2AoJ0yzc+mEWZ6S/mZGgcQpg2PpiJSf7HRMHkEMxRuSZaq9OHzrQ8T1dIegAdR4+iXTRpz2NprwEW38gaSPP6nGktfzCTmvy866OdUv7AsN5FCJCyEeLHr0umosaVtCtYESmesb2RP+Ht8t7cx19Y/0tUWrTd5IyB8Ops2gVKF4yVfoMnXtbkNmnlEBYozUlCJvyzRLb5T3OFJVcykCp0tFxrjXlda+TdKwRjGQ+bfIIpJ+pV5zBZVC2dSBjuUHWO1kIXC5Taz/OGW1sjW57p+a5oK9HEbyIDWv9Lw9o6O7yKuguemp+xO+3lQeNmnmkhOUjK35xkTafvCqHJju+eC7NkmnmLFD7xkeWRjMNzA6hUex+HqlihaGlHfm94twROQ9Wk+n6aXI/AiLY3lOt3tzfP+8dF5BYPh+ZJnNtEXKUajA0BRPyGPuTcdWZ54hSY8tWfhLU9tSaHmn73+S9z3VO1qYfh0x7Trms7n0sYGsTq+Tqpxq1TxEGApohUk9lBKf+y0BI7KvwGX914OIww+fTCOmNyaOIHOWVB3NXGEGFLqTaL/d36hd3ZqQl603Dr6siH4Q9bwMz7+uqPkRa8AKKSonEeB3isPPFDqp0R/OMSbl70geig21/3D0+5fv4eU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NzhldkVOMGtZSnRBS2Y4aER1ZmlxbVd6R2FTMjd0eFlOYWQvRDZ2bG1LSjlo?=
 =?utf-8?B?UGVYczI5YVdEaUFJQlRLSTE3MGhlOU91K3ZTQXNXTzYyWklDa0xBR2wrYW90?=
 =?utf-8?B?L2UzS2MzVDgrd3R6enJ3MGtRbUxGQUd0SU03TWMrdkNyMDl2eWIyN05td3ow?=
 =?utf-8?B?clB5YndDSlNNcERscHBtMEt1eTl2cTd6WGNoTGN6azh1ellyQUhHV0IySDBz?=
 =?utf-8?B?QXZIc3FvekRhdjVHSWRUVklMV2tpd0xaTjVlbVVzamh6RE13dHJ6ajdENXpa?=
 =?utf-8?B?VW1PUHNjUW5CNHBaWmgxVXR6aXRRcEZ1M3ZxOEVaVGdBcVpSVFZ6WnV3U1ZL?=
 =?utf-8?B?WXI5MWhjS1BzeUl2WVdMUEI3dFl4eDFraUhEZ21meFA5RFBVczZuOG9ua0Vu?=
 =?utf-8?B?QTJVY1FRVUxDRDZZb09odjU0VzVSVlhkeHVFcWd0WDd6ZWYrcUl6cTR5YXJ4?=
 =?utf-8?B?YmpnK2c0VG5jK1RFVUllU0ZLK3FTNCtMWVJsWWtTVXFMNGNpckgzMnpJVGhq?=
 =?utf-8?B?NWNLQTZtRkZDMysxeWlaSzZ6MXZIdkYzclFZd3lFQmhNQkkzS0hBKy9aYmI0?=
 =?utf-8?B?NzNlOFhZQUh4cVlzaU1jbWxHVE1hV3lZdDNCNHpsa2F1L2xxRlhOMVRJRHJo?=
 =?utf-8?B?ZXg0SkNSbHZaYlFNRmVMbkN5ekwyL3NZNUhXZzI0bzJSYlhEQ0hyR0gyaXph?=
 =?utf-8?B?YVpYaWw0WnBSUU9jZDZWb09tVFU0VzZtRlkvZE0yVk5nNU9TR3R3U1V6c0t2?=
 =?utf-8?B?ZEswRTM4RGJGQTBmc0V5MVUrbkR4dHRkYnp4Y2pUdko3MnUySDFIb1FHQ2Jv?=
 =?utf-8?B?clc1dS9YUjB3YVJrQ0t1VzYwTTNCODNKdkVhN3dPVEl5MXhpakI3Uk5COWF4?=
 =?utf-8?B?ZFVYOTF2cmpJRG9NakxOQzZWbEhFSnJhQXZqdENIUVRSVnVDdUlyOHpSMUtJ?=
 =?utf-8?B?d0VOTzdjelZRTFljTDVUY2w3S1Vud1RXeDIvd0YxN2ltQ21UL3R2ZzZ0VkVy?=
 =?utf-8?B?Y0EydGtYNmlLVTk0b20zZWlYbEhkemlIQUJwT3A5MDVQVnMyVWdaVTlnQkpy?=
 =?utf-8?B?dnc3SVhLeTMveWdWR1REa1d4U2tycVRlTG40VElGazJ3NWJWTndycUlLaGd0?=
 =?utf-8?B?bE43SkxPQTFYYmJJcHZGYjRjWDM0YVYyd1FvcTZIWFFDSXRUK0lsVWxGb0c4?=
 =?utf-8?B?RmppTlZmTzAxMkNqNlU1em5ZOGZnb3MxTXhkNSsvUmEyN0dLcmlNQUppV3Ez?=
 =?utf-8?B?Q0lpRitNYTh5eEV1UmozL1ovRDRwS2diRmsvNEM4a0dPckh1ZTRSTlBmcjZ2?=
 =?utf-8?B?WGJVQzAxSTVkVkxzcXpRNHBCeW93VHZnRVZkY1daM3dIazJZdUdWMkw4QlVZ?=
 =?utf-8?B?MWlTTEoyNTYwOUxBL0JtZ0dkcGdmcHJwdjJBajNvRzNRdTNGRG4zV0Zmb0da?=
 =?utf-8?B?RmFwYkVqakZFWmRPc055cVVUTUI4TFZEY2EzMzdlOENnd0FQWFljSEZ5cldm?=
 =?utf-8?B?WFM0dHRqYWxqYU1qb3pyMVRFTDkweERSWUs0TG04eit4djlaRzhIejI2OWFX?=
 =?utf-8?B?MStMbkxDc0w3eHdOR0pxWUpzbU9iU1BiaS9zWmdqOGZ0QWlDdHZZU2Z3WURw?=
 =?utf-8?B?NkxSNmFIYWhFWjM2OFV3RjFRTUJ2K3BDRDBZdHBVbzZEWHVGanpHU3ZZRWhM?=
 =?utf-8?B?alVTN000V2RnWlRjakpvMlRKRWM2Ym5TWVBJdlV5RkE2MEQ0YTRnR1NaOExx?=
 =?utf-8?B?UGJhZ2J2MTZ6cHM2c3hEZHMzaG1leDVya1lNcHBCZ2EwQm5MNlpsbDFEbzFp?=
 =?utf-8?B?QytjcEZhKzByRUw1dXFoMFltZzBXdlk0WCt2c3puMndsaThNdFhYOWFoYmhO?=
 =?utf-8?B?cGplbFlrNVYyMWZjQkUwaVBZeHJGSjVJZ1dXclRETW0rZEF1amxoOHkwNXFF?=
 =?utf-8?B?cWVldzVxVWRWZkhrNDB0cTZrRm9DblR6M2Jvd2lHSjVrdGFEMTlGc0h6OGJU?=
 =?utf-8?B?YVNaSzVCVjJEWHd1S2JEYWdCRnZ1VlhJeW5KK2F1MkhJdll6eFFXTVpkOTNw?=
 =?utf-8?B?SFBVTDNpQVlYZ0k0NEE0U3RsWmd5UExjMG5MN0ZMeEZtNmIxSG9DUXpvaXJR?=
 =?utf-8?B?cEZtZUpoOVZlMEowT2Z5TUpRNWtKb1J1NE5QUnBSSWExdTJnRlh2MXpHUHI5?=
 =?utf-8?B?Um1TUTlhNTFzYTFjcHZPT2RDdW96RURMdC9CVHFkaTQ3WW5MUE5TRldsaG9m?=
 =?utf-8?B?UU9LaE9meDJyVldXcWRaRm5uaVRXenlEdERmanZ2Y1A3a3JreXkzSmxMZ00w?=
 =?utf-8?B?bVR5MDViQWt1RjZybjUxanQvYXNSRkNQZUNSMmpXU3NObFI0VmRVaHdkWlFq?=
 =?utf-8?Q?fXjqfqWsck3tUW8/re/hpoyyBgnxYZ2UqHdCJ/MbfvFKS?=
X-MS-Exchange-AntiSpam-MessageData-1: eCJK4Z0yGEKRAA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7822fac8-7d36-4699-99b5-08df4e2b0f5e
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:36.0103 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SFiUzv+cUvPDB4xW4/1PKTDayEaFoGMDTRl9sYhHwdfeYDtez49fDcrkLEhHlEXxi8Ynv/S3e1nNa55r/PSiyQ==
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

The entry offset is a property of the queue layout. Take it from the
layout of `Msgq`.

No functional change as both values are `GSP_PAGE_SIZE`.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[acourbot: use associated consts instead of parameters for constant values.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 6 ++++++
 drivers/gpu/nova-core/gsp/fw.rs   | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 2cdf8c1f7189..54b5d94d1328 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -473,6 +473,12 @@ impl<'cmdq> Cmdq<'cmdq> {
     /// Offset of the data after the PTEs.
     const POST_PTE_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq);
 
+    /// Size of a queue slot. An element spans one or more slots.
+    pub(super) const MSG_SIZE: usize = GSP_PAGE_SIZE;
+
+    /// Offset of the ring buffer of a queue from its TX header.
+    pub(super) const MSGQ_ENTRY_OFFSET: usize = core::mem::offset_of!(Msgq, msgq);
+
     /// Offset of command queue ring buffer.
     pub(super) const CMDQ_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq)
         + core::mem::offset_of!(Msgq, msgq)
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 937cbbc24e93..2ddc2e8f6274 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -715,12 +715,12 @@ pub(crate) fn new(msgq_size: u32, rx_hdr_offset: u32, msg_count: u32) -> Self {
         Self(bindings::msgqTxHeader {
             version: 0,
             size: msgq_size,
-            msgSize: cv!(GSP_PAGE_SIZE),
+            msgSize: cv!(Cmdq::MSG_SIZE),
             msgCount: msg_count,
             writePtr: 0,
             flags: 1,
             rxHdrOff: rx_hdr_offset,
-            entryOff: cv!(GSP_PAGE_SIZE),
+            entryOff: cv!(Cmdq::MSGQ_ENTRY_OFFSET),
         })
     }
 

-- 
2.56.1

