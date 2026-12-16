Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6C2606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD0pQw6g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36A80112942;
	Wed, 16 Dec 2026 14:03:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5084112943
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:03:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD9C640001;
 Wed, 16 Dec 2026 14:03:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0B2E1F01562;
 Wed, 16 Dec 2026 14:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429792;
 bh=KXxfr/V3lne8TzDtSzubsTEQGQe46Ov1fSIcL1tm+JA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JD0pQw6gCd/puof/h+YvA+TaNvFwA++dJ4OaM0xFemW+KJ3XvQIZjogaMo1FR5438
 ka0GIpPJnVOVjZ9cJJRDF9zEq6mTOLZTtYc9JhugPQSZyBihcpgRrcTY4UDx2u2n6M
 HiQ6P3hBMv4UYCz7/GZqR80T6S/7HjV/9Owzz9KanZKWwDsQmrh4YovHfUMCnGYU1w
 f7fnhj9gLw4Rw1vPsmZL3unEE/KYOozcTQTPjBuaDVu1qyT8QqtP6ePgySLftRFMVW
 b0QRfGydNU9k+iSEUXrSd6xzlR+1l8N9eaFySqrV0ur0gR8XVfx3UN8vEtf4P2mpZg
 y3Kj/9NEamB7w==
Message-ID: <sashiko-outbox-273147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/qxl: validate relocation destination offsets
To: "Zhou Qiuyue" <n0ps1edzz@gmail.com>, dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
 "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216134923.1030-1-n0ps1edzz@gmail.com>
References: <179240154188.24976.18308245375219473922@gmail.com>
 <20261216134923.1030-1-n0ps1edzz@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:03:11 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/qxl: cmd_bo reloc check uses command_size instead of
  RELEASE_SIZE
- [Medium] drm/qxl: page-straddling reloc check breaks packed UAPI and
  leaks PAGE_SIZE
- [Low] drm/qxl: missing Fixes tag for 2bcbc706dfa0 in
  qxl_release_alloc() change
--

commit 7dc68f6c2534678f940a2a5924df40156737e7cc
Author: Zhou Qiuyue <n0ps1edzz@gmail.com>

> drm/qxl: validate relocation destination offsets
>
> The QXL execbuffer ioctl lets userspace request relocations into a
> destination buffer object at an arbitrary offset.  The offset is not
> validated against the size of that object, and it is truncated before
> being used, so the relocation write can escape the object.
>
> Keep the destination offset wide and validate the complete 4- or 8-byte
> write against the destination object.  QXL protocol structures are
> packed, so permit unaligned fields while rejecting writes that cross the
> single mapped page.  Use put_unaligned() when applying valid relocations.
>
> For relocations targeting the command BO, validate the relative offset
> against the current command before adding the release offset, and use
> check_add_overflow() for that addition.  This prevents writes into the
> release header or adjacent commands sharing the BO.
>
> Finally, make the fallback mapping path treat page_offset as a byte
> offset, consistently with its callers and the io-mapping path, and
> propagate mapping failures.
>
> Rejected commands free their release before a dma_fence is initialized.
> Zero-initialize the release allocation as required by
> dma_fence_was_initialized(), which tests a flag in the embedded fence.
> Otherwise stale kmalloc contents can make the error path signal an
> uninitialized fence and spin on a stale lock pointer.
>
> OpenAI Codex was used to review the public v3 feedback and prepare the
> code and changelog.  Its inputs were the v3 patch, the public review,
> and the affected QXL sources.  Boundary-model tests covered object and
> command ends, packed fields, and page crossings.  The patch was also
> reconstructed against the downloaded base sources.
>
> The patch passes checkpatch.pl --strict with the sign-off check excluded
> and builds in a W=3D1 kernel.  QEMU Q35/TCG tests with one and four CPUs
> bound the QXL driver and rejected four invalid relocations at object,
> page, wide, and command-header boundaries without a kernel fault.  Full
> details are recorded in the accompanying validation report.
>
> Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>

