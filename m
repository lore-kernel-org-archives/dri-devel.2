Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2791F606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MAbYe1aW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 653C310EDFC;
	Mon, 30 Nov 2026 09:29:19 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E608B10EC99
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yvGQYwKSqazdfTsrQ8PE43WBzz0yd/q8YsdbvJa1VeR2Q4jX6BXXzrCZt9T6+widK2N6yyNHxV4jKqgGhg4gpHSw7f6/9mcuVh52E53F4Q2g/WgD4tBPV/FVhev+aVUlAqs7ot82j8TM4vnkXr3YFKAMSDGO5+0bE2RvFUnk/hGCBwyXxmcwDH/L6JMLbx6gCYhAQaOICfcDTTO8vEgxRCXcWlYtwct/ZOIt5FXm9wbrI6RzFmF/veQuZJvduG+gpq/hzuo8waGL09E3AejLGLFhqhHPkluuwSav1IbKxe6FXbZrFcAFlagEtRz+pFzi2rwcOVQVfc5BZ9fXVT5uMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iIJO8CCzLt9CHNdQDXwYdZ1lmt63nYsRQl98x0kFFgU=;
 b=QZSlYX4th68lUkT5QHFi6RMxyGPYuoXCDlZCvNm3wGS3HdA9UFcMBa/YAEdyv1ammMN2M0iHcQhma+MLRW9NUbOB/tO+DFKj7H3W5NnleYV+zyFriQeTwhJsApbwRAa3o4sRk6kN/t7h6VdEzfbAlqVcCGh6jHklNzIDAgLpfhE6Se5QiWW+G+I9tvCPhDF6i78ax62vurhfU67XbBNPVbbDZbfX6UxCyL+WcZXda8R7mV+J5fhd++yU9n4cqsqYnNp7MP9a5CfRCNazxkQn90lzb7e9U/oe8kB5ky1xdQ3WvCk0qfrxYFt1YU8e8CyL6rLnUbtdymUn1Ly3DWW2fA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iIJO8CCzLt9CHNdQDXwYdZ1lmt63nYsRQl98x0kFFgU=;
 b=MAbYe1aWX+kYIIm/6WuT4lXh/bl1AgSsjb/IK2qJRpeAuCdpTPSURSxcAi0w0eFwrN/BhTU4iaGd+CMjDK/RVi2TiEndNkZgtlr/2ku5dFXJ1kCmGdF+Tcmqh09QWItjdP5GiNA8AZl7YkMW3B3uBdI2vPRVRVhETUE6Pe5efGfdDWzMv0km+EcF5yZxTmWuanX1bG17ZNpQaTRLNFwc87CNxNFFP/eQ99iJDQXUUQ/vkfAkxfodZ/AuPWDEW7BcdE5ww+Az9+W45D3VIYAkH/Ls0GqpomjNy3+7mHt1X4kPx1HoV4f4lUNH2JeF3CUceSGRLIFx+0B5n/mGwuQBaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:28:55 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:28:55 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:28 +0900
