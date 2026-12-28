Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C589606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bf/dFTMv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E464C10EA2E;
	Mon, 28 Dec 2026 05:52:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD76B10EA09
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:52:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 721C06061F;
 Mon, 28 Dec 2026 05:52:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37D01F000DA;
 Mon, 28 Dec 2026 05:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437164;
 bh=QzIixcGaolu1CXw3jWhhHUauKyeyj4HxfAAN7qQhEvw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bf/dFTMv+wtP0yOt/tY3WxzHVnIHSB1jYmyfFF0EV62yhOq5Hkp5JY1af1r9eEDNe
 TkxiVUJsn71lz7t2zOrGoby2xUYvpUiLuIzUjIs8p8ycu+HR/SDLHMbLMaNPKOMnNa
 fcduAg/0rRTUnmWCQKKsB+8G6qOy2yFWKS3n62aftIze5xnSuHntTV/Km66t8+AvuU
 LPPK6trS0vmeKzWdOnZ/QoK243qhuCY9qFXAQE6bh+Zhu4HyIYZ0ggdaqN0MaJWTny
 QGI8jCtgFExozrUksCIxRrOWgSJRpNOC/mVuGcuxXRV5iIsaGdpT/QH6PzzSLSFkOD
 AjwK3U9mb7nDA==
Message-ID: <sashiko-outbox-290015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/26] accel/qda: Add QDA driver documentation
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-1-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-1-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:52:43 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] accel/qda: document nonexistent ioctl and wrong query field in
  qda.rst
- [Low] accel/qda: Lifetime and Teardown contradicts memory manager
  lifetime
- [Low] accel/qda: DRM_ACCEL_QDA=3Dn drops fastrpc COMPILE_TEST and doc
  misstates nodes
--

commit dbfc914711bb809b4e67fdc480df96383b1b4df4
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add QDA driver documentation

This commit adds documentation for the Qualcomm DSP Accelerator (QDA)
driver under Documentation/accel/qda/, links it from
Documentation/accel/index.rst, and adds a MAINTAINERS entry for it.

> diff --git a/Documentation/accel/qda/qda.rst b/Documentation/accel/qda/qd=
a.rst
> new file mode 100644
> index 0000000000000..649115442bcd9
> --- /dev/null
> +++ b/Documentation/accel/qda/qda.rst
> @@ -0,0 +1,399 @@

[ ... ]

> +QDA and ``CONFIG_QCOM_FASTRPC`` bind the same devicetree nodes and creat=
e the
> +same device nodes, so the two drivers are mutually exclusive: ``QCOM_FAS=
TRPC``
> +depends on ``DRM_ACCEL_QDA=3Dn``. This Kconfig dependency is between the=
 two
> +*drivers*; it does not apply to the shim.

[Severity: Low]
Should this Kconfig dependency allow COMPILE_TEST, i.e.
DRM_ACCEL_QDA=3Dn || COMPILE_TEST?

With an unconditional DRM_ACCEL_QDA=3Dn (as implemented in drivers/misc/Kco=
nfig
by commit "accel/qda: Add initial QDA DRM accelerator driver"), allmodconfig
and allyesconfig enable DRM_ACCEL_QDA and force QCOM_FASTRPC=3Dn, silently
dropping drivers/misc/fastrpc.c from automated compile-test coverage.

Also, QDA itself only creates /dev/accel/accelN nodes; the /dev/fastrpc-*
device nodes are created only when the optional qda_fastrpc_shim module is
enabled.

[ ... ]

> +* Everything the driver needs for the lifetime of the accel device, the
> +  memory manager and its locks included, shares the ``drm_device``
> +  lifetime rather than the lifetime of the RPMsg binding.
> +* An ioctl runs inside a ``drm_dev_enter()`` section while it touches de=
vice
> +  resources, but not while it waits for the DSP, so an unplug is never
> +  stalled behind a DSP round trip. A wait that is interrupted by an unpl=
ug
> +  fails with ``-EPIPE``.
> +* On RPMsg removal the driver unplugs the accel device first, so no new
> +  ioctl can start, then fails the invocations that are still outstanding,
> +  then flushes the work that completes them, then releases the context b=
anks
> +  and finally the memory manager. Nothing is freed while an ioctl can st=
ill
> +  reach it.

[Severity: Low]
Do these two bullets contradict each other on the lifetime of the memory
manager?

The first states that the memory manager and its locks share the drm_device
lifetime rather than the RPMsg binding lifetime, while the last states that
RPMsg removal releases the context banks and the memory manager (considering
only active ioctls and not post-unplug file close or GEM release paths).

In the implementation, qda_init_device() allocates qdev->iommu_mgr on the
RPMsg device with devm_kzalloc(), and qda_rpmsg_remove() tears down context
banks, qdev->iommu_mgr, and qdev's locks via qda_deinit_device().  The text
should reflect the actual lifetime split.

[ ... ]

> +1.  **Pick the node.** Open each ``/dev/accel/accel*`` in turn and issue
> +    ``DRM_IOCTL_QDA_QUERY`` with ``QDA_QUERY_DSP_NAME``; keep the one wh=
ose
> +    name is the wanted domain, for example ``cdsp``::
> +
> +        fd =3D open("/dev/accel/accel0", O_RDWR);
> +        q =3D { .query_type =3D QDA_QUERY_DSP_NAME };
> +        ioctl(fd, DRM_IOCTL_QDA_QUERY, &q);     /* q.dsp_name =3D=3D "cd=
sp" */

[ ... ]

> +7.  **Clean up.** Closing ``fd`` releases the DSP process, which makes t=
he DSP
> +    drop any mapping still present, and frees the session's buffers and =
its
> +    context bank. ``DRM_IOCTL_QDA_REMOTE_SESSION_RELEASE`` does the proc=
ess
> +    part on its own.

[Severity: Low]
As reported by Dmitry Baryshkov on v1 [1], does this Usage Example still
omit concrete build and execution instructions using the open-source
toolchain (LLVM, QAIC, and FastRPC) as expected by
Documentation/gpu/drm-uapi.rst?

The example assumes pre-compiled libexample_skel.so and elf_image artifacts,
and the Testing section only points to fastrpc_test.

There are also two UAPI mismatches in the example.  Step 7 references
DRM_IOCTL_QDA_REMOTE_SESSION_RELEASE, which does not exist in
include/uapi/drm/qda_accel.h or qda_ioctls in drivers/accel/qda/qda_drv.c;
DSP process release only happens on file close in qda_postclose().

In step 1, q.dsp_name should be q.payload.dsp_name to match the payload
union in struct drm_qda_query.

[1] https://lore.kernel.org/r/paiohsil5pmvm7cf6jxrhaj2225bgvlt3scrag4x6gbky=
osow5@l4tbakbnxcvo

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D1
