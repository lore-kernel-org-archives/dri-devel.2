Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA96606A68D
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IGBvzxVy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DC5E10EBFD;
	Sun, 29 Nov 2026 15:12:21 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010020.outbound.protection.outlook.com
 [52.101.193.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 412A410EBFD
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:12:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=np27OSDaoB3FB30w5QwMmOhJsD93MDVtperz3vXLCHAR5h/DXs8apSX7Jg4Q+JwcIDun/d+fEbTJuUQgwDkP7sAdDGt+YdPK8mgZbqyil6oGaYK9eHRjDmwn0U3QEbDMg5Th34QB/dV02HJgpntjpjD1+NjUilZ0LAWGv1DjTlGErWzQMCRH84poGW6DjrBxA26bcIuvYBTDHbyVSRLj3E9jLuTqbMXpWAgHnNTlYCsI9WFjvyl2MbvmJbVHCscqcIbvYMSkG+GwPAXEnIT13OWZzwusnWXsvtVEHVMRiXrioGEjUsLja6rFzdiLiLJmxCoQ2NpnddJ+v6Fndy4qhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/FXWjXJBPM5pKeQb4Fz0b+h9JM5NZKDU4L8bpsiuzfc=;
 b=OEWcuV86g9zsKYI3L/Z8TLbMLO82U3HycTmaNUlzL1Iif17nZfOy5pPRVWJfnVdDBOMTztggiFASVbNh9cdDf5oYZPt8xKEuz5LydE1YaexgxFliGic+Dcs/z0n+7WhybrxuATgrCgF/QJlV8qw/raV/UNiGmFFrKJnJtNfMlPxwc2fNooN99nCsb095D/g8KdoaGUgoeNq+SGkN45YMQtpv8FcTKCs18sjyWO7XA++Rsm8PfsWHReL1uUUHkG5tiRf1fChlaV6Lxf+BRmVDjwY6Gj+Dmm98yIg7XzBizGF5FRpoEC+JoFRn1jYe+LAaEIbzyWWcn4efM2XwFmGHJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/FXWjXJBPM5pKeQb4Fz0b+h9JM5NZKDU4L8bpsiuzfc=;
 b=IGBvzxVyfEi9C4a7xqKEBJ7CsB+hhx894UtUpMaB0W4ysjV5WODyXG+NJM1ksDjUojetfLG4O+FPArKauDQxLGCSEo6+pLtUNIsiSot66t1eyko1vF9z5Covx+hGYu3DeLi+Ol1qAMBbK+gvRPhYxBKP8CPWjFLrUeaDuZ+tcgdphAzViBbzmRTMHHGM2i4vMl40u5EBvjt2pPwNnML5OSyA+tFJ9u/irtHKKQjfTcb2wZDBvxDvCaVs1m77gQRrmkm1dxZQWWFYUI+HTmzlwbCOSW8mB2jASU9rIoDAz5Tdc3/aChVbQHB8Vw1+MpdeMLXhyg9VijuGjNbpEosvGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:39 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:39 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:09 +0900
Subject: [PATCH v2 10/11] gpu: nova-core: gsp: take all the msgq layout
 values from Cmdq in MsgqTxHeader::new()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-10-afd079026a61@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0131.jpnprd01.prod.outlook.com
 (2603:1096:400:26d::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: 43a61d95-424d-4d08-f78e-08df4e2b114e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: GzvBsJlR6/PRgvZB21s/ngyS0zTexW/rVW+1uz9AWnF87aJQiaNhpTJkymfH6zNSzjPdChvgQqoF94l4ORJSzfL5vz0iviQOossiq+IO8jmFrbsNxyLwC92Qf4RuMjU/pDFhMxaDct46Fngtk4jO0CI2IaHEBAc7gZ/RxbzmIZDFOYXM9AMD1DeS3vUlH0hm1MWM1ozl/9ie0cD4MSzUBUpaMHtoPg0HGXBRU1KGk/Ba5epLdcnhw5Vgf0M1VpYVQGQESX10wK0npYPVoNmWhppZwhUO0l61WfifIkOcu8TwkYWsHDnDGhhJF6rIyA3xUvP2DcZreVt3iAkBTwFFLbQolVZhG2JUaC4QV7Ca95MgeR+z3rvMQgfFdlvKo9jDTPjo16XsG/Ha+37MmBteT5ivT26rwkO7eH14nZDhdCpRDwcSHZs6Rxl0jjz2hroyj51Xe776aDtd4u+mqNkZQZSRTVBCixRlQfhEBIBXZMlDZt8wGx/lDjiK4GZ2w1G7lIw8vY4HCLwXP0up2aPHvJs2TH0545aNxwnqL/LjCQnOKytQJSdGli3PsWrTnVWhsnOR0/49UbD3X5LacdTyp4U3bhILcnCgD3O51RGosOKh5e/nmM66cpy/iFq89g2YuSr2lOwBBoCGGjVVESizxxKfCc5o9wMIHGenS1URfSw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFJGanl6SU1NWTg0Z1cyemhUajJ0UDBUeVlTMlMwWHBzdmRnVHRqdHU1QUho?=
 =?utf-8?B?WDgyUGZabHhDTHlhdnpwN1VMd21PbnlLUUlZQ2ludjROTHNKTHVzZDRJajNS?=
 =?utf-8?B?cld0UnFsc0E2bm9INHA1WUV6Q0M0emh6a1ZvcmZqaCtmcmVtZGdqU2k1NnVQ?=
 =?utf-8?B?dnVTRHN2eDlNUFRTR0x1dFExWmpwaDZqVU5GQTRxTzVNUWJPUHlQbXAzcUgz?=
 =?utf-8?B?NGVtYkhpaFpWV2hLYUtVUlV6SmlTeWpDRC9pTDM1TXNpT0lhL2Z5SHBPYkM2?=
 =?utf-8?B?SEw3SlVCOVhCell6NHhXRktEdjdrWHNMNGJNbGhtcmI4aWlPVWFiWjhseHFM?=
 =?utf-8?B?UUFNdU95clJReGVycHhpSGtkMVM0Z0RVbld4MUNocWZNMlFvbEFZS25Zb1lQ?=
 =?utf-8?B?WVRGcTl2bDNBOU5Gb1VHT1d1dlFCZnE5eWxRdW04M0RFWTFXaVhtNWxqMzVO?=
 =?utf-8?B?M3plQzZydEZIWFpFYW5CamdROThmaHExdlhuZjRnRXpQTnhsd0ZFL0ZTRVRU?=
 =?utf-8?B?bmpOZTVxcjJmdXM5WFRjSGxQZ084cjlpR0dwNnJBWUVSZ0hSeVFWOG9JUkZo?=
 =?utf-8?B?RFp3anRabEkvTjFCRlREZXJtQStveUxzZDdxWStMbVNmN0EzVEF5Smd0dm1Z?=
 =?utf-8?B?YlZxdVBWRGVNQWdIOXNxRVBxR0Vudmg1NjRjSGptNjdDQ20wQ3IrR1J3RVFo?=
 =?utf-8?B?ckNkdVBPd0tpNnN0ZWd0OStNOTk0QzVyYXpLdk4rU2ZIdytFczBHcjVVLzJj?=
 =?utf-8?B?NWwwKy9aZFVlK2JMUS8wSTk3V2pvSE1DcndvSG1UbElnblBPaVBhVVdqd0c1?=
 =?utf-8?B?VVNlMEp4T3BnOCt0cll1SFBJeEZyaldSYyt6dU9ncW10ZVhGa0tXaXpIUjlE?=
 =?utf-8?B?Rm5SajNKUkYxWkJyTG8zMkdCcHZVK2hHQU1IVVJWcjUyYlFpbVFXZUZZQ0VD?=
 =?utf-8?B?TlpRcXlJdFZDNnpreGZwa01QZlJ0VFRMbUpqV0N2alkrZ040S0poeHRBcEx2?=
 =?utf-8?B?QTZta0tzcmJPblAwdTVzZjlabjJWNndBRE9mc21PeXJZQlF3NTFkUWRVUTNr?=
 =?utf-8?B?TDVTZ2FGWDd0UGtQSm0wSXZzUlFDZzM3cEhiY0wwWnlNSTNCRFN1SCtFckNY?=
 =?utf-8?B?RzhYRlYxdDBidVdTb3JNZENpQjlrVVhTQ3hUSzRLU21SdWY4Z1RxRjlON1R0?=
 =?utf-8?B?Nm9aMnIvSngza2pISHNBMDFLSkY0S0VuL3daMTd1Vko4ZEVOT1ZzemMvRlNu?=
 =?utf-8?B?Sk1WYWliWDZYV0dGZTZzeHNxUG9YcXBMaFVjSlVrRlBNd2hkN2ZpeTAvVGxR?=
 =?utf-8?B?MjdRd2NCbmxpTUZTVk4zRlZsSzdXN3JJU3FYSzgzZUtPNmtqRUM5dk4wOGZx?=
 =?utf-8?B?VkYyMkhaWXlnOU5reXdUbVdYekRUMi9aWDBMcHNYUW41SXBvcUkyVTc3RnRh?=
 =?utf-8?B?aTMrelNvTkx0bTlQYXduUnNsME1nd3VtT1o3NlU0elN0c3Frc2xDYkJDMDhi?=
 =?utf-8?B?Mm9BT2txdm5Ya3VxTXRRNjNpcjV2TWpBY1BkWHJKUUN2Y0g1ck1OOTlFVUV3?=
 =?utf-8?B?NHl6aFEydGhiN0hkclAvcDYzUmFvMDRyWWpXZDYzUTFhSWtyZm9XVE50dnNu?=
 =?utf-8?B?SzhaNWtLNlJIOERYaGhtbXFQa1ZTTGVKREJ6QVd1RlVzLyszdkY2TnhuV2Ex?=
 =?utf-8?B?eFZlRnBLbVdIMkhiemd4SDZ5UVU2eW84a282ZllQaDhLWjF5dUlVcjBobFIw?=
 =?utf-8?B?WmoxWUdFSUV6b3I0WTBVLyttTDRZVlM2amVJY1JRZDJ5eFJ5WTAybUxIS3RD?=
 =?utf-8?B?UGJodFhya0FOZW1CQm1WdG1qdjNhamJROFVoOUVJbzIyZ0Q2enhocnRaZDdI?=
 =?utf-8?B?cThrL3E4bkdmYjJKS2hlODJCRm1vcDdTQy9zU0VYKzlMRlJnMXRiNCtyTVA1?=
 =?utf-8?B?WjdVdlRzWGIzNWVTTVpDblBUY0ROci8zVGxsVDk1M3JTSGFoWW8yYlVoNDl2?=
 =?utf-8?B?WlFJNDY4Ukppd1RvdXRMcVpWOHBNc3Z1bmIrZTIvNkhXZXhvOHZzU1BuK3hL?=
 =?utf-8?B?TXUyYkd0QnNnL0FiNXpqSi8yT3hlUDRyZnluMEpuWG1Rdmc0em5ncU5ZMkY4?=
 =?utf-8?B?Y25LbFFXZXYwc3FtNHVGVTI5V3RwdElXVzVZYXc0T0g4eXRwZ2JBaU94eUx6?=
 =?utf-8?B?WmZNT1ZhOEs5SXRTU1ZUcTZ3V1RMbE40Nm5URDNMVVNIQVdFYktHRDVJTTAr?=
 =?utf-8?B?V2thWUlEUnVoYmFmeGV6YmNZMzdCVW9UTlpQa2E1YURIQzBQdWJxUjFiV0Vy?=
 =?utf-8?B?akdSYUxwOG5RbUJ3SFNOVnhsL2NITzFyQnlhOEZKbFhGK1ludUlVZTZEZnc3?=
 =?utf-8?Q?CC0KCyfGY+eTq6+yARax8r1bVq9Mt8il+VWB2fgHNveOA?=
X-MS-Exchange-AntiSpam-MessageData-1: MuqKanxd4Mi5cw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43a61d95-424d-4d08-f78e-08df4e2b114e
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:39.1671 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ru1v3I8ZiG7UJdLRxJkFv+g5sk0N01sWP2416sK/yX6MXZqgpEpryXwssWleZ5vUsb1Hp7TrqWEki1ufGiiuaw==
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

The queue size, RX header offset and slot count are layout constants
just like the entry offset, so stop passing them as parameters.

No functional change.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 13 +++++++------
 drivers/gpu/nova-core/gsp/fw.rs   | 23 +++++++++--------------
 2 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 54b5d94d1328..10f6ddcf3eb5 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -7,8 +7,6 @@
 pub(super) mod gmc;
 pub(super) mod rpc;
 
-use core::mem;
-
 use kernel::{
     device,
     dma::{
@@ -176,11 +174,8 @@ struct DmaGspMem<'a> {
 impl<'a> DmaGspMem<'a> {
     /// Allocate a new instance and map it for `dev`.
     fn new(dev: &'a device::Device<device::Bound>, bar: Bar0<'a>) -> Result<Self> {
-        const MSGQ_SIZE: u32 = cv!(size_of::<Msgq>());
-        const RX_HDR_OFF: u32 = cv!(mem::offset_of!(Msgq, rx));
-
         let mut gsp_mem = CoherentBox::<'_, GspMem>::zeroed(dev, GFP_KERNEL)?;
-        gsp_mem.cpuq.tx = MsgqTxHeader::new(MSGQ_SIZE, RX_HDR_OFF, MSGQ_NUM_PAGES);
+        gsp_mem.cpuq.tx = MsgqTxHeader::new();
         gsp_mem.cpuq.rx = MsgqRxHeader::new();
 
         let gsp_mem: Coherent<'_, _> = gsp_mem.into();
@@ -476,6 +471,12 @@ impl<'cmdq> Cmdq<'cmdq> {
     /// Size of a queue slot. An element spans one or more slots.
     pub(super) const MSG_SIZE: usize = GSP_PAGE_SIZE;
 
+    /// Total size of a queue, headers included.
+    pub(super) const MSGQ_SIZE: usize = size_of::<Msgq>();
+
+    /// Offset of the RX header of a queue from its TX header.
+    pub(super) const MSGQ_RX_HDR_OFFSET: usize = core::mem::offset_of!(Msgq, rx);
+
     /// Offset of the ring buffer of a queue from its TX header.
     pub(super) const MSGQ_ENTRY_OFFSET: usize = core::mem::offset_of!(Msgq, msgq);
 
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 2ddc2e8f6274..10674939f524 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -50,7 +50,10 @@
         Chipset, //
     },
     gsp::{
-        cmdq::Cmdq, //
+        cmdq::{
+            Cmdq,
+            MSGQ_NUM_PAGES, //
+        },
         GSP_PAGE_SIZE,
     },
     mctp::{
@@ -702,24 +705,16 @@ fn id8(name: &str) -> u64 {
 pub(crate) struct MsgqTxHeader(bindings::msgqTxHeader);
 
 impl MsgqTxHeader {
-    /// Create a new TX queue header.
-    ///
-    /// # Arguments
-    ///
-    /// * `msgq_size` - Total size of the message queue structure, in bytes.
-    /// * `rx_hdr_offset` - Offset, in bytes, of the start of the RX header in the message queue
-    ///   structure.
-    /// * `msg_count` - Number of messages that can be sent, i.e. the number of memory pages
-    ///   allocated for the message queue in the message queue structure.
-    pub(crate) fn new(msgq_size: u32, rx_hdr_offset: u32, msg_count: u32) -> Self {
+    /// Create a new TX queue header, describing the queue layout defined by [`Cmdq`].
+    pub(crate) fn new() -> Self {
         Self(bindings::msgqTxHeader {
             version: 0,
-            size: msgq_size,
+            size: cv!(Cmdq::MSGQ_SIZE),
             msgSize: cv!(Cmdq::MSG_SIZE),
-            msgCount: msg_count,
+            msgCount: MSGQ_NUM_PAGES,
             writePtr: 0,
             flags: 1,
-            rxHdrOff: rx_hdr_offset,
+            rxHdrOff: cv!(Cmdq::MSGQ_RX_HDR_OFFSET),
             entryOff: cv!(Cmdq::MSGQ_ENTRY_OFFSET),
         })
     }

-- 
2.56.1

