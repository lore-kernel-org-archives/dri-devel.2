Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEDA606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QLGHsN4e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 154BB1131B6;
	Fri, 11 Dec 2026 17:35:45 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 133B510EE48
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:35:36 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E55D11682;
 Fri, 11 Dec 2026 09:35:32 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D1CB33F7B4;
 Fri, 11 Dec 2026 09:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797010535; bh=ZsyZYtVOILkDiBoFyo+oVpvZvCsQ7701B9YfGr8dUIU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=QLGHsN4egXJCk9Upi1yFcg14GS5CPR/o0eytJkOL5ME4sTlF3GPzu4GGGb3HbKqhN
 eTeKdjLbDZJwpvGbIpuXZUHH/Uapff/80W/iOsKd1HoJyubnDKjYpQSyy1CXUlZZ19
 cSGalWwBmeqh0HovBLxF+wI2ETulwUWDBFaW++e8=
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Florent Tomasin <florent.tomasin@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Laura Nao <laura.nao@collabora.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/5] drm/panthor: Allow overwriting of the VM's AS ID
Date: Fri, 11 Dec 2026 17:35:05 +0000
Message-ID: <20261211173508.259296-3-liviu.dudau@arm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211173508.259296-1-liviu.dudau@arm.com>
References: <20261211173508.259296-1-liviu.dudau@arm.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upcoming new firmware interface allows a larger number of groups
but the number of AS IDs stays the same, so we need to have the
ability to overwrite the ID when we make the VM active in order
to force a given identifier.

Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_fw.c    |  4 ++--
 drivers/gpu/drm/panthor/panthor_mmu.c   | 10 ++++++++--
 drivers/gpu/drm/panthor/panthor_mmu.h   |  2 +-
 drivers/gpu/drm/panthor/panthor_sched.c |  2 +-
 4 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
index e12babaf408f8..2f3601ae2bca1 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.c
+++ b/drivers/gpu/drm/panthor/panthor_fw.c
@@ -1304,7 +1304,7 @@ int panthor_fw_post_reset(struct panthor_device *ptdev)
 	int ret;
 
 	/* Make the MCU VM active. */
-	ret = panthor_vm_active(ptdev->fw->vm);
+	ret = panthor_vm_active(ptdev->fw->vm, 0);
 	if (ret)
 		return ret;
 
@@ -1580,7 +1580,7 @@ int panthor_fw_init(struct panthor_device *ptdev)
 	if (ret)
 		goto err_unplug_fw;
 
-	ret = panthor_vm_active(fw->vm);
+	ret = panthor_vm_active(fw->vm, 0);
 	if (ret)
 		goto err_unplug_fw;
 
diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
index 718160c0779ae..b986daf5de2a2 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.c
+++ b/drivers/gpu/drm/panthor/panthor_mmu.c
@@ -698,12 +698,15 @@ static void panthor_vm_release_as_locked(struct panthor_vm *vm)
 /**
  * panthor_vm_active() - Flag a VM as active
  * @vm: VM to flag as active.
+ * @as_id: override the AS ID to assign to the VM if non-zero.
  *
  * Assigns an address space to a VM so it can be used by the GPU/MCU.
+ * If the specified @as_id is non-zero, use it to give an AS ID to
+ * the VM rather than finding the first available one.
  *
  * Return: 0 on success, a negative error code otherwise.
  */
-int panthor_vm_active(struct panthor_vm *vm)
+int panthor_vm_active(struct panthor_vm *vm, u32 as_id)
 {
 	struct panthor_device *ptdev = vm->ptdev;
 	u32 va_bits = GPU_MMU_FEATURES_VA_BITS(ptdev->gpu_info.mmu_features);
@@ -753,7 +756,10 @@ int panthor_vm_active(struct panthor_vm *vm)
 		drm_WARN_ON(&ptdev->base, ptdev->mmu->as.alloc_mask & BIT(0));
 		as = 0;
 	} else {
-		as = ffz(ptdev->mmu->as.alloc_mask | BIT(0));
+		if (!as_id)
+			as = ffz(ptdev->mmu->as.alloc_mask | BIT(0));
+		else
+			as = as_id;
 	}
 
 	if (!(BIT(as) & ptdev->gpu_info.as_present)) {
diff --git a/drivers/gpu/drm/panthor/panthor_mmu.h b/drivers/gpu/drm/panthor/panthor_mmu.h
index abc36e7204be0..3e369124e04b5 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.h
+++ b/drivers/gpu/drm/panthor/panthor_mmu.h
@@ -30,7 +30,7 @@ int panthor_vm_unmap_range(struct panthor_vm *vm, u64 va, u64 size);
 struct panthor_gem_object *
 panthor_vm_get_bo_for_va(struct panthor_vm *vm, u64 va, u64 *bo_offset);
 
-int panthor_vm_active(struct panthor_vm *vm);
+int panthor_vm_active(struct panthor_vm *vm, u32 as_id);
 void panthor_vm_idle(struct panthor_vm *vm);
 u32 panthor_vm_page_size(struct panthor_vm *vm);
 int panthor_vm_as(struct panthor_vm *vm);
diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
index 1cb8a82e565a3..545e7ad920f44 100644
--- a/drivers/gpu/drm/panthor/panthor_sched.c
+++ b/drivers/gpu/drm/panthor/panthor_sched.c
@@ -1922,7 +1922,7 @@ group_bind_locked(struct panthor_group *group, u32 csg_id)
 			ptdev->scheduler->csg_slots[csg_id].group))
 		return -EINVAL;
 
-	ret = panthor_vm_active(group->vm);
+	ret = panthor_vm_active(group->vm, 0);
 	if (ret)
 		return ret;
 
-- 
2.56.1

