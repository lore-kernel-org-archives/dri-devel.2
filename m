Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B13606A6B4
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gN8f+zXd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 962E510ED10;
	Tue, 15 Dec 2026 01:25:40 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013057.outbound.protection.outlook.com
 [40.93.201.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A6B410ECD3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:25:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=in28gEktCmcOGYJV6NJXZ0W3x/1VTvEQhKMGwVlydzUwZdgEU39xnIDP9Ce0PZPzkwNRIq/TChV8x4paeJJRfG6riOvYq1LRRFVrmHjmOJLpNIjIMZk4jfKYETf8tyApATkWq0nJ+7MsaqWhtA1K/yPIHDXyB+6dsbhAWXTIANBOaPOVdBGiQcRX7rtgJyebwUGgBufHyCEFxs3bsRQ7VJoHjeopA8sT1dwn1k1TTWZpbkW8AM/0JGibeWAwHtzO8uQriyXcIDPtCAttmFwhbMmX5XbWYjXfNveXjXv8zy2I2ELK/DlXfXfOoyjAtvQEVHciI2GvQu9p+DD+7kczeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jrPLQYvtPXCPMU8z7bfBtGOtJ8tPzoUqIXOBQxFgOaI=;
 b=hEIK6ykUDI9HruR+PYLjhdrdOTm85Ja2bM12ozLm4nRPEIbCe+sA8Zkzo4R66sID/fW2pXdzDhqImca5RbIZHadoF0oC3JT1vd+genkU2KsjixoubAedhInBXqk4vJKQwweuwhuaDIPgPp6xzJj2vK9g0VVYyDy/6R0sSYzLnsWgjJU28MAx68VS2zgP0LkamoiknNmmKDy2VUUJKLA/Kv3zudGq11gdsD6bu1f3r0BDL9qSzO5tJvxVgEaYgwFrvdq4vjrrsF8PebS2O6T7bfKATODAY33braOEpEwxuWuqarUHchkNyMsArrRgflSkqouBMmIyul512tuGvBBy5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jrPLQYvtPXCPMU8z7bfBtGOtJ8tPzoUqIXOBQxFgOaI=;
 b=gN8f+zXdibd1F2T9UmAsvr0aXAl+cCJGqkDAsCRvpKOBSGmNHsaSYXWuFKmSR2+ulWDL9DH4NYAsOw6qLM3SP1pRP4i50GANFDGyu5bkn5NgF5elJ0Y19Ik9LP/h87O4tNvPm7G9gh5TQ0Szes/tdH/3av1IEnQn3J3N3B9vmcx6tvFfXEt0usdCK6cwjkJ6stUd0heIrwK+vpiIAvyv5JbWQ+BKcyRmGPBbpcWIyUvBMUWqGn/EUzYR0yAJZ5PJNTS0Nm95t/lJHHBnZi1ZzWFG4IhGtLomKAO4Sne10EmvyObFVOXNg0K2Ie8UDd/8U5aZZzVI/4d3OzwcSTdCkA==
Received: from CH0PR03CA0428.namprd03.prod.outlook.com (2603:10b6:610:10e::23)
 by PH0PR12MB7929.namprd12.prod.outlook.com (2603:10b6:510:284::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 01:25:27 +0000
Received: from CH3PEPF0002457C.namprd04.prod.outlook.com
 (2603:10b6:610:10e:cafe::29) by CH0PR03CA0428.outlook.office365.com
 (2603:10b6:610:10e::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 01:25:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF0002457C.mail.protection.outlook.com (10.167.252.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:09 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:07 -0800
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
Subject: [PATCH v7 5/8] rust: pci: add checks on the driver bound to a device
Date: Mon, 14 Dec 2026 17:24:40 -0800
Message-ID: <20261215012447.2730289-6-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261215012447.2730289-1-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457C:EE_|PH0PR12MB7929:EE_
X-MS-Office365-Filtering-Correlation-Id: e702df22-366d-44f8-3368-08df5a4a4cd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|7416014|376014|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: UwyKnS1HZV2IcfcmpEreP7hBG7VOM0biI85hkJEVyrmBbWEEfYUbCt/5GA71vnawzlS/pjEUBFvJBUULyC6CryNBdYfRR5iUZR0nniMDMite9on+G9KcTAdAG3lUfcTkQ9H22dLVoV8f+DoX+rCAKqqZeJyvwoxHuZpbw9tpenZE/lDwC3QNync/tRPAQmPLY1prFIB+4UxK9WDTsqwvOepM+YuC5rZECKpct3LEj2GX5/satpTu/gdavC1s7wtVMkRi33gKa9+Grv2+QDMfpFy2Qjg2cUd7rjzphM/lyb/1vVmV9G+e4AWY1nDUmEIruZ0EwYBkk+Uxi7RzqiMjUMhxz3nZM42DsRNIX9D33sk6PZ/SfKctIRix0/rg2mLXy2pzxpmEsrmrono4ofqV0JP5tOJXVb4tU1aN383ux7mpaUef/mkCjnTnGpLFBJzgfgXWYDByvMZvqgF9G2Rm4cXeQfFm+P+oZbZ4/JIdVCe3JPoov83JIa3yVzdFUSzQSk5sYYnyIPERhcS/aEU4a53NsQ0hSQlu4neR5wXQug2+Ptdup974xq5ZIpfIo/bGxlWLcfS/5DmaunmawPjFy2gmXQGfnAK/xAwvNzc7DC+FxHaunZ1LukWMu4xvabpVum1dNyU4F37ReYOLvlhNM3sTmQvpZHLeqneoq4MkXVtFi9rPE/oWH5b495GkyTUIXSta3x+0ZhGKlFKaTZu5Mw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: APF30dhOUP1gXFRYA7flKyMaWHrS1++dVIWaywOcPdd1YXJ8at9Kj9hWSth0zAPudwv0NKv0HYYlZWWzjYaqrYMZOuMfSHFU3YCUbq/fQEXDyHoDkSR0KkFJpfhANgtRq0c2aSlrgKOYQboBFMPA088ojeSbZxn8Q2sRzcOYQG10s6DajGBdl9H/CUj/nh/97w4ptPdGBPBKFQF1/BbjZ7+pRtGiLp2zB8vaLewrhUeT/KJ8TacueA+HIh9p9lsKJf2QleAIWDIrOj1+bR7z2vsAkhrg++nP08xnZofr2Bhkg7or/C6zkaZo3GWQuxdbtQWMLS5KYbBmh/wSlBgWIOqliqtJbrHs64SWs42MfR20NiWwmrRdxfzd+oofwe5hp6ib0YYCBVhLYy2FTCwhx71N/j0Y+5Td2xN9EMtdNFDz2OYaoo7meOIuD5YqCmGC
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:27.1794 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e702df22-366d-44f8-3368-08df5a4a4cd3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7929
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rust VFIO PCI abstraction has to refuse a device whose bound PCI
driver does not manage DMA ownership by itself, or provides an SR-IOV
configuration callback, which the abstraction does not support.

Add Device::driver_has_managed_dma() and
Device::driver_has_sriov_configure() for a bound PCI device.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Acked-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/pci.rs | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index b19579373b91d..706e8d8907477 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -830,6 +830,32 @@ pub fn domain_nr(&self) -> u32 {
         // handle.
         domain_nr as u32
     }
+
+    /// Returns whether the bound driver manages DMA ownership.
+    #[inline]
+    pub fn driver_has_managed_dma(&self) -> bool {
+        // SAFETY: The bound context keeps `dev.driver` valid and unchanged.
+        let driver = unsafe { (*self.as_ref().as_raw()).driver };
+
+        // SAFETY: The driver of a PCI device is embedded in a `struct pci_driver`.
+        let driver = unsafe { crate::container_of!(driver, bindings::pci_driver, driver) };
+
+        // SAFETY: `driver` is valid and `driver_managed_dma` is immutable while registered.
+        unsafe { (*driver).driver_managed_dma }
+    }
+
+    /// Returns whether the bound driver provides an SR-IOV configuration callback.
+    #[inline]
+    pub fn driver_has_sriov_configure(&self) -> bool {
+        // SAFETY: The bound context keeps `dev.driver` valid and unchanged.
+        let driver = unsafe { (*self.as_ref().as_raw()).driver };
+
+        // SAFETY: The driver of a PCI device is embedded in a `struct pci_driver`.
+        let driver = unsafe { crate::container_of!(driver, bindings::pci_driver, driver) };
+
+        // SAFETY: `driver` is valid and `sriov_configure` is immutable while registered.
+        unsafe { (*driver).sriov_configure }.is_some()
+    }
 }
 
 impl<'a> Device<device::Core<'a>> {
-- 
2.43.7

