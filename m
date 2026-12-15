Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30F4606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEzffFOK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 455DF10E223;
	Tue, 15 Dec 2026 10:26:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EBAF10E8B1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:26:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C7BBA423C5;
 Tue, 15 Dec 2026 10:26:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993491F01566;
 Tue, 15 Dec 2026 10:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797330412;
 bh=b9Y4/SNJBTMoQrP7whvAA5DnOpNBcAKDvKyrJvMw8hw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eEzffFOKOb98RngVQho5plf44/jqE31iSFgmOnj1v027yK4OssZHI2BPTrzm1fZit
 jbe1xVqIQm/vH4n6BCGKI8fLFF1iW955Wf/chz6KVfyFALiT17Vq6y2QnofU7YPoRe
 8IHN0ouiKDyNaUh1u890D3vEZ02sjHftjLes7EvPpb9uLF2RIhFEiY4NGbKTiIoqRK
 2G31F4Z31jh4bU6oy4jk8cb52tW9yYsIboe4kUDWw56gvgrKb9ZFs3+EtEyaUMJs4F
 UYljPE0A3VW+7v0nRmeXkHEd9a5fgwweZpv6lPSykwHRkapJe2c6V0k7cKH9zgjhJS
 Np8CUmyEFrpqA==
Message-ID: <sashiko-outbox-270375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/imagination: Relax zero-padding requirements
 for output-only IOCTL
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-output_only_ioctl-v1-1-dfcbee9db8cc@imgtec.com>
References: <20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com>
 <20261215-output_only_ioctl-v1-1-dfcbee9db8cc@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:26:52 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/imagination: pvr_ioctl_create_vm_context() still requires
  zero padding
- [Low] drm/imagination: output-only struct doc comments still require
  zero padding
- [Low] drm/imagination: relaxing IOCTL padding rule breaks UAPI
  extensibility
--

commit 2b6ad10b1c6789cd8f33659336b057cf42c999b8
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

drm/imagination: Relax zero-padding requirements for output-only IOCTL

This patch updates the PowerVR UAPI documentation to require zeroed padding
fields only when a structure passes input parameters.

> diff --git a/include/uapi/drm/pvr_drm.h b/include/uapi/drm/pvr_drm.h
> index d8e9c457c0e78..9872dfbe3b0db 100644
> --- a/include/uapi/drm/pvr_drm.h
> +++ b/include/uapi/drm/pvr_drm.h
> @@ -24,8 +24,8 @@ extern "C" {
>   *  - Explicit padding is almost always required. This takes the form of
>   *    ``_padding_[x]`` members of sufficient size to pad to the next pow=
er-of-two
>   *    alignment, where [x] is the offset into the struct in hexadecimal.=
 Arrays
> - *    are never used for alignment. Padding fields must be zeroed; this =
is
> - *    always checked.
> + *    are never used for alignment. All padding fields must be zeroed wh=
en the
> + *    structure is used to pass input parameters; this is always checked.
>   *  - Unions may only appear as the last member of a struct.
>   *  - Individual union members may grow in the future. The space between=
 the
>   *    end of a union member and the end of its containing union is consi=
dered

[Severity: Medium]
Does pvr_ioctl_create_vm_context() still contradict this relaxed rule?

struct drm_pvr_ioctl_create_vm_context_args only has an output handle and
_padding_4, and DRM_IOCTL_PVR_CREATE_VM_CONTEXT uses DRM_IOWR so drm_ioctl()
copies the userspace struct into the kernel.  pvr_ioctl_create_vm_context()
still checks args->_padding_4 and returns -EINVAL when it is non-zero.

Userspace relying on this documentation and leaving the struct uninitialized
will get -EINVAL whenever _padding_4 contains non-zero bytes.

[Severity: Low]
Should the per-field documentation on output-only structs be updated to
match this rule?

In include/uapi/drm/pvr_drm.h, both struct drm_pvr_dev_query_gpu_info's
_padding_c and struct drm_pvr_ioctl_create_vm_context_args's _padding_4
still say "Reserved. This field must be zeroed."

For drm_pvr_dev_query_gpu_info, this also contradicts
pvr_dev_query_gpu_info_get(), which does not check _padding_c and zeroes
the struct before copying it out.

[Severity: Low]
Could relaxing zero-padding for all output-only ioctls break future ABI
extensibility?

Documentation/process/botching-up-ioctls.rst requires zero-checking all
unused fields and padding so they can be repurposed later.
DRM_IOCTL_PVR_CREATE_VM_CONTEXT uses DRM_IOWR so _padding_4 can become a
flags input, which is unsafe once userspace passes uninitialized bytes.

Consider scoping the relaxation to output-only DEV_QUERY structs instead of
all output-only ioctls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-output_onl=
y_ioctl-v1-0-dfcbee9db8cc@imgtec.com?part=3D1
