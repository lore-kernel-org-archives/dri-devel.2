Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EDD606A323
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 02:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jMMSCLW7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A87FF10E5A5;
	Sun, 29 Nov 2026 02:56:26 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBD7C10E436
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:56:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z5jyJbel5EmIJRmzStyNADbXLQ0+MavBB/F9sbcO/Wgz3wtuOQG2rhWZEeiEkqRORU92v2sDRIcirbucM0eQtdLuhf9qLQZKdJ5SSFncq5VLoWZgrLIAzT6W7cIuWFtXj7oAs7TQkwDP12MtZcQK46LvufArKzoTQZKTLTxuiWC/7gc4HcMT28ek/G5X/5SWJu1iVlvUGPuKlYEv35TDq0Pw+VopbTeW4aGILvuI2/5/yfp4+Yl5bXcmRsbI1kie3DJx21tWdhUWvYWpEkGM4NJ3UDB3qV2UAffnA32hafZOSHVyMLk044c48lu3Y1LCq5KDoLZ9Wjd8s4jVFIZWcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aDH6M27f9v/mOgY5bP/EXRy5+wSv+S2BnKFl0dofMBY=;
 b=Ob5JYwRBqYLaAg1ZgaGURfxwiLjEkINQMjIQsJZbG2w0E+Pg8EYo6Osg4k6Ye8GrLKsEave6YPuQ3wrX37btPoRBWVVPTvn35gGbE2oiP2qLXv338SWnksWfBsmohRpNA88+BSGlfIDJx/fyJdXo90wMK6RxceOtDm/RLIjnPF5X0bOvO+y3wzQ/EkqJdynnF7kPIZZi/o+dG0oSjJSev46i/o4UOqjPBD8mO0i9JRsBUaTWbBzzuL9H+v173QNKMa9EBAdMgVgxujiaCm9bGu6xExV5/X4DdFvpJVbBNHEgYSs7Qo2KD8Au7tJP+t7+6hn13u0Xi1x7g/i2hQ5gmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aDH6M27f9v/mOgY5bP/EXRy5+wSv+S2BnKFl0dofMBY=;
 b=jMMSCLW7aTokdABu66wdCUsfOHumghC1mLfv3QC4joHLzf6euHJed589arDL7JfEIUPO/8ppJpTQYLUmPmsQTzNWTP1sWMSE7FKz9b25ovl8lGrXPZ3Ch2XOptbOY8BFNkGWy22OP47D5mkRo90jlBB82Uy7AphaJSYPWvpCfncfEwWsOrbxRYbvtwQXse3AcPjh2PVuIj8LvEh8DvqZS1Q3q/yoX29opvbot+sYpSsbx4NtWAuH8WxlLkPdt4zUu5FGGuPJ0D82W0TTsKZtx611lP3V+/kh+pX+ckR0oBf4YTBRSiaiemeVrMt3vFeGSQ+ITCXFNIVlZyD6OWtdeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA1PR12MB7221.namprd12.prod.outlook.com (2603:10b6:806:2bd::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Sun, 29 Nov 2026 02:56:12 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 02:56:12 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Sun, 29 Nov 2026 11:55:48 +0900
Subject: [PATCH v2 4/6] gpu: nova-core: falcon: separate staging data for
 DMA from its location
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-boot-rework2-v2-4-622f3560e18a@nvidia.com>
References: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
In-Reply-To: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY4PR01CA0015.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::10) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA1PR12MB7221:EE_
X-MS-Office365-Filtering-Correlation-Id: 16d038de-988d-4967-ce22-08df4dc453a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|10070799003|1800799024|22082099003|18002099003|3023799007|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261021135927099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: dtg5gIAFbtLsyXZsxUTHlfLHMiA3GjvhNIm5hZn21ai6IuEFgfsyBExC8VvDB3OToaEXYiXUiSn8QGUCwRIv0VDu+Ic4EH81QWCl50lS5mKNcQ8vG05VTYCvmn75jwCn+TBwms2Pz5YcNo3+kFUP+akQhKEoQjrDa98lYczOw0f0mdGDiAeLZAavmgz+o6YrSotn4e5PstaY/LjHJrV8pJk8ooRuaGIoM4yfyN/LJ4j95uZ/irCZPyslNw2m+dJUQATuq+5TQA/GnTty3cmtwvVUvexiWOod7oqmJ+CRP0FrtGmi7Jq/dBckEi3fwzg6TN/+gVmS5Z3DCz69mCtfH1lFBAMDhSMwvFdmJ6F62v1FKK8zj+gqe7fctlnzXb1H06BVhEusBTgzoIfz3H/NmYv/lG71dbbFBB30IGsirBpJU9TaAZ3Bp7aG3PecuZ49zNs8PhNlNmW4bN7P/iz05ZgnrTR/flvWzmceMMs2/2tul7MOa36+13bqa0cUEO54dbfCDf0Fgl8sL+50dkvLSjqw8LeRZo75/JjLVvu9NyR1D8hnTM6BDjgmRw3RiZJ9YZKQRxqZBRto42sua+ewDg6iE5paH9KZcrYAFVsW0J483Klpm8hgFEuNTt30yjR45WxQm6guJ6Xk+S335QscA4palW/6bkVnQPMjXj2vEc8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(22082099003)(18002099003)(3023799007)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261021135927099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXVGcnJFcnpIeUtmeFBHcXZDSGgxckVnM2wzUXdNeDBiNkQ2WDBQa2JmSVV6?=
 =?utf-8?B?ODQ2YnNjN1NnVTAyc2gvTTh4bk81TTN1STlKSnppbHNBVERRUjdTTkRzcGpu?=
 =?utf-8?B?VXBFVlgyRm9tM0hIUDhRT2loMS9lc0lEcUFndEZLMHdNRlpmTitVeU9ZWlhw?=
 =?utf-8?B?bTE3MWUxcnB5WEppZU1nZmpQeWl3SEt1SGp6K3pmT0lZNC92TjRESXdzVnE5?=
 =?utf-8?B?R09tNjBmTmUzY3RxT1c0a1gvTUdRdjJ1c09WWHdVQVFNbmd3bm95QlY2Q2dS?=
 =?utf-8?B?WEFTYjl5WktBVDRLZ3NlSUg3ZUV6cEg1RnB5d2s0dGRrWTltWVUvaTlCTzIw?=
 =?utf-8?B?cldsQ0w0bU5NamJjdzlZTTNFTW45WjdyMFYxeTBUT3ZlckdORmNhRjcrMTg1?=
 =?utf-8?B?SUdSL1dhdXlBUTdrSStrSWhCQWFlb2ZpS2ZuMWx2cTNYcGNBZ1JYSXRiN2lo?=
 =?utf-8?B?dXVjT2ZWUEYydDlJNUlOZVdKZnNJK2xpU2JWa1ErUjZ3MC9ydExpYTJtZFdZ?=
 =?utf-8?B?NzBKZzBQeUwxeWs1S29rRHpjd3lxc1JmN3AvaytBZWExUUxnWFJUS0ZoT0lz?=
 =?utf-8?B?VitDVGd6dFMrVUJNTHRYVmZSMUxlZDU5Y01tY25kRGRHb01zM1VySEZ2ZmtC?=
 =?utf-8?B?RHdmNFJZbWRFZDVYQW1DbUJRdUYxckhJWGlVdUJreTFLS3pCNnJvTnZQL2dN?=
 =?utf-8?B?QlJPcVRBaUpNRnZIbHBnRUwxRVhrMXpZL0g4VlV1VWUrclBjeU1rcERBWG1w?=
 =?utf-8?B?QVZORmpHV3VRRHZZVmJlOWwwbEZsbVBaZXNMc2VIcC9HN3lnRUhzekhEZi9D?=
 =?utf-8?B?MXY0TDhtb2FEVDB3M0lJelJMWEtPYmg1VDFUOFhURk5ZMTdrd244N3NCRm4w?=
 =?utf-8?B?ZHc1MCtrNWhHLzhxK3NyeTBKSkRMUTZRclZUUzAvZVhueG5NNS9lWkFPUXZn?=
 =?utf-8?B?MmlNcFFNUjZpR0pqb1Q1K2NKOVJYRjJXVEtnVEpRTXp4cXVOcHkvejZpdXow?=
 =?utf-8?B?ZElDNk1tV0dKZS84L1hzQlkzNTBwVlBJamRIblFFNnUySHJYK2J3MnNkbnY3?=
 =?utf-8?B?YnNkUlVMQ3dLMVdWOXRaemRnNjBpWE1zM2d5Ym9JZ3R5S0JMZk5IVUthNnN2?=
 =?utf-8?B?bjZMMi9pWHlBWTBvQXd3TXN1ZXU4aHlsM3d4Qjg2RURlN0dVbkMxV2Z3aDBh?=
 =?utf-8?B?Sk51THBFMlJteVZLMVM5VWRLaG1DeXZweWliS0JmVGRkd05KbDVqRzRmQlYv?=
 =?utf-8?B?RXhNZXFHeHpBY055VEtEUE5YVXk4aHA5R0F5QWJVRGZQZWpEMVZZVXVMWTZN?=
 =?utf-8?B?dzdhL0YyMmpoSE4xQ0xVdU9EK2FNMEZ2OHE5NWIwYVNXL0tpK1htaElQaXBV?=
 =?utf-8?B?SmQvbWZ0elBtY0lhWmVrU0RRek03dFprcDFWeGlwVlJzR3dIOThvUi9WN3R4?=
 =?utf-8?B?aDc1YUdjcXovM096WVNFTkR1K242T0I3WlZxQWY3T2NqYStWLzlNYjhYd1V2?=
 =?utf-8?B?MDVZa0FGV1FISUg4MnhXOWxhUUtNcm9SYmlmbVNZajJabWw1ZU5qd09WdStu?=
 =?utf-8?B?bW4zcFBPS1V0YzlYaE80MmhZNlBaSytmU2pLOGl6SUZ4Q2syUWl2Zi93dHBL?=
 =?utf-8?B?ZHBYeU1MTmhMSUFVVXJocGh2M3pzNktaMFJBbTJKSGtzOUdiQ2h6Q1dxWmQw?=
 =?utf-8?B?b0lTdUlIOFNRZUVnSkNhc3plTmhEWVMvRXNIZ0c5Snc5eHE5T2pocTdrNUtP?=
 =?utf-8?B?MVBBNDhwS3dlNlc2ZFNtVUlhVVcyb3NoRTkyS25VYWJocWpaWjJPZk9sTzg3?=
 =?utf-8?B?VjdvbEJpVkRXWmpmbHR3RzFtb01LdE01Qk1LdXhjZVdUelRpOUFZV2ZQMFhh?=
 =?utf-8?B?TlpqaHQweXFPandNT2NFVS81Ylhha0NvYk5EaFptcEp2WDFQSW44d3d3Yk8v?=
 =?utf-8?B?RGwzTDFUb1BqYWxKSVcxOHJHTGpHQlc4eHhKellCd09NRVlUU002R1E3eG1M?=
 =?utf-8?B?dkdBOTgydDE1YlNWL0liVEdMZXpvNnJ1Y21KQmhXTVpiU0xzV0k2YmgyMG5q?=
 =?utf-8?B?Q2hWQWUvQWQ0SUR6QWwrZVRQSW5qSjUzcU5KNyt5SzhEalhXUFJOb1RNUVhT?=
 =?utf-8?B?bEZzZWN6cnJQWGMrd0VqcGpNa1djU3hyUzFveWVUejhDbXQzMEhRdk9rZVE0?=
 =?utf-8?B?Ty8rdkVBM2UyWUd0UWo2RFJTcXZuSFRtbHh6R1N2Z2hGSlBmb0o5V09Yd0ZS?=
 =?utf-8?B?VjhtY0tKZjdJdXB0Skd0ZVBOVk1QZFZyMDBSMUR3THBNQmZBVTJUUWxKaC9M?=
 =?utf-8?B?RzlXL1RJZGJTQ1BxT1FHYnQrVEZZUjZHcXhWNmhIYUUvb1h0eDdsSE03RWtk?=
 =?utf-8?Q?HqmVbgX9yhEvXP6zJSOU4w4AIEo9+zoeIK+idIiVgWyrl?=
