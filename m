Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E5E606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cHwOeaqV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D0B010E1DC;
	Thu, 10 Dec 2026 15:47:21 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011066.outbound.protection.outlook.com [52.101.57.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15BAC10ED44
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:47:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YSRG7Wa73kVjqcVNY73DaEj57d8bYQEWevNkFbwHKHnkxJMDuTsTDhMVC8fR2+FBkXPpektaddgRRkquynyd3E+X1Fx2Q5HVNL3+IC+t9HJ/Jra9wTZWEdHv6m/WqUfX3phuoH9ouviOfE6s9vL9E97XpoxiWYTLm+oHG2SqBww6pjl6RKYObNRHYaP6YcKxYMUK+RbPzqLkc+8p3QnLPPYYkiL/cz8g/aiqxhUczQBg0Kzq2uFMoHZ7krhZYtMYBY+Vhih/77XJaM28tVeNaITSnmL9I0lu6e1/Y8woSVM260Gm/8y11QKl+ZtmivGmwv+sxaP9/FjUEfHf76XOVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a8U0dS3h/Al+OeLDvR8bxU4Mr8CgNdUoOfg/je46Rgs=;
 b=jdYeS1/kxfFCHLK7UdC2V+SWzuPWMx4RQ2Rb5qk70YA5J/a3M8C0zvXFNi9vU2FTGOuVDTSjgYqP0VB2XkE8j7JLJ/q06nSrZSdbXNTQ7boiTykaJI6dr7vB1n7ny2jbeXyemRemzniIxdWBv3az1YrN3kjlfHVVje8Xw/NrwgmnEUWzTG7YLSGACNgh67bInHRYTk7XlnkGtfszKoUlhQZn2S7ZpXFTp10gXzKg7p1WZ6MZXeRo7GVbtaP9KZ4jlkQ+IWDCbcXcY57gNKt6SF98GRvFQ8VGw6b7/ZNfYsNmDxAEJB9AYu95I4eXpybJC3ihugWyeVIA78gyCAeXxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a8U0dS3h/Al+OeLDvR8bxU4Mr8CgNdUoOfg/je46Rgs=;
 b=cHwOeaqV4eGQDS1s/enWcny5idiFK96YSorSqBm7zz9koLihu+ULboIcKJgiovA82euxAAQQsvCQDrWYemjG+KF6zCftQM1+Ty2YZEAQmAOwNymHqKktGywn3DuwkHACMX5u1cdx62XaiVuyzcH3aEcXTnpNmpk7Wmox0QrTvYTUU+zXR+U1GFWTEgAgKjfWxYPrVWS5LBbZahIrfZ89p6JT/+c7IYIu07Ysq/U6bxPgOCxrktnPpFGjUb1CuOcVvcss2FcKcy/hj6Q2AeoM6YbKKafeMpx1OZ4RVKzduOZGf1emUPO4ax1D+HTlwPxJzA4a9Cf81u6kF3bP0Q5yYw==
Received: from PH8P221CA0014.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::32)
 by MW4PR12MB6976.namprd12.prod.outlook.com (2603:10b6:303:20a::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:47:00 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:2d8:cafe::6) by PH8P221CA0014.outlook.office365.com
 (2603:10b6:510:2d8::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:46:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001EF.mail.protection.outlook.com (10.167.242.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:46:58 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:46:34 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:46:32 -0800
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
Subject: [PATCH v6 5/7] rust: pci: add checks on the driver bound to a device
Date: Thu, 10 Dec 2026 07:46:06 -0800
Message-ID: <20261210154611.2648364-6-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261210154611.2648364-1-xinmengs@nvidia.com>
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|MW4PR12MB6976:EE_
X-MS-Office365-Filtering-Correlation-Id: b29aa964-d7d9-4afd-88fa-08df56d4d2e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|376014|82310400026|1800799024|36860700016|11063799006|6133799003|261021121427099003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: +u6vHyO8y2tK12PdAxMrR1l66hZY3iYEslzDkigA5pBL4qXc81erUntde3p3lwHfnFoeUECR9tV69K6qgpzb5JHqwBMqn9uM8gLRdvK+bbsadEcPZIIHGA7KjUf7Z1CXZx8Auw3l6xw651qri3TRP42z+jN4moRh/AnxTaKJGWGHNWh2Y7YZg/hq9e6CWRXsp54fUYnuNnS8EAwWR86Jx3oLqsF4T8bu7qG5QKmSfwp8O8AEv/m/TilBwwgpgVXT8/K6WEVv51mmITnB5rckL6GpO6MyHRX/iMsmuCq9FhOJzdXZ4Kyw66Pwvf5vlEEc2/YHMGRAtc97a23KjG2QqPHw3giWNidRBE79Bf5QR0MLPA7r60BSMcbHmB/1ZFINvMAQJZVhLbnAeYns3eME8RNdMr9UeUT9MtWDxdV2TOuquYJ60g5DITqWs74TzgXpWO2Ymbc9EcIpqrVSiHOdkULMPCptoG/FbZ/45rBewT6nO01doeIxzeC8GtTaOmp/+Cf6iPQwQAS/cnGZ0ciK/dSOZ1Hgh4C16k5vcSRwXPNGtzdYciMCQuJXrcMDlKFkXCEu1/D/umM8Z+eF+STTGhqNRPhdUcfSMScRG9PHp5wHvLmsUGFNdUG+vFm3u9cWy6U9Z4r3fIRTnUHgDsQqs9dXLZyg23F2YrKQlO+VLg5woq027xDarD9Vqn9DegmhrGuDMruAey67+yyzkwSWWQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(376014)(82310400026)(1800799024)(36860700016)(11063799006)(6133799003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: I5p/+cu20/fXxJ7XFhOaiDq0BbZaCe05MpDwTq7EJaHukaNwod1Jug96XOEumwl97X2tpfHSOImlk6MybZiElPp24Ddq1XBtZMAG2BtycJHJXFMfrEhSm5wryN0Ccpf8Bnqypgt6vjLxfScQ4k327lqPARFea1PTF0Yv4yGCEg6T9/3Ly7O3EKrPalbLZdKHflkRxXsmh8NmQpcDeyFquE0Qqq/L2E3nEcjoBd+5Do4NBDqRlwKAKcKhpwDbmB2eJcUTPq97DSYwqHvtXXZYG8aGIctPTV7u6I/TUmVR5OroXfJRg36Jl+wN38PUMaGU/OFwMPvbcxmi+eASeyxkJ2dsEuL1SE/OZZBLSO779gI5NiLt2cEWX4lKZObQjgCZ31jbm935bV0/6qRHOmqzoBJg0HXwXysUBtITDpXpgsYd9OZhuQN/t0FBYnHDff31
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:46:58.0832 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b29aa964-d7d9-4afd-88fa-08df56d4d2e3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6976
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

The Rust VFIO PCI abstraction has to refuse a device whose bound PCI
driver does not manage DMA ownership by itself, or provides an SR-IOV
configuration callback, which the abstraction does not support.

Add Device::driver_has_managed_dma() and
Device::driver_has_sriov_configure() for a bound PCI device.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/pci.rs | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index b16185ee7288..b66d06bf149c 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -800,6 +800,32 @@ pub fn domain_nr(&self) -> u32 {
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

