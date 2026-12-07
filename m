Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB4D606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHrappjs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C9CF10EB1B;
	Mon,  7 Dec 2026 01:17:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 970F410EB1B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:17:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 319EE417F2;
 Mon,  7 Dec 2026 01:17:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA7E1F0093B;
 Mon,  7 Dec 2026 01:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796606266;
 bh=brI/vgXkJlHQ1FOKgVFHCvMabZYkU8mKczM321M5IFo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GHrappjsK0tTsMY5a/p5PmD6iMNWrkG9cMNQW9OWoUTi6AW6oP12lSBmGI1Szn3c+
 YvJ1m/uOIXGBJ8K4luJ2Zwmo+4Xe7Kf1t5P1XtfVZNw2bnqrxm2p77gdOB1BQRWUCp
 29io5bgfaVpeCp/YNNIVUaZ+LtyZCDnD/WH2fF3VAZ16TXK0uNhHr/JHaOL2/eBxwR
 orp8FXVtDav3w9qgdUKPm0QNui6YzkVJ5LbtFR4kkJzw2icIbYxRCi7zmeKUGBsSmD
 dlPW4HuNNJ3i9VZdw/8v/9Odyd90kAX9Cijb3HYfl6xJ8+It52w9qRjYtX1LTC3xB4
 3DLOuNW/0sSSA==
Message-ID: <sashiko-outbox-253085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] drm/nouveau: only apply DSM side effects to
 bound devices
To: "Dave Airlie" <airlied@redhat.com>, "Lyude Paul" <lyude@redhat.com>,
 "Danilo
 Krummrich" <dakr@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev
In-Reply-To: <20261207-nova-nouveau-gsp-v5-1-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
 <20261207-nova-nouveau-gsp-v5-1-44e7c28a72a5@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:17:45 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/nouveau: nouveau_unregister_dsm_handler() clobbers foreign
  handler
- [High] drm/nouveau: runtime PM NULL deref and D3cold race in
  nouveau_drm_probe()
- [Medium] drm/nouveau: TOCTOU mismatch on parent->bridge_d3 between
  init and probe
- [Medium] drm/nouveau: nouveau_drm_remove() fails to revert
  pci_d3cold_disable()
- [Medium] drm/nouveau: vga_switcheroo handler not released on last
  device unbind
- [Medium] drm/nouveau: unconditional pci_d3cold_disable() expands ACPI
  DSM quirk
- [Medium] drm/nouveau: race in nouveau_register_dsm_handler() leaves
  handler NULL
--

commit 961f5711d034cd9474e0118ab582e468f0c8544c
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau: only apply DSM side effects to bound devices

