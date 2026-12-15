Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E89C606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6k5Agru
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E08E10F5A0;
	Tue, 15 Dec 2026 06:30:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48A8B10F620
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:30:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E2F360213;
 Tue, 15 Dec 2026 06:30:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7171F01564;
 Tue, 15 Dec 2026 06:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797316238;
 bh=d31Z8WWl39i9I0VwuVWAYxL8GMI0G4aijkM7xxBZqR8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=A6k5AgruMl196S0/QJvogctoSh1uSukJgK0p1S9SHCDw50exJ5NjErE4uQB7NdIuV
 D09HlWsB01J62OaAyJngHc/T7HjWJATPTsB1OBGCh2TubJNbAWY2bJvpW8I9OM81Rh
 jU4wN5y3Sl7LZMFsDpxchRCPTAUc6m6BEyh3w0HN9bLVxJ7AC7fTPMFwaOwD58t8pg
 K6lW/k/qPUlTPX0AnsyFBBU7e1JEs6h4QdygX+DDw2MP1R6ikKjL1NOUn5v6LpeY1r
 jLMOqYOkQC/09UcfS7+RHR2aIvQyOdCnsHTfDW55gDyptyxwYUqyxOncRvf/ge0BpS
 lc5Mo56nJYUeg==
Message-ID: <sashiko-outbox-270057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:30:37 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Critical] drm/nouveau: GEM_NEW and dumb_create read uninitialized
  uvmm->vmm.vmm
- [High] drm/nouveau: NOUVEAU_GETPARAM_GRAPH_UNITS reads MMIO while
  runtime-suspended
- [High] drm/nouveau: abi16->cli dereferenced before NULL check in three
  ioctls
- [High] drm/nouveau: nouveau_cli() returns NULL on init failure to
  unchecked callers
- [High] drm/nouveau: lockless pm_runtime_suspended() race in
  GETPARAM_PTIMER_TIME
- [High] drm/nouveau: nouveau_cli() returns NULL on init failure without
  caller checks
- [High] drm/nouveau: nouveau_cli_init_locked() error cleanup deadlocks
  and causes UAF
- [High] drm/nouveau: nouveau_gem_object_close() calls nouveau_cli()
  without runtime PM
- [High] drm/nouveau: nouveau_gem_object_open() skips no_share check and
  VMA creation
- [High] drm/nouveau: plain store to vmm_init_done defeats
  smp_store_release()
- [Medium] drm/nouveau: nouveau_uvmm_init_nvif_vmm() reloads unlocked
  cli->uvmm.ptr
- [Medium] drm/nouveau: PTIMER_TIME getparam skips
  pm_runtime_mark_last_busy()
- [Medium] drm/nouveau: lazy VM_INIT skips hardware VMM limit and
  parameter checks
--

commit 0dede0ebb8bcba1a56cac1cf75881a5b571967e4
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau: make open/ioctl not always wake card up.

This commit defers NVIF client creation out of nouveau_drm_open() and NVIF
VMM construction out of nouveau_uvmm_ioctl_vm_init(), and allows selected
probing ioctls to run without first waking the GPU via runtime PM.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/no=
uveau/nouveau_abi16.c
> index e56ffcf9878aa..5a5fd0c8b5e15 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c

[ ... ]

> @@ -61,7 +60,18 @@ nouveau_abi16_get(struct drm_file *file_priv)
>  {
>  	struct nouveau_cli *cli =3D nouveau_cli(file_priv);
>  	mutex_lock(&cli->mutex);
> -	if (nouveau_abi16(file_priv))
> +	if (nouveau_abi16_locked(cli))
> +		return cli->abi16;
> +	mutex_unlock(&cli->mutex);
> +	return NULL;
> +}

[Severity: High]
Can nouveau_abi16_get() dereference a NULL cli here?  nouveau_cli() now
returns NULL if nouveau_cli_init_locked() fails, and mutex_lock(&cli->mutex)
runs without checking cli first.

[ ... ]

