Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA26606A68B
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BuwV59Du
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92FC710F5D9;
	Tue,  1 Dec 2026 08:16:19 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEC6610F5D9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:16:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=od79TMcBWfRGZg5vLc6cxNUh+Iiy1/tRWeWUJ+i2FgH0OMD/vjUGFUbivHjTFEePsaZxjTWZKBJl703Y9PfB0iMhhPhibFs1xZ+jc2koAtMvt1HHvnugYFjikspmDhkFjHUzQs4iuLdn5fNtBGXTKqbFgFzZ5mRa5IML8xvQoCFPj41Qewn2Mbgg0esCJaHlNBCcAuSMtPji5zD3Qr336YQ3oVd1OGfZvB379Xl0TszWrKv37/I7E1QoK9hvcwrQ+uK3KEjgA+ibLWGHj8tGoYcx8CVF2l/+ZioFyMtkJ97mgmXokJqB8vq8E+Cr/EiAbRwTWn0p/tSq5ctdbKGvyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BLmTiPuTE3tN+ZpJYkEwzMVWPMf6yQi6d36sN9m6AmI=;
 b=ehsR4ciHvDekSDa5ITemt2eVxHw8Xd1B2jblfCoGZ7+JM2tWJr/i26jRApyiOT8eGBspbEm3qfbCmcXCOxUbeWcXP5ybbqIwmS95BYKVGDyyaxgRCYkTI+Nb6BQYyC4jzhRStjDSQSOzdzVowcAHbaWERUt9SFeSikjzPA1X6zmj2YnqvzLWQbAVuusI/r84enam4QgT42MLLTImth5PFvlSozBFb57kbsXC0etFwThTzj+KcY2Bhf0QbtHUQMoc/xY8vWVWkke2ZWiIM1yDYGGI+ZZex2I4sHA/rrXbM18+5QCs17+gkR9Q0mChoTTOR3jrMHLrgYqa+yPmxswTBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BLmTiPuTE3tN+ZpJYkEwzMVWPMf6yQi6d36sN9m6AmI=;
 b=BuwV59DuKmZiiRpvgzOJLDPFOmH2TRsGWSipUcSG2b4iOaQPT85R89kAdja1iXvMs/dKz61nPcg3olysTj8sci1IxBW1q4zMuVNPiXdglnMTursgfVSW4EM6zCCXUdcPlOxdXDdBdDOhluc4Pg4oGOEN43aw80SU7aaWhGTvdI9uv6EaDwz5sssAZoumrw98H3HufK3AolvQSRUqQI+eANkrxG9vEBK5rcOM/Yo+MsO0OjomSydIXAsVCVqlOpeNY5JnkoYNpLnPSzB9i3eYudeP4miFHWbhk5Lt6DyyagK9m8fpUia/JrJ5GfnzX6UbNIrIT0CTSSuwLPemDm/yZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY3PR12MB9606.namprd12.prod.outlook.com (2603:10b6:930:102::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:16:02 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 08:16:02 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 17:15:49 +0900
Subject: [PATCH v4 3/6] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-r000-staging-v4-3-de45770a47a1@nvidia.com>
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
X-ClientProxiedBy: TYWPR01CA0004.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY3PR12MB9606:EE_
X-MS-Office365-Filtering-Correlation-Id: e0b2e958-7e60-42f8-90d8-08df4f835695
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 13Tc2+gnsJMPPnh6Aval1shchGQqrs8/5V2t3iEJrJ+6ZJv6s+wF74u8BMSKP/mPXDlngiojCzGTCU3vvxiuFM43A7AeXv9nguk9VqpRd5sL/t2Fn79wyxmx7ixMnZxFYdbN6kj1db6IoJt7npC+OIsfBhY1wc0qthc8ovyw5CsidFZnLUref/p+0z2w/fOkRXucnNAyeotPAGEU2YkzAa3KDRDXDmBrxpxlMu3j9v8PGManCXCI1vC/vib1CH9JJBpoxpaU6wV08GeS4O8q27SazTHov9WGBfB4NrHeDlirHnCDPayfJntoyc+MCRIN4qyyjYjIoCL9hjniwx+TkJ5HIHdVTnildHhe7NMaPgZEGGRrCk9B7QP0I/xW1WjvK+7b7dPI4PweqmE8M2cKkPN+e9FGYR0tmcMgfkyM0iubC/8oh4vKz/ILhd14T/Ej1oS67HlY7ZkDIx02jkBEjL+MVho8+YVhV+i6MZa1iOXkQOdt8R9gpNjmSX+jMID1z3QeuaoFJN720jK24om6QxTBVhm4QYq4JX27VadTQB+pSqtCkkeHlkDi5WB3lbSTk5kbZaB37lD/dwMxrKc0Q2jnZFlzTs29W2md2MglUNIttONJAc6SgIvy2+KVkV4BkTyHpBVIJlJpP/Qvai83nWoE/5uUxZJGXDvTqwrWijg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bXl6QzhZYXd6bzFhUXZKSUFsaGxTK2RqY1dXUUI4OU1OdVJHaUVHMkw5OUhn?=
 =?utf-8?B?MlhlR2JaZGlQcVA3TWYyckF1UzZXNURlTkpCNGZTcldLd2JhRHFzNy9pY0xD?=
 =?utf-8?B?S1I0MUQ2WmVPenJHc0NiVGUrcjhWdFNxc2tSMFZRM2R5aDRhNTJVdVdiMys5?=
 =?utf-8?B?QzdoSHA1VTM0S2lJd0RSMUVzYjlLUGtITWExYzBnQk5KQXJtYmtLaHE1QWVw?=
 =?utf-8?B?bjFoZ1Q2REtTUjVtS3c1cFM5NGF0MEoxaEV6WEgwRWxDaDdDNWJtcnRxd25v?=
 =?utf-8?B?QlRRUEpPa1M3WEdaQVVRRUZwTGtFMDFPK3dLSjEzY2lpVVBvSk5BZGc3bDRR?=
 =?utf-8?B?NG9tYXVIVWZzeGNvd2FwalpmRkNWS29CSXhUMGVBSEhxTkEwWnY4Y1Y0RFlF?=
 =?utf-8?B?NEpMbkVPbmpkRzVkVlhydGZJR0VqY1d4ZHRQOHRrZVZqU0dObTU4ZVpxMEZU?=
 =?utf-8?B?OVBRMHAyUHZFZGFzOFg1V09tbWRJNFRKL08wR1FVZGdaVWhYRS9CTHRFanJ2?=
 =?utf-8?B?M1pMNkgzbGkyR3N5dGhpTTdYbmJSbzhhUUFPd1c4SUVpK0JhYXNXaXhHSnJY?=
 =?utf-8?B?L3I5U3M2Uk56bkJpQmRwSTUrZmZudnZRbjRUSXdBSnNrYW56UTJkS2dOYndK?=
 =?utf-8?B?RUZpWDFYelVSOFNGMHBYdWl6NkxJaE9iMFRDL3N6bGorQU9HWmlTYW9ETURR?=
 =?utf-8?B?bkFQU25SM1Q2NmRqZHcra1F0SWRwK3hYVUVZMS9KbDl3R1FGbTZBV01OaTNz?=
 =?utf-8?B?bEJuT21TNklZYk03QUJHb0JtbnRxZm5hRXVsaVlKSnlkOElGQm5HdmdEMW1h?=
 =?utf-8?B?MmpjVjlqVW1nNzZVOFJwMmg5TURoa0c5eHFuOTlMakVPYklFZ2krWnhoczJw?=
 =?utf-8?B?NmFtbE5samZxY3h0TEJEaWhaZkM1VVNicVNUU2ErTUJJUzV3TUtuY1JoMWZ3?=
 =?utf-8?B?NUVyNEljM09Ndm00M1pLZFd2SGlTNnErSndhZjBKZ0lHeEx3cituOXZIWkM4?=
 =?utf-8?B?UjVmK1lkeU5uWDNEMG9XR2k2VS9FampwdVZ0TkNiSm4xSTdpMmhtVUFWeHRS?=
 =?utf-8?B?ODNqSlNzbWU3OTRSd3R2ZFNoQ0QrQXdKb2krV1BpMHdobHordWhzTnhzVks3?=
 =?utf-8?B?ZzdUVmEvVHVaVlBxdmEwc3Z6TlJ0MkVwcDNNcEZ2NmJyQUVkRGxUYVZ4Nmdp?=
 =?utf-8?B?NDBsdnhKTjlZNjFpd2padTU3WVliTkh3aUFOb21BQS9qWEwxSWpDUC9BY2pC?=
 =?utf-8?B?Y0R0ZS9RTC9ORnVPRzFpano1MlZ2Q21Yc1hLMHhpdSt1K3FnVjFMWm1oWS8w?=
 =?utf-8?B?bHNxaTd1VndIUHhrYmJ4TE5YenZxblR3Y2tNQitkckswVVJzZkFPWFVtcXJu?=
 =?utf-8?B?enhWWDFxOWE1eFRNdVVZTkhjTzhwUm9uaDQrdVE0YXk1U0U3S0wxUHM5Z04y?=
 =?utf-8?B?MEcwMFd0cUJVNFF4K0ljMWtidXlINVpob2hKbE1GSWs1VitoRXRNU1pPVjJa?=
 =?utf-8?B?TTJXbFo1eHordENtUmZUTUtRRk9DbVpENGFrbDd4cFI1M0FITU1uSW5kcHND?=
 =?utf-8?B?VVZhdG1oUzEvN1JkUGRIT251SmtXYkVHNGZ3dzQyeVFjSEcrL0hzeStodkpC?=
 =?utf-8?B?L1QvaitVUHNyWS81MUJIdFFVc05ObTMvbUt2Nk55VkJMaHlldGtjRnd4Y0Ur?=
 =?utf-8?B?SG94R1dRMnZLaDNBMEMrSVp6RG50bTJMc3kwc00yODNFcFNUNTRqZCt4Mm4y?=
 =?utf-8?B?RHUxSm5TL09sc2tqTjRqbERiZTNLNGNXVTFYdzlyaVpPdDZYR2VjcjYyVlhE?=
 =?utf-8?B?bm1kbW0xYVFJeUJSbjYxd3dWeGVxT1BhbGFPSmlscEZDNms1cTVMVEpubThN?=
 =?utf-8?B?ajFEMkJzcVU5RXVaZVdMQjdKTFdMckpZTFBUNUxGTWZCcHkxSkFiMy8vWVlx?=
 =?utf-8?B?ditOTTJDT1hkMW45VkxzQlJwd1Y5NnRpMURBUkZvWG5EUVJKUVdLNEhZRU9Q?=
 =?utf-8?B?VHA2WnhMcUJQazRJQmpkTndUL3dENk9kaGZvVm96TVhiWEFvcUhVaUE3VWds?=
 =?utf-8?B?WjI1a2pBZ1JEMnBaSEJ5cTRYbml0M1MyVTljbUxMR3ZHZnhKSUYyaGhSeTlL?=
 =?utf-8?B?ZFpnQ0wwYm11cGViNTNqOVZqcTBKYUFseFI5a01XT2FrWXEvcWVnbDVQMzJ6?=
 =?utf-8?B?dFZYTlNTK2E1VG1tS3hYZXFwWitBemF6d245YTVTQmJ5VkFQbVcvUzlOT2Rt?=
 =?utf-8?B?T0tNMjg2NldjbkF4ajF4Ty9wdDRwWi9nSk9oeXVYQVdOTEt0eWJQV1p1d3pu?=
 =?utf-8?B?OW55V1d0QzlHNjFxZExsR0w5UUFiL1l0K3Q0aXRvWmFjZ0hDQnEwa2lrRFJ0?=
 =?utf-8?Q?1YE9X16LNYfiUoXVeEvYxc1ec+E4IHzo2E+6s4PaC6bU3?=
X-MS-Exchange-AntiSpam-MessageData-1: F+GbQ6cOcNnItg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0b2e958-7e60-42f8-90d8-08df4f835695
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:16:02.3130 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yJduWGYG+FT3opIXGKn3uARVxevlubUh89ADCnI7KfHmnfDTmHh5MurR2wlZNW6MJSTaKwYMJfQ7F+t1pWg1xQ==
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

`Gsp::new()` names each log buffer in the init argument array itself,
which requires the buffers to be visible outside of their module.

Move that code into `LogBuffers::init_arguments()`, using a new
`LibosInitArgs` writer type to fill the arguments while transparently
keeping track of the current position.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs           | 57 +++++++++++++++++++++-------------
 drivers/gpu/nova-core/gsp/logbuffer.rs | 21 +++++++++++--
 2 files changed, 54 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index bf0028e52e3c..28bd76626cf6 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -98,6 +98,38 @@ fn init(view: CoherentView<'_, Self>, start: DmaAddress) -> Result<()> {
     }
 }
 
