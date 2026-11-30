Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E741606A698
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b0T0Y7lK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5BD110EE0C;
	Mon, 30 Nov 2026 09:30:56 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F04D410EE0A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QU+9gq2sPNxhpvg8+5LDvfP37QsqdYkwzP3XxGFNSYSqhXPAXNuihG9uviRQ7BKXgNsMXeW10zjmNfirJ6XnS2vqtZiAobfqQzRHtfavoHN70T5X5kjlMDtSv/fuiG8IEudwQXf1tSWepvBjScz7TxTlacVFAHs95NY1ZiO/j1XjxyAesCz16KCyv48KnvOT2udZuDyzlzqr48M/9iCE6hs730wUUN7hoakacm90rg2lLM23Iwlm3ebSr8M1tHkTzOJ8yHQ9XCgTeEWU2y56K+DcpcH/NVBUMUDb3zN6SXXwXSBFb3rUO5eKpuocT1DGbrfYSzYibSILsM75u14nzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j5Nazn9DHSKQf2HgOY6DL9vRdxe0V8egBN1nVQe+zvs=;
 b=jOQYkEcBBFMfR70oNQjjFIb59NWYTwR5qioWQiG2778mfwS8zzHJJkCq02AUATR2YIF1q8SsExc2V15Wa29VX3HwSEkSDMQI6H+mxSH5HmP2W70xwUQKs6rWMFUsjpL5F14d51zHSOAfrLdONr7ows21p8tAhFdiAHcvKkrq3h8C3d1EW7R/51StFRNoTWX7vf4fmolc0MdO+S3HmjYT7QE56UqVxDEc3bRQohpuwMFb13VXJ/vYdwrv7G7UqGlUKbVmEYTiIZPiMWVWzTve4KIZoPo6JE4WzG5YVCxLAKMFmxq5Tg9Xvnf0Ek/+/bJa/v3iLQzYPH3m6Mj0quTtPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j5Nazn9DHSKQf2HgOY6DL9vRdxe0V8egBN1nVQe+zvs=;
 b=b0T0Y7lKwyTKorWLGGbVaG4YMFl7tP2MpZ9J3aCIvgjKGlMsVfsvgC4lrDE0NVfACIH1c2ygh/zq0Wd5zTczeym7e7+zm2i8+w9T76KeHRluE4DBP3hNcx5WMqB2UO//9TKlNC0GovEpiD39aS/zs1tPf/AZbAXKa4L3vQq+V6FqKd/p8LuMeFG5dyIUOp0IU5FLve662qgOZXSEJsGKeZaZc0490hgqLx8PI2T4phBKs9sb4sW1Qt1IjooEAiBgO3+cKt15eq9PqlFrU/9Ps9NJXMOphxco/EWziiErvVdbwQrkGztFBUQhCgNWBMXYxwZHOxJBc0BOSLyEil68bg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:29:34 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:29:34 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:38 +0900
