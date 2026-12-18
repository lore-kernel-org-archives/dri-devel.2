Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A729F606A6AC
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r2cc8SH4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FE8B113666;
	Fri, 18 Dec 2026 12:38:38 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8D77113666
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:38:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PAqUBoCbdXvZPZ9XFSg0Z11wPTUyQcw1OBcuuwcnQB5SkSdbPHQD2sLxxhFcjsOAQdD9HPvYSddl5Jd4Z1bMJUSm0XwK5U4R13e6SuvZs4TINaIv4Xzn6iJCkuxF4l1DXip3Wqo7eVy3ZlhZA9FTGy9dfd6eCFLisMclc+81wtqDUTy5A/7IJknZwr6nJ5Z/vqLwuUj3hrZ54Wv4B1lIjZxcfZ9pxJ2Z+WoR0sqalvT3PRz9hLPvGUh2xn4y18AFLILuigrQaXkjkXCXm3rBbRfYVQ3GUUG2Pb8el6P1cvVDL8mtGoOCvaR/wJKGaaUkKSvsWycawc3Po08vI1UmiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iRQFyZL4yCkbGc5ogxe/O1J2VzeR5Aklxxj1eOrF7x0=;
 b=DuGvknxlhlu+JvMkKb6jKMByEBb3qxzQn6z20y4XvcUL/iCKShtLJByoUuyqIiKtDsUYpwc8LsQqWiTfoCQf42nFtgmT6MNvqC1EVe6HMFFR516fzywkuSwyd3Llk85gDng4nJoZmH4Ca6YLFB7Nrk1NP0AzbIhS1pi1fLS2E35fanmuSmJyiHATLw6rUfvu/f609V6iXeiavwX0+zaUxTw7feDAdmrp7U5KwmIQCAfQSQWmjO9uHyibKlkE6a1qeZmXQ03SLRrnqKghqp+XEFq3F6ULALspaXra6C15Xz00XuMB+5SS3YP5wUPTh/MGScsF9eQUih8pQcuy/xCnGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iRQFyZL4yCkbGc5ogxe/O1J2VzeR5Aklxxj1eOrF7x0=;
 b=r2cc8SH4N7XdqJSu0lq3Ma3bHs9BOLbsmrK/psGXqyihRty4URhZcLdPAGO63sVyTLRXy7YC8QQhGr+U1kDtN4ZGVDetfUi7wBu/KQrtDuwwZeGe9GQLVomKEkuFhojHVFXlDJb+VobDu/0DM11Ne4H3/wIG6PPzEeHJURqoGy3Jq5PZCjltit0XeSwS8ECgmgaBc5lsNmZDejvKVspZPnQzHHNkTSw3RD53hTUJFVFZwK4rASzICferXXKjP2WSMlj7kNdHKn68NrKkw89kVeeq3xa0UVLN/4EA6rzgKluwBz1nbh63KD6ODi6FReaE4HtVdHMIA5NpXqk5+U2GAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:38:15 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:38:15 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 18 Dec 2026 21:37:46 +0900
