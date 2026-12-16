Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C751606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGqG3zLq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F22F01128B0;
	Wed, 16 Dec 2026 13:15:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E56B41128B0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:15:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0FFC161FC3;
 Wed, 16 Dec 2026 13:15:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68981F0156A;
 Wed, 16 Dec 2026 13:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426943;
 bh=OvfWaO8SIB8rS5KlWgnOWb/z5JY4NP8Ufl5jX9YRt0g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BGqG3zLqlMtSWlqwkH1dxPPMhjOZBx4wa3YxXZTzzIXqXCJ6/O34SQ4GSbJ35bnrs
 nlQzdbUAXWvfUO6YHXUGdshauhv81KXHlLAp8WHKNag4RJwro2DNEBrNTJryowGi2N
 gQtwqGlc443qbYtdhIPlnmvqdTucte+KzhxSgqhQiGkvqx8dN4JrdPK/2we6OeWz8O
 qMP2CoOz+kodNcb47Js4zwb0S2KRguR2d7DFOUNXPCFV3/HOV7BvxCC6EJR3Uzhj7w
 c57f9L5RsoBd5rUp5WKcedGEt0kgZzq59wUSvZU5FMJlUi3UY062vm51HwVf0DLi7x
 JpfJiVLbEl5mQ==
Message-ID: <sashiko-outbox-273056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/4] drm/imagination: Limit access to the MIPS
 firmware interface
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-simplify-mips-pte-defs-v7-1-b609c462ed84@imgtec.com>
References: <20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com>
 <20261216-b4-simplify-mips-pte-defs-v7-1-b609c462ed84@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:15:43 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/imagination: devm_kzalloc mismatch and dangling fw_data in
  pvr_mips_init()
- [Low] drm/imagination: pvr_vm_get_pt_phys_addrs() omits mips namespace
  prefix
--

commit ce3c6de8589a303181e8d5e71150fe1c10ca1b3f
Author: Alessio Belle <alessio.belle@imgtec.com>

drm/imagination: Limit access to the MIPS firmware interface

This commit splits struct pvr_fw_mips_data into separate firmware and VM
structures, removes pvr_fw_mips.h, renames the MIPS firmware headers with
an internal suffix, and adds a helper to retrieve the MIPS page table
physical addresses.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.c b/drivers/gpu/drm/=
imagination/pvr_fw_mips.c
> index ec0dad1692c3a..81ad9b6da5117 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_mips.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_mips.c

[ ... ]

>  static int
>  pvr_mips_init(struct pvr_device *pvr_dev)
>  {
> +	struct pvr_fw_mips_data *fw_data;
> +
> +	fw_data =3D devm_kzalloc(pvr_dev->base.dev, sizeof(*fw_data), GFP_KERNE=
L);
> +	if (!fw_data)
> +		return -ENOMEM;
> +
> +	pvr_dev->fw_dev.processor_data.mips_data.fw_data =3D fw_data;
> +
>  	pvr_fw_heap_info_init(pvr_dev, ROGUE_FW_HEAP_MIPS_SHIFT, ROGUE_FW_HEAP_=
MIPS_RESERVED_SIZE);
> =20
>  	return pvr_vm_mips_init(pvr_dev);

[Severity: Low]
Should fw_data be allocated with drmm_kzalloc(from_pvr_device(pvr_dev), ...)
instead of devm_kzalloc()?  pvr_dev can outlive platform unbind while a DRM
fd is open, whereas devm_kzalloc() frees fw_data on unbind; vm_data in
pvr_vm_mips_init() still uses drmm_kzalloc().

Accessing pvr_dev->base directly also violates the pvr_device.h comment to
use from_pvr_device().

Finally, fw_data is stored before pvr_vm_mips_init() can fail and is never
cleared on error or in pvr_mips_fini(), leaving a dangling pointer in
pvr_dev once fw_data is freed.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.h b/drivers/gpu/drm/=
imagination/pvr_vm_mips.h
> index 0fd59f68fb5b8..f20850b265dff 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm_mips.h
> +++ b/drivers/gpu/drm/imagination/pvr_vm_mips.h

[ ... ]

> @@ -18,5 +20,7 @@ int
>  pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj=
);
>  void
>  pvr_vm_mips_unmap(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_o=
bj);
> +int
> +pvr_vm_get_pt_phys_addrs(struct pvr_device *pvr_dev, u64 *phys_addrs, u3=
2 max_num_addrs);
> =20
>  #endif /* PVR_VM_MIPS_H */

[Severity: Low]
Should pvr_vm_get_pt_phys_addrs() be named pvr_vm_mips_get_pt_phys_addrs()
to match the other functions in pvr_vm_mips.h?  It reads the MIPS-only
processor_data.mips_data.vm_data union member, whereas the pvr_vm_ prefix
is used for generic VM helpers in pvr_vm.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-simplif=
y-mips-pte-defs-v7-0-b609c462ed84@imgtec.com?part=3D1
