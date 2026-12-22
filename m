Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CC3606A33B
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzGpQlzy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D086D10E80E;
	Tue, 22 Dec 2026 13:59:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DC9410EFC4
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:59:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 76A754362D;
 Tue, 22 Dec 2026 13:59:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E1C1F000D9;
 Tue, 22 Dec 2026 13:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797947972;
 bh=QVjQSUp3XI5e4GndgJJWB2uh7n8IoaP80kCCCJ/ZMbw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MzGpQlzyoedwYDGcMAM72Kxz7WbPMAABAII/DKzU8jFR66WSj5e870E+iztFhMcUX
 RcQVfRCYkp+EuCPr7kxjfDoUS0d+z2YVIVTe6rgUsxAHRYE0MxHE8558rXBM6V7Ucx
 2TEFbfS3NnFLMULNgBrGK99ySKZFOue3a2+8bpyjnUf6lHT1hpTFd4SfdZDGilFXi6
 aT+4PftDi6Sdag+DX0QjQefewVpU+oE7JHnUE4chb+CGNnn2ajuXIkw2Gmil36b0kY
 PvywABXpSpwhjJi9WOvE5fq71CC51vpdw1K4fdcdUbz8U+vZ+ryioO+ugv8vdTjw6x
 dMsnDCAaTA3Lw==
Message-ID: <sashiko-outbox-284436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 03/08] accel: rocket: Add RK3568 SoC support
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222134433.120031-4-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
 <20261222134433.120031-4-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:59:31 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] accel/rocket: leaked VM-detach hunks break build/link in
  rocket_postclose()
- [High] accel/rocket: unlocked num_cores publish races
  rocket_job_open()
- [Medium] accel/rocket: ignored clk_set_rate() error in
  rocket_device_runtime_resume()
- [Low] accel/rocket: undocumented rockchip,rk3568-rknn-core DT
  compatible
--

commit a5f220436c039f9289b8280d6cf488656b68288b
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Add RK3568 SoC support

This commit adds RK3568 SoC support to the rocket driver, introduces
per-SoC pc_data_amount_scale handling, and programs the NPU compute clock
rate during runtime resume.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index c2de13f6f551e..60801c3e1dbdd 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -121,8 +121,39 @@ static void
>  rocket_postclose(struct drm_device *dev, struct drm_file *file)
>  {
>  	struct rocket_file_priv *rocket_priv =3D file->driver_priv;
> +	struct rocket_device *rdev =3D to_rocket_device(dev);
> +	unsigned int i;
> =20
>  	rocket_job_close(rocket_priv);
> +
> +	/*
> +	 * Detach the closing fd's VM from any core still holding it, so the
> +	 * domain's page tables are not pinned until the next job on that
> +	 * core.  Skip cores with an in-flight job: detaching mid-DMA would
> +	 * fault the walker; the next job or reset switches VMs anyway.
> +	 * Take the reset lock around the detach so it cannot race a core
> +	 * reset, and loop over max_cores so a partially unbound multi-core
> +	 * device cannot skip live cores.  (No continue inside the scoped
> +	 * guards: it would bind to the guard's own loop and reach
> +	 * to the detach.)
> +	 */
> +	scoped_guard(mutex, &rdev->reset_lock) {
> +		for (i =3D 0; i < rdev->max_cores; i++) {
> +			struct rocket_core *core =3D &rdev->cores[i];
> +			bool detach =3D false;
> +
> +			scoped_guard(mutex, &core->vm_lock) {
> +				if (core->attached_vm =3D=3D rocket_priv->vm) {
> +					scoped_guard(mutex, &core->job_lock) {
> +						detach =3D !core->in_flight_job;
> +					}
> +					if (detach)
> +						rocket_core_detach_vm(core);
> +				}
> +			}
> +		}
> +	}
> +
>  	rocket_vm_put(rocket_priv->vm);
>  	kfree(rocket_priv);
>  	module_put(THIS_MODULE);

[Severity: High]
Does this VM-detach hunk break the build and link at this commit?

struct rocket_device has no reset_lock member here, and
rocket_core_detach_vm() is declared in rocket_core.h without any
definition.  core->vm_lock is also never initialized with mutex_init(),
and core->attached_vm is not wired into job submission, reset, or core
teardown at this point.

The missing definitions are only added later in commit "accel: rocket:
Reset the NPU before detaching the IOMMU on timeout" and commit "accel:
rocket: Keep the IOMMU domain attached across jobs", so these leaked
hunks in rocket_drv.c and rocket_core.h break git bisect and do not match
the commit message.

[ ... ]

> @@ -216,20 +247,24 @@ static int rocket_probe(struct platform_device *pde=
v)
>  	rdev->cores[core].index =3D index;
>  	rdev->cores[core].soc_data =3D soc_data;
> =20
> -	rdev->num_cores++;
> -
> +	/*
> +	 * Publish num_cores only once the core (and its locks) is fully
> +	 * initialized, so the create_bo/postclose loops never see a
> +	 * half-initialized core.
> +	 */
>  	ret =3D rocket_core_init(&rdev->cores[core]);
>  	if (ret) {
> -		rdev->num_cores--;
> -
>  		if (rdev->num_cores =3D=3D 0) {
>  			rocket_device_fini(rdev);
>  			rdev =3D NULL;
>  			devres_release_group(&drm_dev->dev, rdev_group);
>  		}
> +		return ret;
>  	}
> =20
> -	return ret;
> +	rdev->num_cores++;
> +
> +	return 0;
>  }