Subject: [PATCH v2 8/8] gpu: nova-core: gsp: boot: ignore events that are
 not load-and-execute
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-r000-followups-v2-8-208594460e07@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0097.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37a::8) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dd87998-882d-48f0-170f-08df5d03c972
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: GxL5XNK0KT5LLv17Lm9nJAPQcs+RLgGm6W5PPSsvBy0fUHsfKG89QsV4k8Suuoe/T39HzUH6yX1sKUXQwiBZGHi0mrO9ENDMuoQw8OBOI0NNenpOSOfvx6sQi+2W+kv5dLwjKxMCG3PRoSwTwMMUSmQaDtfvRiQUi0DoFwsz63uJZP7Kf2dHGnChFjVVAmSukRImyZ+z3j9l7RG5aRxHHNyPKEDrn1qIplZ50VnrjCMexHcAnHO543HsMoMtsbGvdMbXhPLHyn/OxwXGhifUWXupNuwa5uovMxju7+RlqjzNE+cNMedTqkYRrJs8eEaP8lRv4KYLI2Vaj+yXjouKXepNl3YU58MDuG2dwz4+2+4UTWYLscm/AuGrWHTdjU6axtUqBFyRfgwZDnldv0ggQDrzXOatgYB8UGd78bv/yq968MA7RDZh6tB5shf9V7iKaFN55a60EZPU9EdUlccIYAQnxKgaQbw3ewVm/JkFLuopo2CdB/vPMPZkXJr8FtSyuJ5XsZXp+6BdhSQploKAQzEisorbH4ltyW+Km0sjwgJ4hWKSSXQ7Lil7sd2HuOETvClMc4x4ZO2LuOOfhDkhF6rcTbCr0405QYiEiXotnMKMS8A/sdLI8RsmsVArznJf40PfKTCoTk7ZkBxtgIq3uIefOF5YhyCQV0W9NUXq9Nc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWlYMlJjZWVzTDRnOHd0OWZBMnFVdWcvNDJCZElicXpkbERmUDRhaDhGZmFZ?=
 =?utf-8?B?czM0RWszbU5FR3hZY2pHNkhuWCtqR0Vac1FMWFgyVTd1cW5adGRySENzN0w4?=
 =?utf-8?B?VU1WZDNnQWg5a1pURWRTejJ3aklxYjZPNWxtRnNNYlo3Y3U1QmdrSUZaTldQ?=
 =?utf-8?B?aXVjV3lhbFNpdFh5U1RobUZvcTY3amo4ZXJ3ZmhHYWZxRDBPeGE2MjNTbFFL?=
 =?utf-8?B?WWI5dUpLOXA2MjVsOEVKTWhUWExscy92cTN2MTNCNzJrOTFFdis0eEtDN3pl?=
 =?utf-8?B?Qk0xeTZ0aDFMd0JBNk9PRUczcnNsbEdUYXBWY2I5WXQ3YVdWMC9JTG5qQ29I?=
 =?utf-8?B?eVV3c3JSdEtyRVpYSVQzUWJySnQ0dWU3THVtNjV6Yjg4Z0Y2Nmp1VDlwNVY3?=
 =?utf-8?B?TU9jUkxzaXdKVExuaWZjdk00V2JZSHFGQmJJODZRYTdHT2VUY0FwUFFncXRz?=
 =?utf-8?B?ZWRMZVo2ek53ODVCb00rMXJrSlplQWxNWVlCc0t2SkFsWkYvOXdOVVJ2QVNV?=
 =?utf-8?B?Q2Jib1BFcTNzMmJtYjU4Q3Jaa0J6ZTdwTlNpSXNqdTZWelhRaWtlTU8rc3B5?=
 =?utf-8?B?SGE4QkVpT0lhMEtsdW1LalFZR2hDa2dpTUtPVjB4YjhPcUxzRTNYMTkveElS?=
 =?utf-8?B?UVJjbHp0RGpINU5RL2xYOS8vUmdIWlF0ZVdyQVV0MWxLZmxTMFFpNHU3WkNG?=
 =?utf-8?B?ODNINHA0M09lLzIwN29mQU10SGpDUTEvTFFWLzVOcmZuT05CRE14QmhqSlJk?=
 =?utf-8?B?cDhLNE01cTRFa3VwdUs4Ump1Ry9ZdmtoSFo2SGJKR2lYZ0dTVWlsYlRWbXgz?=
 =?utf-8?B?ZlpXTjNLZzRLcTVhdVVXdTYyaUtIbFltdnhFdEhJL0V3dG05dWVFZlpldmZY?=
 =?utf-8?B?WCtIVTdqb05rTDBSWVBETTU3d3ZJNzdsWExLT0preFU0bVp0b2hqNXZlRE1q?=
 =?utf-8?B?YVNRQ2I4SWU1aDE3S2s3ZkttUmtPVUVTTC9EQStnUG95cmdOVmZDR0ZvNXhE?=
 =?utf-8?B?TWUzUmlJWmZ2V0RvS2FyK1UwZE44aUd0V3N5ZVlJWm9Day9wZXF2QUt5Y2ZZ?=
 =?utf-8?B?czJwcmE4ZmMyTWl6emVVNGhCQXJ5T1dOZWRRclU1MVBQL2tTUnRXZFBJbGdu?=
 =?utf-8?B?aEZ6OEFhYWVJUEc3MzFuL2MwS0QwNFliaEdTREVEMzJUK09WMmY5ZzUrV25q?=
 =?utf-8?B?ek5MWjNkSVBGVk90cVF1MU9JZ2JXNElKVmxMOUxFVFJOUkRKamZadXI5QWFX?=
 =?utf-8?B?NUpTWW1LNzNQekpkUlhzb3BrcHFHSlZXZE5tYUpKb1hVNTF2Mk5kUytsOGNV?=
 =?utf-8?B?dnUxR3VWQ2FrdWhmRVd5YkZoUE9peTlBYURJNnlNNUQ4TjBlQWNjUVM1NHhO?=
 =?utf-8?B?ajgwalo4M3VsM3Q4ck4vT25NZmtkdWJFRi80RVdQcDVZbE50UThKTE16a00v?=
 =?utf-8?B?Y0ppeW02TEFReVg3ZFhQR2VWazVNckluaE9nYnpGaDB3bEw2TDBEekZMVUgz?=
 =?utf-8?B?eGU1R25KYmhJZ2I3V1laVElQZ3pxSDFhZHNhZy84NWhHNkFISG4vQmpxTFRU?=
 =?utf-8?B?MW5JYlp5aUdBMUsvL2hMQ2JsSGcxcEFUcEd4QktoYUE1WENxdjlFUlZNaVAv?=
 =?utf-8?B?ajRKdXNhT1FmSFE1c1pjNkoyRjJ2UE52QVg0NWFkRG1yYVZmRlNadjNDc2Iz?=
 =?utf-8?B?aVBaUzVmL1hndnIzSUtobDZFR05lbTBTRVVuNmpKVURpQktGUlJrbWd5ZHhp?=
 =?utf-8?B?dWs2T2lXbUxENm9TelZCVmNoVWFyUGVrV0Y3T242TFREZVoyUW9Wb2VvSStB?=
 =?utf-8?B?SEI1ckFpd3JoZE0xTmJYRW5jMWsxYnQ0cmpjaCtJb29lR1V3U016RHhwazVB?=
 =?utf-8?B?OVZ6T2o3YXU3K3VSdVdVZmJ2S0ZIa1JQK1hVR2VWRzJPUEQrMUdFOU9wNlZv?=
 =?utf-8?B?eHNlaG5FOTV6cmw5OTZ6L0VPNDNKRXB4bkNRSWt0NkthSnJPc2tDS0h4Wkt3?=
 =?utf-8?B?M0FFNS8zRXFrZERNR0orR2VXeGFvcXhiaWJWMkVML0dYaHpiMm9sQWNmQ0hG?=
 =?utf-8?B?RHRUbzc5Qm8xeDluQzloL1ByMjhGWEUrNm1DUXRrZkJTZXRIWlVnRWpBVEcx?=
 =?utf-8?B?clNQbTlGRGEwL2hIdElkdktOL21uZ1dGcnk2UkdnTytFZnlzaDFhWEV1R0gr?=
 =?utf-8?B?VVN1WUQ0am44bkpDNVR5WG5PRjJ4KzdubHVTcDhTZCtFRlo2REpPbEZkcmQv?=
 =?utf-8?B?dU94YmNyMUxqVUZvaTYwS00vcmJWSVVqSVhuOU4xN25VcFYyRzNHWUJzcnhB?=
 =?utf-8?B?NHJzZTRYVCt1bFNCRUpaOXNtU0JiTE9zLzQ5L0FWajN3NlQzc09PQXFZK0x2?=
 =?utf-8?Q?1yvVop74ndgLCR1UvVWWLnmZJE4CHZU8U2tuzD/j5NQWf?=
