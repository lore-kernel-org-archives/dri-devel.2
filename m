Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC7D606A6A4
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U+yg0vtw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E6B610E31A;
	Mon, 28 Dec 2026 14:25:42 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010041.outbound.protection.outlook.com [52.101.201.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A6FC10E31A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uqSj8BumVX4lDLwPtXFGHXo3RYolWJt8TEfLXtN+16TRLSFb5ChWj3CdFnG1mTUqE4uDVO/tu2/dbQw13TKcDpwbXkgwtkrTrwoG0c5+kiJPT1cDE8ViHp0hxs6ns2+rOpycnQqUFlwlNVUnvzdkTsbZZbcIJnlxSHqCtSb9gktAfhFj4exhGJpfsz8EAm7lmhb7DGWRcEyRTx+2BKmZIb9XThtx/PGsvWGLq43Ajkr2S8FCG/sNa2TKIM2mX8yUfmf0Certj/PMDbdzTmSx0KoqbdjfRuYpXo2Uo8aYyGfrUsFoFZl0TDNSbMW8Dtu7L6F5ASqENGOf6TEeZwqB2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WtM3lPdGhJ+h46mxwiS35TO4GnIF614DqDJTrfpeY6A=;
 b=gSN4Tt+Anr2Vva35O96yUwuJwGxQznQnm3NFYJ0bkbnMxYFZ7ayUS8I7PLhoPO9Arn8Mb8qsEJWAS/ak1+05iTRfDlR74Wp+FaL699kgyjceVGYosDALIbVHuUTG9tAzezSsvrnbgk6mVcdciO3Y8YdsRAweLCw7p84Kx7hyTtmnsSIJ2xbFtaH7slV6ICIbZLDHIbm0UPvm/aqvIRnVaFq2LEdaGMRBo885xLhMdmwl/7n7mJ69XlKZyh5/tYb/rtGp10Y1JB2y3JjD4nbg7WNh7x65ttGPsX+pcEii8tKgMk7imz5FDZvsrTmlsLA85Id2IW1XFCJsTUW7UNHSig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WtM3lPdGhJ+h46mxwiS35TO4GnIF614DqDJTrfpeY6A=;
 b=U+yg0vtwk421eYol4DHE/yKLU/hgwS6RL0jjZfVC6oduxYjb1UDAapj2WGrZY7kIxr6v4jDF6EQMCm8OlvoM7B10EZkT9ZX3oS7g4idxlSZBpV9EQ3+C28UNDxBHj7adpFouu8RhVMdWxAmRJbAUaEtnmR8S5nX3gTssJQnLb1t5ivXLbVr8GA62UO6UWIbXrM+fiNHlNMmrMK86V/PjY83cutazeLAcvhE8ETmgMsVGeb++BQSFI2Zs34QiODEtXMvq3Oe/W7vm76W+LofacpW5CRQh44KE84KC3f4BhukGhS8/jw8+jXRyRQZEBsCMEaY3Lh7GPCTAkfp9G4wSKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MW6PR12MB7085.namprd12.prod.outlook.com (2603:10b6:303:238::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:25:18 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:25:18 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 28 Dec 2026 23:25:04 +0900
Subject: [PATCH 2/5] gpu: nova-core: falcon: pad EMEM messages if needed
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-gb-clk-boost-v1-2-d420211c3024@nvidia.com>
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
In-Reply-To: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0161.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::6) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MW6PR12MB7085:EE_
X-MS-Office365-Filtering-Correlation-Id: 63216bfb-6ca3-4d59-c04c-08df64ee65ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|376014|366016|23010399003|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261021123027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: sTWW9nGRSpfaWYXgIFxxQjd1Cefo07qXtBPajScLGR80VsX2XORthgEPLeYt/M5YC2Brp462TLVqchBVrPua6n2FyoTM7XIsX3VRxqMKvIQEs6sbc5L/2UgKeRLydylO5uokJHiJDnQf1mb7YsLGniAas90B6MSyhiXcgP3y8oD1CbdSmzPtltM9aeikZvOo1rp4+3SPTwXo7BBjefmOYRa62BynoOVBVUV3nQ3J/B2mtc2HV0dB6h4Ourvf+zF/2a58KKVUh7RIvZzylFEkRhcRKgI4QQhPm/fH+JTCkLwCySxkuwe5QyuVTTdeMs2P2bqy58CXvxto4kG6c17/pXpe79rFmKU+M6IZDSYg+pthyd78w36P3jCSaNGAMB8Aa2vCPS+0ktM5UMqU1EQYfC3583daR8dg7wb5NI1wEEiZtXI4QVjDQWCTd08djo9sMqEvwTpLC5UOwcnprkogRXNyQzeQ520g1AXU+li2uV3rTmGkW3EPCr0YeELu+jzkDOrLnoHUyYm5BT6zEk/z6Y52iXW7GmnyqRc/ta+y6b9co3ZsNmttsS2GaPPVYgw4iRq6x0FOaM/5AhdWJOuoTJIXH9rtTmKSi7jHuYKxDiKbXF/WgiFGy8M6/pvj0+pPhIXs6f17ti9MNSU5oWBjZL1yqfugnlEbHJBUN7jnGIk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021123027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THBVTHdCQlVXMW01TDF4QjBzMTdzK0VpNi8razM0WFZaSGN6aEhJcEhWSndu?=
 =?utf-8?B?M09MU0JVVXovdHk2WE8vT1lNWGtUVWVOOFBPVjRyb2dBQ3dDdVlqb0VKcEps?=
 =?utf-8?B?aXhXanZxekt5aGZ1RnEySExkdjZiZVI4c3pzait6TUQ3NjV5YjQ0RDNrVzRB?=
 =?utf-8?B?UGhOb0dXUVBpZWNwRXViR1dHdEdnMEVTZEJhZUtyWm1qc1hrUzFnQ0Q5dXRG?=
 =?utf-8?B?dm1weHFwTFpOSllaZXFhQlpIbFZ4QnhFdDkxcGVZNFNrVjdOYWxyQzAwSnVC?=
 =?utf-8?B?WlVDN0NuVExudVFSMWg3VGVxMnNNVlBoVE9VQ3QzS2duZ1hIeVliNGozSkIy?=
 =?utf-8?B?M25NL1dTamJxWTU1dTZDVDhreE92dzROcXk0WSt4ZHhxck9GcEh0UUlmNUhV?=
 =?utf-8?B?dUd2TGk5bkY1a3ozZEpxUFN1NHZvMVJKRDdQT3VIbTdQS0gyL0dlOXplQ1g4?=
 =?utf-8?B?VXFoNndZaDJGOHlsZldEN1M1a2lhN09lbnRlV0NlYXBLM3FxQW9YREhCK1Bp?=
 =?utf-8?B?WU5YelRUaDJhZHQ4QXFNTkxDcWxRL2FRM04rb3hGRGNQRlErS0JKcWxHMmNq?=
 =?utf-8?B?K1Uwejk0YlRLRXM5ZDNuYWVqTkhtWUd0NzVvM1NkQXpIYml4bUJWR2lOR1h3?=
 =?utf-8?B?bUxIdnJBeTdia3M2RDA5QnlyempXVmFURGNqck13TVF0bVZEV0wrSCtCcmlT?=
 =?utf-8?B?eW5ucENkNmUrQnU3QjlGRzhIc2dpNnQ4L0dXSmF5YXJHaWEzMndXd2gvSFhZ?=
 =?utf-8?B?cTY3Y0VMV3JlWUZvSVNDSjJzNzVYWS8vSEdWSFcxOGtlUERWd1RxcERhOHc3?=
 =?utf-8?B?RkpmSHhEZWpHVUxLVERSbWdrdUM4UGZnL2F6cFdCa3BhQzFsRXpMdC9rOGRL?=
 =?utf-8?B?TXQzdHRzUUJnbndPeHRvTlpaYmR5QTdrSHZ3R2VBMDAvRWpyakVSaDhENFhU?=
 =?utf-8?B?bXB3ZkFkL2hrZk5FeXZyYWVENjhpT3VHbkNJYkhtNHdSckJjMVVuTmg2aTJU?=
 =?utf-8?B?aE5WU25jL3BzSk50RFpId0NQb1BXQnY2VUdkUWk5U01mN1djV3lPb2RweGhm?=
 =?utf-8?B?RDV5RVJwalVlSjczT0NDMzdpYUR0L21McEhLdEdSRlJsa2hVRG4vZEZ1Qkpt?=
 =?utf-8?B?V1RwVWQ2V25XU00wYll0WWJiRmVyUWVYenBmTVIyL2RtZXF5QzlZdnhNRmps?=
 =?utf-8?B?OU1qbzBhclhsOFpBYVVyZEQ3dlBkcUtnWDhRcElEZ2FESTYzbHNIRWhhRjB1?=
 =?utf-8?B?L0NISFBRdVlCd2VBMWdCZS9VMFNSRVZZY0Z0NTFUK3pEN0hiTFBhRWl4Rm84?=
 =?utf-8?B?WmtGbzA2LzBCRDUzeHZFSUtUWEtha3dZbS9vM3dYMkZPeUNMdlVpQzFYci8x?=
 =?utf-8?B?VUZkQmNNUjJvaDJCQVBqTnlhZTlQa1RCeWY2ci9uaHR2QW1mbGJrOVRtWXJY?=
 =?utf-8?B?ekwvWTZVRTNKWlNsMXdRa0tyckM5MFZFS3hpdkNZNFFCQ0lzWTJkV0xsc0hz?=
 =?utf-8?B?cTlQOVNTaHVGUC95djAxYVdTbWlmTHExVEJOMTBpTXhlZEZFbFRsRlhBenhk?=
 =?utf-8?B?RWNrZjZBZ3BOdDFYUlBxQVAzbmkwL0o1cVdoYm1ab09JVEczWjNBeFpsMDdX?=
 =?utf-8?B?RU5yNDZiRmRIUUpycTZGZENlMDE4WHhSZDhTdzVrNGtYL1daSy9rTklkQ3BJ?=
 =?utf-8?B?YktzR3FNbEdyRklFK0hsV0JBd1hWdS91S2pLRkNWK1JVWGQxc24zYmMvU21y?=
 =?utf-8?B?UTgzcVB5cTZmTjZBdE5JallycUVOamFQV1RZK2ROYjFIWVArR1Z0cndaVkxI?=
 =?utf-8?B?RC8zNGVEcTVENUwzYituR011QjEraStZTU9vdS9seGZFc21TRTVyczdGdnh6?=
 =?utf-8?B?d2JKaS9tb2R6bk5SSVNJeFZQd3dab2tzNk1sMmFBTEhuWmxNTzZjdVdmejYx?=
 =?utf-8?B?L2ZGdzdQYkI4WjJ1TkNCcTkwTzFRZXJ1anp1VjFhdkNQeFNnK09pa0JrcU44?=
 =?utf-8?B?YjhRVGpqcGErK3JvSU1Dc2NzN0tucUNCdWM1SVEyU0tkNXFHS3hCbHRLUVgr?=
 =?utf-8?B?bDFleFFGbHQzeEdYcXQ3Mndlb0pqWlhPLzlHaGdJUFpUOWUwNU5uRWEyc0ha?=
 =?utf-8?B?cEo5YVB5V2s3UmRyNXBlcXY0VUJwV3I1QVVyVUx3OUNEbnZnSjkvckdqenFk?=
 =?utf-8?B?RXlsU1dpUmg0RDAvdlZlYUpGWGo4b0JqNWgzZGFoQnZFTzlteXVNR3ZuakNU?=
 =?utf-8?B?RG45cDlTY25QNHFidTlHSlBLcTlhdlppallsRnZPV09Xem5BckdJQTRkMDBx?=
 =?utf-8?B?R3Y2bHhqSXdMY2xxSlpLU3V0Qk1hc0lWQ1dmZDR6SFczSGJ1ajJGc1ZWbkkv?=
 =?utf-8?Q?F3vGDQXbdrDJEH1njadd14J2TjAZB7w3s6md8jPNHgStX?=
X-MS-Exchange-AntiSpam-MessageData-1: xn3TJCYca0kcfg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63216bfb-6ca3-4d59-c04c-08df64ee65ea
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:25:18.5717 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gwjhF5gBhW7urZVubshUhdq0dX+Sm1p0DHb6WGDAVqX2uUXPpsxj13mCNwSxIXbiDXpvTn7pomXYXFmoNjSzcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7085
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Not all messages have a length that is a multiple of 4. Zero-pad
trailing bytes in Falcon<Fsp>::write_emem() and send_msg() if the
processed message's length is not a multiple of 4.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/falcon/fsp.rs | 40 +++++++++++++++++++++++++------------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon/fsp.rs b/drivers/gpu/nova-core/falcon/fsp.rs
index 1296f8588eb3..8e1236ae83e8 100644
--- a/drivers/gpu/nova-core/falcon/fsp.rs
+++ b/drivers/gpu/nova-core/falcon/fsp.rs
@@ -17,6 +17,10 @@
     },
     num::casts::FromSafeCast,
     prelude::*,