This commit moves the D3cold disable workaround and vga_switcheroo
handler registration out of module init into nouveau_drm_probe(), while
keeping DSM detection at module init.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_acpi.c b/drivers/gpu/drm/nou=
veau/nouveau_acpi.c
> index 9e6906490db59..a42d54a61fa8b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_acpi.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_acpi.c
> @@ -225,12 +225,10 @@ static void nouveau_dsm_pci_probe(struct pci_dev *p=
dev, acpi_handle *dhandle_out
> =20
>  	*has_pr3 =3D false;
>  	parent_pdev =3D pci_upstream_bridge(pdev);
> -	if (parent_pdev) {
> -		if (parent_pdev->bridge_d3)
> -			*has_pr3 =3D pci_pr3_present(parent_pdev);
> -		else
> -			pci_d3cold_disable(pdev);
> -	}
> +	if (parent_pdev && parent_pdev->bridge_d3)
> +		*has_pr3 =3D pci_pr3_present(parent_pdev);
> +
> +	/* D3cold is kept disabled for bound devices in nouveau_drm_probe(). */

[Severity: Medium]
Can optimus_skip_dsm and pdev->no_d3cold diverge now that
parent_pdev->bridge_d3 is sampled separately at module init and at probe?

parent_pdev->bridge_d3 can change via pci_bridge_d3_update() when sysfs
d3cold_allowed is toggled on the GPU or a sibling function between
nouveau_drm_init() and nouveau_drm_probe().  If bridge_d3 flips from
false to true in that window, optimus_skip_dsm stays false while probe
skips pci_d3cold_disable(pdev).

That allows both Optimus _DSM and bridge _PR3/D3cold to run together,
which commit 279cf3f23870 ("drm/nouveau/acpi: use DSM if bridge does not
support D3cold") was meant to prevent.  If it flips from true to false,
optimus_skip_dsm stays true while probe permanently sets pdev->no_d3cold,
preventing power-off via either path.

[ ... ]

> @@ -315,22 +311,22 @@ static bool nouveau_dsm_detect(void)
>  		pr_info("VGA switcheroo: detected DSM switching method %s handle\n",
>  			acpi_method_name);
>  		nouveau_dsm_priv.dsm_detected =3D true;
> -		ret =3D true;
>  	}
> -
> -
> -	return ret;
>  }
> =20
>  void nouveau_register_dsm_handler(void)
>  {
> -	bool r;
> +	static atomic_t registered;
> =20
> -	r =3D nouveau_dsm_detect();
> -	if (!r)
> +	/* Called from the first successfully bound device: nouveau must not
> +	 * claim the vga_switcheroo handler slot while it owns none, e.g.
> +	 * when all of its GPUs were left to another driver.
> +	 */
> +	if (atomic_xchg(&registered, 1))
>  		return;
> =20
> -	vga_switcheroo_register_handler(&nouveau_dsm_handler, 0);
> +	if (nouveau_dsm_priv.optimus_detected || nouveau_dsm_priv.dsm_detected)
> +		vga_switcheroo_register_handler(&nouveau_dsm_handler, 0);
>  }

[Severity: High]
Does nouveau_unregister_dsm_handler() now clobber another driver's
vga_switcheroo handler on module unload?

nouveau_drm_exit() calls nouveau_unregister_dsm_handler(), which still
checks only nouveau_dsm_priv.optimus_detected ||
nouveau_dsm_priv.dsm_detected and calls
vga_switcheroo_unregister_handler() unconditionally.

Because registered is local to nouveau_register_dsm_handler() and the
return value of vga_switcheroo_register_handler() is discarded, unloading
nouveau after binding zero devices (or after a failed registration)
clears vgasr_priv.handler owned by another driver such as nova-core.

That can cause a NULL pointer dereference in
vga_switcheroo_runtime_suspend() or vga_switcheroo_power_switch() for the
other driver.  Tracking registration in module state only when
vga_switcheroo_register_handler() returns 0 would prevent this.

[Severity: Medium]
Should the vga_switcheroo handler be released when the last device
unbinds rather than only at module exit?

registered is a one-way flag and nouveau_drm_remove() never unregisters
the handler.  If all GPUs are unbound from nouveau via sysfs while the
module stays loaded (or when built-in), nouveau keeps occupying the
global handler slot with zero bound devices, causing another driver's
vga_switcheroo_register_handler() call to fail with -EINVAL.

Counting active bound devices instead of using a one-way flag would allow
releasing the handler on last unbind and re-registering on rebind.

[Severity: Medium]
Can atomic_xchg(&registered, 1) let a concurrent probe finish and
runtime-suspend while vgasr_priv.handler is still NULL?

On a dual-NVIDIA v1 DSM system under async probe or concurrent sysfs
bind, two devices can enter nouveau_register_dsm_handler() at once:

CPU0                                  CPU1
nouveau_register_dsm_handler()
  atomic_xchg(&registered, 1) =3D=3D 0
  vga_switcheroo_register_handler()
    mutex_lock(&vgasr_mutex) ...
                                      nouveau_register_dsm_handler()
                                        atomic_xchg(&registered, 1) =3D=3D 1
                                        return;
                                      /* probe finishes, runtime suspend */
                                      vga_switcheroo_runtime_suspend()
                                        mutex_lock(&vgasr_mutex)
                                        vgasr_priv.handler->switchto
                                          <-- NULL pointer dereference

