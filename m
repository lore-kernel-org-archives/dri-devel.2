Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612EF606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP5CcSm2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE3B110EAAD;
	Mon, 28 Dec 2026 05:58:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C70310EAAD
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:58:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 598E660F1B;
 Mon, 28 Dec 2026 05:58:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC431F000DA;
 Mon, 28 Dec 2026 05:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437498;
 bh=vI3cxCVFrDybmanAUt2q1BiXe7BdPIYWPc3uCmrUivg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KP5CcSm2Otc6mBb5zxZo9DU/36DA1m4C5ot+DltZqv3R1t8D4fdquOPHdkg2mWn+4
 +JftkB3If6x7/f+mJQG/hOS/Y/1xq+2FwLCyO3jNlsmL682YptDoKfChHAJANoon2T
 SZmzPVQqC7nQg9Twx13PkT/DC8suRd1gDCerb0WGp9BHAJzOA11jrCAm0ejoIk0fQl
 Xq65/Lk5K2sNRdpdgiqnfsB3UG77XsRyjTjY+qwVII11Yq7r3Tbs1wYLwUokhMSBZ8
 469DWk/O1pAV79O6ZNVMABsG5+fAc4k8J5TeLj9wZCguJyMfk1HHh90QMWSKzjrNSa
 UJsx3RE5AjPcA==
Message-ID: <sashiko-outbox-290026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/26] accel/qda: Add compute context bank devices
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-3-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-3-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:58:17 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] accel/qda: dma_set_mask() leaves coherent_dma_mask at 32 bits
  on CDSP
- [Medium] accel/qda: qda_create_cb_device() races with
  bus_iommu_probe()
- [Medium] accel/qda: unrefcounted pdev in qda_cb_dev causes UAF under
  OF_DYNAMIC
- [Medium] accel/qda: race between qda_create_cb_device() and
  bus_iommu_probe()
- [Low] accel/qda: unpaired of_dma_configure() leaks ARM IOMMU DMA
  mappings
- [Low] accel/qda: unprefixed global symbols kaanapali_soc_data and
  default_soc_data
--

commit 9397154fcef6618013b28912e7fe7608de80fd77
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add compute context bank devices

This commit creates a platform device for each compute context bank DT child
node during rpmsg probe, configures its DMA and IOMMU setup, and applies a
per-SoC DMA mask width.

> diff --git a/drivers/accel/qda/qda_cb.c b/drivers/accel/qda/qda_cb.c
> new file mode 100644
> index 0000000000000..892d63676c982
> --- /dev/null
> +++ b/drivers/accel/qda/qda_cb.c

[ ... ]

> +	ret =3D of_dma_configure(&pdev->dev, cb_node, true);
> +	if (!ret && of_property_present(cb_node, "iommus") &&
> +	    !device_iommu_mapped(&pdev->dev))
> +		ret =3D -ENODEV;
> +	if (ret) {
> +		if (ret !=3D -EPROBE_DEFER)
> +			drm_err(&qdev->drm_dev, "DMA/IOMMU setup failed for %pOFn: %d\n",
> +				cb_node, ret);
> +		goto err_destroy;
> +	}

[Severity: Medium]
Can of_dma_configure() here race with bus_iommu_probe() when the SMMU
registers concurrently?

CPU0 (qda_create_cb_device)       CPU1 (bus_iommu_probe)
of_platform_device_create()
  bus_add_device()
                                  iommu_init_device()
                                    dev_iommu_get()
                                    mutex_unlock(&iommu_probe_device_lock)
of_dma_configure()
  of_iommu_configure()
    dev_iommu_present =3D dev->iommu
    /* skips iommu_probe_device() */
    return 0                      <-- iommu_group still NULL
!device_iommu_mapped()
  ret =3D -ENODEV                   <-- bank permanently skipped

Once iommu_init_device() allocates dev->iommu and drops
iommu_probe_device_lock to call dev->bus->dma_configure(), a concurrent
of_iommu_configure() sees dev->iommu is already present, skips
iommu_probe_device(), and returns 0 while dev->iommu_group is still NULL.
qda_create_cb_device() turns that into -ENODEV instead of -EPROBE_DEFER,
so qda_cb_populate() permanently skips the context bank.

Even if dev->iommu_group is set before the check, bus_iommu_probe() defers
iommu_setup_default_domain() and iommu_setup_dma_ops() until after
bus_for_each_dev() finishes, so checking only device_iommu_mapped() can
expose the bank before its default domain and dma_iommu ops are ready.

Concurrent unlocked execution of of_dma_configure_id() from bus_iommu_probe=
()
can also race on dev->dma_range_map or clamp a 34-bit *dev->dma_mask back
down to 32 bits.

> +	dma_bits =3D qda_soc_dma_addr_bits(qdev);
> +	ret =3D dma_set_mask(&pdev->dev, DMA_BIT_MASK(dma_bits));
> +	if (ret) {
> +		drm_err(&qdev->drm_dev, "%u-bit DMA enable failed for %pOFn: %d\n",
> +			dma_bits, cb_node, ret);
> +		goto err_destroy;
> +	}