+/// Writer for the `LibosMemoryRegionInitArgument` array passed to the GSP bootloader.
+struct LibosInitArgs<'a> {
+    buf: CoherentBox<'a, [LibosMemoryRegionInitArgument]>,
+    len: usize,
+}
+
+impl<'a> LibosInitArgs<'a> {
+    /// Allocates a zeroed `LibosMemoryRegionInitArgument` array for `dev`.
+    fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
+        Ok(Self {
+            buf: CoherentBox::zeroed_slice(
+                dev,
+                GSP_PAGE_SIZE / size_of::<LibosMemoryRegionInitArgument>(),
+                GFP_KERNEL,
+            )?,
+            len: 0,
+        })
+    }
+
+    /// Appends an entry to the array.
+    fn push(&mut self, arg: impl Init<LibosMemoryRegionInitArgument>) -> Result {
+        self.buf.init_at(self.len, arg)?;
+        self.len += 1;
+        Ok(())
+    }
+
+    /// Consumes the writer and returns the underlying coherent DMA allocation.
+    fn finish(self) -> Coherent<'a, [LibosMemoryRegionInitArgument]> {
+        self.buf.into()
+    }
+}
+
 /// GSP runtime data.
 #[pin_data]
 pub(crate) struct Gsp<'gsp> {
