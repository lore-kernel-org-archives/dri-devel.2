Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F9D606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6B0410EDC4;
	Mon, 21 Dec 2026 08:36:16 +0000 (UTC)
X-Greylist: delayed 377 seconds by postgrey-1.36 at gabe;
 Mon, 21 Dec 2026 05:05:59 UTC
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F34810E00A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:05:59 +0000 (UTC)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-05 (Coremail) with SMTP id zQCowADX_EULsihrlXaBAA--.1277S16;
 Mon, 21 Dec 2026 12:59:38 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: zack.rusin@broadcom.com
Cc: bcm-kernel-feedback-list@broadcom.com, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/vmwgfx: use atomic_set_release() in vmw_vkms_unlock()
Date: Mon, 21 Dec 2026 04:58:51 -0000
Message-ID: <179782913186.3824460.1205078058185312619@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowADX_EULsihrlXaBAA--.1277S16
X-Coremail-Antispam: 1UD129KBjvJXoWxWFW8KFW7tF48tF1xXF1DJrb_yoWrtr4fpr
 42g3yDKr4UXrykKa97KayUu3ZxtanYya43CrZFk3sxZa1Fkr45W3Wktay29Fyqyr13t3s7
 WrnrG3y7Ca45ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUPSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
 jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
 8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
 87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
 8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4l
 Yx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
 Avz4vE14v_Gryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
 x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r
 17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
 7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
 WxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7I
 UYVyIUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

`vmw_vkms_unlock()` in `drivers/gpu/drm/vmwgfx/vmwgfx_vkms.c` releases `du->vkms.atomic_lock` via plain `atomic_set(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED)`, whereas the matching lock operations (`vmw_vkms_modeset_lock`, `vmw_vkms_modeset_lock_relaxed`, and `vmw_vkms_vblank_trylock`) acquire it via `atomic_cmpxchg()`. On AArch64 and RISC-V, `atomic_set()` provides no release barrier and no compiler barrier against non-volatile accesses, and `aarch64-linux-gnu-gcc 13.3.0 -O2` actively hoists the `str wzr` unlock store *before* critical-section stores such as `du->vkms.crc_enabled = enabled`.

Affected code:
Commit: `c7e6e95444f8ce006354c276220cbcf1948d086a` (unchanged at upstream HEAD `1e61db4fe7c354e8414e0ea90424301678ab0d41`)  
File: `drivers/gpu/drm/vmwgfx/vmwgfx_vkms.c:584-604` (callers at lines 168-174, 316-342, 447-451)

```c
void
vmw_vkms_unlock(struct drm_crtc *crtc)
{
	struct vmw_display_unit *du = vmw_crtc_to_du(crtc);

	/* Release flag; mark it as unlocked. */
	atomic_set(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED);
}
```

Impact:
On AArch64 and RISC-V SMP systems, `atomic_set()` maps to `WRITE_ONCE()`, which has neither hardware release ordering nor a compiler memory barrier against ordinary critical-section stores (`du->vkms.crc_enabled`, `du->vkms.surface`). A concurrent caller acquiring `atomic_lock` via `atomic_cmpxchg()` (`vmw_vkms_vblank_trylock` or `vmw_vkms_modeset_lock`) can enter its critical section and observe stale `du->vkms.surface` or `du->vkms.crc_enabled` values.

Verification:
- `herd7` 7.58 (`aarch64.cat` and `riscv.cat`, `repro_aa64.litmus` and `repro_rv64.litmus`):
  - Before (`str wzr` / `sw zero` unlock): `Sometimes 3 4` on both AArch64 and RISC-V (acquirer wins `atomic_cmpxchg` and reads stale `crit=0`).
  - After (`stlr wzr` / `fence rw,w; sw zero` unlock): `Never 0 4` on both AArch64 and RISC-V.
- Cross-compiled `repro.c` (modeling `vkms->crc_enabled = enabled; atomic_set(&vkms->atomic_lock, 0);` vs `atomic_set_release`) with `aarch64-linux-gnu-gcc 13.3.0 -O2 -S` and `riscv64-linux-gnu-gcc 13.3.0 -O2 -S`:
  - Before (AA64): GCC 13.3.0 reorders the unlock **before** the critical-section write (`str wzr, [x0]` followed by `strb w1, [x0, 4]`); RV64 emits `sb a1,4(a0); sw zero,0(a0)` with no fence.
  - After (`atomic_set_release`): AA64 emits `strb w1, [x0, 4]; stlr wzr, [x0]`; RV64 emits `sb a1,4(a0); fence rw,w; sw zero,0(a0)`.
- Full Linux kernel build and `vmwgfx` runtime tests were not run; `git apply --check` passes cleanly on commit `c7e6e95444`.

Fix:
Replace `atomic_set(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED);` with `atomic_set_release(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED);` in `vmw_vkms_unlock()`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_vkms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_vkms.c
@@ -600,5 +600,5 @@
 	struct vmw_display_unit *du = vmw_crtc_to_du(crtc);
 
 	/* Release flag; mark it as unlocked. */
-	atomic_set(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED);
+	atomic_set_release(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED);
 }

--- repro.c ---
#include <stdbool.h>
typedef struct { int counter; } atomic_t;
#define WRITE_ONCE(x, val) (*(volatile typeof(x) *)&(x) = (val))
#define atomic_set(v, i) WRITE_ONCE((v)->counter, (i))
#define atomic_set_release(v, i) __atomic_store_n(&(v)->counter, (i), __ATOMIC_RELEASE)

struct vmw_vkms {
    atomic_t atomic_lock;
    bool crc_enabled;
    int extra;
};

void helper_unlock_bug(struct vmw_vkms *vkms, bool enabled) {
    vkms->crc_enabled = enabled;
    atomic_set(&vkms->atomic_lock, 0);
}

void helper_unlock_fix(struct vmw_vkms *vkms, bool enabled) {
    vkms->crc_enabled = enabled;
    atomic_set_release(&vkms->atomic_lock, 0);
}

--- repro_aa64.litmus ---
AArch64 VKMS-Unlock-Bug
{ lock=1; crit=0; 0:X1=crit; 0:X3=lock; 1:X1=lock; 1:X3=crit; }
 P0          | P1               ;
 MOV W0,#1   | MOV W2,#1        ;
 STR W0,[X1] | L1:              ;
 STR WZR,[X3]| LDAXR W0,[X1]    ;
             | CBNZ W0,L2       ;
             | STLXR W4,W2,[X1] ;
             | CBNZ W4,L1       ;
             | LDR W5,[X3]      ;
             | L2:              ;
exists (1:X0=0 /\ 1:X4=0 /\ 1:X5=0)

--- repro_rv64.litmus ---
RISCV VKMS-Unlock-Bug
{ lock=1; crit=0; 0:x6=crit; 0:x8=lock; 1:x6=lock; 1:x8=crit; }
 P0          | P1                    ;
 li x5,1     | li x7,1               ;
 sw x5,0(x6) | L1:                   ;
 sw x0,0(x8) | lr.w.aq x5,(x6)       ;
             | bne x5,x0,L2          ;
             | sc.w.rl x9,x7,(x6)    ;
             | bne x9,x0,L1          ;
             | lw x10,0(x8)          ;
             | L2:                   ;
exists (1:x5=0 /\ 1:x9=0 /\ 1:x10=0)