vga_switcheroo_runtime_suspend() and vga_switcheroo_power_switch()
dereference vgasr_priv.handler without checking for NULL.  Serializing
registration with a mutex instead of atomic_xchg() would ensure
vgasr_priv.handler is populated before any caller returns.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouv=
eau/nouveau_drm.c
> index 5e1336615cf6d..14fe9b00ecca5 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
> @@ -914,6 +915,13 @@ static int nouveau_drm_probe(struct pci_dev *pdev,
>  	drm_client_setup(drm->dev, format);
> =20
>  	quirk_broken_nv_runpm(pdev);
> +
> +	/* Keep D3cold disabled if the upstream bridge never enters D3 itself. =
*/
> +	parent =3D pci_upstream_bridge(pdev);
> +	if (parent && !parent->bridge_d3)
> +		pci_d3cold_disable(pdev);

[Severity: Medium]
Should pci_d3cold_disable(pdev) stay restricted to x86 ACPI
CONFIG_VGA_SWITCHEROO Optimus systems rather than running unconditionally
for every PCI device?

Previously it lived inside nouveau_acpi.c (CONFIG_X86 && CONFIG_ACPI &&
CONFIG_VGA_SWITCHEROO) to keep bridge _PR3 D3cold from clashing with the
Optimus _DSM path.  Calling it unconditionally here caps the device to
D3hot in acpi_pci_choose_state() on non-x86 ACPI platforms or builds
without CONFIG_VGA_SWITCHEROO.

It also permanently latches pdev->no_d3cold on non-Optimus systems when
parent->bridge_d3 is only transiently false at probe time due to a
sibling function on the same bridge, preventing pci_bridge_d3_update()
from re-enabling bridge_d3 later.

[Severity: Medium]
Does nouveau_drm_remove() need to call pci_d3cold_enable(pdev) if probe
disabled D3cold?

pci_device_remove() does not clear pdev->no_d3cold, and
nouveau_drm_remove() restores pdev->pm_cap from drm->old_pm_cap but does
not undo pci_d3cold_disable(pdev).  If a GPU is bound to nouveau and
later unbound to hand off to vfio-pci or nova-core, pdev->no_d3cold
remains stuck true for the next driver.

Recording whether nouveau transitioned pdev->no_d3cold from false to true
and calling pci_d3cold_enable(pdev) on remove would avoid leaking the
workaround without overriding pre-existing PCI quirks.

> +
> +	nouveau_register_dsm_handler();
>  	return 0;

[Severity: High]
Can runtime autosuspend run before pci_d3cold_disable(pdev) and
nouveau_register_dsm_handler() execute here?

Inside nouveau_drm_device_init(), nouveau_vga_init() installs
vga_switcheroo_runtime_suspend() on v1 DSM systems, and
pm_runtime_allow() followed by pm_runtime_put() arms autosuspend on pm_wq
before drm_dev_register() and drm_client_setup() run:

nouveau_drm_probe()                     pm_wq
  nouveau_drm_device_init()
    nouveau_vga_init()
      vga_switcheroo_init_domain_pm_ops()
    pm_runtime_allow()
    pm_runtime_put()
  drm_client_setup()
                                        vga_switcheroo_runtime_suspend()
                                          vgasr_priv.handler->switchto
                                            <-- NULL pointer dereference
  pci_d3cold_disable(pdev)
  nouveau_register_dsm_handler()

If autosuspend fires during drm_dev_register() or drm_client_setup() (or
after userspace lowers autosuspend_delay_ms), v1 DSM laptops hit a NULL
pointer dereference on vgasr_priv.handler in
vga_switcheroo_runtime_suspend() or vga_switcheroo_power_switch().

On devices with !parent->bridge_d3, nouveau_pmops_runtime_suspend() can
also enter PCI_D3cold prematurely and race on the struct pci_dev bitfield
word shared by pdev->ignore_hotplug and pdev->no_d3cold.  Running both
steps before runtime PM is enabled would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nova-nouve=
au-gsp-v5-0-44e7c28a72a5@redhat.com?part=3D1
