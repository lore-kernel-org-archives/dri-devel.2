Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9173E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPm1Gob5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0490D10E30C;
	Mon, 21 Dec 2026 08:48:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4018010E30C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:48:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0E4C040283;
 Mon, 21 Dec 2026 08:48:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B081F000D9;
 Mon, 21 Dec 2026 08:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797842880;
 bh=5SLtt/aOPxAzrNnj6IT7NPIU5zpnXZK7+Rl6/ixBgog=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GPm1Gob5de9yHVIpyyRTLvyh2uT0BtSXzgDp/MvXn5mL3nnFLSbSjrBwi3Iwb6ScE
 jxrmu+8BhP8Q+XMzJpra+HnNiBKP+thaoP9KIA7V86tSABTh0awRq3fbFDplQL8kGW
 hZgt2B6oGu1EcRq7LUXlz7PuudKxpNp6fsRg0fKTwwfCqdKKeCgrGBmkjFcPbJvWC2
 xtp6ZQcvVXQlBNqPMNHAmjrgggD9KcKHE+5ZLWWHSJx2znT3gaVNJa2mlVPX6OqpUv
 8QDAApVRccBOI/ecaCQBaDXwuL8xrjIBvLcNl/AwygUloLpLMExypI7ug8mr1s14/x
 QiY3U75fa/SGg==
Message-ID: <sashiko-outbox-281265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/vmwgfx: use atomic_set_release() in vmw_vkms_unlock()
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <179782913186.3824460.1205078058185312619@otcaix.iscas.ac.cn>
References: <179782913186.3824460.1205078058185312619@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:48:00 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/vmwgfx: missing Fixes trailer for vmw_vkms_unlock() bug fix
--

commit a547092845d65b647275d0163684fa2293dbdd76
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> drm/vmwgfx: use atomic_set_release() in vmw_vkms_unlock()
>
> `vmw_vkms_unlock()` in `drivers/gpu/drm/vmwgfx/vmwgfx_vkms.c` releases `d=
u->vkms.atomic_lock` via plain `atomic_set(&du->vkms.atomic_lock, VMW_VKMS_=
LOCK_UNLOCKED)`, whereas the matching lock operations (`vmw_vkms_modeset_lo=
ck`, `vmw_vkms_modeset_lock_relaxed`, and `vmw_vkms_vblank_trylock`) acquir=
e it via `atomic_cmpxchg()`. On AArch64 and RISC-V, `atomic_set()` provides=
 no release barrier and no compiler barrier against non-volatile accesses, =
and `aarch64-linux-gnu-gcc 13.3.0 -O2` actively hoists the `str wzr` unlock=
 store *before* critical-section stores such as `du->vkms.crc_enabled =3D e=
nabled`.
>
> Affected code:
> Commit: `c7e6e95444f8ce006354c276220cbcf1948d086a` (unchanged at upstream=
 HEAD `1e61db4fe7c354e8414e0ea90424301678ab0d41`)
> File: `drivers/gpu/drm/vmwgfx/vmwgfx_vkms.c:584-604` (callers at lines 16=
8-174, 316-342, 447-451)
>
> ```c
> void
> vmw_vkms_unlock(struct drm_crtc *crtc)
> {
>         struct vmw_display_unit *du =3D vmw_crtc_to_du(crtc);
>
>         /* Release flag; mark it as unlocked. */
>         atomic_set(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED);
> }
> ```
>
> Impact:
> On AArch64 and RISC-V SMP systems, `atomic_set()` maps to `WRITE_ONCE()`,=
 which has neither hardware release ordering nor a compiler memory barrier =
against ordinary critical-section stores (`du->vkms.crc_enabled`, `du->vkms=
.surface`). A concurrent caller acquiring `atomic_lock` via `atomic_cmpxchg=
()` (`vmw_vkms_vblank_trylock` or `vmw_vkms_modeset_lock`) can enter its cr=
itical section and observe stale `du->vkms.surface` or `du->vkms.crc_enable=
d` values.
>
> Verification:
> - `herd7` 7.58 (`aarch64.cat` and `riscv.cat`, `repro_aa64.litmus` and `r=
epro_rv64.litmus`):
>   - Before (`str wzr` / `sw zero` unlock): `Sometimes 3 4` on both AArch6=
4 and RISC-V (acquirer wins `atomic_cmpxchg` and reads stale `crit=3D0`).
>   - After (`stlr wzr` / `fence rw,w; sw zero` unlock): `Never 0 4` on bot=
h AArch64 and RISC-V.
> - Cross-compiled `repro.c` (modeling `vkms->crc_enabled =3D enabled; atom=
ic_set(&vkms->atomic_lock, 0);` vs `atomic_set_release`) with `aarch64-linu=
x-gnu-gcc 13.3.0 -O2 -S` and `riscv64-linux-gnu-gcc 13.3.0 -O2 -S`:
>   - Before (AA64): GCC 13.3.0 reorders the unlock **before** the critical=
-section write (`str wzr, [x0]` followed by `strb w1, [x0, 4]`); RV64 emits=
 `sb a1,4(a0); sw zero,0(a0)` with no fence.
>   - After (`atomic_set_release`): AA64 emits `strb w1, [x0, 4]; stlr wzr,=
 [x0]`; RV64 emits `sb a1,4(a0); fence rw,w; sw zero,0(a0)`.
> - Full Linux kernel build and `vmwgfx` runtime tests were not run; `git a=
pply --check` passes cleanly on commit `c7e6e95444`.
>
> Fix:
> Replace `atomic_set(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED);` with=
 `atomic_set_release(&du->vkms.atomic_lock, VMW_VKMS_LOCK_UNLOCKED);` in `v=
mw_vkms_unlock()`.
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This looks like a bug fix for vmw_vkms_unlock().  Should this include:

  Fixes: 7b0062036c3b ("drm/vmwgfx: Implement virtual crc generation")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782913186.382446=
0.1205078058185312619@otcaix.iscas.ac.cn?part=3D1
