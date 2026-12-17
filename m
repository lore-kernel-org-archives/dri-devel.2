Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F685606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N0WeRwS7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84DC310F02B;
	Thu, 17 Dec 2026 18:46:26 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012058.outbound.protection.outlook.com [52.101.53.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D3B910F02B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:46:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jhHUFdy1SESD3rC0Q+H8p2f8lExJC209MBjVZHW59G3o+X/YUoXQV8CHZ86DQeoxonnwxs5W/gF2k1oz6BsxI3x5rOgvl4owL2HEG45/jE4RPKlizi7FWqWwBD4VsLu4mJLM+dC+tiUq3UPsB1BWvfd06YPfxRJNwwCXVNYipcjBiLux4sKzTtps+qsvBjlXj+Xlt8J4DYcVpW5YyffE4pjK6Ph6n2192YZX9QcAabcaUVd0f+3JMc/nNW77naeX/HJH7AYNVgER0N7ubmthz4ibYZYIL3Ax2xK2QHcS4L36n2QFgPNhz4+kHOSqxttEhLbF4WWyRR1S7n8g7515lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ophxnD7UqpD0Pjy3KeDxmEwyNRidU54Gt5okih42cb8=;
 b=kSezs3GpuG9WbZqxhV61zHMdUoVlPHxlCR8OKN7Iwyu/SAT1ySlJghqZ5PDo7NP0PwqtXGPcHtbTpwx06LHj7YfNmMfKYSUkdBDAsOHYt8a9Fk0j+4hWE78cbZZPG2Z+nkhbwY17/n/bBGXpWYbtsD8UnV/ac5QaaiO+yq8G1NI1uJ2EFySX3RZW7eyTH/w2W0b6lRUA8T9PHA/QQfQPyY6RQ81wDIzBu7B6eYQViCp2EAQ1U9FdguBEI7nWO9/x8ScV104PyyXRsjYvoFf/8wuLTqE+84U7F7EKEG//s92zbp2Jz5FfQDDj7JXCk7GlpRp19icXr74vP/LXfvjDPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ophxnD7UqpD0Pjy3KeDxmEwyNRidU54Gt5okih42cb8=;
 b=N0WeRwS7swkS5gUlHVi29DtwTSZ9L5XlZzWvalxtkc+iBOo46muO/X98tWue+bj4KrBvjgIkN7P6LxvZg1YWI6TNIL31ddcYxJJiQQJ5hMMmRpw6yXB4g4X8nLCYfYCoyWfO8RljTbNJQMs8BEXRO0ZYch6WCLpGAj2Z9o2fmppl1WGAMvf7n1q/4AVRSK5ozfWIyRH0mF8d6IB5ZLNIk0Rk0W3dsH4z9nOYWmhunIyfc1q34McQ+Rv47muPT63Db+zYKWnC4JzeT8RmjmO0my7Mj8Xt6X+c2Str6EacnjefF/bcnIdZEeOF+9s16ckPcize3iuHXIVoaG8chG6pKg==
Received: from PH0PR13CA0013.namprd13.prod.outlook.com (2603:10b6:510:343::12)
 by CH3PR12MB8548.namprd12.prod.outlook.com (2603:10b6:610:165::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:46:00 +0000
Received: from SJ1PEPF000037BB.namprd05.prod.outlook.com
 (2603:10b6:510:343:cafe::2d) by PH0PR13CA0013.outlook.office365.com
 (2603:10b6:510:343::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 18:45:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037BB.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:45:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:45:33 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:45:18 -0800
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
Subject: [PATCH v8 00/32] Introduce NVIDIA vGPU manager
Date: Fri, 18 Dec 2026 00:14:08 +0530
Message-ID: <cover.1797530386.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BB:EE_|CH3PR12MB8548:EE_
X-MS-Office365-Filtering-Correlation-Id: 73dddbe6-6398-462c-999f-08df5c6dfca9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|36860700016|376014|23010399003|82310400026|1800799024|56012099006|5023799004|11063799006|261009223027099003|6133799003|3023799007|13003099007|18002099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261026121527099003|261022075727099003|261022105027099003|261026130827099003|261021123027099003|261022115727099003|261028144727099003|261021121427099003|261026140227099003|261022113327099003|261021130227099003|10067099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: IbqaSpQ+8zwGQqFFdNayswz5u76JodGxnXiLKEhXBnwbnulSwILbYOAXPQlDX2+5cO+QHpor+ozkfQ1X6gm84MUo3X2X3E5V0u4pNkeb5C55E+hhg0FFlTNO9dJeasa8JUT1JCf83RUxgzqUAzSwKgNeW5BsQAn99SJXhyaPfXTrEACawr9J3L957ZzhfipIz0081E32h15s99K5XuXx/h+9QQ5EgcXwlT8/hyUJmDridQpwpO2z0WmtzI/7riyi56gN8U7bGrm9TOjhklk8XSPYERVA7DsH+Cwr3P+aOvWLoFWXDIRAb9V9gViudbT4eaDY45Zot8oqKzcnEOFilTI4J7ks4LAyPTg9vVJ1g49sE0xHkQ3xi57IxL2CesI920/lsfsp5Cp6BHEoEdKxYdFG6GwRS3p3hdFQq0+0nE8XZp0NftxcbflHXxIB/X89dyXIq9xOiT/0mgYPFG06eKI/1vR23ctD04kn3H0JLLyUn2NxK+I3zYVY0XU2ImeWXKgcLuxxKODPFgGwEtuyelwJ9puHMu79eFQbx702q5QYy4wFI86sAdmR+ywsZaNfDZHyUYCS5X0xzVnvgsgAq3VYgq4L4TbXtK2wgvXIGuRcFcyTcRY2UQuJVgKs44r/tRLfZgIgyEG7wpoDnjKkbYhn5/RS784PyrtmpHbkp2bDiHSX2pZYAMyPeBxz30xdbxfaSlo88+zlCRgE/IJslw==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(36860700016)(376014)(23010399003)(82310400026)(1800799024)(56012099006)(5023799004)(11063799006)(261009223027099003)(6133799003)(3023799007)(13003099007)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026130827099003)(261021123027099003)(261022115727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022113327099003)(261021130227099003)(10067099003)(261021135927099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5ABH6H9sm/XYP/2v/23OnRIMzikzpOLBkoDl0k8wAGaZn7VIKV+fmAjMbxgSdtLpPiOlLFyIVNGyiqxGEdygNH9Fut+WogN8/KuERsNx6GZr4p5315Fwid3hlg/EUJIDvqSSLeyNW6ni7KgQseYOROrHr2rqpsqIRjce2yHIsP/9+6t6TqcUcMB4NXel/T58gVhDWQP+1+vS0ttzS7D/VjlFpQ0F0lPPYIqkeEFx7P9nVFZAF+Ef7wrEMpjtYAltyffSVjtGEDc3qoMycV0klDUo3CgwwJQGMJ9uoaO/veQm0H0PmrDRLTBCMKVvX/9eXKhU+kTfTW0cqHJavCcQ0EVKeLiLOu/AMgFRoAn0HRpXYR28K17V5t0LaTxdygqhkn26e/JcaK8osM7AuN2xxI4S06zXyVqBMQbqifFC8b4TqwpnMJcgjpSJH+SlU2hc
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:45:56.9810 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 73dddbe6-6398-462c-999f-08df5c6dfca9
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8548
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the nova-core support needed to create and manage NVIDIA vGPU
instances on the whole-GPU SR-IOV path.

The overall control path is shown below. This series contains the
nova-core manager and PF-side lifecycle APIs. Typed PF-service
publication and the VFIO variant driver are separate series.

 +-----------------------+         +-----------------------+
 | Linux guest           |         | Windows guest         |
 | NVIDIA guest driver   |         | NVIDIA guest driver   |
 +-----------+-----------+         +-----------+-----------+
             |                                 |
 +-----------v-----------+         +-----------v-----------+
 | QEMU (VFIO user)      |         | QEMU (VFIO user)      |
 +-----------+-----------+         +-----------+-----------+
             +----------------+----------------+
                              |
                      +-------v-------+
                      |   VFIO core   |
                      +-------+-------+
                              |
        +---------------------v---------------------+
        | NVIDIA vGPU VFIO variant driver           |
        +---------------------+---------------------+
                              |
              +---------------+----------------------+
              | binds PCI VF                         | PF lifecycle API
              |                                      | open / close / reset
              v                                      v
     +--------+--------+               +-------------+-------------+
     |    PCI VF(s)    |               | nova-core (PF driver)     |
     |  (virtual GPU)  |               |       vGPU Manager        |
     +--------+--------+               |     VRAM / channels ...   |
              |                        +-------------+-------------+
              |                                      |
+-------------v--------------------------------------v----------------+
|                      NVIDIA physical GPU                            |
|            VF resources                 PF / GSP / VRAM             |
+---------------------------------------------------------------------+

The manager queries the type assigned to a VF by GSP-RM, reserves its
channel and VRAM resources, boots and configures the GSP plugin, and
handles reset and shutdown. Guest VRAM is scrubbed before reuse.

A pinned VRAM slot pool owns the backing VramBlock. Framebuffer slots,
management heaps, subregions and BAR1 mappings borrow that block.

During normal instance removal, firmware teardown and BAR unmapping
complete before the instance is removed from the registry.
A failed teardown keeps the instance and its resources registered
until device removal.

This continues the rework of the earlier vGPU RFC [2]: firmware-facing
management belongs to nova-core, while the VFIO driver binds to the VF
and uses the PF's services. The companion VFIO driver does not need its
own copies of the RM firmware headers.

Patch overview

  1-6   Boot context, vGPU state, channel IDs, FIFO engines and WPR2.
  7-11  Typed BAR1 access, unmap lifetime and VRAM allocation.
 12-14  Variable-length GMC payloads, command IDs and completion events.
 15-20  Plugin bindings, NVKV decoding, page-table placement and slots.
 21-28  Plugin boot, communication, shutdown and RPC configuration.
 29-30  CeUtils commands and guest VRAM scrubbing.
 31     SR-IOV PF lifecycle APIs and per-VF locking.
 32     Keep the BAR1 self-test page tables owned by the persistent VMM.

Changes since v7 [8]

  - Use the base's granular GpuMm locking directly and drop the
    redundant BarUser borrow cleanup.
  - Put top-down page-table allocation in its own patch ahead of the VRAM
    slot pool. Reject malformed framebuffer alignments before applying
    the minimum, and use alignment checks compatible with Rust 1.85.
  - Limit the PF-wide registry lock to instance lookup, reservation and
    pool management. Use per-VF locking across firmware waits and VRAM
    scrubbing.
  - Distinguish BOOTLOAD and CeUtils requests that never started or were
    rejected from requests whose outcome is uncertain. Roll back the
    first case and retain resources for the second.
  - Clear the control and response pages before plugin boot. Drain posted
    BAR1 writes before ringing the BAR0 doorbell, and use the shared
    polling helper for plugin readiness and RPC completion.
  - Validate the CeUtils semaphore mapping before submitting scrub
    requests and reuse it across all chunks. Reserve the last channel ID
    for CeUtils in both the BOOTLOAD and configuration channel counts.

Dependencies

The drm-rust-next base is:

  https://gitlab.freedesktop.org/drm/rust/kernel/-/commit/82eec08ca036053c2d28562a47a2dd51fa8d0720

The complete integration tree, including the prerequisites and the
companion VFIO driver, is available at:
	https://github.com/alokk-nvidia/nova-core/tree/nova-vgpu-wip-20261218

Previous versions

v7 posting: [8]
v6 posting: [7]
v5 posting: [1]
v4 posting: [3]
v3 posting: [4]
v2 posting: [5]
v1 posting: [6]

[1]
https://lore.kernel.org/all/20261124135937.18583-1-alkumar@nvidia.com/
[2]
https://lore.kernel.org/kvm/20250903221111.3866249-1-zhiw@nvidia.com/
[3]
https://lore.kernel.org/nova-gpu/cover.1793906667.git.alkumar@nvidia.com/
[4]
https://lore.kernel.org/nova-gpu/cover.1790580105.git.zhiw@nvidia.com/
[5]
https://lore.kernel.org/nova-gpu/20260914074907.1399629-1-zhiw@nvidia.com/
[6]
https://lore.kernel.org/nova-gpu/20260905081116.106613-1-zhiw@nvidia.com/
[7]
https://lore.kernel.org/nova-gpu/cover.1796191007.git.alkumar@nvidia.com/
[8]
https://lore.kernel.org/nova-gpu/cover.1796642647.git.alkumar@nvidia.com/

Alexandre Courbot (4):
  gpu: nova-core: mm: replace BarUserAccess accessors with typed MMIO
    view
  gpu: nova-core: gsp: cmdq: gmc: add types for variable-length payloads
  gpu: nova-core: gsp: add the vGPU commands to GmcCommandId
  gpu: nova-core: gsp: cmdq: add send_gmc_command_await_event

Alok Kumar (3):
  gpu: nova-core: gsp: decode the FIFO engine table
  gpu: nova-core: mm: allocate page-table pages top-down
  gpu: nova-core: vgpu: add VRAM slot pool

Zhi Wang (25):
  gpu: nova-core: gsp: pass boot context through setup helpers
  gpu: nova-core: vgpu: decouple boot state from the manager
  gpu: nova-core: gpu: add a channel ID pool for vGPU
  gpu: nova-core: vgpu: initialize runtime parameters after GSP boot
  gpu: nova-core: vgpu: reserve the 48-VM WPR2 heap
  gpu: nova-core: mm: retain BAR1 reservations after unmap failure
  gpu: nova-core: mm: add VramBlock
  gpu: nova-core: mm: add VramRegion
  gpu: nova-core: mm: add BarMapping
  gpu: nova-core: vgpu: add r000 plugin bindings
  gpu: nova-core: gsp: factor out NVKV payload conversion
  gpu: nova-core: vgpu: query VF assignments and properties
  gpu: nova-core: vgpu: add instance create/destroy
  gpu: nova-core: vgpu: encode vGPU boot requests
  gpu: nova-core: vgpu: add GSP plugin communication buffer
  gpu: nova-core: vgpu: add instance boot
  gpu: nova-core: vgpu: add instance shutdown
  gpu: nova-core: vgpu: add GSP plugin RPC transactions
  gpu: nova-core: vgpu: negotiate the GSP plugin RPC version
  gpu: nova-core: vgpu: send GSP plugin configuration parameters
  gpu: nova-core: vgpu: update the GSP plugin BME state
  gpu: nova-core: vgpu: add CeUtils commands
  gpu: nova-core: vgpu: scrub guest VRAM with CeUtils
  gpu: nova-core: vgpu: introduce SR-IOV PF APIs
  gpu: nova-core: mm: keep BAR1 self-test page tables alive

 drivers/gpu/nova-core/fb.rs                   |  28 +-
 drivers/gpu/nova-core/gpu.rs                  |  66 +-
 drivers/gpu/nova-core/gpu/channel.rs          |   4 +
 drivers/gpu/nova-core/gsp.rs                  |   7 +-
 drivers/gpu/nova-core/gsp/boot.rs             |  22 +-
 drivers/gpu/nova-core/gsp/cmdq.rs             |   6 +-
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs         | 102 ++-
 drivers/gpu/nova-core/gsp/commands.rs         |  10 +
 drivers/gpu/nova-core/gsp/commands/gmc.rs     |  90 +--
 drivers/gpu/nova-core/gsp/fw.rs               |  21 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs      |  94 ++-
 .../gpu/nova-core/gsp/fw/r000_00/bindings.rs  |   1 +
 drivers/gpu/nova-core/gsp/hal/gh100.rs        |   2 +-
 drivers/gpu/nova-core/gsp/hal/tu102.rs        |   2 +-
 drivers/gpu/nova-core/gsp/load_exec.rs        |   9 +-
 drivers/gpu/nova-core/gsp/nvkv.rs             |  31 +-
 drivers/gpu/nova-core/gsp/nvkv/encode.rs      |  11 +
 drivers/gpu/nova-core/mm.rs                   |  10 +
 drivers/gpu/nova-core/mm/bar_user.rs          | 239 ++++--
 drivers/gpu/nova-core/mm/pagetable/map.rs     |   3 +-
 drivers/gpu/nova-core/mm/vmm.rs               |  56 +-
 drivers/gpu/nova-core/mm/vram.rs              | 140 ++++
 drivers/gpu/nova-core/nova_core.rs            |   6 +
 drivers/gpu/nova-core/regs.rs                 |  29 +-
 drivers/gpu/nova-core/sbuffer.rs              |   7 +
 drivers/gpu/nova-core/vgpu.rs                 | 131 +++-
 drivers/gpu/nova-core/vgpu/commands.rs        | 488 ++++++++++++
 drivers/gpu/nova-core/vgpu/fw.rs              |  45 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs     | 395 ++++++++++
 drivers/gpu/nova-core/vgpu/fw/r000_00.rs      |  25 +
 .../gpu/nova-core/vgpu/fw/r000_00/bindings.rs | 183 +++++
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs | 304 ++++++++
 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs  | 179 +++++
 drivers/gpu/nova-core/vgpu/instance.rs        | 717 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/scrubber.rs        | 175 +++++
 drivers/gpu/nova-core/vgpu/vgpu_api.rs        | 153 ++++
 drivers/gpu/nova-core/vgpu/vram.rs            | 175 +++++
 37 files changed, 3759 insertions(+), 207 deletions(-)
 create mode 100644 drivers/gpu/nova-core/mm/vram.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/commands.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/fw.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/fw/commands.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/fw/r000_00.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/fw/r000_00/bindings.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/instance.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/scrubber.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/vgpu_api.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/vram.rs


base-commit: f22512e26bc59500b16b010f7967a1fe6f8291da