+    ptr::{
+        Alignable,
+        Alignment, //
+    },
     sizes::SZ_1K,
     time::Delta,
 };
@@ -64,18 +68,17 @@ fn pfalcon2(io: Bar0<'_>) -> Mmio<'_, super::PFalcon2Registers> {
 impl<'a> Falcon<'a, Fsp> {
     /// Writes `data` to FSP external memory at offset `0`.
     ///
-    /// `data` is interpreted as little-endian 32-bit words. Returns `EINVAL`
-    /// if the `data` length is not 4-byte aligned.
-    fn write_emem(&mut self, data: &[u8]) -> Result {
-        if data.len() % 4 != 0 {
-            return Err(EINVAL);
-        }
-
+    /// `data` is interpreted as little-endian 32-bit words. Any trailing bytes
+    /// shorter than a word are zero-padded to a full 32-bit word.
+    fn write_emem(&mut self, data: &[u8]) {
         // Begin a write burst at offset `0`, auto-incrementing on each write.
         self.pfalcon
             .write_reg(regs::NV_PFALCON_FALCON_EMEMC::zeroed().with_aincw(true));
 
-        for chunk in data.chunks_exact(4) {
+        let chunks = data.chunks_exact(4);
+        let remainder = chunks.remainder();
+
+        for chunk in chunks {
             let value = u32::from_le_bytes([chunk[0], chunk[1], chunk[2], chunk[3]]);
 
             // Write the next 32-bit `value`; hardware advances the offset.
@@ -83,7 +86,14 @@ fn write_emem(&mut self, data: &[u8]) -> Result {
                 .write_reg(regs::NV_PFALCON_FALCON_EMEMD::zeroed().with_data(value));
         }
 
-        Ok(())
+        if !remainder.is_empty() {
+            let mut word = [0u8; 4];
+            word[..remainder.len()].copy_from_slice(remainder);
+            let value = u32::from_le_bytes(word);
+
+            self.pfalcon
+                .write_reg(regs::NV_PFALCON_FALCON_EMEMD::zeroed().with_data(value));
+        }
     }
 
     /// Reads FSP external memory from offset `0` into `data`.
@@ -132,16 +142,20 @@ fn poll_msgq(&self) -> Result<u32> {
 
     /// Writes `packet` to FSP EMEM and updates the queue pointers to notify FSP.
     ///
-    /// Returns `EINVAL` if `packet` is empty or its length is not 4-byte aligned.
+    /// Trailing bytes shorter than a 32-bit word are zero-padded in EMEM.
+    ///
+    /// Returns `EINVAL` if `packet` is empty or too large to address in the queue.
     pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
         if packet.is_empty() {
             return Err(EINVAL);
         }
 
-        self.write_emem(packet)?;
-
+        let padded_len = packet.len().align_up(Alignment::new::<4>()).ok_or(EINVAL)?;
         // Update queue pointers. TAIL points at the last DWORD written.
-        let tail_offset = u32::try_from(packet.len() - 4).map_err(|_| EINVAL)?;
+        let tail_offset = u32::try_from(padded_len - 4).map_err(|_| EINVAL)?;
+
+        self.write_emem(packet);
+
         self.bar.write(
             Array::at(0),
             regs::NV_PFSP_QUEUE_TAIL::zeroed().with_address(tail_offset),

-- 
2.56.1

