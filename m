Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08561606A330
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GeRNlJHP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6846910F561;
	Mon,  7 Dec 2026 18:05:31 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010059.outbound.protection.outlook.com [52.101.61.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47E0710F563
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:05:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FyX4jaLMa/nEw0F9fFhf+btgTDk9BBCUD3CRPyqZ49lOyXIrPS4R0ZtXpNqsyhVlnBnWfwIuycQsyD8UYRn75x/+wncPhkk907yNKsSoA8uSYKnbCzMH/rDCNiUclv3qrMmgwk7tQoNMws0NfM/9LefnUjKyfXCfhWoeiRBwL0ydBC18qPW+r6i7Xk/jddForofDMYguZ+OfLq+ZKJRpHzf02B18tQqoK5BShNA+lQUgKfOOsgboqgY+bODkgZzXCst/KbPwGVk06+AIwHRcOA9BtiFAyROfZd+ZHDm05hjHHoPn1C/1joLhl+jBAroUrkmLqqVZF47rk0jHo+GcQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r70NT4x2nOG4CoDs8IXe73gesSvEiRRE9S+evA3omjs=;
 b=ZgKJ8ndWpylGjLJs1KX/hKQ5hxg41JTSt8cfvkBTGewSQVrGpF3bQRvmq29JLbLqtbtb0btendewuee+yFhTbYU+NfUIfwf+jKSHtl/01ktN29BAKkf495iAY4PPxxRRq9r6zm7wUiFMxUsPa1tOEgJqCPWSZtaZGGshHCwCdZFXcxOxO2BchnDgJLTEBL+0pKS6i0RazE2N+gQ4gzWh2B+ZV9QIY6KY5GilIjk9t50LjS0qULE8QtnjeooMQWAvTr4atAvWRbLPx/sqQLhSrsXZ/LuJK/HffxSY+IYv3v/IvY0qx9hXM34MiytaQVmwIhn99PJFovEhWKHgA2hDxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r70NT4x2nOG4CoDs8IXe73gesSvEiRRE9S+evA3omjs=;
 b=GeRNlJHPel7AmhB62IVsh9XocaDc4L7LshVpN+/8K4Ew9HUdQIM9cNlGr3zxA8zYw7rwWR/pwPlT+Ccn3DLs0r4nlBBbLH0c0B1WbdZ8URIVE3nvxao9vYS0L2V6jNxapJ/IsWnTYeivppCMrL2BqK/QSSPgDm4GPr8R5ZtjcWOWg4Q/o3wIUYJZwWVmewTSqP9lcGb8AAynF+wm1bINoevnE76o8/Yi1aXlRd67/GvkP5Ir69/SbGH7CM5o5pFKt66UUfunc3qA6RRoYt60+lHs740/p6eXjNU+tpmcY3sxGWiLJGU/HcBMo/9WA9/Z4SPCfvK6BaKM2gT2jiV/NQ==
Received: from MW4PR04CA0339.namprd04.prod.outlook.com (2603:10b6:303:8a::14)
 by CH1PPF7A6EE32B1.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::616) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 18:04:00 +0000