Subject: [PATCH 14/14] gpu: nova-core: gsp: add the load-and-execute event
 dispatcher
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-14-cb94f87b5674@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY4PR01CA0102.jpnprd01.prod.outlook.com
 (2603:1096:405:378::17) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: c5552b37-680f-46b3-1283-08df4ec471b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|261009221227099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: u6shmLMwFToTWo9d3XMi+ScKm2IY2zyDaaYm5LRg4nz8fB4XyNl4u47DPPC0dTjsaOgm1jZYYEBQJpIaShKqUjxWAefd0aIyq1Dr2v6HULGRM02q78FvsE4j1NCaHI4VNDEAhiC5Dku6zWnms9umiXYQ4JmXibWeBFEmHF6jTIbkNJ38YCECqbs5NtD5ZwE3t/j7EsHgJRCONdytGm/BKmyHKmpMEzh5kdV3gWmV/11PLd/1hFpbGoqzhPkssVbEI+XwoMCJTpYsTB6eMCMyrdV05CQU0pOhO+F9bqbfviF5h55nUHDkgR1GpDC0Dax9nLSpatLHhdFMnwpxmW/cPK/kn+eUmlHpAwNpSLwP3cuefXQ1wXlOVGb1FIbVRKpR9cDHsVJonKMWa0H2m9YH2umj2bt9mOT/6rE6y+/y9zTNAbdDkjzjJWLh/FCs/hhCeZWCQQ6qTCXYhNQKHGkqyt7fxyOEMeXM10xzadhkdVJhq+DI5lpZIzdXawGH80S60JdAAECfVqM6eXXEq5xVEuECHs67Bpl1Mm2g7o2P+PAhZ8Nwmmn9V4wBDTLY2pLIy2q2iCUCzk9IlxMNAlzmT5FE96HlPzmZqsCp7yqPLE3LhN0LswO1p9j/5b9P75wL6styTrHjRDaAHMzU7rQBn21M5yes9tNNkx9A8SEk+m4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TUpXblBtSzRvM1g2cVVqanFiR0IvZm5PTmFyekJGb0Y2UUs3eEpsS1RscnUy?=
 =?utf-8?B?NllwM2NINHA5UkU2ZnVnOTVYaDY3QzhmY2JYSkNiNVRYRWRMekFqb0tGUVd0?=
 =?utf-8?B?S1JnM1E2RndtVEN0R1V2bU43OHV3K3pSK21VdlJvVEJLWUVSQ013M081Zkgz?=
 =?utf-8?B?WXBpeGhVRWpBN1dxb2dnL0YrMEtUdVlVcE45Um9lQzYvZmFpUDY5T3AySk1h?=
 =?utf-8?B?eHNVNjM1MDZPV3NDK3kvZ3czdnFGYTI3ZzRYVkxlOU1hQWJhdlZqU3F4RUEv?=
 =?utf-8?B?RC8zdThoNnp2VTR1QXdWcTExdFNtVFU5aC83aDE5V3FoZklZTENncjZBWGVQ?=
 =?utf-8?B?THJLVzhvdUZ4RkNzdlFqTzhvQ0pyL1FPMGhuV0hHdlZyYURyWFM2RkY2L0ZH?=
 =?utf-8?B?NmhBSjY0WnU5THRvZDlTc1gzMzNUT1pkeTVORjdndFIydTFUcDVnbnl1UFNB?=
 =?utf-8?B?L3lJRk10Q3VqNnBsa0k3bU1oTHY1cHpGV01IUHYyY05ESGJxN2ZsU2hKVTR5?=
 =?utf-8?B?MWt6Rm5ESEhFakhhczdLTEM1UFdKYWM1VEZtOHcvSThpdmxGSGNKN1hTUkVH?=
 =?utf-8?B?cUtiYmJ2NWtkRFprelc3bm5UOEhRUVJsOVpnNnp1NFFHcmlEWWhKUDBXUHNJ?=
 =?utf-8?B?ZXpaaGI3UEZWL0VlSlBIaDd6RGFBZnlrOUorT2Q5NEN4Tkhxcm92bU5ua1Zk?=
 =?utf-8?B?ZExMQlo4SmFPaVIwaGJoRFA3MG5uVytaL0hHZU1hNVhsVEdNaVJVeEliY0ZB?=
 =?utf-8?B?NFdXUzRtMndiT1dKNURMZ09HSFlrVjBNSjRSQkV5MHQ2WUlJeXl4bTdxcjNN?=
 =?utf-8?B?bllkaUd6ZTZrVndBNWMwS2VMMU01RnRWdzAybDB5T0hjcytDQS8vZGFQVEFO?=
 =?utf-8?B?NkVnc0lHNG5RVHBQK0d5WHp1Tis3QVBTSnhHZjRFV2NpU3R6UmNtakNGTDZk?=
 =?utf-8?B?NUpDeGNsT1RiTnppMUxrTDFsN292amV0K1I4Y2htU25KSjRFTmZUYXVtbytm?=
 =?utf-8?B?SXZzRUVBT0FqVlEvMlduUTRHUTg4M2JzVXNRMDQyQXZkc1Q4NVpKMGkraHIz?=
 =?utf-8?B?MzVLeFlLQUFUeFJvRXorYUpVVmNyeHo4UmJDTTBzRlk1dkZUU3pPSHRpdXl2?=
 =?utf-8?B?WEZ0UUJvQ2M3Umg1eEZYZ1NsUTI1blp2Vi9EQW0yNU5ULzM5ZHhJRHFodEtW?=
 =?utf-8?B?VEFHcUg1Z3U4ZUZDWG9SS1dxcFd6V2pGQU1OZTBXcmMzRUZZN1pEUHR3T3pL?=
 =?utf-8?B?OXN3MEhwL1VOcjhaaE9Nb0h0ak5hTWR5VlVUWnJvLzUwSkV5T21ubEZkM0do?=
 =?utf-8?B?dTVJcWZTczNhYVpGc3hEMVJrRmNRUTdXbmIzbFl1am1kRnIyWmIrMlFYSy9l?=
 =?utf-8?B?WkNYcnQyRkN0UTdDWWJpTWtxb3pvOXFQa285dWxrWmhZempQQXJ0RXJUMDcz?=
 =?utf-8?B?VFBBRWMxcm9hbmdqcjNXcDRIQ3BJcHFkRFNNSEJoT3lVZlZ5U2cwMlpVdU5Q?=
 =?utf-8?B?UUEvQlE3dXo4M3RsandNZFlVR28wNSs5RzQ3aGlLQ3Y5RkpQeDZVSGdkMFV3?=
 =?utf-8?B?czB5dnk2VGswNWd1dHJ2MjFHUjZRL2Nuano4bGFBWFM4QzJ4RXZIcU40OWdx?=
 =?utf-8?B?a2ZMd0tqT3BQckJwbnhCQi9mWmYvYS9KUHlzL2pHalJ0WFN2YWRlNTdiSHN1?=
 =?utf-8?B?bExjYlgzK2cvNlJpK2Q1OEtvUjRXazh4WG5QcFBhMFcxYmZZRFBQLy9DdlVW?=
 =?utf-8?B?SkhQVlRpVDNrUHJPZVlPK0pSbklsdW13N0JmKzZkYUNYTld6bzlWSE9PMlRv?=
 =?utf-8?B?azU1YWVFdjhHYnV1NUxodmFrVkNXR2J2Z3MwSUxmT0JSZk5zNG9YZlhVczRH?=
 =?utf-8?B?UGMxM0tnbmtzNVNLVkU0Vzl5QVdnU25uaVJHY0VBbHhBS0ZxVEc3TVNSR1kv?=
 =?utf-8?B?VXFpaFE3eTg3QVl3QzhVY2hhNmllZTc5WkFZeGEvNkJGOTZWN09MSDlUU010?=
 =?utf-8?B?TUJaUkRueUxxRXZzYlArcGVwc2V2ZFg0TlZmNjlyUFgram80WmxtZFQ2TzVV?=
 =?utf-8?B?R2d1U3BRVlZTTFQ0U3lPOUgveTY3d2VqM2Y5eDNJZFBVODljcjVSYTVzRlpS?=
 =?utf-8?B?c0FJMzVHcVlUYkpNdTIzM2pLb0NIQ2VORkx5dXVKREVKTmp1MUdBTG5GU3Vy?=
 =?utf-8?B?cnlZMmJGOE43ZEhDOWFPWmxZeFkzZmR2dmtVWTRBODVtaVpmT2ZtYldSWVB3?=
 =?utf-8?B?eVh2cytCa2tOVjAvYW5KYVF1YS96QnFxVUZlZ3p4YVBEZ1d0YnpqdnFQaUk1?=
 =?utf-8?B?ZXVhVWdTODRJSytHSU05VXUzdUhYMjZ1RFpvaGZGaWprcTJpUHlqSlZScVNL?=
 =?utf-8?Q?nP+Jl5IkOx61NhLfZeR3S/LY/zlw0XGfjv3+ffVJHUAQK?=