[Severity: High]
Can deferring rdev->num_cores++ past rocket_core_init() race with
rocket_job_open() and dereference ZERO_SIZE_PTR?

On core 0, rocket_device_init() calls drm_dev_register() before
rocket_core_init(), so userspace can open the accel device while
rdev->num_cores is still 0 across the sleeping rocket_core_init().
rocket_job_open() reads rdev->num_cores three separate times without
locking or snapshotting:

CPU0                          CPU1
rocket_probe()
  rocket_device_init()
    drm_dev_register()
  rocket_core_init() (sleeps)
                              rocket_open() -> rocket_job_open()
                                kmalloc_objs(..., rdev->num_cores)
                                  /* 0 -> ZERO_SIZE_PTR */
  rdev->num_cores++
                                for (...; core < rdev->num_cores; ...)
                                  scheds[0] =3D ...  <-- oops on 0x10

An N to N+1 transition on RK3588 similarly causes a heap slab
out-of-bounds write past scheds.  In addition, rdev->num_cores++ has no
release/acquire ordering with rocket_job_open() on ARM64, and deferring
it across sleeping rocket_core_init() without a probe mutex widens the
window for concurrent probes to claim the same rdev->cores[core] slot.

[ ... ]

>  static const struct of_device_id dt_match[] =3D {
> +	{ .compatible =3D "rockchip,rk3568-rknn-core", .data =3D &rk3568_soc_da=
ta },
>  	{ .compatible =3D "rockchip,rk3588-rknn-core", .data =3D &rk3588_soc_da=
ta },
>  	{}
>  };

[Severity: Low]
Should rockchip,rk3568-rknn-core be documented in
Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml?
That schema currently only allows rockchip,rk3588-rknn-core, so RK3568 DT
nodes using this compatible will fail dtbs_check.

[ ... ]

> @@ -291,6 +335,17 @@ static int rocket_device_runtime_resume(struct devic=
e *dev)
>  		return err;
>  	}
> =20
> +	/*
> +	 * The compute clock is SCMI/TF-A managed on RK3568 and must only be
> +	 * programmed while PD_NPU is powered on, which genpd guarantees here
> +	 * (the domain is resumed before this callback).  of_clk_set_defaults()
> +	 * runs before the PM domain is attached at probe, so the device tree
> +	 * cannot set this rate safely.
> +	 */
> +	if (rdev->cores[core].soc_data->npu_clk_hz)
> +		clk_set_rate(rdev->cores[core].clks[ROCKET_CLK_NPU].clk,
> +			     rdev->cores[core].soc_data->npu_clk_hz);
> +
>  	return 0;
>  }

[Severity: Medium]
Should the return value of clk_set_rate() be checked here?  If SCMI or
TF-A rejects the rate change on RK3568, the error is silently dropped and
the clocks remain enabled with the NPU at an unknown rate, instead of
logging the failure, calling clk_bulk_disable_unprepare(), and returning
the error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134433.1200=
31-1-midgy971@gmail.com?part=3D3
