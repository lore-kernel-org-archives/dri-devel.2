Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C71606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 18:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhN/atdR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7E8D10EC6A;
	Sun, 20 Dec 2026 18:06:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B7EE10EC39
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 18:06:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F042A60627;
 Sun, 20 Dec 2026 18:06:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9508D1F000DB;
 Sun, 20 Dec 2026 18:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789963;
 bh=tHeZ6R3as/R4DbzZG0jacDY+p0fkrxrcgDweydouYZI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FhN/atdRkFZIvRJSZaOyl9w/A1mw4q5OyOHburD7WNTieaKB7coSZEzM9KFl+d7Tg
 xStthq4QK5VR85EkgxiE61mwBTFelrNjkIf/ciDcL1eqDeYRjWBCf9Rpo+r00ahjVy
 bKzY9igmudHfRt2VshaTvxpDEKKJMEoqnu70er2nlvSL0l7PC9k18Qgt9pn6giLnAe
 x2st9TxF1BTSGC/+2KuWu2m701RkSxUkeLMrtbK+v4fB5HrM4SrDwwXED3erydFcC5
 nFgKpGkO+R/J5OFe/SGxI2mU7IUgfKDlMpW4uxmTOWVAHsSDhBr/gzS1HJwFLb7f1O
 Mf8hypB8s25gg==
Message-ID: <sashiko-outbox-280591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] misc: fastrpc: release unused remote heap on reboot
To: "Jialin Yang" <zeshimengxin71453@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-fastrpc-reusable-cma-v3-2-7eae4da1d12b@gmail.com>
References: <20261220-fastrpc-reusable-cma-v3-0-7eae4da1d12b@gmail.com>
 <20261220-fastrpc-reusable-cma-v3-2-7eae4da1d12b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 18:06:03 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] misc: fastrpc: probe-vs-reboot race using reboot notifier
  instead of shutdown
- [Low] misc: fastrpc: CMA alignment failure in
  fastrpc_init_reserved_mem()
--

commit 89e348526979c65206e63dbe7d6b11322db604f5
Author: Jialin Yang <zeshimengxin71453@gmail.com>

misc: fastrpc: release unused remote heap on reboot

This commit registers a reboot notifier for ADSP channels with a cached
remote heap so unused reserved-memory regions are returned to HLOS and
freed on reboot.  It tracks whether the heap was ever sent to the Audio PD
with a monotonic remote_heap_sent flag.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index a91c311cbdf61..5d04bc0748984 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2678,6 +2686,27 @@ static void fastrpc_release_reserved_mem(struct fa=
strpc_channel_ctx *cctx,
>  		dma_free_coherent(rdev, size, virt, addr);
>  }
> =20
> +static int fastrpc_reboot_notify(struct notifier_block *nb,
> +				 unsigned long action, void *data)
> +{
> +	struct fastrpc_channel_ctx *cctx =3D container_of(nb,
> +			struct fastrpc_channel_ctx, reboot_nb);
> +	struct device *rdev;
> +
> +	scoped_guard(spinlock_irqsave, &cctx->lock)
> +		rdev =3D cctx->rpdev ? &cctx->rpdev->dev : NULL;
> +
> +	/*
> +	 * Driver remove does not run on reboot. When the Audio PD never
> +	 * received the remote heap address, return the region to the HLOS
> +	 * so a warm reset does not leave XPU-protected pages behind.
> +	 */
> +	if (rdev)
> +		fastrpc_release_reserved_mem(cctx, rdev, true);
> +
> +	return NOTIFY_DONE;
> +}
> +
>  static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
>  				     struct device *rdev, u32 domain_id,
>  				     int rmem_init_err)

[Severity: Low]
Can the full-region dma_alloc_coherent() in fastrpc_init_reserved_mem()
(from commit "misc: fastrpc: allocate reusable CMA heap before SCM assign")
fail with -ENOMEM when CONFIG_CMA_ALIGNMENT exceeds the reserved-memory DT
alignment?

For example, arch/arm64/boot/dts/qcom/sdm630.dtsi defines adsp_mem as a
reusable shared-dma-pool with size 8 MiB and alignment 4 MiB.  If memblock
places it at a 4 MiB-only boundary and CONFIG_CMA_ALIGNMENT is 11 or 12,
dma_alloc_coherent() -> cma_alloc_aligned() requests 8 MiB alignment.

That produces a non-zero bitmap offset in cma_range_alloc(), so the full
8 MiB allocation cannot fit in the pool.  The fallback to
alloc_pages_exact_nid() then either fails or trips the dma_addr !=3D res.st=
art
check, causing ADSP rpmsg probe to fail with -ENOMEM.

[ ... ]

> @@ -2894,6 +2923,17 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device=
 *rpdev)
>  		goto err_depopulate;
>  	}
> =20
> +	if (domain_id =3D=3D ADSP_DOMAIN_ID && data->remote_heap_size) {
> +		data->reboot_nb.notifier_call =3D fastrpc_reboot_notify;
> +		err =3D register_reboot_notifier(&data->reboot_nb);
> +		if (err) {
> +			data->reboot_nb.notifier_call =3D NULL;
> +			dev_err(rdev,
> +				"failed to register reboot notifier: %d\n", err);
> +			goto err_deregister_fdev;
> +		}
> +	}
> +
>  	return 0;

[Severity: Medium]
Can registering reboot_nb at the end of fastrpc_rpmsg_probe() miss a
concurrent reboot and leave the unused remote heap assigned to the DSP?

CPU0                              CPU1
fastrpc_rpmsg_probe()
  fastrpc_init_reserved_mem()
    qcom_scm_assign_mem()
  of_platform_populate()
                                  kernel_restart_prepare()
                                    blocking_notifier_call_chain(...)
                                    device_shutdown()
                                      wait_for_device_probe()
  register_reboot_notifier()        <-- notifier chain already ran
  return 0
                                      device_block_probing()
                                      dev->driver->shutdown unset
                                      <-- heap stays assigned to DSP

kernel_restart_prepare() and kernel_shutdown_prepare() run
reboot_notifier_list before device_shutdown() calls
wait_for_device_probe() and device_block_probing().

An asynchronous rpmsg probe between fastrpc_init_reserved_mem() and
register_reboot_notifier(), or starting just after the chain finishes,
skips fastrpc_reboot_notify() and leaves the unused Audio PD pages
XPU-assigned to the DSP across warm reset.

Implementing fastrpc_driver.drv.shutdown instead of a reboot notifier
closes both windows under device_lock(dev) since rpmsg_bus has no
.shutdown callback, and drops reboot_nb from struct fastrpc_channel_ctx.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-fastrpc-re=
usable-cma-v3-0-7eae4da1d12b@gmail.com?part=3D2