X-MS-Exchange-AntiSpam-MessageData-1: UKK7d0N/PVWLxw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5552b37-680f-46b3-1283-08df4ec471b4
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:29:34.0698 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +6I83+WftoBwarx/ul0qOzK9+/1veiKDtxJBzBE++BTxTZ7TslQWm1drL/hxzgflnbT0uO8+faKPwNNYG012rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999113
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

The two load-and-execute events of the r000 boot protocol arrive as GMC
events, and the command ID of a GMC event names its kind. Nova-core has
a handler for each of the two events, and no code that selects the
handler from the command ID.

Add a dispatcher that selects the handler from the command ID of a GMC
event, decodes the payload of the event into the parameters of that
handler, and rejects an event with any other command ID.

Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[ecourtney: check MAILBOX0 and call `resume_gsp_rm()` here, for both events]
[ecourtney: move some methods to be impls of `GspBootContext`]
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/load_exec.rs | 84 ++++++++++++++++++++++++++++++++--
 1 file changed, 81 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 4dbb27dc03a1..b42be7393946 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -40,7 +40,11 @@
         GenericBootloader, //
     },
     gsp::{
-        cmdq::gmc::MessageFromGsp,
+        cmdq::gmc::{
+            GmcMessage,
+            MessageFromGsp, //
+        },
+        fw::GmcCommandId,
         GspBootContext, //
     },
     sbuffer::SBufferIter, //
