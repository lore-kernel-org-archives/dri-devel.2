Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F84F606A33F
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JfbCa3SD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FD9989264;
	Sun, 29 Nov 2026 15:11:47 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010020.outbound.protection.outlook.com
 [52.101.193.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25BE310EBE0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:11:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dW/+P7OfvCLQwp6hZJBcO7DlXngzXy0Ss4hkZ1CQB/yDkrkPkYKiG7G+9BjeN/OOCOXEI7rMrIPrNPuXdCbKo2ndCzwdEwv4Vs3DJvA6NJ+nu9e17mW46Lz6K+HEC+qFiIYG4Kdq+IAPzk9BraMnt16GRzEmtkJz9aZ6LqUvCZBAIFDhnLUs2OQ83N35fCgQYS0f780AuyXsjnlvq07fXVv16pAa5YBk246Uv8aREJX/U+e1HSCEgNXMqTETShvPxqo/jJ2SINfAGa5cbAeySS54eP7NuNBoXiQ7GRlgXRKUdCEe1k+quhMflkZYcCxjOvgkivdh4z1RRsXzBmcxoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pq0nJvcA8orcXYMVbqs98YvZo9uCAPCGZnym2GosRcM=;
 b=t8j1rMVoSGpdwNsLBjFy0kgMwjucaKumcWvi9y+4swQLTB4uvx2V4JvkmXgsNtTtuod0MCH+CeKq3BhdA4AAPb0x3gb8HDVes9pDgFTOf6CJDgxACIcCIeoNxvxxP8rAUDocFSUEpxhBpz5OFpsX/wWrpK2EdwPhuo4vjoaqNzbkCPCYIoSqXL7VlCy2mXOE6w5gyVcucvRtcRhHhIEeEaoJbErg+xFUe0QxN3bmotvah4pb9chRB2k7WIShoBdel+mB6bROmAojhE/RaevnDLXufzgCVG8jRlxeBjeOs//EjC3OZQ0CR9/GFnhIUqjeYFu1U2nssAUoiYIewE4UPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pq0nJvcA8orcXYMVbqs98YvZo9uCAPCGZnym2GosRcM=;
 b=JfbCa3SDa3v058GuJYYs7E+/rxgpgBl5x7e0O9nzazELHYtnvOt6Ea1iB0DUccknoTsi9M6uV86R+4qp/dgRfMh3eEEEHj/u1C8uWzUbKpUY9gEzV6s1SxR6Gdaq+FqAv3ya3a0G9ZukJ/j0ZJyiCJlH+AliG6x9IsWNWJ3tUCPomgqY83N76ksAbYB/4fg505KfJPsnpFRyD7U+4s8psc69u5D356HTG9cya7BXKzF/ifWCFp9yBytCfhf+POjshBI4D/NkfXVnsqrZ87rUBCbhOsTALXGjhQpCZfyWRQI5dj3c47RqiDus1MGWJ97+3/C9uyJBwdPS74RDp/tI1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:19 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:19 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:03 +0900
Subject: [PATCH v2 04/11] gpu: nova-core: gsp: add the short name and GID
 to the GSP_INIT reply
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-4-afd079026a61@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0209.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::14) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f5efd87-dea0-47f7-9cf9-08df4e2b05b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|13003099007|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: QCXKVX06/P9k88gxuE0oJ/A+rf9oMm/1IlfDoNgiyx4LtJNGsTBy4xD6fpmFcDijrXhkCekdmDSSBullIG8Fok6WgIIORyRXGLaWmSt9ut12bZe6iokglYFt91VAGmY1lmXgWawzoMRYHomekwdk995IBnaY4+u9t7LwIb0T6RXdgSUQkX65sz003iaU1xxWqN4CWJB/zqgwbOjYspvpFJ2Ol9k/E2aZEDPpXtnX2hiyksETp5AEwbPSkNYmTxR7EKtsP4c685j/oD0Nw1vyPc9wdNlRSt9XCzdERXCdbep8NW6EPoIg6RxXvyDpgokNheZVYfuD2ZZwxeHuSMR9X04PBMQjLTNTrhauK5u6dbbHrV4JW7zkFnE63S6/sCr6El0cEZ6auoI3aiIb76idvo+VZCqZ4tL4HhpX+/zPLkzmaJ/zg31S3HkYf49lnexrutHL1LN+ypGx9MQhRfB6kX2qsD9xiSVbKCEcy+IB0VXQycTvl8nXk16035E/3MQB3lYXV23EsAHqVO+8zrnow+b4d4VFWqznf5b3Bfh+6lKSEFVDVBBuSg192dnrSjPcLdEL1dEeQDwpoyj748pmvPDRR1J6fa9VHN5ansLy4HWU1+vXRda+dAwGqBWwRcEfQFokF+4iU9JfW4QFX+20tNN6pLvor989CKclg5qjagk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjV5MTZreUd0RkdvbEdYMnNEdmNRaTlSZ0VXeTVvQVFCVU8xTFpkRGl4QURE?=
 =?utf-8?B?QkZtY2U0ekNLZ2p1NytvZU9WUy9Db0NNRVY4bm5yQnZVVmlCaWhNMnZFbXNW?=
 =?utf-8?B?U1VYSlpiWmlBMkt5bDd1dzN0ZjRtU2JmZEJQeHNDeTNpYTkvMGxVWFFzM0Fs?=
 =?utf-8?B?YzRmbjF4VW0xUG5kMURRSUFvV1RnMSswdUZvVGJGWEVWV09uYk5BUGtBakVj?=
 =?utf-8?B?ZTVqWVlTb3BKRzIvSW52b0NXcjFRaW9HMVd0UzlpZGtwUzY5UEcxZFRGbHRX?=
 =?utf-8?B?U2sxUkk5c2hjZUsvVjZ6bHZwNEtHS28vcHFTMit3QzBJWDNHaFMyTUF5a0pD?=
 =?utf-8?B?cWh1VWo3RHBxRDNkVmxYS3lkbG0wS2tKeVJBMzBRL2pZTkpWajFvUGJpSkxD?=
 =?utf-8?B?R3NjVUh4aEdHRE1XM2NJbDJPb05kR1o0LzJrbG5jQ1JCc0k3SEw3Vjd1aUZu?=
 =?utf-8?B?K0d4UVo0aVR5WFQ4d2w1VG52SVorZ25rYStPZXNTVUVZSDhTdmNFRC9sL0Vu?=
 =?utf-8?B?S08yMFdBZUx3c3JJUFdhWDFHRHMrd3RURngvWUxEbWhWeCtta3REbUhoeFYw?=
 =?utf-8?B?cWozeG95Rkc5SFQxMFFsWlBuVmZrNEdaUlJZMWxNMW1OZEJicnE1U3hZcElZ?=
 =?utf-8?B?SUhQVzIreDZEejcxak5kOEgvRnlvK2svN2lVZWswRm1hajEwM3VqRG1hbDlm?=
 =?utf-8?B?ZU9rRnJkKzZXcm1jUVNWSnIwaFI0TDNPNmlEMFc4SXMybW9nSUVuVGpyaEFF?=
 =?utf-8?B?eDFQdlJOWTh2R0pzdVNNMkFMQk4rVzJTeWZxTDBUdmxHV2ZoTnIzbVFEbUlL?=
 =?utf-8?B?VWd5L0VUb1dHakgybEQxQldLU3pidk9FSGV6WW41UkdrSWVTYnJwaVZ2L3V6?=
 =?utf-8?B?ZXl5YXN2ZlJlbUVPNXB5cE9ZNEo5bzZkaFFQWGowNmJxYWMwVHZ0aDRYeWtD?=
 =?utf-8?B?Z3BGRWtSMWd0U0kxRUo3UDhaaEFYSGJqRmtGK2RuN2NXcGhmTXpkOWd1Rkh2?=
 =?utf-8?B?MjNkSUN0RXF4Q3haVzJFRTVpSDNSQmJKSk1rRnlCaWIrQjJ4RXhJQ2JFWEpa?=
 =?utf-8?B?T1JnM0pxQlNDaGZrK1htMnpIcUlJeGp5YzFoSFFZK1dlSllZN2pUTjBLMU1F?=
 =?utf-8?B?OUJycWp6cDdRNld3YTNMYUtHRngza2xCazMrM3laMW0vaHZiTFliNWZySFJU?=
 =?utf-8?B?RVU2S2NDZEg0enFJZ2kzWEh6N1FsOXFCUGNlNkM5QmcrUXd1MWg2VWwxa3Vw?=
 =?utf-8?B?dmFhbGIvKzlIZGJiUlNiQ2lNSzBuVTVZdXgwcmdZQU9MTndmUEJCV2kwN1Z2?=
 =?utf-8?B?cksxM3laWHJaTEI4SDRobDlLUTZ0RzhReEY4Y21RT1hnYjlYTGNVT0JNTTJJ?=
 =?utf-8?B?Si9FOGpHZ2ZBUEp1cGpRSzg4WW9Qc3NzRUwzVXViOE9Zd2NJU05wbTZjcE1L?=
 =?utf-8?B?OGlGVml2eUcxbFRQbTN5Z1FDMDZNMkF6cjh1cUE5WHVpZUxjVFpNMW15TlFE?=
 =?utf-8?B?TUdsNzZXd2liVFBuUEZOU2FNR0YyR25nVlRESWZtUGhJVlIzcE1xMnkyWXR1?=
 =?utf-8?B?TEpFRHVXNGpDN0tLQmtyUC9vNkJLYnIrMm9pYk9RQ25VUmE2T3N6d09HMWNt?=
 =?utf-8?B?cFF2L0p4dy81MjV4YVpPZW5rRzZCaUVjOGlycFBwaFMyNllGclhyZzU0TFhU?=
 =?utf-8?B?STJpUGxXcHRUTElkYUlPMlYzc3d1Qkx6dW4yUUlCZk1ka0lGRDdMYjc4VUds?=
 =?utf-8?B?QWlVQkIycXYreXUwUyszNkU4UWE5dWtuTlVLeEY2cmdDSDNueGFJR1IydHBM?=
 =?utf-8?B?KzNXaTQrSG84WTM4V29MUkhBSHZKZ213c1FtQzNQeENYL3JQRHJkZzY0QWtP?=
 =?utf-8?B?RTREd3JPSDcwcU13QVFyMVN2VG5VVHlTOWZsT0VpZWxtL2IwbFF4aEp1SjhL?=
 =?utf-8?B?emZoM1htZlcvRjRIQzVRWEVxdGZMVis4SFhOM2k1UkVQQlZkNVp6QWNkc0E1?=
 =?utf-8?B?eHVtd3FKL1JQVU5DdW9UWUM5elBYUkpYRmdXanBJMmFaWVhhVU9TQVp2aWRj?=
 =?utf-8?B?VXJKZkNoTzU5enNiSkM0L09IWUN2V1hTc2lyL2NvTk5OMFdLclp4d1RBYUxi?=
 =?utf-8?B?NThjMDZsNnZpUmpONEpoYmFVSloxSWVlQnhvSWg2bHFyVGJ5eHpQcU5XRlBa?=
 =?utf-8?B?ZzFoS1ZPTmIvb0VINmFMSWN6R09COW9uWm92bkhna3Vtd2hjUE5GZ09LeE16?=
 =?utf-8?B?a244MTFvTFZ0QmpTTHFvMzJUcjVINkpCMkJETXZlZGVHQyttaytVOTFKZGNQ?=
 =?utf-8?B?WTlBSThoSnp5SmhiYlpoR05Ub2w1aE5VRmk2SzhqaG9Dc1M5dm52SnA2TDlj?=
 =?utf-8?Q?JZ6rU0SZ6AKcGIr+8eN7bat6u8uilJm6UVbnzwsSMhC1s?=
