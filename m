Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67F7606A684
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Dvp3rHQF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AFB710F2FC;
	Tue, 29 Dec 2026 13:55:24 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010071.outbound.protection.outlook.com
 [40.93.198.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E84610F2FC
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:55:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rBIe5CQXRfcVgYcICWYWYeakF8DJE7U7O8+/LAdJq4JbNVoWR/HgARMCWdo+Me7wjyrySBZB/A03jkcp8Rp7girTl+YhqRG1JGVhMa86lbEKOya2h1v42BAMyEasZ53ZugqEEoBy41mPzpyTIemEXisB3+v0QywZWFG6le+pDtcYYxwxWnH0tz7GhDHC7kpIF51b8PvLlVCkG2NT5oC2j4Y0+WnrPJZV2Yf929XBaavKPNh1wWFmm6ZcQTnz//nL6DrU3Ez2YqB7r2RkbIyrQfvY3MI4Oaus+zFbg9Wb2Nh4Ytw1oNXyu5WGA1Kg7pZe+sGsoEsgwbyUpvceqaGjDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MczEKMlzwknJAn5KVMnu5nLhsIR0N+OQYdhARpcU1Jo=;
 b=Ln/OOGD7vZuGx4UhmselBpNASffKDwkqOraHlBYmmeAh+ZK+A2LHq9VVk7CTGACKq/eM0wpLKuTwylwntqlCq9D3xWSlEN98yO+3EsYqMX7jRzjqqb5NgfBRS3+Un1qIDP2q7Mg/LAIwo/rj5ljApe24n7JzMzbxmKGFR9mQzstdyAbgsOp3OJTNzBLaC4Lx3dqp98ZjpUB829d+/Fl/9TQSRrJ7GZJpYKsIFfJ0JeqmljFgxSXrGEB4tlsywRfAsFD6bTbjpZ/fvousAHUSXotqTZFeyZJpmbM8lAmYj162m4WNnCsguQgzEZ0SnPumZzgeCYPQyClwA73x4DGGGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MczEKMlzwknJAn5KVMnu5nLhsIR0N+OQYdhARpcU1Jo=;
 b=Dvp3rHQFpKCGlM0uIWL01kEsXTan+KJmnvvT52SZj0vGwPlqkSnyS8wpPpRVLjvl8xHZZuwRLM2lG+Ip7gvvFP354E7k3dytp1XnGvL4PEOLM4FEIzknOtxSBTiIaHRy/gJwhDY55j8BQbm4bAIzPPA3Nroz5nBAA97Rfxj5KYoQSqnaC5EvjYlqNzvFaPVykY89Js8ifGEE6ceon+KYdriVKDha8aL6zyJV30sAkM0v2OQEFj6MuU638eYUETroJhnAVQlPS1v+G5Wu2x1EUa7whvRJ7867ppax1CxEdU+qsXC1gQwmElBjw3Akf9/149iE94JJrW9wRTP5yu4ojw==
Received: from MW4P220CA0025.NAMP220.PROD.OUTLOOK.COM (2603:10b6:303:115::30)
 by DM4PR12MB6374.namprd12.prod.outlook.com (2603:10b6:8:a3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 13:55:08 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:303:115:cafe::aa) by MW4P220CA0025.outlook.office365.com
 (2603:10b6:303:115::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 13:55:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:55:08 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:54:57 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:54:41 -0800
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
Subject: [PATCH v9 00/29] Introduce NVIDIA vGPU manager
Date: Tue, 29 Dec 2026 19:23:53 +0530
Message-ID: <cover.1798550026.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|DM4PR12MB6374:EE_
X-MS-Office365-Filtering-Correlation-Id: 05f51466-0208-4b1c-c71d-08df65b35943
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|376014|7416014|82310400026|23010399003|1800799024|18002099003|10067099003|261026130827099003|260925021311599003|260925022911599003|260925021911599003|261021130227099003|261021135927099003|261021121427099003|261021123027099003|261022115727099003|261026121527099003|261022113327099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: AbAQeRtclMS1Now5Y+HrITHvaZr29PVwUO7H5+fVNRszWl+lAIQ8PVGJnb9BK+kWeB68Q/vpdJRWksUyArz6dtB1pcTg7Va6dBf1DwSgJsWHg3ZqoGXlHWzYU9mM01WJQ4lJekJrorod75GD2r8NDW6GOs+/TfZCJnAe2zaXJWnVj1/2W8OuU+fsfMUYPiYcoguAajZtlW2+GK46MSYfZzku6aEZQQk1t6nv7CePFlxClF6lPlI4SV9k6Cwkd+QCUGuOuScP1gbY1wi/bBs1v9eb+qDZneEa59GHAYWwHs7KfIlYDDNoYsWfZ/g2yyC+fvsjf8BhQ7IbuEyTZdb9AHDS6eYbwpt2pYPLkkQXf7eXYnSKml1Roll2ysswUV3CYNQ7F76U0EHj11ICRmk/OWoU245wHAb4Td96V7fnMDN7ZTA96EYZQlJpaB7Etx0vyf6q4HfgjMoUDgw2FdgSGqARjTRekKMWqUjBcsf9zHbtB9UksMhfVr+akkmbkuXbJbjbFAK59eB/X/s3WW0qrChQR/+GWKWX/1ittWojl2vgiO1RYoKzMplNOOjDGpdZ15GK9INSlvJQXWD3Srfm/XMsRI1qs12dsgqCl/56RfbXSydgReZ0MDsUe+dKv+sBWhsOaIo+M0AREbhQ12BbKWBhQtBSVyWfpyygrXfLwLcY8vv08wmJG1moeSBap0xdTE1FWetOg6rSKgQ4GRZlEw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(376014)(7416014)(82310400026)(23010399003)(1800799024)(18002099003)(10067099003)(261026130827099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021130227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261022115727099003)(261026121527099003)(261022113327099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5vS90WGsEEpfLbq9afMi2mgthxWfNPglSyxZV1wXimOcMDvJIcVrtWCWmJVCsZ+r+JCW4u8V/RSlqAEF3Je3DT/pa9LxIKqhplNskFoKM8/0D+YyxfYTs+3eyfPiyghQZkSCV/yuG4VupHjM/Adx98DOaaTFwLAoxzmcKvwuOghtuDtZ8wy3uWVT1MsWbUyENx/wDdchbcbWnusr2xrNgL2RaXgW8wu6gl3W378UhTyOl+r/XQmtTzHm/FG7g10+/yt+4LYn+zkd3JQ5ov4LCwdt0s328h9LP+EJV95nj8XIsYTqmaxMXu6BGHYll+tbWO13iKX1FylLSlZMurjNM0vcqCzdJAHfj5VPQlyzwrD81O2IgyGq0MA2AVVzlz3AQhrZjBE04uqd7qvuaq/J2WdV2Ww2zVzn3ZQziJD5Z53/MeZkQ4I44G/EC3Qf/+1+
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:55:08.0377 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 05f51466-0208-4b1c-c71d-08df65b35943
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6374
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

   1-3   Channel IDs, FIFO engines, and vGPU runtime parameters.
   4-8   Typed BAR1 access, unmap lifetime, and VRAM allocation.
   9-11  Variable-length GMC payloads, command IDs, and completion events.
  12-17  Plugin bindings, NVKV decoding, page-table placement, VRAM slots,
         and instance creation and destruction.
  18-25  Plugin boot, communication, shutdown, and RPC configuration.
  26-27  CeUtils commands and guest VRAM scrubbing.
  28     SR-IOV PF lifecycle APIs and per-VF locking.
  29     Keep the BAR1 self-test page tables owned by the persistent VMM.

Changes since v8 [9]

  - Rebase on the current drm-rust-next tip. It already includes the
    first two v8 patches, which pass the GSP boot context through setup
    and decouple vGPU boot state from the manager.
  - Use the firmware metadata's WPR2 heap sizing and drop the separate
    48-VM WPR2 heap patch.
  - Decode FIFO engine counts through their u32 schema type and preserve
    the byte layout of NVKV arrays.
  - Roll back failed BAR1 mapping installs. Retain the BAR1 reservation
    and backing VRAM if invalidation or the TLB flush fails.
  - Remove stale dead_code expectations in the patches that add their
    callers so those intermediate commits build with CONFIG_WERROR=y.
  - Use the shared polling helper for CeUtils completion. Keep close
    available after a safe reset scrub failure and retain resources if
    scrub completion or semaphore unmapping is uncertain.

This series is based on: [PATCH v2 0/8] gpu: nova-core: r000 follow-up fixes and cleanups [10]

The drm-rust-next base is:
	https://gitlab.freedesktop.org/drm/rust/kernel/-/commit/a46b451f01976c7ad7c32213ffd749511b4eeb14

The complete integration tree, including the prerequisites and the
companion VFIO driver, is available at:
	https://github.com/alokk-nvidia/nova-core/tree/nova-vgpu-wip-20261229

Previous versions

v8 posting: [9]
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
[9]
https://lore.kernel.org/nova-gpu/cover.1797530386.git.alkumar@nvidia.com/
[10]
https://lore.kernel.org/nova-gpu/20261218-r000-followups-v2-0-208594460e07@nvidia.com/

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

Zhi Wang (22):
  gpu: nova-core: gpu: add a channel ID pool for vGPU
  gpu: nova-core: vgpu: initialize runtime parameters after GSP boot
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

 drivers/gpu/nova-core/gpu.rs                  |  58 +-
 drivers/gpu/nova-core/gpu/channel.rs          |   4 +
 drivers/gpu/nova-core/gsp.rs                  |   3 +-
 drivers/gpu/nova-core/gsp/cmdq.rs             |   6 +-
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs         | 102 ++-
 drivers/gpu/nova-core/gsp/commands.rs         |  10 +
 drivers/gpu/nova-core/gsp/commands/gmc.rs     |  72 +-
 drivers/gpu/nova-core/gsp/fw.rs               |  14 +
 drivers/gpu/nova-core/gsp/fw/commands.rs      |  73 ++
 drivers/gpu/nova-core/gsp/load_exec.rs        |   9 +-
 drivers/gpu/nova-core/gsp/nvkv.rs             |  26 +-
 drivers/gpu/nova-core/gsp/nvkv/encode.rs      |  11 +
 drivers/gpu/nova-core/mm.rs                   |  10 +
 drivers/gpu/nova-core/mm/bar_user.rs          | 244 ++++--
 drivers/gpu/nova-core/mm/pagetable/map.rs     |   3 +-
 drivers/gpu/nova-core/mm/vmm.rs               |  88 ++-
 drivers/gpu/nova-core/mm/vram.rs              | 140 ++++
 drivers/gpu/nova-core/nova_core.rs            |   6 +
 drivers/gpu/nova-core/regs.rs                 |  29 +-
 drivers/gpu/nova-core/sbuffer.rs              |   7 +
 drivers/gpu/nova-core/vgpu.rs                 | 115 ++-
 drivers/gpu/nova-core/vgpu/commands.rs        | 488 ++++++++++++
 drivers/gpu/nova-core/vgpu/fw.rs              |  45 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs     | 395 ++++++++++
 drivers/gpu/nova-core/vgpu/fw/r000_00.rs      |  25 +
 .../gpu/nova-core/vgpu/fw/r000_00/bindings.rs | 183 +++++
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs | 318 ++++++++
 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs  | 179 +++++
 drivers/gpu/nova-core/vgpu/instance.rs        | 731 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/scrubber.rs        | 182 +++++
 drivers/gpu/nova-core/vgpu/vgpu_api.rs        | 153 ++++
 drivers/gpu/nova-core/vgpu/vram.rs            | 175 +++++
 32 files changed, 3763 insertions(+), 141 deletions(-)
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


base-commit: a46b451f01976c7ad7c32213ffd749511b4eeb14
prerequisite-patch-id: d26376d76b3396072d03394d9417210d3ca3bb0c
prerequisite-patch-id: b26b6349d2455060014efb49b149c9e5db7bae42
prerequisite-patch-id: a77a59995794edb1471653c9bea9a1de1d76b711
prerequisite-patch-id: 1fe523e02e2e267afacc3797f05e7b3b1d9f2eb3
prerequisite-patch-id: c5aea7e3e13cf23a46ac4c213caac9f695a9ef72
prerequisite-patch-id: 211ab69ccc149589bedfa1e00dbad505f94f65c9
prerequisite-patch-id: 63e8bb77a51e86ba67879986e49fbcf35f4f33d7
prerequisite-patch-id: 0bb3dd23de4df3fb5eb059b997474d47ed4db20b
