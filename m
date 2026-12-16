Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA931606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUhcVFi/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41322112401;
	Wed, 16 Dec 2026 00:27:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4104A112401
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:27:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 048EE45767;
 Wed, 16 Dec 2026 00:27:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58451F0156F;
 Wed, 16 Dec 2026 00:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797380820;
 bh=qeXG7PIz/qeWmeIEEHsy/VyK7UFBi9apPqOSxSPeSpI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PUhcVFi/LRBoelFqTlqcFEq5YIt+Vgf/W+tK4Dxhl2mLvZ2uzj4kIXDEQ4rMg2zj4
 oOTyKrk5fjYQosb2JgfO8invV3SjatP2Km+LSXXXCfmt0qCIS0kqQialBqsfDpHxM+
 yolSM8nNDsaycMaEjdR9haNXMqyc6+SI0n/GtFBLDS62znFxciX/J1C1t/IGJlgSMR
 B6lL9SS1D/yAgNYDqnT7M1Dh+N9GX/tZ4WvCYF7Npz72MYJGkXf07s8AFgaodvte9u
 49QADJ2n85UUBrL7t7uW8SX4AzfDbyX5lMBriC+ICn+gz8vpWpd5fKQRjMaob3GMln
 nXmyr/cC/5/OA==
Message-ID: <sashiko-outbox-271701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/tyr: mark vm unusable for pgtable failures
To: "Deborah Brouwer" <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261215-b4-mark_unusable-v1-1-703dc8bc8c6b@collabora.com>
References: <20261215-b4-mark_unusable-v1-1-703dc8bc8c6b@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:27:00 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/tyr: vm_bind_exec_op() leaves VM usable after partial
  sm_map/sm_unmap failure
--

commit 2d3c70fd30882865ae7d4180bfbe6467ca91cfab
Author: Deborah Brouwer <deborah.brouwer@collabora.com>

drm/tyr: mark vm unusable for pgtable failures

This commit moves vm.mark_unusable() out of vm_bind_exec_op() and into
GpuVmData::mark_failed() so the VM is marked unusable under the
gpuvm_unique lock and only on page-table update failures.

Link: https://sashiko.dev/#/patchset/20261215-tyr-ioctls-v8-0-d37cfdea70e6%=
40linux.dev?part=3D8

> diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
> index fc2e811e332a0..6fcb96f437241 100644
> --- a/drivers/gpu/drm/tyr/file.rs
> +++ b/drivers/gpu/drm/tyr/file.rs
> @@ -429,7 +429,6 @@ fn vm_bind_exec_op(vm: &Vm<'_, '_>, file: &TyrDrmFile=
, op: &VmBindOp) -> Result
>                  return Err(EINVAL);
>              }
>              vm.map_bo_range(&bo, op.bo_offset, op.size, op.va, map_flags)
> -                .inspect_err(|_| vm.mark_unusable())
>          }
>          Ok(VmBindOpType::Unmap) =3D> {
>              // Unmap must not carry map-specific flags or BO references.
> @@ -444,7 +443,6 @@ fn vm_bind_exec_op(vm: &Vm<'_, '_>, file: &TyrDrmFile=
, op: &VmBindOp) -> Result
>                  return Err(EINVAL);
>              }
>              vm.unmap_range(op.va, op.size)
> -                .inspect_err(|_| vm.mark_unusable())
>          }
>          Err(_) =3D> {
>              dev_dbg!(

[Severity: Medium]
Can removing mark_unusable() here leave a VM marked usable after sm_map()
or sm_unmap() has already removed overlapping mappings?

__drm_gpuvm_sm_map() unmaps or remaps overlapping VAs before calling
GpuVmData::sm_step_map().  If op.obj().sg_table() fails there during lazy
page allocation or DMA mapping, sm_step_map() returns an error without
calling mark_failed(), and PtUpdateContext::drop() flushes the removals.

The same gap exists if sm_step_map() returns EINVAL for a short SG table
after a successful rollback pt_unmap(), or if sm_step_remap() fails in
context.extend_lock() on a later overlapping VA during a multi-VA map or
unmap.  Existing mappings are lost while the VM stays marked usable.

Marking the VM unusable on any error from sm_map() or sm_unmap() inside
Vm::exec_op() while gpuvm_unique is held would cover these partial
failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-mark_un=
usable-v1-1-703dc8bc8c6b@collabora.com?part=3D1