Subject: [PATCH 04/14] gpu: nova-core: falcon: separate staging data for
 DMA from its location
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-4-cb94f87b5674@nvidia.com>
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
X-ClientProxiedBy: TYZPR03CA0015.apcprd03.prod.outlook.com
 (2603:1096:405:1d1::8) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: 75b1a802-62f6-4598-b489-08df4ec45ad2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: XsM/KK4BGeHXjY1bJUC/EdhF8R1kEa94YC0YnUQ8CELwY0CRU6mZ+vg7CyCfXT0KhgvJajaLkALRCu8YqWatCtxVxOpyi8xKk+YuLTxoRX1puNH9/+jyB0TIk64f82OablbYF2iYMT8uVwuDWgWJoUiCoGv+t+benGjMzXXUeKkXEPgbVFzDN2gRmucmnXWR1fqmlZwfXeKsn6NUqF7ItI73czMpNgFtuxruTfJUs32wMRKlqvGbAX3QcYjXerjQ+5pwdiWUtFrf2yzTU/s5QDYzBRkIJOMROJLRMqmjbSt9l8cjtxBzTTcV9Z68tW4iG0EYtj+ficNFnRM72wUDstlU7jhoTjRkanyYpvzAfGRl1cSopkEQAHgwExV+A9AI8/Uw8zTWZaeWJxL97TW51AwKI4bDZ7jzZ1wLju5nYH+OrESE2+dF19J5XmLmDjjMwNYvPfstPBkMPrltQKW0WHEjbiy3KRhh56NMdyufsNbZim5v0VgPcX+B7e70Rneb2YgFB/aAWwnrcgiDCwegD7duDRidoLBtNVMwQQqj2hwqKOH0YyUdBKT0JPE7rKrI/YPDUL2sYCY4oaJF9Vfo9SEtrdqwJpkf+PevYUXHT8itpe9/7rCF2LdCvLCGi/Pzq4xwnFukd/dbGvOX7D9M/hNY8ls5RKe9Zi3TVxMHxzg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RURhTEh0c21GL1hKU3RLUnQwNEo4dmc1b0p6ck9kc0dGdlpibTRRUWd4WXRj?=
 =?utf-8?B?YXhRQzhwMUdxZzg1UGo3eXRpTG5JVlRIYnhBcG8yek5CMDVMSWJkTyt2ak1x?=
 =?utf-8?B?eHVQVCtSQWc0aE5MdFZ0N3NVaHVaNUZzMnJaVE5udjR0dUVZc01hV2N1dkxz?=
 =?utf-8?B?d0xJbDVmMHo1NDhrUkFRRis4MUlzTGdhRCtOemxuN3hSaTJqT1RiMHZsczZT?=
 =?utf-8?B?S0wwOFFaQWE3cktndTlLQ2h2M1llWUNOWCtZcEQvcnBvOUMvZk8yUlFMak1m?=
 =?utf-8?B?UXZibVprN0VtSXJDWUx6SHFkMVlOYjVGTEhqanIwU3lML1V4dGg0dnc4UzA3?=
 =?utf-8?B?OU12NjNxMVdqT1NQS3U4amJCTTVKTnd0ODhxY3NZQ0dVMzhudkw5UGY1NjNK?=
 =?utf-8?B?S1NRc1dkNnk3bWo0dWIxV21CcnlxbjY2d2padlJnNDFHTytLaVd0WGVRRFM0?=
 =?utf-8?B?aE0rVUh5UUtZeFFVVXBaRlpvazZSK1hGYm1yNFVDV0RMTzJoRXI2djk4MExa?=
 =?utf-8?B?eXB6VXNkMys0QkVhbmhTVHhaZkJZSTNJN3BsTlBqSnNpbU54NVQ5dHZSV2Fw?=
 =?utf-8?B?RFFYUk9relZpTUcrbk5WQ21DNmgxSC9CSklyVHI3czl1VHFia284ZmNTUzU4?=
 =?utf-8?B?ZWVkeEU1Q1BLOFQ5ZHBMWGN2bDliRWw3QWxUWHlYU3pmMW01VFdwcE9LeHFI?=
 =?utf-8?B?WGZyMGxxRzBzK2N5VWRHWk9NWkhIcUtPYzhmdnZGQ3YzeTdaM1RnOHl1ZlBP?=
 =?utf-8?B?c0NEM09yeEcydmFiNkNZK0tKVDJZZnZYSXZzRFdHa2hRQzZTTjV6MWtzN3FQ?=
 =?utf-8?B?OW1hTVJvMXMvYWJoQ3FrYzIxQU5XRUltY2NDV2M1YTNUNmowK1JoZEw4K0gy?=
 =?utf-8?B?enozeW5oR0tsSEVaSEVqc3F6ZEx6WmVocEIxK09SUEo2QzNWZ0lHcVQ5dFM3?=
 =?utf-8?B?OFhmNmVxZnhIaHJmUFU1cVlsQkt0TkUvMzA1djRLVjh0MXQ3SWh4VFRrNFRs?=
 =?utf-8?B?ZFpiVUtucGNSSkN5Y0VaNEdJSUZWUmV6akpMZDFCL0FsSUprTFloSXZuY1My?=
 =?utf-8?B?UVBSeERRYkgxTlZjN2I0UUsyaXNlZmRrS1NCcmd5OWxkcE45NzBwSkozY3NQ?=
 =?utf-8?B?YXVjYzBac29UQlJUNjMyOUxYb1EvUlRPS3J1SDUxME1nNTh3YlZUNWZjU21H?=
 =?utf-8?B?ZzNOdzMzMGdnTjg2ZHBueDZFT0hXRzUySnVWYzBZSlFNYjU3bjI3djdPbFNX?=
 =?utf-8?B?c0QreEF3dHV4OCsxK0ZZdjNRSC9NdGVJRkpwcDZoRmlIWUNkUmJzWTFVR0Vn?=
 =?utf-8?B?Ulg5dUEzYkZEOEo1RnBYOCt2LytvbWh4Uk5WVE1sYkNpSWsxUlZ2QXkvQUVW?=
 =?utf-8?B?T3JpVVpXMzN5TmN5TXp5VVk1NnYxZjh1ekV6Z2doQ3dESlY3cU5WWnlyeXhs?=
 =?utf-8?B?L0R4MVJ2ekd4aW40VnY4L1pyejNGWmJwM3BleW5XTUR0WXB2V1RzNkpiaVVv?=
 =?utf-8?B?ZzMyRTEvbTJ4bHU4ZnlnSStaWVllS1M5SGlaNGFpNUZ0RnRraUdpYnNtY1R1?=
 =?utf-8?B?VnFxRzMzRDJUY0IvWFJrL2VDY0FnK05pMGY4T01RVENoaEN2OTZxVThobG5Y?=
 =?utf-8?B?M256YXlXVkdDS0hhcDdQQWQvZ3VkNzFnanZpbzQ0a2pUNEo5MjJoaUR0RUlz?=
 =?utf-8?B?ckpqVDgvOTY2UnRnT3AvS2hRZWM5Zm9yTkxjanMvaDFtenJDY3pQRlVESHlQ?=
 =?utf-8?B?Sk5XaGplUnU4VzFEZ1NsZ2t1dlJqVS9kR3hhYkg3amFNMXNheWZ4VFlhNVpP?=
 =?utf-8?B?QUdxVlF0M2h5Kzd6aFd1aWROckZhZFJBNVFRSERVME9oRmRxR0U5dGpPSEVX?=
 =?utf-8?B?by9KRSswN2xZbk9HWm5wNGdPcHd4Z0haUVZTcW9Vdy9JMEt2Mk9yRkVsOEFo?=
 =?utf-8?B?N25wRm1uSjV5VnBFQ0dNQTVRWnRzOFVDVmY4MVFZN0g0VUtnYm93blcrTm92?=
 =?utf-8?B?dW1aRjZpeUQ1b09NOU9WU3laei9WNllJV3c1NVZLS0dmdThHWDdERC9tYTZ3?=
 =?utf-8?B?RDZ6bW1xVUllL2puUDBxQzdlYlJMcTlxZ25IVXZYbi92N0VDbGVEZnpXQW1E?=
 =?utf-8?B?Y3VmWWgwNDJkSUg3a1FKSWNlVC8zclQ0aG50SzNqdXRNS25Ud1IxSSt0VEZI?=
 =?utf-8?B?MHVxaWgxTWlhaTlEK0FOZlZkOW5rUDl5SStlV3dVS2Z2VjJIdmk1V0Y0UGlw?=
 =?utf-8?B?bElEbmNrZ2d3S0JqV1pTR3I0dGE5ZHhrWmJBZnpIMEcyanN0RmVIbDlJem1K?=
 =?utf-8?B?UUdHanVXdExMcUVyeENXZGpRMEZpQ296OU1abEhYUlc1NXZzWmgyc0pwbE53?=
 =?utf-8?Q?ogszCi+1j9tg0ycBNM3PQrwQ5YMmQGznMpqo51mjdYKQ9?=
X-MS-Exchange-AntiSpam-MessageData-1: /jtzYwplyJ4ynw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75b1a802-62f6-4598-b489-08df4ec45ad2
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:28:55.6847 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l5lN0hqBw6ShlKG/+7GVGChV3ippcSjO0z5+kxoO9ASJYfvzTFTNRyYwvJa2mMfXdNBTVAJDQG6IQ41IM19YFQ==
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

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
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