> @@ -256,6 +265,10 @@ nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
>  	struct drm_nouveau_getparam *getparam =3D data;
>  	struct pci_dev *pdev =3D to_pci_dev(dev->dev);
> =20
> +	if (getparam->param =3D=3D NOUVEAU_GETPARAM_PTIMER_TIME &&
> +	    pm_runtime_suspended(dev->dev))
> +		return -EDEADLK;
> +
>  	switch (getparam->param) {
>  	case NOUVEAU_GETPARAM_CHIPSET_ID:
>  		getparam->value =3D device->info.chipset;

[Severity: High]
Does NOUVEAU_GETPARAM_GRAPH_UNITS also need to wake the GPU?  On NV40/NV44
and NV50/Tesla GPUs, nvkm_gr_units() performs a live BAR0 MMIO read while
the PCI device may be disabled in D3cold:

drivers/gpu/drm/nouveau/nvkm/engine/gr/nv50.c:nv50_gr_units() {
	return nvkm_rd32(gr->engine.subdev.device, 0x1540);
}

This returns 0xffffffff unit counts to userspace and risks PCIe AER errors
or bus hangs.

[Severity: High]
Can the lockless pm_runtime_suspended() check race with runtime autosuspend
during NOUVEAU_GETPARAM_PTIMER_TIME?

CPU0                              kworker
nouveau_drm_ioctl()
  drm_ioctl()
    nouveau_abi16_ioctl_getparam()
      pm_runtime_suspended() -> false
                                  nouveau_pmops_runtime_suspend()
                                    pci_disable_device(pdev)
                                    pci_set_power_state(..., PCI_D3cold)
      nvif_device_time(device)
        nvif_rd32(...)  <-- MMIO while suspended

pm_runtime_suspended() also returns false during RPM_SUSPENDING and
RPM_RESUMING, and no runtime PM usage reference holds the GPU active across
nvif_device_time().  Taking pm_runtime_get_if_active() (or always returning
-EDEADLK on the unawake pass) would prevent reading PTIMER MMIO while the
device is transitioning or in D3cold.

[ ... ]

> @@ -368,9 +381,9 @@ int
>  nouveau_abi16_ioctl_channel_alloc(ABI16_IOCTL_ARGS)
>  {
>  	struct drm_nouveau_channel_alloc *init =3D data;
> -	struct nouveau_cli *cli =3D nouveau_cli(file_priv);
>  	struct nouveau_drm *drm =3D nouveau_drm(dev);
>  	struct nouveau_abi16 *abi16 =3D nouveau_abi16_get(file_priv);
> +	struct nouveau_cli *cli =3D abi16->cli;
>  	struct nouveau_abi16_chan *chan;
>  	struct nvif_device *device =3D &cli->device;
>  	u64 engine, runm;

[Severity: High]
Does abi16->cli dereference NULL before the if (unlikely(!abi16)) check?
The same ordering appears in nouveau_exec_ioctl_exec() and
nouveau_gem_ioctl_pushbuf(), so a NULL return from nouveau_abi16_get() will
oops immediately (and allows the compiler to optimize away the later NULL
check).

> diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouv=
eau/nouveau_drm.c
> index 8580964c95cf4..cb752b9db76e2 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c

[ ... ]

> @@ -318,6 +323,8 @@ nouveau_cli_init(struct nouveau_drm *drm, const char =
*sname,
>  	if (ret)
>  		goto done;
> =20
> +	/* Pairs with the lockless fast path in nouveau_cli(). */
> +	smp_store_release(&cli->cli_inited, true);
>  	return 0;
>  done:
>  	if (ret)

[Severity: High]
Can error cleanup in nouveau_cli_init_locked() self-deadlock on cli->mutex
and leave a dangling cli->uvmm.ptr?

When DRM_NOUVEAU_VM_INIT runs before lazy client init, cli->uvmm.ptr is
already set when nouveau_cli() locks cli->mutex and calls
nouveau_cli_init_locked().  On error, the cleanup path does:

  nouveau_cli() -> mutex_lock(&cli->mutex)
    -> nouveau_cli_init_locked() -> nouveau_cli_fini()
      -> nouveau_uvmm_fini() -> mutex_lock(&cli->mutex)  <-- deadlock

Even without the deadlock, nouveau_uvmm_fini() releases uvmm via
drm_gpuvm_put() without clearing cli->uvmm.ptr while cli remains alive on
fpriv->driver_priv and drm->clients, causing a use-after-free and double
free on close or later ioctls.

Separately, if nouveau_vmm_init() succeeds and nouveau_sched_create() fails,
nvif_object_dtor() clears object->client to NULL without clearing
object->oclass, so a later nouveau_gem_object_open() can treat cli->vmm as
initialized and dereference NULL object->client.

[ ... ]

> @@ -1359,6 +1358,31 @@ nouveau_drm_ioctl(struct file *file, unsigned int =
cmd, unsigned long arg)
>  	struct drm_file *filp =3D file->private_data;
>  	struct drm_device *dev =3D filp->minor->dev;
>  	long ret;
> +	int nv_cmd =3D _IOC_NR(cmd) - DRM_COMMAND_BASE;
> +
> +	/*
> +	 * Some ioctls can be called without powering up the GPU.
> +	 *
> +	 * NVIF figures this out internally, other ioctls,
> +	 * just list the few that are made safe.
> +	 */
> +	switch (nv_cmd) {
> +	case DRM_NOUVEAU_NVIF:
> +		ret =3D nouveau_abi16_ioctl(filp, (void __user *)arg, _IOC_SIZE(cmd), =
false);
> +		if (ret !=3D -EDEADLK)
> +			return ret;
> +		break;
> +	default:
> +		if (nv_cmd =3D=3D DRM_NOUVEAU_GETPARAM ||
> +		    nv_cmd =3D=3D DRM_NOUVEAU_VM_INIT ||
> +		    nv_cmd =3D=3D DRM_NOUVEAU_GET_ZCULL_INFO ||
> +		    cmd =3D=3D DRM_IOCTL_VERSION ||
> +		    cmd =3D=3D DRM_IOCTL_GET_CAP) {
> +			ret =3D drm_ioctl(file, cmd, arg);
> +			if (ret !=3D -EDEADLK)
> +				return ret;
> +		}
> +	}

[Severity: Medium]
Does returning directly here skip pm_runtime_mark_last_busy() for active
NOUVEAU_GETPARAM_PTIMER_TIME queries?  When the GPU is already awake,
PTIMER_TIME returns 0 on this early path without refreshing the 5-second
autosuspend timer, so a client polling PTIMER_TIME without other submissions
will hit repeated GPU autosuspend and resume stalls.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h b/drivers/gpu/drm/nouv=
eau/nouveau_drv.h
> index 5fc75dc750ed0..4ea52acfaa4c3 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drv.h
> +++ b/drivers/gpu/drm/nouveau/nouveau_drv.h

[ ... ]

> @@ -160,6 +150,33 @@ nouveau_cli_vmm(struct nouveau_cli *cli)
>  	return &cli->vmm;
>  }
> =20
> +int nouveau_uvmm_init_nvif_vmm(struct nouveau_cli *cli);
> +
> +static inline int uvmm_check_and_init(struct nouveau_cli *cli)
> +{
> +	struct nouveau_uvmm *uvmm =3D nouveau_cli_uvmm(cli);
> +	int ret;
> +
> +	/* pairs with release in this function */
> +	if (!uvmm || smp_load_acquire(&uvmm->vmm_init_done))
> +		return 0;
> +
> +	/* Locking order is cli->mutex -> uvmm->mutex; CHANNEL_ALLOC
> +	 * arrives holding cli->mutex from nouveau_abi16_get().
> +	 */
> +	mutex_lock(&uvmm->mutex);
> +	ret =3D 0;
> +	if (!READ_ONCE(uvmm->vmm_init_done)) {
> +		ret =3D nouveau_uvmm_init_nvif_vmm(cli);
> +		if (!ret)
> +			smp_store_release(&uvmm->vmm_init_done, true); /* pairs with acquire =
in this function */
> +
> +	}
> +	mutex_unlock(&uvmm->mutex);
> +
> +	return ret;
> +}

[Severity: Medium]
Can nouveau_uvmm_init_nvif_vmm() initialize a different nouveau_uvmm than
the one locked here?

CPU0 (VM_BIND)                    CPU1 (second VM_INIT)
uvmm_check_and_init(cli)
  uvmm =3D uvmm1
  mutex_lock(&uvmm1->mutex)
                                  nouveau_uvmm_ioctl_vm_init()
                                    cli->uvmm.ptr =3D uvmm2
  nouveau_uvmm_init_nvif_vmm(cli)
    uvmm =3D nouveau_cli_uvmm(cli) -> uvmm2
    nvif_vmm_ctor(..., &uvmm2->vmm.vmm)  <-- uvmm2->mutex not held
  uvmm1->vmm_init_done =3D true            <-- uvmm1->vmm.vmm uninitialized

Because nouveau_uvmm_ioctl_vm_bind() calls uvmm_check_and_init() without
holding cli->mutex and VM_INIT does not reject a second call when
cli->uvmm.ptr is already set, reloading cli->uvmm.ptr inside
nouveau_uvmm_init_nvif_vmm() can run nvif_vmm_ctor() on uvmm2 unlocked while
marking uvmm1 initialized.  Passing uvmm directly into
nouveau_uvmm_init_nvif_vmm() avoids the mismatch.

[ ... ]

> @@ -180,12 +197,39 @@ nouveau_cli_disable_uvmm_noinit(struct nouveau_cli =
*cli)
>  void nouveau_cli_work_queue(struct nouveau_cli *, struct dma_fence *,
>  			    struct nouveau_cli_work *);
> =20
> +int nouveau_cli_init_locked(struct nouveau_cli *cli);
> +
>  static inline struct nouveau_cli *
> -nouveau_cli(struct drm_file *fpriv)
> +nouveau_cli_ptr(struct drm_file *fpriv)
>  {
>  	return fpriv ? fpriv->driver_priv : NULL;
>  }
> =20
> +static inline struct nouveau_cli *
> +nouveau_cli(struct drm_file *fpriv)
> +{
> +	struct nouveau_cli *cli =3D nouveau_cli_ptr(fpriv);
> +
> +	if (cli) {
> +		WARN_ON(pm_runtime_suspended(fpriv->minor->dev->dev));
> +
> +		/* Pairs with the lockless fast path in nouveau_cli_init_locked(). */
> +		if (smp_load_acquire(&cli->cli_inited))
> +			return cli;
> +
> +		mutex_lock(&cli->mutex);
> +		if (!READ_ONCE(cli->cli_inited)) {
> +			int ret =3D nouveau_cli_init_locked(cli);
> +			if (ret !=3D 0) {
> +				mutex_unlock(&cli->mutex);
> +				return NULL;
> +			}
> +		}
> +		mutex_unlock(&cli->mutex);
> +	}
> +	return cli;
> +}

[Severity: High]
Are all callers of nouveau_cli() prepared for a NULL return when
nouveau_cli_init_locked() fails?  Callers such as nouveau_gem_ioctl_new(),
nouveau_gem_object_close(), nouveau_display_dumb_create(), and
nouveau_svmm_init() dereference cli unconditionally and will oops on init
failure, while nouveau_uvmm_ioctl_vm_bind() turns a NULL cli into -ENOSYS.

[Severity: High]
Can nouveau_gem_object_close() call nouveau_cli() while the GPU is
runtime-suspended?  On close(fd), drm_file_free() -> drm_gem_release()
invokes nouveau_gem_object_close() without holding a runtime PM reference
(and 32-bit compat DRM_IOCTL_GEM_CLOSE in nouveau_compat_ioctl() does the
same).  nouveau_gem_object_close() calls nouveau_cli(file_priv) before its
own pm_runtime_get_sync(), so closing an fd with a GEM handle after
autosuspend will trigger WARN_ON(pm_runtime_suspended(...)) and can run
nouveau_cli_init_locked() against a suspended GPU if the handle was imported
on a lazy client.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c b/drivers/gpu/drm/nouv=
eau/nouveau_gem.c
> index 51188be57221f..b9c94a1faed50 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_gem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
> @@ -96,7 +96,7 @@ nouveau_gem_object_del(struct drm_gem_object *gem)
>  int
>  nouveau_gem_object_open(struct drm_gem_object *gem, struct drm_file *fil=
e_priv)
>  {
> -	struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> +	struct nouveau_cli *cli =3D nouveau_cli_ptr(file_priv);
>  	struct nouveau_bo *nvbo =3D nouveau_gem_object(gem);
>  	struct nouveau_drm *drm =3D nouveau_bdev(nvbo->bo.bdev);
>  	struct device *dev =3D drm->dev->dev;

[Severity: High]
Does using nouveau_cli_ptr() here cause nouveau_gem_object_open() to return
0 early when the client or UVMM has not been initialized yet?

Immediately below, nouveau_gem_object_open() checks:

  if (vmm->vmm.object.oclass < NVIF_CLASS_VMM_NV50)
      return 0;

Before lazy init, object.oclass is 0, which compares less than
NVIF_CLASS_VMM_NV50 (0x8000500d).  A client that calls DRM_NOUVEAU_VM_INIT
and then opens a foreign NOUVEAU_GEM_DOMAIN_NO_SHARE BO bypasses the -EPERM
check that follows, and a legacy client importing a BO via
DRM_IOCTL_PRIME_FD_TO_HANDLE on a fresh fd skips nouveau_vma_new() so later
GEM_INFO and GEM_PUSHBUF fail with -EINVAL.  Reading object.oclass here also
races with concurrent lazy initialization of cli or uvmm.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.c b/drivers/gpu/drm/nou=
veau/nouveau_uvmm.c
> index 2026fe6b48c69..3d486379ffe35 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.c

[ ... ]

> @@ -1807,6 +1807,23 @@ nouveau_uvmm_vm_bind_ufree(struct nouveau_uvmm_bin=
d_job_args *args)
>  	u_free(args->out_sync.s);
>  }
> =20
> +int
> +nouveau_uvmm_init_nvif_vmm(struct nouveau_cli *cli)
> +{
> +	int ret;
> +	struct nouveau_uvmm *uvmm =3D nouveau_cli_uvmm(cli);
> +
> +	ret =3D nvif_vmm_ctor(&cli->mmu, "uvmm",
> +			    cli->vmm.vmm.object.oclass, RAW,
> +			    uvmm->kernel_managed_addr,
> +			    uvmm->kernel_managed_size,
> +			    NULL, 0, &uvmm->vmm.vmm);
> +	if (ret)
> +		return ret;
> +	uvmm->vmm_init_done =3D true;
> +	return 0;
> +}

[Severity: High]
Does the plain store uvmm->vmm_init_done =3D true defeat the
smp_store_release() in uvmm_check_and_init()?  On weakly-ordered
architectures, a concurrent thread taking the lockless smp_load_acquire()
fast path in uvmm_check_and_init() can observe true before the writes inside
nvif_vmm_ctor() are visible, and dereference partially initialized
uvmm->vmm.vmm state.  Removing this store leaves smp_store_release() in the
caller as the sole publisher.

[ ... ]

> @@ -1950,22 +1971,16 @@ nouveau_uvmm_ioctl_vm_init(struct drm_device *dev,
>  	/* GPUVM takes care from here on. */
>  	drm_gem_object_put(r_obj);
> =20
> -	ret =3D nvif_vmm_ctor(&cli->mmu, "uvmm",
> -			    cli->vmm.vmm.object.oclass, RAW,
> -			    init->kernel_managed_addr,
> -			    init->kernel_managed_size,
> -			    NULL, 0, &uvmm->vmm.vmm);
> -	if (ret)
> -		goto out_gpuvm_fini;
> -
> +	uvmm->kernel_managed_addr =3D init->kernel_managed_addr;
> +	uvmm->kernel_managed_size =3D init->kernel_managed_size;
> +	uvmm->vmm_init_done =3D false;
>  	uvmm->vmm.cli =3D cli;
> -	cli->uvmm.ptr =3D uvmm;
> +	/* pairs with acquire in nouveau_cli_uvmm */
> +	smp_store_release(&cli->uvmm.ptr, uvmm);
>  	mutex_unlock(&cli->mutex);
> =20
>  	return 0;

[Severity: Critical]
Does deferring nvif_vmm_ctor() break DRM_NOUVEAU_GEM_NEW when called after
DRM_NOUVEAU_VM_INIT and before CHANNEL_ALLOC or VM_BIND?

nouveau_gem_ioctl_new() (and nouveau_display_dumb_create()) do not call
uvmm_check_and_init(), so nouveau_bo_alloc() reads &uvmm->vmm.vmm while
vmm->page_nr is still 0, hits WARN_ON(pi < 0), and fails with -EINVAL.
Concurrently racing GEM_NEW against VM_BIND or CHANNEL_ALLOC can also
observe non-zero vmm->page_nr before vmm->page is allocated or populated in
nvif_vmm_ctor(), and a failed nvif_vmm_ctor() leaves vmm->page_nr non-zero
with vmm->page =3D=3D NULL in nvif_vmm_dtor(), causing a NULL pointer
dereference on subsequent BO allocations.

[Severity: Medium]
Does skipping nvif_vmm_ctor() here regress UAPI validation for
DRM_NOUVEAU_VM_INIT?  Previously, nvkm_vmm_ctor() rejected ranges exceeding
the GPU's hardware VA limit (such as 40 bits on Fermi/Kepler/Maxwell versus
the 47-bit NOUVEAU_VA_SPACE_END check) and nvkm_uvmm_new() rejected non-zero
size on shared-MMU devices before publishing cli->uvmm.ptr.  With those
checks deferred, invalid VM_INIT calls now succeed and permanently attach an
unusable uvmm that fails every later CHANNEL_ALLOC and VM_BIND with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nouveau-no=
-wake-v1-0-f498cc90a688@redhat.com?part=3D4