@@ -131,27 +163,10 @@ pub(crate) fn new(
                 cmdq <- Cmdq::new(dev, bar),
                 rmargs: Coherent::init(dev, GFP_KERNEL, GspArgumentsPadded::new(&cmdq))?,
                 libos: {
-                    let mut libos = CoherentBox::zeroed_slice(
-                        dev,
-                        GSP_PAGE_SIZE / size_of::<LibosMemoryRegionInitArgument>(),
-                        GFP_KERNEL,
-                    )?;
-
-                    libos.init_at(
-                        0,
-                        LibosMemoryRegionInitArgument::new("LOGINIT", &log_buffers.loginit.0),
-                    )?;
-                    libos.init_at(
-                        1,
-                        LibosMemoryRegionInitArgument::new("LOGINTR", &log_buffers.logintr.0),
-                    )?;
-                    libos.init_at(
-                        2,
-                        LibosMemoryRegionInitArgument::new("LOGRM", &log_buffers.logrm.0),
-                    )?;
-                    libos.init_at(3, LibosMemoryRegionInitArgument::new("RMARGS", rmargs))?;
-
-                    libos.into()
+                    let mut libos = LibosInitArgs::new(dev)?;
+                    log_buffers.init_arguments(&mut libos)?;
+                    libos.push(LibosMemoryRegionInitArgument::new("RMARGS", rmargs))?;
+                    libos.finish()
                 },
                 logs <- log_buffers.into_debugfs_scope(),
             }))
diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index 5455d990ffb4..8ae80fa682a3 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -20,6 +20,8 @@
 
 use crate::{
     gsp::{
+        LibosInitArgs,
+        LibosMemoryRegionInitArgument,
         PteArray,
         GSP_PAGE_SIZE, //
     },
@@ -90,11 +92,11 @@ pub(super) struct LogBuffers<'a> {
     /// Device the buffers belong to.
     dev: &'a device::Device<device::Bound>,
     /// Init log buffer.
-    pub(super) loginit: LogBuffer<'a>,
+    loginit: LogBuffer<'a>,
     /// Interrupts log buffer.
-    pub(super) logintr: LogBuffer<'a>,
+    logintr: LogBuffer<'a>,
     /// RM log buffer.
-    pub(super) logrm: LogBuffer<'a>,
+    logrm: LogBuffer<'a>,
 }
 
 impl<'a> LogBuffers<'a> {
@@ -108,6 +110,19 @@ pub(super) fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
         })
     }
 
+    /// Appends the log buffers to `libos`, under the names that GSP-RM looks them up by.
+    pub(super) fn init_arguments(&self, libos: &mut LibosInitArgs<'_>) -> Result {
+        libos.push(LibosMemoryRegionInitArgument::new(
+            "LOGINIT",
+            &self.loginit.0,
+        ))?;
+        libos.push(LibosMemoryRegionInitArgument::new(
+            "LOGINTR",
+            &self.logintr.0,
+        ))?;
+        libos.push(LibosMemoryRegionInitArgument::new("LOGRM", &self.logrm.0))
+    }
+
     /// Exposes the buffers in debugfs, in a directory named after their device.
     pub(super) fn into_debugfs_scope(self) -> impl PinInit<debugfs::Scope<Self>> + 'a {
         let dev = self.dev;

-- 
2.56.1

