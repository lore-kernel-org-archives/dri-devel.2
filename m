Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DE4606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AzADIdKQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89E5A10F246;
	Fri, 18 Dec 2026 18:02:42 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012042.outbound.protection.outlook.com [40.107.209.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FF3610F241
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:02:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sdamlljiYG9svoOaJ2dB8PM6FPvxYC1WFiL9g9iPR3wKS2C4J01rVoy5/Uk1FPn15xATXz17pp7ASp0mDyfNW5DBmiFF7yDaRtIExxfj5ay20x49zlyuFqVG+s+2Pv1au+8aqfPYT2Th1dsDf4f5Cm3Yxs2ONsaFXnqXTKGr5kYjFSrm3SKl9lvE6qoY40QMkQ2vU18ghOH2975bS2H/xQhmPZR6CNZae8C4jrR4dL4J370cMCfnEYUNLNnSk9T8d6W7o6qC3ASs+k/rR8oun8CgNMg/XaJNTHSmiII6bLp4pLxseN1teriYqEeMVdJmBA/YlCpfTPck9uawT88Oqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R4nnezGBFNbiokhZkRVmE9CBTQ5fy2SprqT/szB9jl8=;
 b=ljoX+eICpictM+3RkbAqY2n9r7lcNhX+ROfCf+orcaWBI7aqWEMmUQnoE/VgzupW/EFF7htvNqpWyBa+/D8YogQSJXkZ6ZZBAxVVvbCK6AiiA+RPDgsaCSKU2kVkQSIfN2mz4TOvFE0HrwoXQ7NcDUCsYrTNiYAUJc3h/r8g9Ql2Lfk4x57Vcui3VgSUcZaUX4exfebsaVDfpXCC6t//UThXA3yjIeIQif7sGVHhISOyTf4oovh9oUrwAXut669gNFN5N4yVQHFErjQJShrGHL91tC/FMXt6bSruHdsgJjQc2cphpLWF3tYZb61PKkzScgC9CT8Tab/9Z/2e7Ma5PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R4nnezGBFNbiokhZkRVmE9CBTQ5fy2SprqT/szB9jl8=;
 b=AzADIdKQrqdmgG7C7mtLRR6FLACwRU9ER6IylFAHYQ0fEzB47NTxQkxdEgGK785wOT/72azegMGRNMuUHHgZ7yOPi460j0OGxvPOCCo5cwr8hd0n3tJrfaEPvRekLmGcB9XATF6go/7S2DXRdwoGUyfFn693h0P28oDRGnbR7BUUhVb2tJ+dAoKG9JfUpEpLSK7uym0h2riSauXyHrpl7YsT7fAjBFflqFc3K1ktnSUB8BRZ6VZodAAmTcKLe2hWOhkxvw+DwOqQxdSW2bwL+2Uh4JRNgKudYNidvYQxWbPwsxCwHp67Dh8BwUCb9e/uUhQJNWuV5ox/Y8U/HgMyww==
Received: from DS3P221CA0001.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:45e::6) by
 SA1PR12MB8143.namprd12.prod.outlook.com (2603:10b6:806:333::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:02:27 +0000
Received: from DS2PEPF00006E25.namprd05.prod.outlook.com
 (2603:10b6:8:45e:cafe::ad) by DS3P221CA0001.outlook.office365.com
 (2603:10b6:8:45e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:02:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00006E25.mail.protection.outlook.com (10.167.23.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:02:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 10:01:58 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:01:55 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
CC: Simon Song <xinmengs@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v6 1/4] rust: pci: add StandardBarIndex
Date: Fri, 18 Dec 2026 10:01:32 -0800
Message-ID: <20261218180138.3970518-2-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261218180138.3970518-1-xinmengs@nvidia.com>
References: <20261218180138.3970518-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E25:EE_|SA1PR12MB8143:EE_
X-MS-Office365-Filtering-Correlation-Id: befc8600-7c0d-4709-5597-08df5d3113bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|376014|7416014|23010399003|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7ZH4Kmd606wyyB/qCUiymFgkKYbblxkjDT3N47OHtzV6469RDVuDN6tfMijEAsO/ZP+LtSdriSkYFmSPpYCyflKhDVx3/V+weqiuyOELZ+DYvmRoCV0ieHbP90uEQESKLBw5HV30+MF2P/C2O+lqC5xdeOe2grflx41QWUidPgiW9W4fX4agC0tZsiyx6pv2ksM8rb+jyIuweN7zGae2dMBKjiXM1MTQHI0gG6C+gDxSof8tmpsDwS+IHaVBZt0CY2R9mXlPyXGFsD8MPlLwzHLVyORDf+jsDAdxsPvF9e+oZsLrFV9Mvatw0P6egr1EQ7rzzq3YeGs5dblOCNkX9xafhRQn5+GXVBjvOCuRrgM1Qc0FAXyhOxeXbWdTC27e8wJNMORPavTkxRA38Jn7quq538z95D741k3tuW5PnW0ne4NC07iSd/YkX4CuHaZ27DhngxbOCfZzQ/ILqVXNYgH0aEcf/U4M+W1s7jthQysPLXNajE7IlRnn50aqOR458bnQVGqU6Pbr5N1e+Pe5R3JUNRIjz47GpEZ9uo4qHegvayRgbHsMV3J4kOFQdVJZbDPDqDhNtDXsjiHgzghfh+PTSo5jokyTdlgqUD4G95a1r/Vnv4HzRjaBIFkOpCTwkm0NvXIyJGTP1uvAL0yDKLqWh1k6/9Utvb9jtVTNQS83rP0ftE1qtgyDDEBmlc/bHSpfwxKAS3WWE8z7olXxAQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(7416014)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VKbqtB+9KHbGzC/lf8WYpLPhQ6HbNQVmUygx6dIf0vI5YPB1NIqjF0MfFMPx+0+xcM3FKb7GdQ6o1HPI22qAnKootMUxgHunZYvoOfjUpVIeis3eo9+v7cD5e3/V2iW5/tYFVdRid0oB1C8DPW5yCEVpRLrPHZes4LYnjNFNk1E20qyNl8nJBKyUFvpbt4DLgoJgDLQReyl+gbBhhEZlH0kHGVkmSh2cOa9VZS/k6Ax8LkmwKZ/sELYc8G9YHLvAM3vMa7hXI215dvv7lfqEkea70Pq4lXq4n/60w3yvfw/wz3BfYWfKT3t5xqd+ooeAeaoA2FLVPm5JnwTtdKhm4C2yPQhyXdNYKYlDp/KyEEZmEwRt3GsPXW6X6tWnOj0IryYKB7kZj8S0s1ffx2do3tpOoXKpAcA250Ns2z+DJXO43cv5f3GCpLC+vmMHKi8Y
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:02:27.5006 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: befc8600-7c0d-4709-5597-08df5d3113bf
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E25.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8143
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

The Rust VFIO PCI abstraction needs a checked type for standard BAR
indices in its BAR length callback.

Add StandardBarIndex for indices below PCI_STD_NUM_BARS.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/pci.rs    |  3 ++-
 rust/kernel/pci/io.rs | 29 +++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 0938f03146b5..b086f1254c2b 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -59,7 +59,8 @@
     ConfigSpaceSize,
     DevresBar,
     Extended,
-    Normal, //
+    Normal,
+    StandardBarIndex, //
 };
 pub use self::iov::{
     SriovDisable,
diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
index 953e16735c6e..3acac112ae52 100644
--- a/rust/kernel/pci/io.rs
+++ b/rust/kernel/pci/io.rs
@@ -158,6 +158,35 @@ fn as_view(self) -> ConfigSpace<'a, T> {
     }
 }
 
+/// The index of one of the standard BARs of a PCI device.
+///
+/// # Invariants
+///
+/// The index is less than `PCI_STD_NUM_BARS`.
+#[derive(Clone, Copy, Debug, PartialEq, Eq)]
+pub struct StandardBarIndex(u32);
+
+impl StandardBarIndex {
+    /// Creates a standard BAR index.
+    ///
+    /// Returns [`EINVAL`] if `index` is at least `PCI_STD_NUM_BARS`.
+    #[inline]
+    pub const fn new(index: u32) -> Result<Self> {
+        if index >= bindings::PCI_STD_NUM_BARS {
+            return Err(EINVAL);
+        }
+
+        // INVARIANT: `index` was checked above.
+        Ok(Self(index))
+    }
+
+    /// Returns the index as an integer.
+    #[inline]
+    pub const fn into_u32(self) -> u32 {
+        self.0
+    }
+}
+
 /// A PCI BAR to perform I/O-Operations on.
 ///
 /// I/O backend assumes that the device is little-endian and will automatically
-- 
2.43.7

