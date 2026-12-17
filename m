Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A0E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJzV3UX9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E38410E4E9;
	Thu, 17 Dec 2026 10:47:55 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF70310EECC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:47:49 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f45de3b78eso1449315ad.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797504469; x=1798109269; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nCg7j2OzFlqljCFjZPbYQT1iizBvskDJsDEDNovOoYI=;
 b=qJzV3UX9fxAQOdwqc1RXg/S1WBVnk+dIVfPNwrfVupn3Nn4SjBu1F/ZOTV6smWtsX5
 7Pod6qIixlKtJhs8YlODcl+XWk5kGvwPH7rl/6FcnjkkoF50hthwaQ1kVyStYrOqzXfr
 t7gEbUBaBgTfg+y/COtWHzQAo0rsw8w6cScffu+MiJc6531H0sk3Ct7x6v2SXTuy2qOv
 e68abeM2vJiZ1E3OQ1Sp/t52+w6GEskex48mPqftQdnJE6ak3MpZb3ABx8CyH03dCTj5
 EnAk6TRWLqbz4vtuZ7laB7cBPbryo5Tc3Jetzckb5lJVuVVX0umBhRC0NDssxxsDavVr
 Elyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797504469; x=1798109269;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nCg7j2OzFlqljCFjZPbYQT1iizBvskDJsDEDNovOoYI=;
 b=cxRviOWHbkaqOXdUQgYB7Jrruy8YG/+12v8gkrj7pzV7hSfifr6zXWphM3WXw9aC7p
 GmG4IVXR+4lzdlGJPCCV85N2nJ/UfMmpZLPebgacXeg2OVcyK60WphMFlrKrx/4sCv1/
 WRZvpUcpPnF1rUIYvklV+KVEaP3LnnZOoVwplcGVMFlGyM6QJ93l61a+b07Wq+nuGYmu
 ULqrb213di255uum4U9/58nHlBLUmCUipykdEgQkX3CcWAbmQR0MrrKkeNEA0awddnNW
 h1WawCPSJz1sHdIb0nnj2NZjvP5d38CRkx+DNF3wtgcUDhVIXYd7ZCN67mveUVdnhpxz
 WRzA==
X-Forwarded-Encrypted: i=1;
 AL+hErExEhtNtPh3adTsvRmP/SZiZ6KRUKDmmXTZAu+vF5hqItkNQRqUiXF+wT3+cJ3f2dA3dWKuKZPOYtQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH6usygwXg0HqKYuvhaMYOm3itnp68CebbA8/xj7TuuSizRcMu+
 ayNA3NBUCIDT+7d743aVPwtwiOcpd4hPYRXpLVuujJLjjf7pE0x2prnl4GVbTi8Q
X-Gm-Gg: AZFdTZfJ5IIgdt4VDPDvWyog/yLvZuvTvfpT/eYDtcBR+WMw/pB6d7bwMbipcGhZgAS
 X+/yy+t5pgM7NF52IggrDpwU3m9AAIfPv6TsKEjTJ9B7uX5B5nXUWTlR6Iq/5XXfu2nkK8L0iOw
 FLwFTgUHyLRDIkBHM/viflptqkND3NdA4xLUfD04WtSvu5t2UyfQpFqbPv7Ji8IEUNeSHEbKsao
 JbBswwOb2hVia8kzFBgkMSw/HDI8DKjx2SwCmxOTVO5FQhrPjn5+92u9EPmMIkRBArGn1wqJZ96
 Q1zS4japWc6iFqUv12P/aW+GjgNq04+g4UhYrDb+dyc3tAk8Gwl5d+VJFm3Fgc/BkHrjeOxeG26
 /SBmtBKRV2UiywBGI1+/7sBXyFhgr5ppuisLql/JoJdkHtB4NjqrNzCZlmjV2veXB7VHCgSMPse
 jnErx7T/aPx0xdc5sD3oBOB8Yu/jRH84J8cRYyMyuaxGRL5EETI8GlGEEOfrmAKT9szdfblcxji
 bRahfv5QbRvgrPLqxNMJ8Csgr/tYvkyL0GOXuZ8QgGeFnIoYof72iQoMsYWu4qAcbwCI8LnhBF7
 KWrXx6GnfcObJvixshWBWYkudPyjKHy+zmQVyNmJUs8FpW2PF+zzPlMibsnwj6UxISrb
X-Received: by 2002:a17:90b:3904:b0:3b9:576f:17e9 with SMTP id
 98e67ed59e1d1-3b97002737bmr1904574a91.6.1797504469273; 
 Thu, 17 Dec 2026 02:47:49 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d7715sm15537209a91.3.2026.12.17.02.47.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:47:48 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2 0/2] drm/amdgpu/userq: fix userptr revalidation and MMU
 notifier race
Date: Thu, 17 Dec 2026 18:47:43 +0800
Message-ID: <20261217104745.583789-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This v2 series addresses all 8 issues reported by Sashiko AI review on
v1 while keeping the diff minimal and scoped to userptr VM restore:

1. Patch 1 splits eviction-fence allocation (amdgpu_evf_mgr_alloc_fence())
   and lock-safe installation (amdgpu_evf_mgr_install_fence()), fixes
   RCU old-fence ref release ordering, and annotates evf_mgr->shutdown.
2. Patch 2 fixes userptr revalidation in
   amdgpu_userq_vm_validate_and_restore_queue():
   - Validates userptr BOs from locked individual objects under &exec
     while skipping KFD-managed BOs (bo->kfd_bo != NULL) and BOs no
     longer mapped in the VM (fixing the closed wptr_obj loop and
     unlocked amdgpu_vm_bo_find() UAF).
   - Locks tracked range->bo objects across retry passes, keys the
     HMM xarray by BO pointer, checks xa_store() allocation failures,
     and avoids redundant re-faulting via notifier_seq tracking on
     struct amdgpu_ttm_tt.
   - Handles -EFAULT/-EPERM/-ESRCH (keeping PTEs cleared) and bounded
     -EAGAIN retries with delayed resume_work backoff so userqueues do
     not stall or livelock amdgpu_userq_ensure_ev_fence().
   - Reserves one BOOKKEEP fence slot per locked BO prior to acquiring
     adev->notifier_lock, verifies all userptr BOs under
     adev->notifier_lock before installing the eviction fence, and
     passes &exec.ticket to amdgpu_vm_handle_moved().

Notes:
- Compile-tested incrementally on x86_64 (W=1, CONFIG_DRM_AMDGPU=m across
  CONFIG_DRM_AMDGPU_USERPTR=y/n and CONFIG_HSA_AMD=y/n) with no new
  warnings; not hardware-tested on GFX11/GFX12.
- Authored and reviewed with AI assistance against
  agd5f/linux@amd-staging-drm-next.

Li Sheng (2):
  drm/amdgpu: split eviction fence allocation and installation
  drm/amdgpu/userq: revalidate userptr BOs from individual VM list on
    restore

 .../drm/amd/amdgpu/amdgpu_eviction_fence.c    |  58 +++-
 .../drm/amd/amdgpu/amdgpu_eviction_fence.h    |   7 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |  36 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h       |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 281 +++++++++++++++---
 5 files changed, 334 insertions(+), 54 deletions(-)

-- 
2.56.1