[Severity: Low]
The qxl_release_alloc() kmalloc() to kzalloc() change fixes a regression
from 2bcbc706dfa0 ("dma-buf: add dma_fence_was_initialized function v2"),
which replaced the release->base.ops check in qxl_release_free() with
dma_fence_was_initialized(&release->base).  Should this commit also
include:

  Fixes: 2bcbc706dfa0 ("dma-buf: add dma_fence_was_initialized function v2")

> diff --git a/drivers/gpu/drm/qxl/qxl_ioctl.c b/drivers/gpu/drm/qxl/qxl_io=
ctl.c
> index 591b026ceff9c..6ded25dcf2dfb 100644
> --- a/drivers/gpu/drm/qxl/qxl_ioctl.c
> +++ b/drivers/gpu/drm/qxl/qxl_ioctl.c

[ ... ]

> @@ -204,6 +221,9 @@ static int qxl_process_single_command(struct qxl_devi=
ce *qdev,
>  	for (i =3D 0; i < cmd->relocs_num; ++i) {
>  		struct drm_qxl_reloc reloc;
>  		struct drm_qxl_reloc __user *u =3D u64_to_user_ptr(cmd->relocs);
> +		u32 reloc_size;
> +		u64 cmd_size =3D sizeof(union qxl_release_info) +
> +			       (u64)cmd->command_size;

[ ... ]

> @@ -228,7 +250,27 @@ static int qxl_process_single_command(struct qxl_dev=
ice *qdev,
>  			reloc_info[i].dst_offset =3D reloc.dst_offset;
>  		} else {
>  			reloc_info[i].dst_bo =3D cmd_bo;
> -			reloc_info[i].dst_offset =3D reloc.dst_offset + release->release_offs=
et;
> +			if (reloc.dst_offset < sizeof(union qxl_release_info) ||
> +			    reloc.dst_offset > cmd_size ||
> +			    reloc_size > cmd_size - reloc.dst_offset ||
> +			    check_add_overflow(reloc.dst_offset,
> +					       (u64)release->release_offset,
> +					       &reloc_info[i].dst_offset)) {
> +				DRM_DEBUG("reloc dst offset out of bounds\n");
> +				ret =3D -EINVAL;
> +				goto out_free_bos;
> +			}
> +		}

[Severity: High]
Can a command-BO relocation still overwrite adjacent commands sharing
cmd_bo?

qxl_alloc_release_reserved() ignores its size parameter and places
drawable commands at fixed 256-byte RELEASE_SIZE intervals in the shared
PAGE_SIZE BO, while qxl_process_single_command() allows cmd->command_size
up to PAGE_SIZE - sizeof(union qxl_release_info).

A command at release_offset 0 with cmd->command_size =3D 512 and a
relocation at dst_handle =3D 0, dst_offset =3D 256 passes these checks.  Th=
at
lets a DRM_AUTH user overwrite the next slot's union qxl_release_info
header so qxl_garbage_collect() frees an attacker-influenced release ID.

Bounding cmd->command_size to RELEASE_SIZE - sizeof(union
qxl_release_info) would keep each command within its own slot and match
the commit message.

> +
> +		if (reloc_info[i].dst_offset >
> +			    reloc_info[i].dst_bo->tbo.base.size ||
> +		    reloc_size > reloc_info[i].dst_bo->tbo.base.size -
> +				 reloc_info[i].dst_offset ||
> +		    offset_in_page(reloc_info[i].dst_offset) >
> +			    PAGE_SIZE - reloc_size) {
> +			DRM_DEBUG("reloc dst offset out of bounds\n");
> +			ret =3D -EINVAL;
> +			goto out_free_bos;
>  		}

[Severity: Medium]
Does rejecting page-straddling offsets break valid packed relocations in
multi-page BOs and expose host PAGE_SIZE in the UAPI?

QXL structures in qxl_dev.h are 1-byte packed, so an in-bounds relocation
in a multi-page BO (e.g. dst_offset =3D 4092 in an 8192-byte BO) can cross a
PAGE_SIZE boundary.  These worked on 64-bit contiguous mappings and now
fail with -EINVAL depending on the host page size.

Splitting a cross-page write across two adjacent mapped pages in
apply_reloc() and apply_surf_reloc() would preserve UAPI compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216134923.1030=
-1-n0ps1edzz@gmail.com?part=3D1
