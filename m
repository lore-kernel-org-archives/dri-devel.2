Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E00606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=X7iHFWqY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D36210E2DF;
	Sat, 12 Dec 2026 04:17:16 +0000 (UTC)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2EB910E004
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 04:17:09 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70a9d6dda;
 Sat, 12 Dec 2026 12:17:05 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: benh@kernel.crashing.org,
	deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: radeonfb: set pdata->rinfo before registering backlight
Date: Sat, 12 Dec 2026 12:17:02 +0800
Message-ID: <20261212041703.2912182-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26878028a03a1kunm755f1f651021c7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUgfVkMZHkxMSEpOT0lMTlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=X7iHFWqYCmefqoXL3IdoetCCEJM1TfabE8BolsHxMDpHmNSRMReq8nfIdtslu/HvlsRd3VwtjqBWrHsHkwgE8Vefn618aF1uyTydv+IGHbjouTh6trHgsuvDGWwzB6GvEMFf2o6VOpZqnSYv9+vHGmlfi2Dvmcybc1fWuZWZOBA=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=HiXcDYf/yUWDjbQy0ozRZ2DJ98FjkCR6VirtEIxLbNc=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeonfb_bl_init() publishes the backlight device with
backlight_device_register() before it fills in pdata->rinfo.  The
private data is allocated with kmalloc_obj(), which does not zero
memory, and the /sys/class/backlight/radeonblN/ node only accepts
brightness writes once backlight_device_register() returns (bd->ops
is set just before that).  Any write that lands between the
registration call returning and pdata->rinfo = rinfo executing runs
radeon_bl_update_status(), which dereferences the still-uninitialized
pdata->rinfo pointer and reads rinfo->mon1_type.

On a KASAN kernel this surfaces as a slab-use-after-free read; on a
non-KASAN kernel the same read mostly returns silently with garbage
(the pointer almost always still points at mapped memory), and faults
only if the leftover value is NULL or unmapped.  Observed on 7.3.0
(x86_64, RV100 under QEMU, reprobe while a writer was polling the new
sysfs node), KASAN build:

  BUG: KASAN: slab-use-after-free in radeon_bl_update_status+0x45/0x4a0
  Read of size 4 at addr ffff88800a30b7b0 by task sh/81
  CPU: 1 UID: 0 PID: 81 Comm: sh
  Call Trace:
   <TASK>
   radeon_bl_update_status+0x45/0x4a0
   backlight_device_set_brightness+0xf9/0x1b0
   brightness_store+0xb6/0xd0
   kernfs_fop_write_iter+0x1d7/0x280
   vfs_write+0x602/0x7d0
   ksys_write+0xc9/0x160
   do_syscall_64+0x116/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

Move the pdata->rinfo assignment, together with the pdata->negative
computation (which depends only on the function argument and fields
that probe already initialized), ahead of the registration.  The
registration-failure path is unchanged; it only frees pdata.

Fixes: 5474c120aafe78ca54bf272f7a01107c42da2b21 ("[PATCH] Rewritten backlight infrastructure for portable Apple computers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/video/fbdev/aty/radeon_backlight.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

Tested on a 7.3.0 x86_64 QEMU guest with KASAN + LOCKDEP, the driver built
from the upstream sources with include paths adjusted (out-of-tree, with
the backlight gate compiled on).  The natural window is only a few
instructions, so each run widened it by delaying the return of
backlight_device_register() with a kretprobe (2000 ms).  Without the
patch, writing brightness during the widened window hit the
use-after-free read in 3 of 4 runs; with the patch, 3 of 3 runs
completed with no report.  The patch applies cleanly to
torvalds/master b83b037f934e; on master it was verified with git am
and checkpatch --strict (no build).

A reproducer package is available privately on request.

diff --git a/drivers/video/fbdev/aty/radeon_backlight.c b/drivers/video/fbdev/aty/radeon_backlight.c
index 32d7f32db46a..c0b34f6a1f70 100644
--- a/drivers/video/fbdev/aty/radeon_backlight.c
+++ b/drivers/video/fbdev/aty/radeon_backlight.c
@@ -142,6 +142,17 @@ void radeonfb_bl_init(struct radeonfb_info *rinfo)
 		goto error;
 	}
 
+	pdata->rinfo = rinfo;
+
+	/* Pardon me for that hack... maybe some day we can figure out in what
+	 * direction backlight should work on a given panel?
+	 */
+	pdata->negative =
+		(rinfo->family != CHIP_FAMILY_RV200 &&
+		 rinfo->family != CHIP_FAMILY_RV250 &&
+		 rinfo->family != CHIP_FAMILY_RV280 &&
+		 rinfo->family != CHIP_FAMILY_RV350);
+
 	snprintf(name, sizeof(name), "radeonbl%d", rinfo->info->node);
 
 	memset(&props, 0, sizeof(struct backlight_properties));
@@ -155,17 +166,6 @@ void radeonfb_bl_init(struct radeonfb_info *rinfo)
 		goto error;
 	}
 
-	pdata->rinfo = rinfo;
-
-	/* Pardon me for that hack... maybe some day we can figure out in what
-	 * direction backlight should work on a given panel?
-	 */
-	pdata->negative =
-		(rinfo->family != CHIP_FAMILY_RV200 &&
-		 rinfo->family != CHIP_FAMILY_RV250 &&
-		 rinfo->family != CHIP_FAMILY_RV280 &&
-		 rinfo->family != CHIP_FAMILY_RV350);
-
 #ifdef CONFIG_PMAC_BACKLIGHT
 	pdata->negative = pdata->negative ||
 		of_machine_is_compatible("PowerBook4,3") ||
-- 
2.43.0