X-MS-Exchange-AntiSpam-MessageData-1: eGTTwGpp4aubHQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dd87998-882d-48f0-170f-08df5d03c972
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:38:15.7626 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZDlkoJJxE5gpmt9EsNmiPjXEXkBSdjvGel2vMlHkC8SPHlJOev7PDZ0cUu6ea7HzYLI5J5iaVM7bC9i2Y6WKsg==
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

Every GMC event received while waiting for the GSP_INIT reply currently
goes to the load-and-execute dispatcher, which rejects anything else
with EINVAL. An unrelated event thus fails the boot, where OpenRM
carries on.

Make the dispatcher ignore unrelated events, and log them instead by
unconditionally calling `log` on all incoming GMC events. A failing
load-and-execute handler remains fatal, as it leaves the GSP halted.

Fixes: f22436b834a7 ("gpu: nova-core: switch to the r000 GSP firmware")
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs  |  3 ++-
 drivers/gpu/nova-core/gsp/load_exec.rs | 13 ++++++-------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index d38cd1af751e..c0945652a7d7 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -440,8 +440,9 @@ fn await_gmc_reply<C: CommandToGsp>(
                     );
                     return Ok(None);
                 }
-                // Regular event, pass to handler.
+                // Regular event, log (if unknown) and pass to handler.
                 None => {
+                    gmc_message.log(dev);
                     on_event(&gmc_message)?;
                     return Ok(None);
                 }
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 624f314af8f2..1ac6b415e35a 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -120,17 +120,18 @@ fn resume_gsp_rm(
 }
 
 impl GspBootContext<'_, '_> {
-    /// Runs the handler of the load-and-execute event `event`.
+    /// Runs the handler of `event` if it is a load-and-execute event.
     ///
     /// The command ID of `event` selects the handler, and the payload of `event`
     /// holds the parameters of that handler. Each handler is followed by
     /// [`resume_gsp_rm`], which receives `libos_dma_address` and
     /// `bootloader_app_version`.
     ///
+    /// Returns `Ok(())` if `event` is not a load-and-execute event.
+    ///
     /// # Errors
     ///
-    /// - `EINVAL` if the command ID of `event` is not that of a load-and-execute
-    ///   event, or if the payload of `event` is shorter than the parameters of
+    /// - `EINVAL` if the payload of `event` is shorter than the parameters of
     ///   the handler.
     /// - `EIO` if the binary did not start or reported a non-zero status in
     ///   `MAILBOX0`.
@@ -159,10 +160,8 @@ pub(super) fn handle_load_exec_event(
                 HsBinaryParams::read(&mut payload)
                     .and_then(|params| self.handle_hs_binary(&params)),
             ),
-            _ => {
-                dev_err!(dev, "Not a load-and-execute event: {:?}\n", command);
-                return Err(EINVAL);
-            }
+            // Unhandled event; just keep going.
+            _ => return Ok(()),
         };
 
         result

-- 
2.56.1

