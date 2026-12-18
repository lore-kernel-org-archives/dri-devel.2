Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A762E606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ib9ZXAb4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6DF1113936;
	Fri, 18 Dec 2026 18:03:03 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012040.outbound.protection.outlook.com [52.101.53.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B02910F241
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:02:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z8U/5eJY6dGFeYIXE1A04upqXEWD1holYzF/ojrTFkTRfheaefQgLGLDrs/HsERycaH8bZJmR7+Oxh8zh+gUNryPibNyisCuAUud9RhEW09jAxRq6hm867Zw7v9IXaDWZBwscVsmRuzkrAlZ3vxTX6UI7/19UpH4IHb+4tus+w+GCX8LKq/jCps4/cYzDXkpKhpUEPraRBOrQaWzTjW1ScWheklr2FB0+CcyphGkCpoPBbCnEsRDvbiwzGIrREs19exYSV1Lb8F6gnzjy20YJM9anfaKLFbo1Ve4US+EOy57mwNTW13bUTXP3r1b3DNOYqVmc9yHmj9oA52ZqFaefw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pceUx7BnAaZacZ7tAqXiyblwYmUJZnU/Z7q4FomE7dE=;
 b=W3EDWmGtNEQG/w+RHdhL12QXenAvxEBDj2S+dFqAIKh5b5i4Nhoa6pIAcR6FDJJmtklrVSGmPJnwsTyG0w7G+o2mivDWc4j4mIXBhvqZTw88L93/5CfrtMBkMn+y/ST0VMnUR8UkHkuYc0OlVWhjM2GJFMmqxEzFVBmTZwc1c0C72c/BhtuiRhg9liauY4MuqmzejUM6w6WyTUDDdrazsG34nvnW9Kl/ZHAZxCP8b7P50vEf3FsA0PQDIbXjrTzUB/u4v5gRamlVlHSISjZAfQpi0MFc0l5Nh7RPG1gBExWlWvWXrP7avTC9C6CxzJcXjtyt7h1Fz+OhyHoE6J9PJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pceUx7BnAaZacZ7tAqXiyblwYmUJZnU/Z7q4FomE7dE=;
 b=Ib9ZXAb4JQXDpr46+YVvX8oZhIJGS0qVLj2ARTdPO1NpnnqzBVoR8OIyMQi50VX2qinXTq8vRffT+UtQw4pESfxqBJbx1ek/LiK+yAifQrFE9IaNRnfjV7HUEPs7igl4INRL96bkJ702oBvTYZl/TV0cU2pPBnD4lm3pEFCcLYryImjpa0ZFjVbbn8+6qMawwP7EI+IA+0+Xo7FWfCcL/8ax3jcFMrT/+D8cULCnMuskVaDe8nQAMLXAA4Wnrz01IC0Poy36qYLvgek3wNRFuFGH3NpyYWtr2MCKslM7SpvXXePRu+NI5cPGbvMDvChhcV1igJESmi2uzSXMUI6BsA==
Received: from MN2PR08CA0023.namprd08.prod.outlook.com (2603:10b6:208:239::28)
 by PH7PR12MB9173.namprd12.prod.outlook.com (2603:10b6:510:2ee::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 18:02:39 +0000
Received: from MN7PEPF0000014E.namprd04.prod.outlook.com
 (2603:10b6:208:239:cafe::3a) by MN2PR08CA0023.outlook.office365.com
 (2603:10b6:208:239::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:02:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MN7PEPF0000014E.mail.protection.outlook.com (10.167.254.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:02:38 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 10:02:04 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:02:02 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
CC: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v6 4/4] vfio/nova-vgpu: add the Rust VFIO variant driver
Date: Fri, 18 Dec 2026 10:01:35 -0800
Message-ID: <20261218180138.3970518-5-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014E:EE_|PH7PR12MB9173:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e5c4d54-d34d-479b-c31e-08df5d311a4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|7416014|56012099006|11063799006|6133799003|3023799007|261026130827099003|18002099003|22082099003|261028144727099003|261009223027099003|261021135927099003|261022115727099003|261026121527099003|261022075727099003|261026140227099003|261021123027099003|261022113327099003|261022105027099003|261021130227099003|261021121427099003|261102123227099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2vhdWoAaSZdCLy4pafir7lfyRTSVYeEXCufvE7rjg9Xp24cPkDoyR2ndTII8XQLJ/MVpGeqNYREw7K7xtF/lvjXMNXAOmQXfJt8WnvjauDGhnIbaqU6eJkhigMgsGVPXp9Y/5BtQeYLsq/zJDPy7Gug6vmJ0MN8K6qoUoeVB+/yP9uE3fIR2GDA3+R74noX0SzSf7OUJCWH8O2UBf4+bWa6Kpdwxvh5iF48mCjCQndkJhhrqX278FESe+u8YdqFYo482us0+NT5EhM3lICWRtrY8HVZ37roLYLiae8fStVu9nN0nZ3TVG32AnMaDxet98L2YY3XVcUreMeAyRZyQNxYIbZ6vOsOBd06lzOfO7R11jBlveoCWKhbiUFA3PAR6piRwNSJb7BJnsKy+L0IQzIHf1zPmfa4QLi81kvkDvxcaiRA0es1Pe1tTFBKMnsTFZDkpiG0sK30XZlQjINplrMtZo5BDBiR0FWD8RsI2qP6QhxbWZPWlNaERkptRB3FIJhEbq6+u1qKmHvk4K8io4errORTcesI+iV7BkUUHE+1Lb+fCe7wA70xqIZDW+TQ6KUm6MWTx4fLmDK7tvZxKI4K+ltslhlebInsmBnTipwM6/qel3RTa9jK4qg53zRBWl+WNAnthHthGK7kFx749/I+oDnUAZE2ev3WnIPn3mdLHNuJM0EESwJ/5dU1b711NJDklVguLUlI2ACe2r3JnuQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(56012099006)(11063799006)(6133799003)(3023799007)(261026130827099003)(18002099003)(22082099003)(261028144727099003)(261009223027099003)(261021135927099003)(261022115727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261021123027099003)(261022113327099003)(261022105027099003)(261021130227099003)(261021121427099003)(261102123227099003)(261102130727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9bG0OjmXYuGHIghfyR1ePrdTJM5M2TapD3GmmfcdShv+rezM9nBosY3O40K7yFgNl4ZQHIbrbjD6fwJ14q1cqj8zPcrnuEJIw6YGUp5CVED1BaXSqutaQIYH3I8KV25SaZ1WSZ5ttIChY0IUUEk07k+nYoEy315/5Brr48Eiw5+Np4hig6Y/vVjIcoyrTcDY8tiCyLFtUNPm8T+bGiOy6jRjwTOtT17Iz+u9I0v3Gd9oVt/CuJCHn2Vfbb5ksv+QFvYgRMnry9jraftJdTCrX4/t9kS8cuRXv395k3B56em/dhqDZzjlGGq0sqi+5YAzNOUam7olViQxef583NhfcyqXbxAXrxRXRZ3fp+j42Y1m3jCZlAULmvB08f9QApsfr5lExQ3ZXI+OPWxi0yK8cKugbPONCGaKWAeIjuIJiR7bzDifVRBjxGxiV898p1ec
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:02:38.4710 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e5c4d54-d34d-479b-c31e-08df5d311a4f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF0000014E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9173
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

From: Danilo Krummrich <dakr@kernel.org>

NVIDIA vGPU VFs need nova-core to manage their instances when assigned
to userspace through VFIO.

Add a Rust VFIO PCI variant driver that uses the typed SR-IOV PF APIs
to create an instance on first open and close it on last close. Expose
the assigned device and subsystem IDs, and reset the active vGPU
instance on PCI reset.

Report the size of the framebuffer BAR (BAR1) of the assigned vGPU type
to the VFIO PCI core, because that size can be smaller than the BAR of
the VF.

Match the supported NVIDIA devices through VFIO override-only entries.
Devices without an available Nova vGPU interface use ordinary PCI
passthrough.

Register the VFIO device from probe and keep the Registration in the
PCI driver data, so that unbind unregisters it. Extend the GPU build
rules to make nova-core crate metadata available to the VFIO driver and
export the Rust symbols it references.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 drivers/gpu/Makefile                |  15 +-
 drivers/vfio/pci/Kconfig            |   2 +
 drivers/vfio/pci/Makefile           |   2 +
 drivers/vfio/pci/nova-vgpu/Kconfig  |  20 ++
 drivers/vfio/pci/nova-vgpu/Makefile |   3 +
 drivers/vfio/pci/nova-vgpu/main.rs  | 423 ++++++++++++++++++++++++++++
 6 files changed, 462 insertions(+), 3 deletions(-)
 create mode 100644 drivers/vfio/pci/nova-vgpu/Kconfig
 create mode 100644 drivers/vfio/pci/nova-vgpu/Makefile
 create mode 100644 drivers/vfio/pci/nova-vgpu/main.rs

diff --git a/drivers/gpu/Makefile b/drivers/gpu/Makefile
index e372fc02139f..61721aae9777 100644
--- a/drivers/gpu/Makefile
+++ b/drivers/gpu/Makefile
@@ -19,8 +19,9 @@ nova-core-y := nova-core/nova_core.o nova-core/nova_core_exports.o
 obj-$(CONFIG_DRM_NOVA) += nova-drm.o
 nova-drm-y := drm/nova/nova.o
 
-# Export Rust symbols from nova-core only if nova-drm actually references them.
-nova-core-export-deps := $(if $(CONFIG_DRM_NOVA),$(obj)/drm/nova/nova.o)
+# Export Rust symbols from nova-core only if dependent modules reference them.
+nova-core-export-deps := $(if $(CONFIG_DRM_NOVA),$(obj)/drm/nova/nova.o) \
+	$(if $(CONFIG_NOVA_VGPU_VFIO_PCI),$(obj)/../vfio/pci/nova-vgpu/main.o)
 
 rust_needed_exports = \
 	{ $(if $(strip $(2)),$(NM) -u $(2);,) echo "__DEFINED_RUST_SYMBOLS__"; \
@@ -57,10 +58,18 @@ $(obj)/nova-core/nova_core_exports.o: private cmd_gensymtypes_c = \
 		$(obj)/nova-core/nova_core.o
 endif
 
-# Output nova-core's crate metadata for use by nova-drm at compile time.
+# Output nova-core's crate metadata for its Rust consumers at compile time.
 RUSTFLAGS_nova-core/nova_core.o += \
 	--emit=metadata=$(objtree)/$(obj)/nova-core/libnova_core.rmeta
 
 # Allow nova-drm to import nova-core's types.
 $(obj)/drm/nova/nova.o: $(obj)/nova-core/nova_core.o
 RUSTFLAGS_drm/nova/nova.o := -L $(objtree)/$(obj)/nova-core --extern nova_core
+
+# Build the NVIDIA VFIO driver here so metadata and generated exports share
+# the same dependency graph as nova-drm.
+obj-$(CONFIG_NOVA_VGPU_VFIO_PCI) += nova-vgpu-vfio-pci.o
+nova-vgpu-vfio-pci-y := ../vfio/pci/nova-vgpu/main.o
+
+$(obj)/../vfio/pci/nova-vgpu/main.o: $(obj)/nova-core/nova_core.o
+RUSTFLAGS_../vfio/pci/nova-vgpu/main.o := -L $(objtree)/$(obj)/nova-core --extern nova_core
diff --git a/drivers/vfio/pci/Kconfig b/drivers/vfio/pci/Kconfig
index e108804524e3..bc0a1974c56d 100644
--- a/drivers/vfio/pci/Kconfig
+++ b/drivers/vfio/pci/Kconfig
@@ -84,4 +84,6 @@ source "drivers/vfio/pci/qat/Kconfig"
 
 source "drivers/vfio/pci/xe/Kconfig"
 
+source "drivers/vfio/pci/nova-vgpu/Kconfig"
+
 endmenu
diff --git a/drivers/vfio/pci/Makefile b/drivers/vfio/pci/Makefile
index 6138f1bf241d..1d9fb11eb3c2 100644
--- a/drivers/vfio/pci/Makefile
+++ b/drivers/vfio/pci/Makefile
@@ -24,3 +24,5 @@ obj-$(CONFIG_NVGRACE_GPU_VFIO_PCI) += nvgrace-gpu/
 obj-$(CONFIG_QAT_VFIO_PCI) += qat/
 
 obj-$(CONFIG_XE_VFIO_PCI) += xe/
+
+# nova-vgpu is built from drivers/gpu/Makefile for nova-core crate linkage.
diff --git a/drivers/vfio/pci/nova-vgpu/Kconfig b/drivers/vfio/pci/nova-vgpu/Kconfig
new file mode 100644
index 000000000000..29710288b8de
--- /dev/null
+++ b/drivers/vfio/pci/nova-vgpu/Kconfig
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config NOVA_VGPU_VFIO_PCI
+	tristate "VFIO support for the NVIDIA vGPU"
+	depends on NOVA_CORE && PCI_IOV && RUST
+	depends on RUST_VFIO_PCI_ABSTRACTIONS
+	help
+	  This option enables VFIO (Virtual Function I/O) support for
+	  NVIDIA virtual GPUs (vGPU). It allows the assignment of a virtual
+	  GPU instance to userspace applications via VFIO, typically used
+	  with hypervisors such as KVM and device emulators like QEMU.
+
+	  Devices without an available Nova vGPU interface use ordinary PCI
+	  passthrough. Both paths use the VFIO PCI core defaults; vfio-pci
+	  module options do not apply.
+
+	  The NVIDIA vGPU allows a physical GPU to be partitioned into
+	  multiple virtual GPUs, each of which can be passed to a virtual
+	  machine as a PCI device using the standard VFIO infrastructure.
+
+	  If you don't know what to do here, say N.
diff --git a/drivers/vfio/pci/nova-vgpu/Makefile b/drivers/vfio/pci/nova-vgpu/Makefile
new file mode 100644
index 000000000000..650d70d7a351
--- /dev/null
+++ b/drivers/vfio/pci/nova-vgpu/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+# nova-vgpu is built from drivers/gpu/Makefile for nova-core crate linkage.
+# main.o (rust-analyzer marker - DO NOT REMOVE).
diff --git a/drivers/vfio/pci/nova-vgpu/main.rs b/drivers/vfio/pci/nova-vgpu/main.rs
new file mode 100644
index 000000000000..a2b7ac8b6dfb
--- /dev/null
+++ b/drivers/vfio/pci/nova-vgpu/main.rs
@@ -0,0 +1,423 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! NVIDIA vGPU VFIO variant driver.
+//!
+//! Nova VFs own an instance between the first VFIO open and last close. Other
+//! matching devices use ordinary PCI passthrough.
+
+#![crate_name = "nova_vgpu"]
+
+use kernel::{
+    bindings,
+    device::{
+        Bound,
+        Core, //
+    },
+    io::{
+        resource::Flags,
+        ResourceSize, //
+    },
+    page::PAGE_SIZE,
+    pci,
+    prelude::*,
+    sync::{
+        CondVar,
+        Mutex,
+        MutexGuard, //
+    },
+    uaccess::{
+        UserSlice,
+        UserSliceWriter, //
+    },
+    vfio::{
+        self,
+        pci::{
+            GetRegionInfo,
+            Ioctl,
+            Mapping,
+            Mmap,
+            Open,
+            Position,
+            Read,
+            RegionInfo,
+            Write, //
+        }, //
+    }, //
+};
+use nova_core::{
+    NovaCoreVfApi,
+    NovaCoreVfApiHandle,
+    VgpuInstance, //
+};
+
+struct NovaVgpuOps;
+
+struct VgpuRegistration<'a> {
+    api: NovaCoreVfApiHandle<'a>,
+    gfid: u32,
+}
+
+#[derive(Default)]
+struct InstanceState {
+    active: bool,
+    resetting: bool,
+}
+
+#[pin_data]
+struct NovaVgpuRegData<'a> {
+    pdev: &'a pci::Device<Bound>,
+    vgpu: Option<VgpuRegistration<'a>>,
+    fb_bar: Option<pci::StandardBarIndex>,
+    #[pin]
+    state: Mutex<InstanceState>,
+    #[pin]
+    reset_done: CondVar,
+}
+
+impl NovaVgpuRegData<'_> {
+    fn lock_instance(&self) -> MutexGuard<'_, InstanceState> {
+        let mut state = self.state.lock();
+        while state.resetting {
+            self.reset_done.wait(&mut state);
+        }
+        state
+    }
+}
+
+struct NovaVgpuOpenData<'a, 'res> {
+    registration: &'a NovaVgpuRegData<'res>,
+    instance: Option<VgpuInstance<'res>>,
+    /// The size of the framebuffer BAR of the vGPU instance, see `bar_len()`.
+    fb_bar_len: Option<ResourceSize>,
+}
+
+impl<'a, 'res> NovaVgpuOpenData<'a, 'res> {
+    fn new(
+        dev: &vfio::pci::Device<NovaVgpuOps, Open>,
+        rd: &'a NovaVgpuRegData<'res>,
+    ) -> Result<Self> {
+        let mut state = rd.lock_instance();
+        let mut fb_bar_len = None;
+        let instance = match &rd.vgpu {
+            Some(vgpu) => {
+                // The firmware DBDF format has a 16-bit PCI segment field.
+                let segment = u16::try_from(rd.pdev.domain_nr()).map_err(|_| EOVERFLOW)?;
+                let dbdf = (u32::from(segment) << 16) | u32::from(rd.pdev.dev_id().into_raw());
+                let vm_pid = kernel::current!().tgid().try_into()?;
+                let instance = vgpu.api.open(vgpu.gfid, dbdf, vm_pid)?;
+                let info = instance.type_info();
+                // The guest sees the device ID and subsystem ID of the vGPU type, which need not
+                // match those of the host VF. The subsystem ID is replaced in read().
+                dev.set_device_id(info.pci_dev_id as u16);
+                // Check the vGPU framebuffer BAR size here because the VFIO PCI core only caps it.
+                if let Some(fb_bar) = rd.fb_bar {
+                    let physical = rd.pdev.resource_len(fb_bar.into_u32())?;
+                    let size = info.bar1_length.checked_mul(1 << 20).ok_or(EOVERFLOW)?;
+                    if size != 0 && (!size.is_power_of_two() || size < PAGE_SIZE as u64) {
+                        return Err(EINVAL);
+                    }
+                    fb_bar_len = Some(ResourceSize::from_raw(size.min(physical)));
+                }
+                state.active = true;
+                Some(instance)
+            }
+            None => None,
+        };
+        Ok(Self {
+            registration: rd,
+            instance,
+            fb_bar_len,
+        })
+    }
+}
+
+/// Overrides fields of a completed region read in the user buffer.
+///
+/// The fields must not overlap and have to be passed in ascending offset order, as the buffer
+/// is only walked forward.
+struct ReadOverride {
+    writer: UserSliceWriter,
+    /// Region offset of the writer's current position.
+    offset: u64,
+}
+
+impl ReadOverride {
+    /// `writer` starts at region offset `offset`, where a read returned `count` bytes.
+    fn new(mut writer: UserSliceWriter, offset: u64, count: usize) -> Self {
+        writer.truncate(count);
+        Self { writer, offset }
+    }
+
+    /// Replaces the bytes of the read that overlap `data`, located at `data_offset` in the
+    /// region.
+    fn apply(&mut self, data_offset: u64, data: &[u8]) -> Result {
+        let read_end = self
+            .offset
+            .checked_add(self.writer.len() as u64)
+            .ok_or(EOVERFLOW)?;
+        let data_end = data_offset
+            .checked_add(data.len() as u64)
+            .ok_or(EOVERFLOW)?;
+        let start = self.offset.max(data_offset);
+        let end = read_end.min(data_end);
+        if start >= end {
+            return Ok(());
+        }
+
+        // These differences are bounded by the writer's length and `data.len()`.
+        self.writer.skip((start - self.offset) as usize)?;
+        self.writer
+            .write_slice(&data[(start - data_offset) as usize..(end - data_offset) as usize])?;
+        self.offset = end;
+        Ok(())
+    }
+}
+
+impl Drop for NovaVgpuOpenData<'_, '_> {
+    fn drop(&mut self) {
+        let mut state = self.registration.lock_instance();
+        state.active = false;
+        drop(self.instance.take());
+    }
+}
+
+impl vfio::Operations for NovaVgpuOps {
+    type RegistrationData<'res> = NovaVgpuRegData<'res>;
+    type OpenData<'reg, 'res: 'reg> = NovaVgpuOpenData<'reg, 'res>;
+}
+
+#[vtable]
+impl vfio::pci::Operations for NovaVgpuOps {
+    const NAME: &'static CStr = c"nova-vgpu-vfio-pci";
+
+    fn open_device<'a, 'res: 'a>(
+        dev: &vfio::pci::Device<Self, Open>,
+        rd: &'a NovaVgpuRegData<'res>,
+    ) -> impl PinInit<Self::OpenData<'a, 'res>, Error> + 'a {
+        NovaVgpuOpenData::new(dev, rd)
+    }
+
+    fn ioctl<'res>(
+        dev: &vfio::pci::Device<Self, Ioctl>,
+        _rd: &NovaVgpuRegData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        cmd: u32,
+        arg: usize,
+    ) -> Result<isize> {
+        dev.core_ioctl(cmd, arg)
+    }
+
+    fn read<'res>(
+        dev: &vfio::pci::Device<Self, Read>,
+        _rd: &NovaVgpuRegData<'res>,
+        open_data: Pin<&Self::OpenData<'_, 'res>>,
+        buf: UserSlice,
+        position: &mut Position<'_>,
+    ) -> Result<isize> {
+        let writer = buf.writer();
+        if let Some(instance) = &open_data.instance {
+            if position.region_index() == vfio::pci::CONFIG_REGION_INDEX {
+                let offset = position.region_offset();
+                return position.with_temporary(|next| {
+                    let count = dev.core_read(&writer, next)?;
+                    let mut overrides = ReadOverride::new(writer, offset, count.try_into()?);
+                    // A VF has no device ID of its own, so the core keeps it in vconfig, where
+                    // it is set once at open. The core reads the subsystem ID from the hardware,
+                    // as a firmware update can change it there, so replace it on every read.
+                    overrides.apply(
+                        u64::from(bindings::PCI_SUBSYSTEM_ID),
+                        &(instance.type_info().pci_subsys_id as u16).to_le_bytes(),
+                    )?;
+                    Ok(count)
+                });
+            }
+        }
+        dev.core_read(&writer, position)
+    }
+
+    fn write<'res>(
+        dev: &vfio::pci::Device<Self, Write>,
+        _rd: &NovaVgpuRegData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        buf: UserSlice,
+        position: &mut Position<'_>,
+    ) -> Result<isize> {
+        dev.core_write(&buf.reader(), position)
+    }
+
+    fn mmap<'res>(
+        dev: &vfio::pci::Device<Self, Mmap>,
+        _rd: &NovaVgpuRegData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        mapping: &mut Mapping<'_>,
+    ) -> Result {
+        dev.core_mmap(mapping)
+    }
+
+    fn get_region_info<'res>(
+        dev: &vfio::pci::Device<Self, GetRegionInfo>,
+        _rd: &NovaVgpuRegData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        info: &mut RegionInfo,
+        caps: &mut vfio::InfoCap,
+    ) -> Result {
+        dev.core_get_region_info(info, caps)
+    }
+
+    // Keeps dma-buf export available. The VFIO PCI core applies the size of the BAR.
+    fn dmabuf_len<'res>(
+        _rd: &NovaVgpuRegData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _region_index: u32,
+    ) -> Result<Option<u64>> {
+        Ok(None)
+    }
+
+    fn bar_len<'res>(
+        rd: &NovaVgpuRegData<'res>,
+        open_data: Pin<&Self::OpenData<'_, 'res>>,
+        bar: pci::StandardBarIndex,
+    ) -> Option<ResourceSize> {
+        if rd.fb_bar == Some(bar) {
+            open_data.fb_bar_len
+        } else {
+            None
+        }
+    }
+
+    fn reset_prepare(rd: &NovaVgpuRegData<'_>) {
+        // PCI holds the device lock, and VFIO may hold its memory lock. Open and
+        // close release this mutex before entering the VFIO core.
+        let mut state = rd.state.lock();
+        state.resetting = true;
+        // A VF FLR is reported to the GSP firmware, but does not release all
+        // guest resources or scrub the framebuffer. That work can exceed the
+        // FLR time budget and delay other vGPUs if done in the FLR handler.
+        // Request it first through nova-core, which owns the PF's firmware
+        // interface, to quiesce the vGPU before its VF is reset.
+        //
+        // While the VF is bound to this driver, PCI's prepare callback also
+        // covers host sysfs function resets, in addition to VFIO ioctl and
+        // config-space resets.
+        // An error is logged but cannot veto the PCI reset attempt.
+        if state.active {
+            if let Some(vgpu) = &rd.vgpu {
+                if let Err(error) = vgpu.api.reset(vgpu.gfid) {
+                    dev_err!(rd.pdev, "vGPU reset failed: {:?}\n", error);
+                }
+            }
+        }
+    }
+
+    fn reset_done(rd: &NovaVgpuRegData<'_>) -> Result {
+        let mut state = rd.state.lock();
+        state.resetting = false;
+        rd.reset_done.notify_all();
+        Ok(())
+    }
+}
+
+struct NovaVgpuDriver;
+
+kernel::pci_device_table!(
+    PCI_TABLE,
+    <NovaVgpuDriver as pci::Driver>::IdInfo,
+    [
+        (
+            pci::DeviceId::from_id_vfio_override(pci::Vendor::NVIDIA, 0x2bb3),
+            (),
+        ),
+        (
+            pci::DeviceId::from_id_vfio_override(pci::Vendor::NVIDIA, 0x2bb5),
+            (),
+        ),
+    ]
+);
+
+#[pin_data]
+struct NovaVgpuData<'bound> {
+    #[pin]
+    reg: vfio::pci::Registration<'bound, NovaVgpuOps>,
+}
+
+#[vtable]
+impl pci::Driver for NovaVgpuDriver {
+    type IdInfo = ();
+    type Data<'bound> = NovaVgpuData<'bound>;
+    const ID_TABLE: pci::IdTable<Self::IdInfo> = &PCI_TABLE;
+    // Userspace binds a VF to this driver through driver_override.
+    const SUPPORT_DRIVER_OVERRIDE: bool = true;
+    // SAFETY: VFIO hands the DMA ownership of the device to userspace. This driver never uses
+    // the kernel DMA API for its devices, directly or through helpers.
+    const DRIVER_MANAGED_DMA: Option<pci::DriverManagedDma<Self>> =
+        Some(unsafe { pci::DriverManagedDma::new() });
+
+    fn probe<'bound>(
+        pdev: &'bound pci::Device<Core<'_>>,
+        _info: Option<&'bound Self::IdInfo>,
+    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+        try_pin_init!(NovaVgpuData {
+            reg <- {
+                let vgpu = match NovaCoreVfApi::handle(pdev) {
+                    Ok(api) => Some(VgpuRegistration {
+                        api,
+                        gfid: u32::from(pdev.vf_id()?) + 1,
+                    }),
+                    Err(_) => None,
+                };
+                let fb_bar = if vgpu.is_none() {
+                    None
+                } else if pdev.resource_flags(0)?.contains(Flags::IORESOURCE_MEM_64) {
+                    Some(pci::StandardBarIndex::new(2)?)
+                } else {
+                    Some(pci::StandardBarIndex::new(1)?)
+                };
+                // SAFETY: The registration is pinned in `NovaVgpuData`, this driver's bus device
+                // private data, and dropped under the device lock on probe failure or unbind.
+                unsafe {
+                    vfio::pci::Registration::new(
+                        pdev,
+                        try_pin_init!(NovaVgpuRegData {
+                            pdev,
+                            vgpu,
+                            fb_bar,
+                            state <- kernel::new_mutex!(InstanceState::default()),
+                            reset_done <- kernel::new_condvar!(),
+                        }),
+                    )
+                }
+            },
+        })
+    }
+
+    fn reset_prepare<'bound>(_pdev: &pci::Device<Core<'_>>, data: Pin<&Self::Data<'bound>>) {
+        data.reg.reset_prepare();
+    }
+
+    fn reset_done<'bound>(pdev: &pci::Device<Core<'_>>, data: Pin<&Self::Data<'bound>>) {
+        if let Err(error) = data.reg.reset_done() {
+            dev_err!(pdev, "VFIO device reset failed: {:?}\n", error);
+        }
+    }
+
+    fn error_detected<'bound>(
+        _pdev: &pci::Device<Core<'_>>,
+        data: Pin<&Self::Data<'bound>>,
+        _state: pci::ChannelState,
+    ) -> pci::ErsResult {
+        data.reg.error_detected()
+    }
+}
+
+kernel::module_pci_driver! {
+    type: NovaVgpuDriver,
+    name: "nova-vgpu-vfio-pci",
+    authors: [
+        "Danilo Krummrich <dakr@kernel.org>",
+        "Zhi Wang <zhiw@nvidia.com>",
+        "Simon Song <xinmengs@nvidia.com>",
+    ],
+    description: "NVIDIA vGPU VFIO variant driver",
+    license: "GPL v2",
+}
-- 
2.43.7