[Severity: Medium]
Should this call dma_set_mask_and_coherent() instead of dma_set_mask()?

of_platform_device_create() initializes pdev->dev.coherent_dma_mask to 32
bits and points pdev->dev.dma_mask at the separate pdev->platform_dma_mask
field.  dma_set_mask() updates only *pdev->dev.dma_mask, leaving
coherent_dma_mask at 32 bits on Kaanapali CDSP.

Coherent IOMMU allocations enforce dev->coherent_dma_mask in
__iommu_dma_alloc_noncontiguous(), which caps CDSP coherent allocations to
4 GiB instead of the intended 34-bit address space.

[ ... ]

> +	entry->pdev =3D pdev;
> +	list_add_tail(&entry->node, &qdev->cb_devs);
> +
> +	return 0;

[Severity: Medium]
Can storing pdev in entry->pdev without a device reference cause a
use-after-free in qda_cb_unpopulate() under CONFIG_OF_DYNAMIC?

of_platform_device_create() marks cb_node with OF_POPULATED and returns
pdev with refcount 1.  If cb_node is later removed or disabled via a DT
overlay or changeset, of_platform_notify() handles OF_RECONFIG_CHANGE_REMOVE
by unregistering pdev and dropping the final reference, freeing it while
entry->pdev remains in qdev->cb_devs.

When qda_cb_unpopulate() subsequently passes &entry->pdev->dev to
of_platform_device_destroy(), it dereferences freed memory.  Taking a
reference with platform_device_get() and releasing it after
of_platform_device_destroy() avoids this.

> +err_destroy:
> +	of_platform_device_destroy(&pdev->dev, NULL);
> +	return ret;
> +}

[Severity: Medium]
Can destroying pdev here race with an in-progress bus_iommu_probe() and
cause a use-after-free on dev->iommu?

CPU0 (qda_create_cb_device)       CPU1 (bus_iommu_probe)
                                  iommu_init_device()
                                    dev_iommu_get()
                                    mutex_unlock(&iommu_probe_device_lock)
of_dma_configure() -> 0
!device_iommu_mapped()
of_platform_device_destroy()
  device_del()
    bus_remove_device()
      klist_del()                 /* does not wait for CPU1 */
    BUS_NOTIFY_REMOVED_DEVICE
      iommu_release_device()
        dev_iommu_free()
                                    mutex_lock(&iommu_probe_device_lock)
                                    ... derefs dev->iommu <-- use-after-free

When of_platform_device_destroy() runs on the spurious -ENODEV path,
bus_remove_device() calls non-waiting klist_del() rather than
klist_remove().  BUS_NOTIFY_REMOVED_DEVICE then runs iommu_release_device()
without iommu_probe_device_lock and frees dev->iommu while
iommu_init_device() may still be accessing it.

[ ... ]

> +void qda_cb_unpopulate(struct qda_dev *qdev)
> +{
> +	struct qda_cb_dev *entry, *tmp;
> +
> +	list_for_each_entry_safe(entry, tmp, &qdev->cb_devs, node) {
> +		list_del(&entry->node);
> +		of_platform_device_destroy(&entry->pdev->dev, NULL);
> +		kfree(entry);
> +	}
> +}

[Severity: Low]
Does destroying these unbound devices without calling
arch_teardown_dma_ops() leak ARM IOMMU DMA mappings?

On 32-bit ARM with CONFIG_ARM_DMA_USE_IOMMU, of_dma_configure() invokes
arch_setup_dma_ops() -> arm_setup_iommu_dma_ops(), which allocates a
struct dma_iommu_mapping and attaches its domain to the device.

Normally device_unbind_cleanup() pairs this with arch_teardown_dma_ops(),
which never runs because no driver binds to context bank devices.  When
of_platform_device_destroy() removes the device, __iommu_group_free_device()
hits WARN_ON(group->owner_cnt || group->domain !=3D group->default_domain)
and leaks the mapping and its domain.

> diff --git a/drivers/accel/qda/qda_soc.c b/drivers/accel/qda/qda_soc.c
> new file mode 100644
> index 0000000000000..ffe0bb7a23cbe
> --- /dev/null
> +++ b/drivers/accel/qda/qda_soc.c
> @@ -0,0 +1,28 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> +#include "qda_drv.h"
> +#include "qda_soc.h"
> +
> +const struct qda_soc_data kaanapali_soc_data =3D {
> +	.dma_addr_bits_cdsp =3D 34,
> +	.dma_addr_bits_default =3D 32,
> +};
> +
> +const struct qda_soc_data default_soc_data =3D {
> +	.dma_addr_bits_cdsp =3D 32,
> +	.dma_addr_bits_default =3D 32,
> +};

[Severity: Low]
Should kaanapali_soc_data and default_soc_data carry a qda_ prefix?

CONFIG_DRM_ACCEL_QDA is tristate, so when built into vmlinux these
non-static symbols enter the global linker namespace.  Generic names like
default_soc_data risk duplicate-symbol link failures against other built-in
drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D3
