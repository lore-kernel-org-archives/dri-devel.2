Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058DE606A32C
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oav22Qtm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D0A110E51B;
	Sun, 13 Dec 2026 14:54:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D466210E690
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:54:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81A53437FF;
 Sun, 13 Dec 2026 14:54:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F161F00936;
 Sun, 13 Dec 2026 14:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797173647;
 bh=IKbAZUki3c8v1eX22gmJU8/nH5EiNQf9OYXmO+BzojI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Oav22QtmEKyyTkPh+98vEPQ60hl5eefKtQJbbtZZ+mKM7fy/bkNNfpcwL2VUAnHJb
 gJ4Bly6g2zEAbE6SxTIGjvU4BAcB0CF/9R3NcMJuPGYJFaMut0TTqGqyEc1NWM0XsI
 3EZU+vBeQGzXnqFGfeAKkmUr6MqGewE54nb99RZIsEcCFQk5Ed/9Wb6/7wwrv1ySQX
 alAoFraCB1s2U1xsulIT99azkW50nVZyBS36y7PBSJpcryszRbfsXDgKn7BXDTY6V1
 QrFwWHOEScCy0h5VVq1WgsOoxDZifDs4jhfSLz+rQ7Kmd/jxLTazat1pIUp9RhkY2K
 6dxEqSwoOREdg==
Message-ID: <sashiko-outbox-266872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across
 channel removal
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 14:54:06 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] misc: fastrpc: fastrpc_fops omits THIS_MODULE owner, breaking
  fastrpc_exit()
- [High] misc: fastrpc: reused CB IOMMU domain exposes prior user DMA
  mappings
- [Medium] misc: fastrpc: fastrpc_exit() destroys CB devices without
  flushing put_work
- [Medium] misc: fastrpc: fastrpc_cb_init() re-calls dma_set_mask() on
  live CB devices
--

commit ebeb0d5016be857ab9b80db900c111db836b1bc8
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

misc: fastrpc: Keep compute-cb devices across channel removal

This commit keeps compute-cb platform devices registered across rpmsg
channel removal by creating them without a parent, reusing them on
subsequent probes, and destroying them only at module exit.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 0833dec767993..d7f069d7d42ff 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2524,10 +2527,16 @@ static int fastrpc_cb_devices_create(struct rpmsg=
_device *rpdev)
>  		if (!of_device_is_compatible(np, "qcom,fastrpc-compute-cb"))
>  			continue;
> =20
> -		pdev =3D of_platform_device_create(np, NULL, rdev);
> +		pdev =3D of_find_device_by_node(np);
> +		if (pdev) {
> +			/* Still registered, so the reference isn't needed */
> +			put_device(&pdev->dev);
> +			goto init;
> +		}

[Severity: High]
Can reusing an existing compute-cb device expose a previous user's DMA
mappings to a new session across a remoteproc restart?

When a remoteproc restarts while a prior user still holds an open fd or an
exported dma-buf, its buffers remain mapped in that CB device's IOMMU
domain.  On re-probe, fastrpc_cb_init() immediately marks the reused CB
device as unused and valid in the new channel context without tracking
whether prior mappings are still active.

A new user on /dev/fastrpc-cdsp (such as an unsigned PD) can then be
assigned the same session and Stream ID, letting its DSP code DMA-read or
overwrite the earlier user's host memory.  In addition,
fastrpc_dmabuf_alloc() does not check fl->sctx->valid or fl->cctx->rpdev,
so a stale fd from the removed channel can keep mapping new buffers into
the reassigned CB domain.

[ ... ]

> -		err =3D fastrpc_cb_init(pdev);
> +init:
> +		err =3D fastrpc_cb_init(cctx, pdev);

[Severity: Medium]
Is it safe for fastrpc_cb_init() to call dma_set_mask() again on a live
reused CB device?

Lingering users or exported dma-bufs can still be doing DMA on the device
during re-probe.  dma_set_mask() does an unlocked write to *dev->dma_mask
(which aliases dev->coherent_dma_mask), racing with concurrent reads in
iommu_dma_alloc_remap() and DMA map paths.

dma_set_mask() also calls dma_setup_need_sync(), resetting
DEV_FLAG_DMA_SKIP_SYNC back to dev_is_dma_coherent(dev).  If a coherent CB
device has active SWIOTLB bounce mappings, re-enabling that flag causes
required bounce-buffer synchronization to be skipped.

Since dma_bits depends only on the DT domain and soc_data, calling
dma_set_mask() once after of_dma_configure() on initial creation would
avoid this.

[ ... ]

> @@ -2984,7 +2999,19 @@ static struct rpmsg_driver fastrpc_driver =3D {
>  	},
>  };
> =20
> -module_rpmsg_driver(fastrpc_driver);
> +static int __init fastrpc_init(void)
> +{
> +	return register_rpmsg_driver(&fastrpc_driver);
> +}
> +module_init(fastrpc_init);
> +
> +static void __exit fastrpc_exit(void)
> +{
> +	unregister_rpmsg_driver(&fastrpc_driver);
> +	/* Exported dma-bufs and open fastrpc files pin the module, none is lef=
t */

[Severity: High]
Do open fastrpc files actually pin the module?

fastrpc_fops omits .owner =3D THIS_MODULE, leaving it NULL.  When
/dev/fastrpc-* is opened, misc_open() calls fops_get(), where
try_module_get(NULL) succeeds without incrementing the module refcount.

As a result, rmmod fastrpc can run while a process still holds an open
/dev/fastrpc-* fd (with no exported dma-buf), destroying the compute-cb
devices and unloading the module.  Any later ioctl or close then executes
freed module text and invokes DMA teardown against destroyed CB devices,
causing a use-after-free.

> +	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_de=
stroy);
> +}

[Severity: Medium]
Can pending ctx->put_work items still be queued on system_wq when
fastrpc_exit() destroys the compute-cb devices?

CPU0 (rmmod)                      kworker (system_wq)
fastrpc_exit()
  unregister_rpmsg_driver()
    fastrpc_rpmsg_remove()
      fastrpc_notify_users()
        schedule_work(&ctx->put_work)
  device_for_each_child_reverse()
    of_platform_device_destroy()
                                  fastrpc_context_put_wq()
                                    fastrpc_context_free()
                                      fastrpc_buf_free()
                                        dma_free_coherent()
                                          <-- use-after-free

Even if open files pin the module, a closed fd can leave an interrupted or
timed-out context parked on fl->interrupted or fl->pending (for example
after fastrpc_release_current_dsp_process() fails), or schedule
ctx->put_work right before returning from fastrpc_device_release().
fastrpc_rpmsg_remove() then queues ctx->put_work immediately before
fastrpc_exit() destroys the CB devices and unloads the module.

fastrpc_context_put_wq() runs without a module reference and frees
ctx->buf and fastrpc_user DMA allocations against the CB device, causing a
use-after-free and execution of unloaded module text.  Using a driver-owned
workqueue and destroying it between unregister_rpmsg_driver() and
fastrpc_cb_device_destroy() would drain all pending work before tearing
down the CB devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213144138.9952=
2-1-shengchao.guo@oss.qualcomm.com?part=3D2
