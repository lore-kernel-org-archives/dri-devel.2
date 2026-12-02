Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A49606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u8ANxVxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E377210E507;
	Wed,  2 Dec 2026 10:18:53 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011007.outbound.protection.outlook.com [52.101.57.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E99F10E435
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:17:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jlPTqk2cUp+G3DwFA2xF8xgNXAmJGyy+VpN4bYJLrfuts3403mimECqVSCejZHOrOblPgt0PBdpPc541z1FNZHZyK+EccsAeEluStylkl+FVpjAHQmeMHXS17NtLNv95nYFTt0+n+uvEOFxJHzWhTToX0h/h1VkaUGntaU3oPNOdZG69nFs3Ez/05jeT9unkX4+OeBJ1DUwlYdMrbIg/onqPyDNIAK+mn/5uikZbbj2RVeGuOtDR988diiK331SbgnAV8XaR4gFkT6AF0UuFjoeSUTFw8sqrATkFzH3m4qg5FcDXwO4i1ymDtbtLDBPgpU3FvzDMQoibPomyniWi9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lBJD3rxAPNdZV3n8V0CVQPYltwQUNXuFM1EIzlSyKNM=;
 b=zKCXEo5ld1PVvQC9HoA/EVXLfk7YmwyM3JTF35uFuLvqoZDtWUVSUW1+3grgN8Wjp0djbG2poosKFHWwicky7bPU9Q6uzVjOugBbo93l1DpTimyWskWt0Xpy/PSIo3hKzaSuwKtUFH29I9zGXBLOJmBiLKlRecWKCXpVx31TadnZW9ByLGjhORQco3nVlLCblQFqt8AB8ghQxFcxGdhPafOwEdW2svww7iTgerjEaRQ5TmCIKh5Qp0kLx8EzwNOk9mH/6pfRYWP5qZ6/wxHQ01KXcaOdEUyxHDewnR3PYv8dvvyqYeqxOSzn7Jt34HmHnEMgElYGK11IbsZ8Th8WZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=collabora.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lBJD3rxAPNdZV3n8V0CVQPYltwQUNXuFM1EIzlSyKNM=;
 b=u8ANxVxvt2vOIeI9DnM7A6pmcTki1q+UdRTkJzMb7uxsbL9ghJ2tjl2LnY9AJm5jKOnG7Rl6PmThdOTw63kNabiAQbiUzdDf+Lp265Mfnk3LnTNoo0oytEsmeIBktxNGbyLOIj3sCtIJU0acEvhh95fTGmV9yXuCXENRRm6RLjk=
Received: from CY8PR12CA0022.namprd12.prod.outlook.com (2603:10b6:930:4e::17)
 by MW4PR12MB6825.namprd12.prod.outlook.com (2603:10b6:303:20d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 10:17:16 +0000
Received: from CY5PEPF00000E78.namprd02.prod.outlook.com
 (2603:10b6:930:4e:cafe::aa) by CY8PR12CA0022.outlook.office365.com
 (2603:10b6:930:4e::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 10:17:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E78.mail.protection.outlook.com (10.167.247.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 10:17:15 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:17:10 -0600
From: Honglei Huang <honghuan@amd.com>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>
CC: Gurchetan Singh <gurchetansingh@chromium.org>, Chia-I Wu
 <olvaffe@gmail.com>, Ray Huang <Ray.Huang@amd.com>,
 <dri-devel@lists.freedesktop.org>, <virtualization@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, Honglei Huang <honghuan@amd.com>
Subject: [PATCH v11 0/4] drm/virtio: userptr blobs for native-context compute
Date: Wed, 2 Dec 2026 18:16:54 +0800
Message-ID: <20261202101658.1209083-1-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E78:EE_|MW4PR12MB6825:EE_
X-MS-Office365-Filtering-Correlation-Id: de935c65-d408-427e-4e63-08df505d704c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|6133799003|18002099003|13003099007|261021130227099003|11063799006|10067099003|261021121427099003|261022113327099003|56012099006|261022115727099003|261022075727099003|261022105027099003|261026140227099003|261026135527099003|261026130827099003|261028144727099003|261021135927099003|261009221227099003|261009223327099003|261009223027099003|261102130727099003|261009220027099003|261009221727099003|261026121527099003|261021133027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: E2NwDAy/JGbdYCWzJy8tjHV8HqgEVmJ4SMLerS670zUwoitXoHPsRdS4loT/PTruHJ1a1V7/sVtBs64vxlCru8QoEZu7kY51plZzH3dxRJIvn7q4TsBt9yp4AQ6Y+o7tc9aKPIGzRufzLtawghzRpBWX1EfuWWXsJry0tvUNLX2PL8yFPtA0YrmbJTVPzPlKM35DI8dHCW+/iiKUlHl9Jx3Vw07lOgu/B8hJUrC8mkhT1tmV8KA4NfBPDw9lQgnMtjuPvVPvMl+dJza/jShwfnTWvh2nI9K+3E8FJUoIX+MmHCJmFMG3lRBfKEOLE8HP8i8TmTZLEXv0LvwyWiMK9Fe5F4F3BnxC9eg6kFbntb9xu2bVw0/KLO6VKzeyPkDVKFMK3zuLaWNKrDsJgyGDNMtwEwqFzcSu4KZF0uzByXT0L2n28NXJrBlP6q0FKWtmNDpuu/ZTWxb77gP4iWZLQAUYEw6d6AWyO3YXWV+XLVlCt4EfAJPJvaluUdasi3C5dFOaCAkrc9OH8WHJYvrpr90lo90wi594GV2cLB0rdwFxtYwRTmSyINXO6LxPqfi0eoLjoxt8ytSqNveLk3+Hm34+V5BtJWQPVWZbCUQkoLYZWCDwP6Ruzyy3js8RH++NmTmLZuDk4qmuZw9UwitDdQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(6133799003)(18002099003)(13003099007)(261021130227099003)(11063799006)(10067099003)(261021121427099003)(261022113327099003)(56012099006)(261022115727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026135527099003)(261026130827099003)(261028144727099003)(261021135927099003)(261009221227099003)(261009223327099003)(261009223027099003)(261102130727099003)(261009220027099003)(261009221727099003)(261026121527099003)(261021133027099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CpqBlF+1qG1LMLYKbo2asAPfNvF7FH4ICs68SzOS+DQirXZhYeOXQD8kM+HSIK2lsWGXge/9t9hv92YGGrIpY66Zbf9hVQRMxfSXJi9VgOwKScL3VyRIUvCVMtRwHTlAB8hKMBcIch6cQEiq4K32OXNiAsy/kPzeq6eygwBDsqqadp+shgclfIrG7AGEi+SvznYzh8WMir2EmMw8bcgBGPWCD96MSms30VVMbA3lEZablZ7fqraFGKC3NJWqi3ygf9wiyFfRZg5Q8UXKMIy/OcIlUv9ReXYU6KN1TkFh84gTaY2oYOeiUFX/+VqtY84gIqras2W7HXmbXrn6pbW72w4TN+srQnznXrgOzs/WJhIRaihiOKI0ZKQ4iqdmpwaXnO7GHLZB+UYk64DpWrJBWbSQ6xFkjEpb7atoPWr2IijWJGixr/ojvbphBr3WidiA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:17:15.5243 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de935c65-d408-427e-4e63-08df505d704c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E78.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6825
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds virtio-gpu userptr support for ROCm native compute
contexts. The guest kernel pins an existing userspace mapping with
FOLL_LONGTERM and exposes it to the host as ordinary CREATE_BLOB
backing entries, avoiding a second shmem allocation and memcpy.

A non-zero userptr field selects that path. Probe
VIRTGPU_PARAM_USERPTR before using the field so an older guest kernel
rejects the request instead of silently creating a shmem blob.

See overall detail in virglrenderer pr [1].
virtio spec change request in: [2].

Patches overview:
1. Add VIRTIO_GPU_CAPSET_ROCM capability for compute workloads
2. Extend DRM/virtio UAPI with userptr, PARAM_USERPTR,
   USE_READONLY, and F_BLOB_READONLY
3. Implement core userptr functionality with page management
4. Wire blob ioctl creation to userptr objects and probe the
   readonly feature

V11 changes:
- Drop RFC (Dmitry) and rebase onto drm-misc-next 5ce32a0c94a8.
- Round blob sizes up to the host/guest page size [3] (Dmitry).
- Round userptr sizes up to PAGE_SIZE like shmem and VRAM (Dmitry).
- Remap userptr DMA on every hibernation restore (sashiko-bot).
- Reject userptr blobs with USE_CROSS_DEVICE (sashiko-bot).
- Keep Dmitry's Reviewed-by on patches 2-3.

V10 changes:
- Require DMA_ATTR_REQUIRE_COHERENT on create and restore mappings.
- Use drm_gem_object_put() after UUID assignment or handle creation
  failure.
- Drop the new_pinned < 0 check.
- Validate the userptr address against the host's blob_alignment in
  verify_blob().

V9 changes:
- Marked series RFC pending a virtio-gpu spec update for
  F_BLOB_READONLY / BLOB_FLAG_USE_READONLY (Odaki)
- Moved VIRTIO_GPU_CAPSET_ROCM/VIRTGPU_DRM_CAPSET_ROCM from ID 8 to
  10 to avoid the gfxstream/rutabaga_gfx 7-9 collision (Odaki)
- Added the missing VIRTGPU_DRM_CAPSET_ROCM alias (Odaki, sashiko-bot)
- Dropped the kernel/guest-internal wire-flag comment from the UAPI
  header and reworded "Guest VA" to "address" in the userptr field
  comment (Odaki)
- Fixed a BUG() on every virtio-gpu probe: VIRTIO_GPU_F_BLOB_READONLY
  was queried with virtio_has_feature() but never added to the
  driver's features[] array (Odaki)
- Removed the dead TRANSFER_TO_HOST userptr DMA-sync branches added
  to virtgpu_vq.c; verify_blob() already rejects VIRTGPU_BLOB_MEM_GUEST
  for that ioctl, so the branches were unreachable (Odaki)
- Documented the DMA mapping and bounce buffer behavior of
  virtio_gpu_userptr_restore() and dropped the zero-copy claim from
  the commit title and message (Odaki)

V8 changes:
- Drop guest-only USERPTR ioctl flags; a non-zero userptr field
  selects the path
- Add VIRTGPU_PARAM_USERPTR so older kernels do not silently
  ignore the new field
- Request GPU-readonly backing with virtio wire flag USE_READONLY
- Accept USE_READONLY and omit FOLL_WRITE only if the host
  advertised VIRTIO_GPU_F_BLOB_READONLY
- Restore userptr blobs after hibernation without the shmem path

V7 changes:
- Mask guest-only DRM flags out of CREATE_BLOB wire blob_flags
- Clear userptr->pages after pin failure to avoid double-free
- DMA-map userptr SG only when virtio_gpu_use_dma_api() is required
- Use DMA_TO_DEVICE for readonly blobs
- Sync userptr SG for the device on TRANSFER_TO_HOST
- Mark writable pages dirty when unpinning
- Reject USERPTR unless blob_mem is VIRTGPU_BLOB_MEM_GUEST
- Disallow PRIME export of userptr objects
- Note that CAPSET_ROCM uses ID 8 because ID 7 is taken by VIRCL

V6 changes:
- Rebase onto drm-misc-next
- Keep USE_USERPTR / USERPTR_RDONLY as guest-only DRM flags; drop the
  virtio wire-header patch (5 patches down to 4)
- Fix userptr lifetime, DMA mapping, memlock accounting, alignment
  checks, and PRIME SG export
- Updated corresponding cover letter and commit messages

V5 changes:
    - Add VIRTIO_GPU_BLOB_FLAG_USERPTR_RDONLY definition to patch 2
    - Dropped unused VIRTIO_GPU_F_RESOURCE_USERPTR feature bit in patch 2
    - Included VIRTIO_GPU_BLOB_FLAG_USERPTR_RDONLY in 
      VIRTGPU_BLOB_FLAG_USE_MASK in patch 5
    - Add check for userptr feature in patch 5 before creating userptr blob resource
    - Updated corresponding cover letter and commit messages

V4 changes:
    - Renamed VIRTIO_GPU_CAPSET_HSAKMT to VIRTIO_GPU_CAPSET_ROCM
    - Remove userptr feature probing cause it can reuse the guest
      blob resource code path, reduce patch count from 6 to 5
    - Updated corresponding commit messages
    - Consolidated userptr feature detection in final patch
    - Update corresponding cover letter content

V3 changes:
    - Split into focused patches for easier review
    - Removed complex interval tree userptr management
    - Simplified resource creation without deduplication
    - Added VIRTGPU_PARAM_RESOURCE_USERPTR for feature detection
    - Improved UAPI documentation and error handling
    - Removed MMU notifier dependencies for simplicity
    - Fixed resource lifecycle management issues

V2: - Split add HSAKMT context and blob userptr resource to two patches.
    - Remove MMU notifier related patches, cause use not moveable user space
      memory with MMU notifier is not a good idea.
    - Remove HSAKMT context check when create context, let all the context
      support the userptr feature.
    - Remove MMU notifier related content in cover letter.
    - Add more comments  for patch 6 in cover letter.

[1]: https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708
[2]: https://lore.kernel.org/virtio-comment/20261202095728.1127178-1-honghuan@amd.com/
[3]: https://lore.kernel.org/dri-devel/6c0f26af-e363-46b8-b3b9-8d3910297dc0@collabora.com/

Honglei Huang (4):
  drm/virtio: add VIRTIO_GPU_CAPSET_ROCM capability
  drm/virtio: add userptr blob resource to the UAPI
  drm/virtio: implement userptr resource support
  drm/virtio: wire blob ioctl creation to userptr objects

 drivers/gpu/drm/virtio/Makefile          |   3 +-
 drivers/gpu/drm/virtio/virtgpu_debugfs.c |   1 +
 drivers/gpu/drm/virtio/virtgpu_drv.c     |   1 +
 drivers/gpu/drm/virtio/virtgpu_drv.h     |  42 +++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c   |  52 +++-
 drivers/gpu/drm/virtio/virtgpu_kms.c     |   8 +-
 drivers/gpu/drm/virtio/virtgpu_object.c  |  22 ++
 drivers/gpu/drm/virtio/virtgpu_userptr.c | 352 +++++++++++++++++++++++
 include/uapi/drm/virtgpu_drm.h           |  12 +
 include/uapi/linux/virtio_gpu.h          |   6 +
 10 files changed, 488 insertions(+), 11 deletions(-)
 create mode 100644 drivers/gpu/drm/virtio/virtgpu_userptr.c


base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.34.1

