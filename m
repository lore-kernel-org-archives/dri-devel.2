Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B76E606A326
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DiMKIXLb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F8BB10ECEC;
	Tue, 15 Dec 2026 01:25:51 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013005.outbound.protection.outlook.com
 [40.107.201.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA93110ECEC
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:25:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UkuyPbmpJz44D7xp6dhL1Rd4nzFpXa3JHWiP8cNqny50P4m+vSBwLBbXV5J0WkucF/UzSYc0/w5DN93dWIzVphnEHCzSVC9RC4jS3F4e9dZ+Mf/5w5/TKKAMPIhzIcVIy9z9V6f5AOwC4zKIniUtHWZ1NEVkQP8/es5QK41REjMP9WTc/nADmwnNbmfzFbQWsGWWlgaY9AAJsTmfJRp0sITpotmB5g7ELrbaIr+vb7Kgi0cBfVbLnnrKISPtm+AG8dwqp6DZWij/KiOaUkmsbpurrqqD2yJfz97ZOgmsx77fqANx09Di6pWblWX4x4xBVF9f1fjcJWRulI3PV2LVww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CWwL3wEX9Vf1A5ax9ciZF7TehCEhWWPUsOPSw9vvLjY=;
 b=A9O9/vASdNNFMaXe2xUOsjUz463fmdSP6WUtu5P80G5XdaOwuhKP8p+3jOJAyVpSpyv8P+ZD2M4hyusHFenEVAhoQ/rlNjgpsF3MfB+11K5tCExpaUDHTP11Tss09NoAlBBoWXBSKYplvy2Lcb8mNz35u6Ld0vfaSvOBjauEusjM3RGb9/zynkS8JjV8DGq37QRFZ6/SASts36mzFxltoRfzVABNoq+6BF4ZHuNw4f0ROaTZQYg3Ug2nDAcQI3Tul+QFs2o272H7qcQ0Ny/fHU9MhIQ6aF3HsdIwkXPFoHOZok9oor3d4fqUIJ86VVwVnu4T7HvHXwWhUOuyDygVoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CWwL3wEX9Vf1A5ax9ciZF7TehCEhWWPUsOPSw9vvLjY=;
 b=DiMKIXLb8DhwfpijpMfBPmvmYTEMJ4u8EN6iPzlN1QTRK3C6MvtYVtjfX3n0O+SjbYE0mGSEd9X4XPky5zKzgBJUvl9NByx1EFDq5O5pf3SYaTYgIIZAp3DnuyZAmOVUudkrZxBsh0Kn2iCFVx1HDbIyR1bh0oUNKorvNnxfx9KcTaqsPa741xZtLEXr1w204as/bg9QT+nvSq/ej9ZL52buXcA4u+56iKUZbHVjCDnqAs139Ppp2QmvXFWZnzLUFbAA361C1T/bQFD8UaxBgwdq7DWUZoPS9AqmimnMKYU/MxSQSFiLl9oOba4llTqWNzP3akB3N9A+LnCtTt0sHw==
Received: from CH0P223CA0030.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::6)
 by CY8PR12MB7099.namprd12.prod.outlook.com (2603:10b6:930:61::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 01:25:26 +0000
Received: from CH3PEPF00024581.namprd04.prod.outlook.com
 (2603:10b6:610:116:cafe::16) by CH0P223CA0030.outlook.office365.com
 (2603:10b6:610:116::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:25:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF00024581.mail.protection.outlook.com (10.167.252.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:06 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:04 -0800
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
Subject: [PATCH v7 3/8] rust: mm: add VmaRef::size() and VmaRef::pgoff()
Date: Mon, 14 Dec 2026 17:24:38 -0800
Message-ID: <20261215012447.2730289-4-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF00024581:EE_|CY8PR12MB7099:EE_
X-MS-Office365-Filtering-Correlation-Id: 57244d20-59cf-4c35-ac42-08df5a4a4c03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|82310400026|36860700016|7416014|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: DQ50RNDMQzWc2eQ4PpHYMNylFcFjnp3g9SL6HIFl5ufyhwBCBfhvCF6A/ADi/WVehuE9ySltAWDsn80yfmw+jyDjlIYEiu9dlgA/WBwZBtvZRzG0FScNpu93y8Gk5qEwuC8rIPto+ByryCw2/pvsyXcs552YstbNd6g/pabHrIhEaTkvkvxHRcpRAIFsm1a45KGFCDee3RuC58OI3vEcwN0pD0K52dAbeBLKYCNggI7JPOpcx6oow1/5499wSGANT20azbGwxF6iLTt2vr3NJb/Rmoua9tEFtO1cF3tdR10A/qQsMxd18iOo2csvCHJzn3XR/D8Z6FTPUBSawMKamyWPhJAuc4sxv2+vRxKOdbhHoU87LNUpl9OVysl8HyintRZVDVh4FOLuKiKAz8N5t8NGU7tK5quQMOwOY4cbZMvdPutWfMeL0qnI1lxdnwmZR+r9FhunZC3HCO+s0lTw8LdN7TQNEbzKHQxSeJr5jLabmzJYaYtWI2Qx6f9lDp0guuYoG5B+AGtdRE+FKBzWR+2PK6M7fm+SABqaEFzRqu3lXB5oAhaGkuduFwO/FHtXG8Y8THpNnGQvIfs9lCJab//lV4rpI3MqeRUNo96+G/mi7QOlVwz7L91EGOqPt7OMC0fxt6+h1/DcishANxB/nYHJkVxcVK17zkOxqUT+1oQ4bY/7UlRv+8V0AEennHzC4alL2Tr0Vl5n/8K0wtPu8w==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(82310400026)(36860700016)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: K8GNVSsZQSIHSjn97TaXFI63xl2tidpiLFo6C1TdDDJOSt6vLO+/OXSbudTkyF6ee42DHiFRsxtxVJ/0W+j+neDnRhQDh0FMnCl1EEIt5IDPtiHboHQK4gs6wFNocs7L3HZRJg+ZDuD0OLO96wJ+IXYN2HL3yz/TRLBLHB1PhLy1YjNtqv8XE7LK7D1dblTOJmcXyfjAtn1lA8zVMIz58o5kSyHObgTS8Hpz3pUks7qldub5S7DPpkYMmws+zOkzvWQx+MIGAjinyR5AAw+ZoJsRG6LdKQYNIv93718NhwgSyT/CTc4/O9rr5M0lvMZy9YcVO/tc8tVaBy6+VhXR3HGaRYyjb4nVuQNQHigdzM5fZ3QfDoMeJaXuCW24oiJLye4VWRHiBe0+/MNmisBh+5e/O75e9qxYAwulm4WspfOvAd9CIBuBchT9o6jM8a3g
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:25.8176 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57244d20-59cf-4c35-ac42-08df5a4a4c03
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF00024581.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7099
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

The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
lengths for mapping bounds checks. Keeping these queries on VmaRef
confines unsafe field access to the MM abstraction and avoids repeated
length calculations in callers.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Acked-by: Alice Ryhl <aliceryhl@google.com>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/mm/virt.rs | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index 63eb730b0b055..b0210869b757a 100644
--- a/rust/kernel/mm/virt.rs
+++ b/rust/kernel/mm/virt.rs
@@ -92,6 +92,20 @@ pub fn end(&self) -> usize {
         unsafe { (*self.as_ptr()).__bindgen_anon_1.__bindgen_anon_1.vm_end }
     }
 
+    /// Returns the size of the virtual memory area in bytes.
+    #[inline]
+    pub fn size(&self) -> usize {
+        self.end() - self.start()
+    }
+
+    /// Returns the VMA's page offset (`vm_pgoff`).
+    #[inline]
+    pub fn pgoff(&self) -> usize {
+        // SAFETY: By `VmaRef`'s invariants, the VMA is valid and the mmap/VMA read lock prevents
+        // concurrent modification.
+        unsafe { (*self.as_ptr()).vm_pgoff }
+    }
+
     /// Zap pages in the given page range.
     ///
     /// This clears page table mappings for the range at the leaf level, leaving all other page
-- 
2.43.7