X-MS-Exchange-AntiSpam-MessageData-1: u/l2HS34OXfIEA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f5efd87-dea0-47f7-9cf9-08df4e2b05b7
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:19.8516 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SvSr8ERXPoxQzydrcceOoF1etGuIex0+2qHT59rCrWMA3FVEvxkYvtH1UGKcgBB0TJ8mDZ/N70KrUUuOAFGEJA==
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The static GPU configuration holds the short name of the GPU and the GPU
identifier (GID). Nova-drm reports both to user space, and the r570
static-info reply provides both.

The r000 GSP-RM sends both in its reply to GSP_INIT, and nova-core's
schema of that reply has no key for either.

Add the two keys to the schema. Move the lengths of the names and of the
identifier onto the static configuration type, so that the schema and
the type share them.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands.rs    | 11 ++++++++---
 drivers/gpu/nova-core/gsp/fw/commands.rs | 23 ++++++++++++-----------
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index 4aae94b7ca2e..390be8fdd0ba 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -14,10 +14,10 @@
 /// The static GPU configuration, which GSP-RM reports in reply to
 /// [`GetGspStaticInfo`](rpc::GetGspStaticInfo).
 pub struct GspStaticInfo {
-    gpu_name: [u8; 64],
-    gpu_short_name: [u8; 64],
+    gpu_name: [u8; Self::MAX_GPU_NAME_LEN],
+    gpu_short_name: [u8; Self::MAX_GPU_NAME_LEN],
     /// The 16-byte SHA-1 based GPU identifier (GID) reported by GSP-RM.
-    pub gpu_gid: [u8; 16],
+    pub gpu_gid: [u8; Self::GID_LEN],
     /// BAR1 Page Directory Entry base address.
     pub(crate) bar1_pde_base: u64,
     /// Usable FB (VRAM) regions for driver memory allocation.
@@ -37,6 +37,11 @@ pub enum GpuNameError {
 }
 
 impl GspStaticInfo {
+    /// Length of the buffers holding the GPU names, NUL terminator included.
+    pub(crate) const MAX_GPU_NAME_LEN: usize = 64;
+    /// Length of the GPU identifier.
+    pub(crate) const GID_LEN: usize = 16;
+
     /// Returns the name of the GPU as a string.
     ///
     /// Returns an error if the string given by the GSP does not contain a null terminator or
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index b4bdbddad79f..d6926709a368 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -18,6 +18,7 @@
 use crate::{
     gpu::Chipset,
     gsp::{
+        commands::GspStaticInfo,
         nvkv::{
             nvkv_decode,
             nvkv_encode,
@@ -176,12 +177,12 @@ unsafe impl FromBytes for PackedRegistryTable {}
 
 impl GspStaticConfigInfo {
     /// Returns a bytes array containing the (hopefully) zero-terminated name of this GPU.
-    pub(crate) fn gpu_name_str(&self) -> [u8; 64] {
+    pub(crate) fn gpu_name_str(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
         self.0.gpuNameString
     }
 
     /// Returns a bytes array containing the (hopefully) zero-terminated short name of this GPU.
-    pub(crate) fn gpu_short_name_str(&self) -> [u8; 64] {
+    pub(crate) fn gpu_short_name_str(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
         self.0.gpuShortNameString
     }
 
@@ -189,9 +190,9 @@ impl GspStaticConfigInfo {
     ///
     /// GSP-RM reports the GID in binary SHA-1 form, which occupies the first 16 bytes of the
     /// GID info payload.
-    pub(crate) fn gpu_gid(&self) -> [u8; 16] {
-        let mut gid = [0u8; 16];
-        gid.copy_from_slice(&self.0.gidInfo.data[..16]);
+    pub(crate) fn gpu_gid(&self) -> [u8; GspStaticInfo::GID_LEN] {
+        let mut gid = [0u8; GspStaticInfo::GID_LEN];
+        gid.copy_from_slice(&self.0.gidInfo.data[..GspStaticInfo::GID_LEN]);
         gid
     }
 
@@ -386,7 +387,9 @@ struct GspInitRequest {
     // https://github.com/rust-lang/rust/pull/154377
     #[allow(dead_code)]
     struct GspInitResponseSchema => GspInitResponse {
-        gpu_name: TruncatingArray<u8, { GspInitResponse::MAX_GPU_NAME_LEN }, 0x2000>,
+        gpu_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, 0x2000>,
+        gpu_short_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, 0x2001>,
+        gpu_gid: TruncatingArray<u8, { GspStaticInfo::GID_LEN }, 0x2002>,
         fb_regions: Accumulated<FbRegionSchema>,
         bar1_pde_base: Required<Key<u64, 0x1020>>,
         vmmu_segment_size: Key<u64, 0x1050>,
@@ -398,16 +401,14 @@ struct GspInitResponseSchema => GspInitResponse {
 // https://github.com/rust-lang/rust/pull/154377
 #[allow(dead_code)]
 struct GspInitResponse {
-    gpu_name: ArrayVec<u8, { Self::MAX_GPU_NAME_LEN }>,
+    gpu_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
+    gpu_short_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
+    gpu_gid: ArrayVec<u8, { GspStaticInfo::GID_LEN }>,
     fb_regions: KVVec<FbRegion>,
     bar1_pde_base: u64,
     vmmu_segment_size: u64,
 }
 
-impl GspInitResponse {
-    const MAX_GPU_NAME_LEN: usize = 64;
-}
-
 nvkv_decode! {
     /// Schema for one FB region of the `GSP_INIT` response.
     struct FbRegionSchema => FbRegion {

-- 
2.56.1