@@ -113,6 +117,82 @@ pub(super) fn resume_gsp_rm(
 }
 
 impl GspBootContext<'_, '_> {
+    /// Runs the handler of the load-and-execute event `event`.
+    ///
+    /// The command ID of `event` selects the handler, and the payload of `event`
+    /// holds the parameters of that handler. `bootloader` is the generic falcon
+    /// bootloader, which the handler of a `GMCAPI_CMD_EXEC_GENERIC_BOOTLOADER`
+    /// event requires. Each handler is followed by [`resume_gsp_rm`], which
+    /// receives `libos_dma_address` and `bootloader_app_version`.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the command ID of `event` is not that of a load-and-execute
+    ///   event, or if the payload of `event` is shorter than the parameters of
+    ///   the handler.
+    ///
+    /// Errors from the handlers and from the resume of GSP-RM are propagated
+    /// as-is.
+    #[expect(dead_code)]
+    pub(super) fn handle_load_exec_event(
+        &self,
+        bootloader: Option<&GenericBootloader>,
+        libos_dma_address: DmaAddress,
+        bootloader_app_version: u32,
+        event: &GmcMessage<'_>,
+    ) -> Result {
+        let dev = self.dev();
+        let command = event.header().command();
+        let (slice_1, slice_2) = event.payload();
+        let mut payload = SBufferIter::new_reader([slice_1, slice_2]);
+
+        let (id, result) = match command.id() {
+            Ok(id @ GmcCommandId::ExecGenericBootloader) => (
+                id,
+                GenericBootloaderParams::read(&mut payload)
+                    .and_then(|params| self.handle_generic_bootloader(bootloader, &params)),
+            ),
+            Ok(id @ GmcCommandId::ExecHsBinary) => (
+                id,
+                HsBinaryParams::read(&mut payload)
+                    .and_then(|params| self.handle_hs_binary(&params)),
+            ),
+            _ => {
+                dev_err!(dev, "Not a load-and-execute event: {:?}\n", command);
+                return Err(EINVAL);
+            }
+        };
+
+        result
+            .and_then(|mbox0| {
+                if mbox0 == FLCN_ERR_BINARY_NOT_STARTED {
+                    dev_err!(
+                        dev,
+                        "Binary of load-and-execute event {:?} did not start\n",
+                        id
+                    );
+                } else {
+                    dev_dbg!(
+                        dev,
+                        "Binary of load-and-execute event {:?} halted with mbox0={:#x}\n",
+                        id,
+                        mbox0
+                    );
+                }
+
+                resume_gsp_rm(
+                    dev,
+                    self.gsp_falcon,
+                    self.sec2_falcon,
+                    libos_dma_address,
+                    bootloader_app_version,
+                )
+            })
+            .inspect_err(|e| {
+                dev_err!(dev, "Load-and-execute event {:?} failed: {:?}\n", id, e);
+            })
+    }
+
     /// Waits until GSP-RM has suspended the RISC-V core, and then resets the GSP
     /// falcon.
     fn reset_gsp_falcon_after_suspend(&self) -> Result {
@@ -157,7 +237,6 @@ fn reset_gsp_falcon_after_suspend(&self) -> Result {
     ///
     /// Errors from the reset of the GSP falcon and the DMA transfers are
     /// propagated as-is.
-    #[expect(dead_code)]
     fn handle_hs_binary(&self, params: &HsBinaryParams) -> Result<u32> {
         let dev = self.dev();
         let gsp_falcon = self.gsp_falcon;
@@ -209,7 +288,6 @@ fn handle_hs_binary(&self, params: &HsBinaryParams) -> Result<u32> {
     ///
     /// Errors from the reset of the GSP falcon and the run of the bootloader are
     /// propagated as-is.
-    #[expect(dead_code)]
     fn handle_generic_bootloader(
         &self,
         bootloader: Option<&GenericBootloader>,

-- 
2.56.1