X-MS-Exchange-AntiSpam-MessageData-1: amknhwZR0Z+EMA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16d038de-988d-4967-ce22-08df4dc453a3
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 02:56:12.4035 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rKxwvhSl6Mhkecd6KTbcknFH3StHv28zYCO7oer/WwKTLZTejh5lu+NLq+AYIVEP3ZILIibBhPJ4ikBFdQHo8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7221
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

Introduce a new enum `FalconSegmentSource` that holds the source of
each segment to copy to a falcon. This replaces the existing
`FalconDmaSource` enum which mixed the jobs of knowing where the bytes
to copy to the falcon live with how they are copied (DMA).

Since `FalconDmaSource` is removed (to separate how data is sent to a
falcon from where it lives), merge the staging of the data that gets
DMA'd to a falcon with actually performing the copy. This separates the
decision to stage it for DMA from where the data is living.

This is useful for allowing DMA from framebuffer memory and sysmem to
falcon in a unified way.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs | 128 ++++++++++++++++++++++++----------------
 1 file changed, 77 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index 7dfe71e4cd49..f5696b48df74 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -12,7 +12,6 @@
         DmaAddress, //
     },
     io::{
-        io_project,
         poll::read_poll_timeout,
         register::Array,
         Io,
@@ -140,15 +139,6 @@ pub(crate) enum FalconMem {
     Dmem { tag: bool },
 }
 
-/// Where a falcon DMA transfer reads from.
-pub(crate) enum FalconDmaSource<'a> {
-    /// A DMA object in system memory.
-    Sysmem(&'a Coherent<'a, [u8]>),
-    /// GPU framebuffer memory at physical address `base`.
-    #[expect(dead_code)]
-    Framebuffer { base: u64 },
-}
-
 bounded_enum! {
     /// Defines the Framebuffer Interface (FBIF) aperture type.
     /// This determines the memory type for external memory access during a DMA transfer, which is
@@ -208,6 +198,16 @@ pub(crate) struct FalconDmaLoadTarget {
     pub(crate) len: u32,
 }
 
+impl FalconDmaLoadTarget {
+    /// Returns the data that should be copied to the falcon from `blob`.
+    fn data<'a>(&self, blob: &'a [u8]) -> Result<&'a [u8]> {
+        let start = usize::from_safe_cast(self.src_start);
+        let end = start + usize::from_safe_cast(self.len);
+
+        blob.get(start..end).ok_or(EINVAL)
+    }
+}
+
 /// Parameters for the falcon boot ROM.
 #[derive(Debug, Clone)]
 pub(crate) struct FalconBromParams {
@@ -219,6 +219,23 @@ pub(crate) struct FalconBromParams {
     pub(crate) ucode_id: u8,
 }
 
+/// Denotes where the bytes of a firmware segment are.
+#[derive(Clone, Copy)]
+pub(crate) enum FalconSegmentSource<'a> {
+    /// Bytes in system memory.
+    Sysmem(&'a [u8]),
+    /// Bytes in the framebuffer.
+    #[expect(dead_code)]
+    Framebuffer {
+        /// DMA base address in the framebuffer. The falcon adds the segment's
+        /// virtual address to it, so the actual segment may not start directly
+        /// from here.
+        base: u64,
+        /// Number of bytes in the segment.
+        len: u32,
+    },
+}
+
 /// Trait implemented by falcon firmwares that can be loaded using DMA.
 pub(crate) trait FalconDmaLoadable {
     /// Returns the firmware data as a slice of bytes.
@@ -545,36 +562,39 @@ pub(crate) fn with_fbif_transcfg<R>(
         Ok(result)
     }
 
-    /// Perform a DMA write according to `load_offsets` from `src` into the falcon's `target_mem`.
+    /// Perform a DMA write from `src` at `src_offset` into the falcon's `target_mem` at
+    /// `dst_start`.
     fn dma_wr(
         &self,
-        src: FalconDmaSource<'_>,
+        src: FalconSegmentSource<'_>,
         target_mem: FalconMem,
-        load_offsets: FalconDmaLoadTarget,
+        src_offset: u32,
+        dst_start: u32,
     ) -> Result {
         const DMA_LEN: u32 = cv!(MEM_BLOCK_ALIGNMENT);
 
-        // DMA transfers can only be done in units of 256 bytes. Compute how many such transfers we
-        // need to perform.
-        let num_transfers = load_offsets.len.div_ceil(DMA_LEN);
-
-        let (dma_base, fbif_target) = match src {
-            FalconDmaSource::Sysmem(dma_obj) => {
-                // Upper limit of transfer is `(num_transfers * DMA_LEN) + load_offsets.src_start`.
-                let end_offset = num_transfers
-                    .checked_mul(DMA_LEN)
-                    .and_then(|size| size.checked_add(load_offsets.src_start))
-                    .map(usize::from_safe_cast)
-                    .ok_or(EOVERFLOW)?;
+        // Declare `dma_obj` here so it lives long enough for transfers to
+        // complete.
+        let dma_obj;
+        let (dma_base, fbif_target, len) = match src {
+            FalconSegmentSource::Sysmem(data) => {
+                dma_obj = self.dma_stage(data, src_offset)?;
 
                 (
-                    io_project!(dma_obj, [try: 0..end_offset]).dma_address(),
+                    dma_obj.dma_address(),
                     FalconFbifTarget::CoherentSysmem,
+                    u32::try_from(data.len())?,
                 )
             }
-            FalconDmaSource::Framebuffer { base } => (base, FalconFbifTarget::LocalFb),
+            FalconSegmentSource::Framebuffer { base, len } => {
+                (base, FalconFbifTarget::LocalFb, len)
+            }
         };
 
+        // DMA transfers can only be done in units of 256 bytes. Compute how many such transfers we
+        // need to perform.
+        let num_transfers = len.div_ceil(DMA_LEN);
+
         if dma_base % DmaAddress::from(DMA_LEN) > 0 {
             dev_err!(
                 self.dev,
@@ -610,12 +630,12 @@ fn dma_wr(
             // Perform a transfer of size `DMA_LEN`.
             self.pfalcon.write_reg(
                 regs::NV_PFALCON_FALCON_DMATRFMOFFS::zeroed()
-                    .try_with_offs(load_offsets.dst_start.checked_add(pos).ok_or(EOVERFLOW)?)?,
+                    .try_with_offs(dst_start.checked_add(pos).ok_or(EOVERFLOW)?)?,
             );
             // The source offset doubles as the virtual address tag for IMEM and tagged DMEM.
             self.pfalcon.write_reg(
                 regs::NV_PFALCON_FALCON_DMATRFFBOFFS::zeroed()
-                    .with_offs(load_offsets.src_start.checked_add(pos).ok_or(EOVERFLOW)?),
+                    .with_offs(src_offset.checked_add(pos).ok_or(EOVERFLOW)?),
             );
 
             self.pfalcon.write_reg(cmd);
@@ -634,38 +654,44 @@ fn dma_wr(
         Ok(())
     }
 
+    /// Returns a DMA object with `data` at `offset`, padded with zeros up to
+    /// the next multiple of [`MEM_BLOCK_ALIGNMENT`].
+    fn dma_stage(&self, data: &[u8], offset: u32) -> Result<Coherent<'a, [u8]>> {
+        let offset = usize::from_safe_cast(offset);
+
+        // DMA copies are done in chunks of `MEM_BLOCK_ALIGNMENT`, so pad the length
+        // accordingly and fill with `0`.
+        let mut dma_obj = CoherentBox::zeroed_slice(
+            self.dev,
+            offset + data.len().next_multiple_of(MEM_BLOCK_ALIGNMENT),
+            GFP_KERNEL,
+        )?;
+
+        // PANIC: `dma_obj` has at least `offset + data.len()` bytes.
+        dma_obj[offset..offset + data.len()].copy_from_slice(data);
+
+        Ok(dma_obj.into())
+    }
+
     /// Perform a DMA load into `IMEM` and `DMEM` of `fw`.
     fn dma_load<F: FalconFirmware<Target = E> + FalconDmaLoadable>(&self, fw: &F) -> Result {
-        // DMA object with firmware content as the source of the DMA engine.
-        let dma_obj = {
-            let fw_slice = fw.as_slice();
-
-            // DMA copies are done in chunks of `MEM_BLOCK_ALIGNMENT`, so pad the length
-            // accordingly and fill with `0`.
-            let mut dma_obj = CoherentBox::zeroed_slice(
-                self.dev,
-                fw_slice.len().next_multiple_of(MEM_BLOCK_ALIGNMENT),
-                GFP_KERNEL,
-            )?;
-
-            // PANIC: `dma_obj` has been created with a length equal to or larger than
-            // `fw_slice.len()`, so the range `..fw_slice.len()` is valid.
-            dma_obj[..fw_slice.len()].copy_from_slice(fw_slice);
-
-            dma_obj.into()
-        };
+        let blob = fw.as_slice();
+        let imem_sec = fw.imem_sec_load_params();
+        let dmem = fw.dmem_load_params();
 
         self.dma_reset();
 
         self.dma_wr(
-            FalconDmaSource::Sysmem(&dma_obj),
+            FalconSegmentSource::Sysmem(imem_sec.data(blob)?),
             FalconMem::ImemSecure,
-            fw.imem_sec_load_params(),
+            imem_sec.src_start,
+            imem_sec.dst_start,
         )?;
         self.dma_wr(
-            FalconDmaSource::Sysmem(&dma_obj),
+            FalconSegmentSource::Sysmem(dmem.data(blob)?),
             FalconMem::Dmem { tag: false },
-            fw.dmem_load_params(),
+            0,
+            dmem.dst_start,
         )
     }
 

-- 
2.56.1

