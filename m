Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B92606A6AF
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeIuvzg0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C5D610F62E;
	Mon, 21 Dec 2026 13:37:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2C5610F62E;
 Mon, 21 Dec 2026 13:37:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 74C6C41E7B;
 Mon, 21 Dec 2026 13:37:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797860252;
 b=BJiNQbNuorU7/jhPR4nyTpGevU5QYtVMv27GzHSnqU1HhjPq7IyNZxxs3fZKP31C4hQa
 POXYC/hfHMdj7WI1wPKlpI+gKsJ+YvzHTPz8s9rrnmbloaeB8SeIorBRIfm1doeTfcnhM
 mDzioEcLAurALVSxD7Il7fbjdNQF4q6Ak781tErWhx/DTVj/zayajvlAKosqUNCLZnh18
 1jVCi6WPf84fUnI71YEn8/+/bZLOF07F0RN8/VKx/H7ZdydQtqYH7kubh6nFG9KVJJ7rz
 +QwuknmWj7riLC+j4iMPC1gVTHnjna3aJ5IGAyyzdrPHKGjBWoWALqDWKTdQb76jVQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797860252;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=2z+28g6I6ljayNzs2jtYcpSrd8I3Es0n7UuKBliXDMA=;
 b=3l5Xadtd6eDgJxcS7wysI9QfVXFlj8GNxBnYoyaowuCk+rUw1aVPPTiXqp7w4qPzOsbS
 Vxwf+Hr0vDnaQIvxIcrPxQyzb1D/r78FC7TvtknoVHFjBVBWkGSALPY6m+L+yYrPwT2Au
 X7H0d/63ZnAT2E4oXHCZsjIa4KdulD6M1fUaT5yRTFSma0jzkKDrXB+appTFBY0A2kukV
 wJRouqwvhwfmI9y+mQJaT5868UeTaBBV2Ubr6RE8gstVAdePDOcqonaLA/4TV8deGexf5
 4yGc8k1J/ab2/NOnWHWbHcT1oNtCkZ7pxF+GXObppxsIr0lukC8ZKwh2SSac8mlCahw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D22681F000D9;
 Mon, 21 Dec 2026 13:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797860252;
 bh=2z+28g6I6ljayNzs2jtYcpSrd8I3Es0n7UuKBliXDMA=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=SeIuvzg0XtCeU2aftYssidc5zfr9N/bh4kwEtOSIgKZT3uDbGCqrncW4OZkbwkSBO
 XtwC6NTKW0evCC3i6hSmWRqF6p0zluyj6UZ/JkzLZKTDdOspJYLBtbMP5WHQT1zsPr
 Bk04VVj2RwxiPa/z7EIXgaidIE26ShFc2Du1KXU5YXA09TScyo+APtOoCYiLWKs+gr
 KEdDSrDQYaK7KVN+sMlKQKq5VqCiaaOjvsa3WcDh1Mvv4arO4BkocO/LQ9i7VIwC4q
 m1IyqOG8IogSU/qM3wgmFV+ESL0U6KsMJ+f7HBzPOXLwGEyFJzz7bykmuXK32WEwhe
 AB31NXC9QUXqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 32C11562BF;
 Mon, 21 Dec 2026 13:37:31 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay
 <devnull+learn.rahul.rai.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/xe: Fix TLB invalidation signalling during GT
 reset
Date: Mon, 21 Dec 2026 19:07:29 +0530
Message-Id: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQrCMBCE4auUfXbBpDSgVxEf0maiKyWV3ViE0
 rsb9fGDmX8jgwqMzt1GilVMltLgDh1N91huYEnN5I8+OO8dZ3lznUeWssaZFYbKiyYo53jKQxh
 S6PtI7f9UtPGvfbn+ba/xgal+g7TvHzdpaFN9AAAA
X-Change-ID: 20261221-fix-tlb-inval-reset-order-fa9f565d633a
To: intel-xe@lists.freedesktop.org
Cc: Brian Nguyen <brian3.nguyen@intel.com>, linux-kernel@vger.kernel.org, 
 David Airlie <airlied@gmail.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797860249; l=1846;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=0UIQMprso5J0BPdk9Cz8fMkTH1hA7sb89CO7wZdANFM=;
 b=VvQGMGfC1uQeXry8T8p8sVg1NW7oxLS575a15F7blranl+xFt6nFWzVv8zfhOO7y6vSc5oDkw
 sWToEUwhGICD3LW7zhtZQiHP6IhlnHhCvBHVvYBNArsnUKJrSImAPtt
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Endpoint-Received: by B4 Relay for learn.rahul.rai@gmail.com/20260822
 with auth_id=970
X-Original-From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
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
Reply-To: learn.rahul.rai@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two issues allow TLB invalidation fences to signal before a GT reset
actually halts engine execution and invalidates TLBs:

1. xe_tlb_inval_reset_timeout() re-arms fence_tdr on system_wq instead
   of tlb_inval->timeout_wq (gt->ordered_wq), allowing -ETIME timeouts
   and devcoredump snapshots to overlap gt_reset_worker().
2. gt_reset_worker() calls xe_tlb_inval_reset() before do_gt_reset(),
   and -ECANCELED sends during the stopped-CT window signal immediately
   inside xe_tlb_inval_issue().

Patch 1 moves xe_tlb_inval_reset_timeout() back onto
tlb_inval->timeout_wq. Patch 2 defers -ECANCELED signalling during
gt_reset_worker() and moves xe_tlb_inval_reset() to right after
do_gt_reset() (before checking err).

Both issues were found by reading the code and have not been reproduced
on hardware. Affected objects were built with W=1, CONFIG_DRM_XE=m, and
CONFIG_DRM_XE_DEBUG=y on x86_64 with no warnings. A separate local
ARCH=um KUnit suite (with LOCKDEP and PROVE_LOCKING) passed 4/4 patched
and failed the 2 targeted subtests unpatched (plus a deprecated
system_wq warning from the workqueue core). This series and cover
letter were drafted with help from an AI coding assistant.

---
Rahul Kumar Rai (2):
      drm/xe: Re-arm TLB invalidation timeout on timeout_wq
      drm/xe: Signal TLB invalidation fences only after the GT reset

 drivers/gpu/drm/xe/xe_gt.c              |  4 ++--
 drivers/gpu/drm/xe/xe_tlb_inval.c       | 25 ++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_tlb_inval.h       |  1 +
 drivers/gpu/drm/xe/xe_tlb_inval_types.h |  6 ++++++
 4 files changed, 31 insertions(+), 5 deletions(-)
---
base-commit: a8f9a8be95dbb77993dd9cd3479485282bbfbd05
change-id: 20261221-fix-tlb-inval-reset-order-fa9f565d633a

Best regards,
--  
Rahul Kumar Rai <learn.rahul.rai@gmail.com>


