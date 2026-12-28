Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6307606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lje7fX2b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33CFE10EA09;
	Mon, 28 Dec 2026 05:53:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 415E910EA45
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:53:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7070A6061F;
 Mon, 28 Dec 2026 05:53:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30281F000D9;
 Mon, 28 Dec 2026 05:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437190;
 bh=z69pJcvt8bOz3p3AL8/6ww6hPjOvKItDkLM5nflIPog=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lje7fX2blp+OIPjRmlc/B+RaQN7jWcdCcdVcRthLeFYUcw8ZyrRnUsqQISDtIkGqg
 RbcOqJGfZ3MuS5+WbO3OzvqQVuDBvucPyPsDnczQhZB0fa3iVA7af26IGiBXOOFuqf
 3RzLOMWFJzVr6CG5YukdiDIcKFULZq3ON9Hm7FUY/MQS2Ge3jVZccmkaZtquEwQW8/
 7HM9DH/Pe30YupSjoIv47zZTTIofWa+pDWulYLWQBaBLFhrHZX1lXB0yOUijauZgrN
 kvWUTfsw1scWlUnekXdF+6CeQ56gQ+NWTenJ6U1XBkKCaC7sP9dOvthyBgz65Vq5bd
 fZneHA/4UHaAA==
Message-ID: <sashiko-outbox-290016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/26] accel/qda: Assign a context bank to each session
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-4-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-4-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:53:09 +0000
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
- [High] accel/qda: qda_cb_unpopulate() destroys CB device and SMMU
  while sessions live
- [High] accel/qda: qdev->iommu_mgr freed on rpmsg remove while
  drm_device stays alive
- [Medium] accel/qda: qda_rpmsg_probe() fails with -EINVAL when DT has
  zero CB nodes
--

commit 25cd232ce4ab0dbfdfa13c503f5b37cb9d2fd184
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Assign a context bank to each session

This commit adds a context bank registry (qda_memory_manager) to track
compute context bank devices and assign one exclusively to each open
session, wiring it into device probe, remove, and session teardown.

> diff --git a/drivers/accel/qda/qda_cb.c b/drivers/accel/qda/qda_cb.c
> index 892d63676c982..ec1e891cbda82 100644
> --- a/drivers/accel/qda/qda_cb.c
> +++ b/drivers/accel/qda/qda_cb.c
> @@ -8,8 +8,44 @@
>  #include <drm/drm_print.h>
>  #include "qda_cb.h"
>  #include "qda_drv.h"
> +#include "qda_memory_manager.h"
>  #include "qda_soc.h"
> =20
> +static int qda_cb_setup_device(struct qda_dev *qdev, struct device *cb_d=
ev)
> +{
> +	struct qda_iommu_device *iommu_dev;
> +	int ret;
> +
> +	iommu_dev =3D kzalloc_obj(*iommu_dev);
> +	if (!iommu_dev)
> +		return -ENOMEM;
> +
> +	iommu_dev->dev =3D cb_dev;
> +	iommu_dev->qdev =3D qdev;

[ ... ]

> @@ -105,6 +147,7 @@ void qda_cb_unpopulate(struct qda_dev *qdev)
> =20
>  	list_for_each_entry_safe(entry, tmp, &qdev->cb_devs, node) {
>  		list_del(&entry->node);
> +		qda_cb_teardown_device(&entry->pdev->dev);
>  		of_platform_device_destroy(&entry->pdev->dev, NULL);
>  		kfree(entry);
>  	}

[Severity: High]
Does qda_cb_unpopulate() tear down the context bank platform device and its
SMMU state while open sessions still reference it?

In this commit, qda_cb_setup_device() stores cb_dev without get_device(), so
of_platform_device_destroy() during qda_rpmsg_remove() frees the
platform_device and leaves session->assigned_iommu_dev->dev dangling.

Commit "accel/qda: Add buffer allocation for the DSP" later adds
get_device()/put_device(), but of_platform_device_destroy() still runs
device_del() -> iommu_release_device() -> iommu_deinit_device(), clearing
dev->dma_iommu and freeing the SMMU domain synchronously.

When a buffer allocated from that bank is later freed via
dma_free_coherent() on session close or DMA-BUF release, dma_free_attrs()
falls back to dma_direct_free() and interprets the SMMU IOVA as a physical
address, leaking pages and corrupting page-allocator memory.

Deferring context bank platform-device destruction until all sessions and
buffers referencing the bank are released would keep the IOMMU domain intact
for DMA teardown.

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index 6ecb6a966f686..a99e23933f6ba 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> @@ -70,6 +76,26 @@ struct qda_dev *qda_alloc_device(struct device *dev)
>  	return qdev;
>  }
> =20
> +int qda_init_device(struct qda_dev *qdev, int num_cbs)
> +{
> +	int ret;
> +
> +	qdev->iommu_mgr =3D devm_kzalloc(qdev->dev, sizeof(*qdev->iommu_mgr), G=
FP_KERNEL);
> +	if (!qdev->iommu_mgr)
> +		return -ENOMEM;
> +
> +	ret =3D qda_memory_manager_init(qdev->iommu_mgr, num_cbs);
> +	if (ret)
> +		drm_err(&qdev->drm_dev, "Failed to initialize memory manager: %d\n", r=
et);
> +
> +	return ret;
> +}
> +
> +void qda_deinit_device(struct qda_dev *qdev)
> +{
> +	qda_memory_manager_exit(qdev->iommu_mgr);
> +}

[Severity: High]
Can qdev->iommu_mgr be freed on rpmsg unbind while open DRM files still keep
qdev alive?

qda_alloc_device() allocates qdev with devm_drm_dev_alloc(), so qdev outliv=
es
rpmsg removal until the final drm_dev_put().  Here qdev->iommu_mgr is
allocated with devm_kzalloc(qdev->dev, ...), and qda_rpmsg_remove() calls
qda_deinit_device() -> qda_memory_manager_exit() before devres frees it.

When an open session closes after rpmsg unbind, later paths such as
qda_postclose() -> qda_release_dsp_process() ->
qda_memory_manager_assign_device() acquire assignment_lock inside the freed
qdev->iommu_mgr, causing a use-after-free.

Allocating iommu_mgr with drmm_kzalloc() (or embedding it in qda_dev) and
running qda_memory_manager_exit() from drmm_add_action_or_reset() would ali=
gn
its lifetime with qdev.

[ ... ]

> diff --git a/drivers/accel/qda/qda_memory_manager.c b/drivers/accel/qda/q=
da_memory_manager.c
> new file mode 100644
> index 0000000000000..87e8d3485e811
> --- /dev/null
> +++ b/drivers/accel/qda/qda_memory_manager.c

[ ... ]

> +int qda_memory_manager_init(struct qda_memory_manager *mem_mgr, int max_=
devices)
> +{
> +	if (max_devices <=3D 0)
> +		return -EINVAL;
> +
> +	mem_mgr->devices =3D kcalloc(max_devices, sizeof(*mem_mgr->devices), GF=
P_KERNEL);

[Severity: Medium]
Should qda_memory_manager_init() allow max_devices =3D=3D 0 instead of fail=
ing
with -EINVAL?

Compute context bank child nodes are optional in the qcom,fastrpc devicetree
binding, and nodes can also be disabled.  When qda_count_cb_nodes() returns=
 0
during qda_rpmsg_probe(), rejecting max_devices =3D=3D 0 aborts the RPMsg p=
robe,
which causes the DSP to repeatedly reopen the channel in a loop.

Allowing max_devices =3D=3D 0 with a NULL devices array would let the probe
succeed and match qda_cb_populate(), which already tolerates zero active
context banks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D4
