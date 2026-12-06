Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8942E606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3kT1U8r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0E2810E218;
	Sun,  6 Dec 2026 13:29:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8ECEB10E218
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 13:29:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BD3286060C;
 Sun,  6 Dec 2026 13:29:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631E91F0092B;
 Sun,  6 Dec 2026 13:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796563743;
 bh=rB7m4EYH8nc7OIE4XzTzRhM4z0U7Ua80cxmsgo9T57I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=K3kT1U8rhIhYP/CMRq5zYbiz4iTH+W9/pR1aF6E7SY4okyuj5K55NaPUvqCX6odp9
 jmpBDyQzPzD/a+Nndk0LKe6v3UKqg5szEUzeXFjsZCeCE3kcgtP89U+xIPpcj3ROMC
 VW7PlZkkgYruMjTPsy6ZjGVVDv6gncV/DxzFvMQ/LdtjPBpFcphQT2kfVwpgVWM2Pc
 YPblCiXDpmGI1gsFrVqauB04bbV8gTBSmcLtyEv2QBnzuAk66315WR3OEZB/1m3KqN
 Si7/RX587y4Y9THL9Kr8GBjsUg593yohFWY22pTY5KbOB3fA58F3rTNJYFQz1c7q7F
 Y9TuM1DgywLYQ==
Message-ID: <sashiko-outbox-252445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] accel/rocket: Use the component framework to
 aggregate the cores
To: "Gyeyoung Baek" <gye976@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
References: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:29:03 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] accel/rocket: UAF in rocket_postclose() after core unbind frees
  sched
- [Medium] accel/rocket: missing drm_dev_enter() allows races with
  rocket_unbind()
- [Medium] accel/rocket: devm_mutex_init() destroys sched_lock on
  component unbind
- [Medium] accel/rocket: missing IS_ERR(match) check in
  rocket_facade_probe()
- [Medium] accel/rocket: rocket_core_fini() leaves stale job and PM
  state across rebind
- [Low] accel/rocket: rocket_core_probe() logs core->index before
  assignment
- [Low] accel/rocket: missing Fixes trailer on bug-fix commit
--

commit ce184c5b9fc8b76bfcfb1d8d76ce69e80478da21
Author: Gyeyoung Baek <gye976@gmail.com>

> accel/rocket: Use the component framework to aggregate the cores
>
> The DRM device is registered when the first RKNN core probes, so it is
> already exposed to userspace while the remaining cores are still
> probing. open() can then put a core whose scheduler is not initialized
> yet in its scheduler list, or read num_cores while it changes.
>
> Use the component framework to defer the registration until all cores
> are ready:
>
>   current: probe(core0) -> drm_dev_register()
>                -> probe(core1) -> probe(core2)
>   new:     probe(core0) -> probe(core1) -> probe(core2)
>                -> aggregate bind -> drm_dev_register()
>
> This removes the window for the race altogether instead of managing it.
> The DRM device is also unregistered as soon as any core goes away.
>
> Reported-by: Sidong Yang <sidong.yang@furiosa.ai>
> Closes: https://lore.kernel.org/dri-devel/20261206025407.560876-1-sidong.=
yang@furiosa.ai/
> Signed-off-by: Gyeyoung Baek <gye976@gmail.com>

[Severity: Low]
This fixes a probe-vs-open race introduced with the driver.  Should this
include:

  Fixes: ed98261b4168 ("accel/rocket: Add a new driver for Rockchip's NPU")

> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/ro=
cket_core.c
> index 1b27a2c2f4358..4d11e42c9c17d 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c
> @@ -14,12 +14,11 @@
>  #include "rocket_core.h"
>  #include "rocket_job.h"
> =20
> -int rocket_core_init(struct rocket_core *core)
> +int rocket_core_probe(struct rocket_core *core)
>  {
>  	struct device *dev =3D core->dev;
>  	struct platform_device *pdev =3D to_platform_device(dev);
> -	u32 version;
> -	int err =3D 0;
> +	int err;
> =20
>  	core->resets[0].id =3D "srst_a";
>  	core->resets[1].id =3D "srst_h";

[Severity: Low]
Does rocket_core_probe() log core->index before it is assigned?

rocket_probe() zero-allocates core and does not set core->index until
rocket_core_bind() runs later, so reset and clock dev_err_probe() messages
for cores 1 and 2 will always report core 0.

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/=
rocket_device.c
> index db137e2ec15ee..7c48b71ea184f 100644
> --- a/drivers/accel/rocket/rocket_device.c
> +++ b/drivers/accel/rocket/rocket_device.c
> @@ -33,7 +33,7 @@ struct rocket_device *rocket_device_init(struct platfor=
m_device *pdev,
> =20
>  	rdev->max_cores =3D num_cores;
> =20
> -	rdev->cores =3D devm_kzalloc_objs(dev, *rdev->cores, num_cores);
> +	rdev->cores =3D drmm_kcalloc(ddev, num_cores, sizeof(*rdev->cores), GFP=
_KERNEL);
>  	if (!rdev->cores)
>  		return ERR_PTR(-ENOMEM);
> =20
> @@ -47,16 +47,5 @@ struct rocket_device *rocket_device_init(struct platfo=
rm_device *pdev,
>  	if (err)
>  		return ERR_PTR(-ENOMEM);
> =20
> -	err =3D drm_dev_register(ddev, 0);
> -	if (err)
> -		return ERR_PTR(err);
> -
>  	return rdev;
>  }

[Severity: Medium]
Should rdev->sched_lock also be initialized with drmm_mutex_init() instead =
of
devm_mutex_init()?

Because rocket_device_init() now runs inside rocket_bind(),
take_down_aggregate_device() releases that devres group on component unbind
and runs mutex_destroy(&rdev->sched_lock) while open files still keep rdev
alive and a concurrent rocket_job_push() can still lock it.

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index 5d7805c41dc3d..9770b519b1725 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -178,38 +175,37 @@ static int rocket_probe(struct platform_device *pde=
v)
> +static void rocket_core_unbind(struct device *dev, struct device *master=
, void *data)
> +{
> +	struct rocket_device *rdev =3D data;
> +	struct rocket_core *core =3D dev_get_drvdata(dev);
> =20
> -	return ret;
> +	rocket_core_fini(core);
> +	rdev->cores[core->index] =3D NULL;
> +	rdev->num_cores--;
>  }

[Severity: Medium]
Can rocket_core_fini() leave stale in_flight_job and runtime PM state on
surviving cores across a component unbind and rebind?

When one core is unbound, component_unbind_all() calls rocket_core_fini() on
the remaining cores without removing their platform devices, so their
struct rocket_core persists until rebind.  Neither rocket_core_fini() nor
rocket_job_fini() quiesces hardware, detaches the IOMMU group, or clears
core->in_flight_job.

After rebind, rocket_job_init() re-registers the shared IRQ handler and
re-initializes core->sched with credit_count =3D 0.  If an interrupt then r=
uns
rocket_job_handle_irq() on the stale core->in_flight_job, it can submit
leftover tasks or signal the old done_fence, whose drm_sched_job_done()
callback underflows the new credit_count to -1 and allows two jobs to
dispatch concurrently to a credit_limit =3D 1 core.

In addition, rocket_core_fini() calls pm_runtime_dont_use_autosuspend() and
pm_runtime_disable() while an in-flight job still holds a
pm_runtime_resume_and_get() reference, leaking usage_count so a rebound core
cannot runtime-suspend again and clocks stay enabled on final removal.

> +static int rocket_probe(struct platform_device *pdev)
>  {
> -	struct device *dev =3D &pdev->dev;
> -	int core =3D find_core_for_dev(dev);
> +	struct rocket_core *core;
> +	int ret;
> =20
> -	if (core < 0)
> -		return;
> +	core =3D devm_kzalloc(&pdev->dev, sizeof(*core), GFP_KERNEL);
> +	if (!core)
> +		return -ENOMEM;
> =20
> -	rocket_core_fini(&rdev->cores[core]);
> -	rdev->num_cores--;
> +	core->dev =3D &pdev->dev;
> +	platform_set_drvdata(pdev, core);
> =20
> -	if (rdev->num_cores =3D=3D 0) {
> -		/* Last core removed, deinitialize DRM device. */
> -		rocket_device_fini(rdev);
> -		rdev =3D NULL;
> -	}
> +	ret =3D rocket_core_probe(core);
> +	if (ret)
> +		return ret;
> +
> +	return component_add(&pdev->dev, &rocket_core_ops);
> +}

[Severity: High]
Does unbinding a core while /dev/accel/accel* is open cause a use-after-free
when the file is closed?

rocket_open() only takes try_module_get(THIS_MODULE), which does not block
sysfs unbind of a core platform device.  When any core is unbound while an
fd is open, rocket_unbind() calls component_unbind_all() ->
rocket_core_fini() -> drm_sched_fini(), freeing core->sched.sched_rq for
every core, and returning from rocket_remove() frees the devm_kzalloc()'d
struct rocket_core (which embeds core->sched).

When userspace later closes the fd, rocket_postclose() -> rocket_job_close()
-> drm_sched_entity_destroy() dereferences the freed entity->rq and
entity->rq->sched in drm_sched_entity_flush() and drm_sched_entity_kill().

[ ... ]

> +static void rocket_unbind(struct device *dev)
> +{
> +	struct rocket_device *rdev =3D dev_get_drvdata(dev);
> +
> +	drm_dev_unplug(&rdev->ddev);
> +	component_unbind_all(dev, rdev);
> +}

[Severity: Medium]
Can rocket_unbind() race with concurrent rocket_open() or
rocket_ioctl_submit() callers because neither path uses drm_dev_enter()?

drm_dev_unplug() only waits for active drm_dev_enter()/drm_dev_exit()
sections, while drm_minor_acquire() and drm_ioctl_kernel() only check
drm_dev_is_unplugged() without entering SRCU:

CPU0                              CPU1
rocket_open()                     rocket_remove()
  (passed drm_dev_is_unplugged)     component_del()
                                      rocket_unbind()
                                        drm_dev_unplug(&rdev->ddev)
                                        component_unbind_all()
                                          rocket_core_unbind()
                                            rdev->cores[0] =3D NULL
  rdev->cores[0]->dev  <-- NULL pointer dereference

rocket_job_open() and rocket_ioctl_submit() -> rocket_job_push() have the
same race against component_unbind_all(), where rocket_job_push() can arm
and push a job onto a scheduler being torn down by drm_sched_fini().

[ ... ]

> +static int rocket_facade_probe(struct platform_device *pdev)
> +{
> +	struct component_match *match =3D NULL;
> +	struct device_node *np;
> +
> +	for_each_matching_node(np, dt_match) {
> +		if (!of_device_is_available(np))
> +			continue;
> +
> +		component_match_add_release(&pdev->dev, &match,
> +					    component_release_of,
> +					    component_compare_of,
> +					    of_node_get(np));
> +	}
> +
> +	if (!match)
> +		return -ENODEV;
> +
> +	return component_master_add_with_match(&pdev->dev, &rocket_master_ops,
> +					       match);
> +}

[Severity: Medium]
Does rocket_facade_probe() check IS_ERR(match) after
component_match_add_release()?

If allocation fails in __component_match_add(), it sets match to
ERR_PTR(-ENOMEM) without registering compare_data for release, and later
iterations return early without releasing of_node_get(np) either, leaking
those node references.  After the loop, !match is false for ERR_PTR(-ENOMEM)
and component_master_add_with_match() dereferences match->num on the error
pointer.

Checking IS_ERR(match) inside the loop (calling of_node_put(np) and
returning PTR_ERR(match)) would avoid both the leak and the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-rocket-com=
ponent-v1-1-57d3585c69fd@gmail.com?part=3D1
