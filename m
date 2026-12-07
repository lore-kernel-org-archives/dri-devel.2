Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6364606A69F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CSu0IkAt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E28910F535;
	Mon,  7 Dec 2026 18:02:40 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012053.outbound.protection.outlook.com
 [40.107.200.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0004710F564
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:02:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dKbh5UPrcbm3l0K7Q5b0+s/0oqEMoiCzWH/jyThjJrek0umkyDDiWs+EmuwYq9HmaYR1aNghITK+rL6P7yGFq/DEapgMvcvJtTt+GDypwMjPNEO/Ddzbh4ZavrGFd6/JMvmvSd2G6OkGnsvthbuC9SnNV9pmu4DmsDkuMqB7MqXJ731xQ2xMyqpLD65ZDnXGFyqqKwdjYko7oX8sqdgjpe+RAc2Rv09wMnYHQqrnGr4Uqx3HBiJYlvBVJeatmGZE+1R0wQl4gMc4mqzSkRARPDfsDz08ms7L2DSUMIfaT6/DFVr6j0mbgx5DkjKaUXQeM8kcylEwYpRV9ER1BxEW+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Km2doO1JosSq/opKML3+2yNVX/KrDjtRIWzPN/xG5Eg=;
 b=HD7ntU+aFDk0wci7HrSk7RgLYeCforftT0DFMyeRpAS27QN4wB/2ELu3APHErAVx/M6GHpHgboOzns6X+ORQLWwkDIOV3qip3J6L3+qVylysVyPskuDJXQNpTnD+FOXWterEFYgRPZk5vCLRTu8T5qe65adZUGBfPexA7ISuzeGWsykgFAYczromYo5UEwgCwegQqCt6ulqGhNwUtJNE9MEdRlpVPQD4ESExcjJNiI4NW4ekJsL1nh0+czMtwmp1ELX3lQOTfWLl8qWW+iCVPj+uNo3lKjQexdNd7A8c3FoM+uDYRob8P6TVKwWcTH99aTRxKUwatTxTvSPiwPAiWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Km2doO1JosSq/opKML3+2yNVX/KrDjtRIWzPN/xG5Eg=;
 b=CSu0IkAtumxLG3h+wQGGCUC8O6uYcRQPwEWMf3oKa1QN1Xpy5Xih893b3rcyo1dlwN5RQnWTmM46oSAs7euPi6j9EKB1XgEpAKAqKNEma9ComItxL87MCfpB2nIB6k2G4WFU63XzQTNdBpepmp7Bwvqoy/wQBr0VQhRY+OUrEC0NboRJ/uaGnYrjphh8h/20bjPL2qjCYSsInUmBkntANdBp0DrbYjiRNMlr9Amvey6H9SzUdtjFNzZqsnTLevTLD0R4NE7lsvVBhyPwB78seq+pJW2Xdq7hOyyRGNKUzmAtByj0ICfvpvFl88t+g0Q4rmN/6UBoNhh4/fBm4UzxJg==
Received: from SJ2PR07CA0005.namprd07.prod.outlook.com (2603:10b6:a03:505::29)
 by AT6PR12MB254817.namprd12.prod.outlook.com (2603:10b6:170:115::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 18:02:24 +0000
Received: from SJ1PEPF000037BA.namprd05.prod.outlook.com
 (2603:10b6:a03:505:cafe::39) by SJ2PR07CA0005.outlook.office365.com
 (2603:10b6:a03:505::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:02:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037BA.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:02:23 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:01:48 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:01:35 -0800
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
Subject: [PATCH v7 00/34] Introduce NVIDIA vGPU manager
Date: Mon, 7 Dec 2026 23:30:39 +0530
Message-ID: <cover.1796642647.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BA:EE_|AT6PR12MB254817:EE_
X-MS-Office365-Filtering-Correlation-Id: 671377f4-421f-46fb-1298-08df548c3ef3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|7416014|36860700016|11063799006|5023799004|6133799003|261009223027099003|3023799007|260925021311599003|261028144727099003|18002099003|260925022911599003|260925021911599003|56012099006|261021123027099003|10067099003|261026130827099003|261022105027099003|261102123227099003|261022075727099003|261022115727099003|261021121427099003|261021130227099003|261021135927099003|261026121527099003|261022113327099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: VrcmrCnvl0gj2eV098wOhRcAIrFfkiwGEKxtc0GYiyd/rUV9pMVNvJf6MhHg0NVUymaM1bHIlX6IlIcgTVXIFAVD6KAZK4i1Us1/cWdiWbRHbWIO2/15XqzpnC/gg4qe07+0Qx262igWKRDe2aqU9GoUDvSxsSjzCfv/NpeB7b/me/Igya1aEghLPLs1jld3FwYrjTVjJRLgnglD/tSLcj7yO45KER0aewxh7U1r4ojkUSSc1ih4FrVGmIKXNM8EO6QnkFxDivIpI8dwJoe5EJFeJ5FjTpeDQmjTPnkG4ho9tw2WbzM2EAH9S0X/WP6qrpcqQIsZ/k1i9ekmpS9gb9IK14RATPo+m/gtPsisowm7ZoWF43yn7qw0x/JGfmDzeUy9qNSRdGJxVWNl2q0SXvK+DoHlnPL/5PgNwX4T76g1MdyFkApmgT/AO+rdUh4CufJMAsBrLwxVsYLbgj2jGBUTpoNytmhVIRuoQrs/jBH6f3XeWGdlGpbuPwBovJu8EY6xRihbreakmtp1EAGrj/8kZ9I0udSswumvQ0zktrtk9HwGcPNIogMMST8oiY/893kN+lo5sILM2osbedmKTWid5kjBC8VbDQfa8l3o+T0DDJ9oipV0Uac3PDT4qpmpUZRWTM0fBbUFZRbhikiB+PKkLjtTzZtrG8Chg8ilsGyWnlTZN2iNJ74+elDMs1vn1VK0WK3twkt6lUpU3t64fQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(7416014)(36860700016)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(260925021311599003)(261028144727099003)(18002099003)(260925022911599003)(260925021911599003)(56012099006)(261021123027099003)(10067099003)(261026130827099003)(261022105027099003)(261102123227099003)(261022075727099003)(261022115727099003)(261021121427099003)(261021130227099003)(261021135927099003)(261026121527099003)(261022113327099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YCT2iPjbc9wnMlRxnSz4IKv+sYbX/VmWzJuw3CNoLs+ssHmOxRD6LlU+huqXduMp9aTc2df5dM1ONmUpNz8b1kNmqbcYe+R3IpiQg9+Z1pbkjN/LwoqMbuIu4dUFXzKIdsuVH/kS9LhBZCgXelnOIl7+9kO/rJck+atakF/YNP+TPRy/s6e/q1XhqTNhA4Pm9zuMEzmSmt9dybNHpq+8OOWyftWw1TcNcM3G1avbez7WEFxsYZ0vrxfz1TbZw57bSVoivWBrT4K2G4/qYWz9kgZzecIR3Da8Fqs5PS1Q+mol8Dn2zhJHLwPrqp+kdD0MdfrIfjVrQaEzx8O7WFcwq07ZQHh6B5XrgWwisoyOdKNw1J9V1g80EPhqQ0p5D8x7ffxYRRUI0U2NGUL/vUG81ZFaAQw1mdAdQHN+KIEaAY4mDkeRKIFsfpxO11Hp8mCD
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:02:23.7905 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 671377f4-421f-46fb-1298-08df548c3ef3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB254817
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

The patches are organized as follows:

  1-7   VF boot information, boot state, runtime parameters and WPR2 heap.
  8-14  Typed BAR1 access, mapping ownership and VRAM allocation.
 15-17  Typed GMC payloads, command IDs and completion-event waits.
 18-22  Plugin bindings, NVKV conversion, properties and allocation.
 23-30  Plugin boot requests, communication buffers, shutdown and RPC.
 31-32  CeUtils commands and guest VRAM scrubbing.
 33     SR-IOV PF lifecycle APIs.
 34     Preserve BAR1 self-test page-table ownership until GPU teardown.

Changes since v6 [7]:

  - Keep the VgpuState constructor names new() and detect_state(), and
    preserve the boot-state field documentation.
  - Represent TOTAL_CHANNELS as NonZero<usize> and pass it directly to
    the channel ID pool initializer.
  - Store retained FIFO engine IDs in a KVec instead of copying a fixed
    array. Borrow the decoded list from GSP static information, preserving
    firmware order, repeated IDs and the 256-entry decode limit.
  - Use one lifetime for BarUserAccess. Keep the BAR mapping resource
    borrow separate from its backing VRAM region borrow.
  - Move block construction into VramBlock::new(), leaving the GpuMm
    allocation wrapper in its own module. Report validation errors through
    initialization rather than an outer Result.
  - Use a generic lifetime for VramRegion and ordinary subtraction for
    its length, relying on the validated nonempty-range invariant.
  - Remove Clone and Copy from VgpuVramLayout and borrow it for comparison.
    Return pool initializers directly, deferring size-overflow errors to
    initialization before reserving VRAM.
  - Collect Eliot Courtney's Reviewed-by tags for the VF information,
    boot-context helper and boot-state patches.

Dependencies:

The drm-rust-next base is:
	https://gitlab.freedesktop.org/drm/rust/kernel/-/commit/abfb640b2374e26de8ff81d488c39d8254db538e

The complete integration tree, including the prerequisites and the
companion VFIO driver, is available at:
	https://github.com/alokk-nvidia/nova-core/tree/nova-vgpu-wip-20261207

Previous versions:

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


Alexandre Courbot (5):
  gpu: nova-core: mm: replace BarUserAccess accessors with typed MMIO
    view
  gpu: nova-core: mm: add SharedGpuMm
  gpu: nova-core: gsp: cmdq: gmc: add types for variable-length payloads
  gpu: nova-core: gsp: add the vGPU commands to GmcCommandId
  gpu: nova-core: gsp: cmdq: add send_gmc_command_await_event

Alok Kumar (2):
  gpu: nova-core: gsp: decode the FIFO engine table
  gpu: nova-core: vgpu: add VRAM slot pool

Zhi Wang (27):
  gpu: nova-core: populate VF information in GSP_INIT
  gpu: nova-core: gsp: pass boot context through setup helpers
  gpu: nova-core: vgpu: decouple boot state from the manager
  gpu: nova-core: gpu: add a channel ID pool for vGPU
  gpu: nova-core: vgpu: initialize runtime parameters after GSP boot
  gpu: nova-core: vgpu: reserve the 48-VM WPR2 heap
  gpu: nova-core: mm: retain BAR1 reservations after unmap failure
  gpu: nova-core: mm: borrow BarUser for temporary BAR1 access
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
 drivers/gpu/nova-core/gpu.rs                  |  94 ++-
 drivers/gpu/nova-core/gpu/channel.rs          |   4 +
 drivers/gpu/nova-core/gsp.rs                  |   7 +-
 drivers/gpu/nova-core/gsp/boot.rs             |   2 +-
 drivers/gpu/nova-core/gsp/cmdq.rs             |   2 +-
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs         |  68 +-
 drivers/gpu/nova-core/gsp/commands.rs         |  11 +
 drivers/gpu/nova-core/gsp/commands/gmc.rs     |  88 +--
 drivers/gpu/nova-core/gsp/fw.rs               |  23 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs      | 135 +++-
 .../gpu/nova-core/gsp/fw/r000_00/bindings.rs  |   2 +
 drivers/gpu/nova-core/gsp/hal/gh100.rs        |   2 +-
 drivers/gpu/nova-core/gsp/hal/tu102.rs        |   2 +-
 drivers/gpu/nova-core/gsp/load_exec.rs        |   9 +-
 drivers/gpu/nova-core/gsp/nvkv.rs             |  42 +-
 drivers/gpu/nova-core/gsp/nvkv/encode.rs      |  12 +
 drivers/gpu/nova-core/mm.rs                   |  40 +-
 drivers/gpu/nova-core/mm/bar_user.rs          | 209 ++++--
 drivers/gpu/nova-core/mm/vmm.rs               |  18 +-
 drivers/gpu/nova-core/mm/vram.rs              | 138 ++++
 drivers/gpu/nova-core/nova_core.rs            |   6 +
 drivers/gpu/nova-core/regs.rs                 |  31 +-
 drivers/gpu/nova-core/sbuffer.rs              |   7 +
 drivers/gpu/nova-core/vgpu.rs                 | 131 +++-
 drivers/gpu/nova-core/vgpu/commands.rs        | 413 ++++++++++++
 drivers/gpu/nova-core/vgpu/fw.rs              |  45 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs     | 402 +++++++++++
 drivers/gpu/nova-core/vgpu/fw/r000_00.rs      |  25 +
 .../gpu/nova-core/vgpu/fw/r000_00/bindings.rs | 183 +++++
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs | 289 ++++++++
 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs  | 170 +++++
 drivers/gpu/nova-core/vgpu/instance.rs        | 624 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/scrubber.rs        | 172 +++++
 drivers/gpu/nova-core/vgpu/vgpu_api.rs        | 153 +++++
 drivers/gpu/nova-core/vgpu/vram.rs            | 166 +++++
 36 files changed, 3554 insertions(+), 199 deletions(-)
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


base-commit: 1b2c8b267ff3c9a8c83b7524debc637de02ee32b
