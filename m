Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA5A606A684
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DtgvimhW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F09C010ED49;
	Thu, 10 Dec 2026 15:47:33 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013012.outbound.protection.outlook.com
 [40.93.196.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AAE610ED37
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:47:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hCDoQxZBN26MXF3O9w/bsKKkKxSY4/T9T7npxFS4bRff/2ENV0xhLsqdKgQ8LSsxW6F5v8h0PgfgwRz92MC8eX/newnauMVMhXwzx+MySN8+DcjOva2Ubwb8oF7BZfBNFpXN75KgChCII7tsdPwiELSaINM/09ZFS2b0aO403WPw5BbrMerbjEi4hWxEJkuULTiX/3vGrJT8zYTR0J7yw/7M9AV9Q4lUCTXgWcfrmduqyveANkfcSuLQUHPeqdx3k/r7rndrAWJt3UHVTHLVKWZJSM8+5oSuLeyl0W+cfU4PMAIKoWo6H1pdYaKfYbM5QOiooegEbm+VgYmXfUqtdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SpGnRKmRMz3f8q0VkHY/CwkhRaNgPF4kPbfV34yISjQ=;
 b=U4e3wWHqSGFyr9kzbHfMkoWSOcT3+u2OTZLJduTPbc+xLnyuEk24q/ySw4Rir74TcBNrYAfYTmTFvJBRXlyBX1Cr1zX0T3qKyEiW8xGKBA4P5DKdQCBtBzj7SydbX3sDH6/JIcgSstHCHTN0Bm+GbhFoZ7LRdqKC/eGMrNFAFxiVcjuFzK3dwlBIUJj477nyAkWUvoqVjnsUu0bbFn++YaGHdXIzDvo711YR48Oxz8J5nQ5KX+4CznAYoG2NWaCUL4IwQNGQwR2KDQnDnBiN0+Xv9WxveYg2ElpCcc9g7eGrwH+NIzrzsAmjeqt+ME3w+/ZcBO3Jn5yoijp0bQyjvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SpGnRKmRMz3f8q0VkHY/CwkhRaNgPF4kPbfV34yISjQ=;
 b=DtgvimhWTCfENE4ewt6OG79zIrTkBBxA5Q9bmed6/V981Pwd8WhqGsvLjCm7+V9Xx6AIFGeBPuiw/B9tUYsubH5YTRkzmBejJ4o/l9yVuVCygKDXoeJhgVnte1iKlZ0qsLLgq9s4elul7SkVC843jYCwa8hkRkwObxRdW1HSzE991SILWzbFUv7xvGQbJtWHRmRZc7tIzZlIPjzXQy21LMMnLL11ryLRCqLxDyI2BFrtyWEWaUqcMJIMAw7bI1sEkSpIu+cDSpVi95okFOwRXDWP60UcR5fpA52mOUvslli1ibE2GNKJPLjYBdqyrxTcHHGXcPLXw3JA2irJuQmliw==
Received: from BN9PR03CA0246.namprd03.prod.outlook.com (2603:10b6:408:ff::11)
 by CY5PR12MB6249.namprd12.prod.outlook.com (2603:10b6:930:23::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:47:02 +0000
Received: from BL4PEPF000003EF.namprd04.prod.outlook.com
 (2603:10b6:408:ff:cafe::6a) by BN9PR03CA0246.outlook.office365.com
 (2603:10b6:408:ff::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 15:47:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL4PEPF000003EF.mail.protection.outlook.com (10.167.249.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:47:01 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:46:32 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:46:31 -0800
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
Subject: [PATCH v6 4/7] rust: pci: add a conversion from pci_ers_result_t to
 ErsResult
Date: Thu, 10 Dec 2026 07:46:05 -0800
Message-ID: <20261210154611.2648364-5-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EF:EE_|CY5PR12MB6249:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e7be345-e2da-4540-81c1-08df56d4d50b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: ouKdVTpKAhPXA38xx+Qfu4ei5YtnRs7WR6CfI1gnuFNWEMFONex4FoC1tKwf51Xkzv6zfiZFPg33OazNwbgDF/QqlkMmzH0Q00eJa5Ck6gRXMgWEkooW7dsFsF2jXX4s2cvxooRTmGCD5onojs7gNLH5JHV+1fP6BIyNZx5DV8sC06gWZU1kzyEhmeVN8Jrlf09PhZQfXRXwFuNMuj7vHp/wdkRjtfFXHthAfAoeI7IK42hmv6X/kZ9qeHzydbVpjS6LLsMxE76zpqODYmtSXIJ9BZ3wdIxpF/onbr1EfAqc+jKHu+bhE0/7YqBWKVmiW6xKB6ewVY4Z0KLMI90MckBdKkFptgoUaNhQl7U5lWSjkqrh3szj6pKd9zU8zZhrKpsQ8LH25cdbyns6G7qzr2LQSuM8iSeWxNMhsKeKM/PYF3ggv1gwnhgnoxVA4dBpmRHyKggYrEI9t+4vtBh1FXnI2MhHYdxBxIXnYlFppQHxy91VDdGs/v9JLHZ5b8tX779D+MzPLMeol7ODfpZbshmxLVzK0DbaFoDbXbRkuReGPAbtBF5sqHI7Sa8EvUWOklBocVDsQ1ccOxXn8AHlnOe0uH1hipcRB5MDap7d/6TtVHRlFDkDz4DmWdsQfuw8tqbjO7I6uW0VDZKJTW52j4OH5aXSX14D7WurhCxs/kGppiTMNcZscO1gkqL7dO7j0Nh69PVa7/+6Xp8TDVcZtw==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bv5Izf0Wqc7z0q3rWhGSMB0tZJxTdsmh/NsuWwfXAvTyz1IJxOeRt/lVqfVvYTFr1yOB3DR17hWXJrpNneCjelYDqRvX/tK68ccGfGl26FesDVFEQtjhmJlZTm6+Ra/NGGLicQhCCPdk1NYnKXXXfpqTPrrDOxZfnRnQMp1JDB/DCCOFgvTuEsHrp+NUhBpgwTVopb9ccVn0a9ns5AEB9uo+CKJhXY+UR3MzFHzKk3VdGVvaA2V89DNlrQw6OLNM5FRvRwQvtK4L93ImDt8+cnquZnfhE5mkBaOWjD4a5J9pSnt6UlNYNaHZ9sHdaMcw1lRtJ9RIaJULF53XLWArDZ5yaLB4k9vot36NjWNVd/smLMfI88oZYfdeI4k+OzCVOI/EQ2k3WqXQ4L7z3m8NwzApdWL14cCiEU7RV/jrbLaY+R68hfGhij+XZWPKYWio
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:47:01.5840 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e7be345-e2da-4540-81c1-08df56d4d50b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003EF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6249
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

The error handler of the VFIO PCI core returns a pci_ers_result_t, which
the Rust VFIO PCI abstraction has to convert to an ErsResult when a
variant driver forwards its error_detected() callback to that handler.

Add ErsResult::from_raw(), which returns None for a value that ErsResult
does not represent.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/pci.rs | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 04a6d240afb2..b16185ee7288 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -429,6 +429,23 @@ pub enum ErsResult {
 }
 
 impl ErsResult {
+    /// Creates an [`ErsResult`] from a raw `pci_ers_result_t`.
+    ///
+    /// Returns [`None`] for a value that [`ErsResult`] does not represent.
+    ///
+    /// This should only be used from PCI and VFIO core code.
+    #[inline]
+    pub fn from_raw(result: bindings::pci_ers_result_t) -> Option<Self> {
+        match result {
+            bindings::pci_ers_result_PCI_ERS_RESULT_NONE => Some(Self::None),
+            bindings::pci_ers_result_PCI_ERS_RESULT_CAN_RECOVER => Some(Self::CanRecover),
+            bindings::pci_ers_result_PCI_ERS_RESULT_NEED_RESET => Some(Self::NeedReset),
+            bindings::pci_ers_result_PCI_ERS_RESULT_DISCONNECT => Some(Self::Disconnect),
+            bindings::pci_ers_result_PCI_ERS_RESULT_RECOVERED => Some(Self::Recovered),
+            _ => None,
+        }
+    }
+
     fn as_raw(self) -> bindings::pci_ers_result_t {
         match self {
             Self::None => bindings::pci_ers_result_PCI_ERS_RESULT_NONE,
-- 
2.43.7