Received: from SJ1PEPF000037B6.namprd05.prod.outlook.com
 (2603:10b6:303:8a:cafe::7f) by MW4PR04CA0339.outlook.office365.com
 (2603:10b6:303:8a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:03:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B6.mail.protection.outlook.com (10.167.244.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:03:59 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:03:25 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:03:11 -0800
From: Alok Kumar <alkumar@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
CC: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
 <apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
Subject: [PATCH v7 07/34] gpu: nova-core: vgpu: reserve the 48-VM WPR2 heap
Date: Mon, 7 Dec 2026 23:30:46 +0530
Message-ID: <1a6a038e50554d25c0550c7ed07fe17d720c841b.1796642647.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B6:EE_|CH1PPF7A6EE32B1:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ad3cd6a-22a4-476c-10e4-08df548c7814
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|260925022911599003|261102123227099003|260925021311599003|10067099003|56012099006|260925021911599003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: NEAp0mTW7JB2eAUtdKAp0ZjAuXM+JzMSYvFx9h9l/eJIH+33Dz/EJBdwmc2ELLjHMsAFX2brgN6VBRx2EGsM0uDV3U84hmNwT7Tzs4UFPMm0/MtKyCtpxfGB+dGljuKlN9bre9kOOorXSBuVXHz7fRROFeLKGbHK54r0gVV796vTeD0FaHqV7SxXPJr9EJUxg5mNwf6GekWywxcHtHlfe6qrk+35DrfH4D601rpV4no7G0A3bUm/fi2OW6zH5B5cRdiR28KwOv/UN4lnAARCp6I0WgOQZXHi1Geh7SRC8AA1iTqf8sMiSJLOZYxHauoq1ymwcCCUyQ430dPdJtQ0GRfqPLUUNN5KGo0a0Du8OWNv4RYOlCXMEp76L/O7LzV+artT9Zf13G3ptdSvtcs9ARJ0KdegQ68+ScJFyd74Ad/fhNz1tAexlqGSeOKoIscRmppCIfJWEhyaZAPYiJnfINoibuzkxFay21Sdhqgkr9DVHL8xeRwnzuA8h5aeGndQAah363Ux8tWL+CsOm8AQ0fSEpeuFAXwNHN8j3r23b9Pl6pyNA8683lTgqYwSr7D6AEeUNDnGfBAp367cE2Xhjl3EL79AtztDjzvPW5h5P9VKOWJV0T1chvBq5b8cbQ7YvNAk+qESrg+7rfcpmYDs6Vj8m9/GmGqy19vCHgpGVONDlNVmpZC52F6UZAjI51hk3LkF5UjWkXkGlETO1FslxQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(260925022911599003)(261102123227099003)(260925021311599003)(10067099003)(56012099006)(260925021911599003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CBa6ZAOD9/E7zcfAHdqAtDS+Hwlp61oHibMjbPvgNccxZlZ6ONvlvWe7lm/+Ncj7DfmoqJiir5UwU9rq5eVoZQw6nkhKiO3+CRQKiMUfhozUzKMiVoqZEqbo4/DNIMcB59pUbOKvpb+ToKZaZlCnh1FFecjtxXQKGMS4GjdzCD2Nm/2FW92rOifii07Z7TrTBzqdjR0a0fwvHYXRKuijLavTi+tqkPKgtVXl3yPRcCu/HSrOELETdyICekcEEDcgWHMSxg81jy0IF/9bCkKbdG2unfj07CLx44+FBR4P0wELYXgpvQiGFSBi2nFFpKgYMP5pnl5EBlSH7emnFsLEytvkyPSDehj/KCYvlNJnj12O3vDFPymOAaJiSohGvm37BEkCMsQQ1l+I3UiU4v+41aKoLRvNowUeDHN4ivIJ6z3Axfcm+mOKGZym0UPaWr8M
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:03:59.6333 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ad3cd6a-22a4-476c-10e4-08df548c7814
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF7A6EE32B1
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhi Wang <zhiw@nvidia.com>

GSP-RM needs the larger r000 vGPU WPR2 heap on devices that
advertise more than 32 VFs. The default heap is too small for the 48-VF
GB202 configuration and GSP-RM fails to start.

Select the firmware-defined 48-VM size from the detected VF count while
retaining the default size for configurations with 2 through 32 VFs.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs                      | 2 +-
 drivers/gpu/nova-core/gsp/fw.rs                  | 7 +++++--
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 1 +
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index fa7f285c44b8..5d3d2a67df54 100644
--- a/drivers/gpu/nova-core/fb.rs
+++ b/drivers/gpu/nova-core/fb.rs
@@ -302,7 +302,7 @@ fn wpr2_heap_params(ctx: &gsp::GspBootContext<'_, '_>, fb_size: u64) -> Result<(
         ),
         VgpuState::Enabled { total_vfs } => (
             u8::try_from(total_vfs.get()).map_err(|_| EINVAL)?,
-            gsp::LibosParams::vgpu_wpr_heap_size(),
+            gsp::LibosParams::vgpu_wpr_heap_size(total_vfs.get()),
         ),
     })
 }
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 39cbb740b8af..fa2600b0ebeb 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -145,8 +145,11 @@ pub(crate) fn from_chipset(chipset: Chipset) -> &'static LibosParams {
     }
 
     /// Returns the WPR heap size to reserve when vGPU is enabled.
-    pub(crate) fn vgpu_wpr_heap_size() -> u64 {
-        u64::from(bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT)
+    pub(crate) fn vgpu_wpr_heap_size(total_vfs: u16) -> u64 {
+        u64::from(match total_vfs {
+            2..=32 => bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT,
+            _ => r000_00::GSP_FW_HEAP_SIZE_VGPU_48VMS,
+        })
     }
 
     /// Returns the amount of memory (in bytes) to allocate for the WPR heap for a framebuffer size
diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index 454d0ea9360f..fa17d3e2edf6 100644
--- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
@@ -84,6 +84,7 @@ impl<T> ::core::cmp::Eq for __BindgenUnionField<T> {}
 pub const GSP_FW_HEAP_PARAM_SIZE_PER_GB: u32 = 98304;
 pub const GSP_FW_HEAP_PARAM_CLIENT_ALLOC_SIZE: u32 = 100663296;
 pub const GSP_FW_HEAP_SIZE_VGPU_DEFAULT: u32 = 609222656;
+pub const GSP_FW_HEAP_SIZE_VGPU_48VMS: u32 = 1436549120;
 pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS2_MIN_MB: u32 = 64;
 pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS2_MAX_MB: u32 = 256;
 pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS3_BAREMETAL_MIN_MB: u32 = 88;
