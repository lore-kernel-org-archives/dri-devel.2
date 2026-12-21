Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5FB606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q813c34f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2297510E8EA;
	Mon, 21 Dec 2026 12:25:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B249E10E8EA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:25:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5FDBC4437B;
 Mon, 21 Dec 2026 12:25:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3194D1F000D9;
 Mon, 21 Dec 2026 12:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797855944;
 bh=ZO0VjPyZ3GfYzuSt06Y6dO3zqR/ElJaElVOjeWV7kQE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Q813c34fkU2j2f3iRzsTiyxK8BvKv0CkkGKoaemuQfEttrKQwZRw+nlaMJUUX9dhp
 p7ll1RTTKDF33SUbk3w3AqF7qR9ZJqonscPab41UzHL+EaexbtRx06PuNkSAKCZlxp
 E0mrdM+1JeJ8cPfbs1KFtmps07HMRTo2TtEyexxZjTrTqWXeLx2QDHP9RPNkn4k+de
 f3esC9lMp5pJsJI+dDEEdlTxbx1CDnEtp1e9xXyb0IXOh+PKsSbPXF3N+EepcfZgXI
 /O3J34RuJtZm9BXsmJpufmyfYJr1FsgO0Qp0uhntDVvd7bxJ493Jj8OW8zkAJ0vh4w
 sYXx4LpBB7hrA==
Message-ID: <sashiko-outbox-281609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 06/09] accel: rocket: Count the RK3568 command
 stream in single entries
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221115702.99742-7-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
 <20261221115702.99742-7-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:25:43 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] accel/rocket: uninitialized core->vm_lock mutex acquired at
  runtime
- [Low] accel/rocket: RK3568 compatible enabled before
  pc_data_amount_scale support
--

commit 02185d4165939837e147d6a6ed636dd8ca920688
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Count the RK3568 command stream in single entries

This commit adds pc_data_amount_scale to struct rocket_soc_data (1 on
RK3568, 2 on RK3588) and uses it when validating task regcmd_count and
programming PC_REGISTER_AMOUNTS.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index b37ea0f42df9f..02aafe3c4846c 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -287,11 +287,13 @@ static void rocket_remove(struct platform_device *p=
dev)
>  static const struct rocket_soc_data rk3568_soc_data =3D {
>  	.num_cores =3D 1,
>  	.dma_bits =3D 32,
> +	.pc_data_amount_scale =3D 1,
>  };

[Severity: Low]
Does exposing the RK3568 compatible before this commit break git bisect
on RK3568?

Earlier in this series, commit "accel: rocket: Add RK3568 SoC support"
adds rk3568_soc_data and rockchip,rk3568-rknn-core to dt_match[], while
rocket_job_hw_submit() still hardcodes a scale of 2 until this patch.
Intermediate commits then time out on every submitted RK3568 job.

Introducing pc_data_amount_scale and wiring it into rocket_job.c before
commit "accel: rocket: Add RK3568 SoC support" would keep bisectability
intact.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 83b74aff2d683..851166af41842 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -135,7 +141,7 @@ rocket_copy_tasks(struct drm_device *dev,
>  static void rocket_job_hw_submit(struct rocket_core *core, struct rocket=
_job *job)
>  {
>  	struct rocket_task *task;
> -	unsigned int extra_bit;
> +	unsigned int extra_bit, scale;
> =20
>  	/* Don't queue the job if a reset is in progress */
>  	if (atomic_read(&core->reset.pending))
> @@ -161,8 +167,10 @@ static void rocket_job_hw_submit(struct rocket_core =
*core, struct rocket_job *jo
>  					    extra_bit);
> =20
>  	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
> +	scale =3D core->soc_data->pc_data_amount_scale;
>  	rocket_pc_writel(core, REGISTER_AMOUNTS,
> -			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1)=
);
> +			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
> +							    scale - 1));

[Severity: High]
Is core->vm_lock ever initialized before rocket_job_run() and
rocket_postclose() acquire it?

Earlier in this series, commit "accel: rocket: Keep the IOMMU domain
attached" added struct mutex vm_lock to struct rocket_core, and
rocket_device_init() zero-allocates rdev->cores without initializing it.

Contention on core->vm_lock, such as closing two fds concurrently in
rocket_postclose(), triggers a NULL pointer dereference in
__mutex_add_waiter() because wait_list is still zeroed, and lockdep
warns on the first acquire.

Because rocket_postclose() loops over all rdev->max_cores entries, each
cores[i].vm_lock should be initialized in rocket_device_init() before
drm_dev_register().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115702.9974=
2-1-midgy971@gmail.com?part=3D6
