Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D74606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtUV1JQ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AA5E10E99A;
	Mon, 21 Dec 2026 21:15:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E296010E99A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 21:15:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3A6A760E4B;
 Mon, 21 Dec 2026 21:15:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02AE1F000D9;
 Mon, 21 Dec 2026 21:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797887703;
 bh=LdO5Rp6HCZjPXCJY1CmJUMs7ZUt9gY29XLkrKQ+3B38=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZtUV1JQ9ig0D67zgqVEbyY2lnBtNyauIfnLSOkUg0hezrnVtcyZlJRYGwdbWkTJZz
 LU7xLtsHlDP7YHhzdmtC0RuDaULNG4iO3Je1I4um1Niw2Yvxy3Woytzr7ZB+HfxE41
 9tSE04NAhnuqYBvJv6v7vn1LJ5ObMmxe1XoxQO54DPiZbFfnvx8TiCftLZNzWDDFto
 cm2xje4uWBMoQ7sPd17SB1VyX3Rf2I+hjZdma1vPmimbfuhvFQovXkBcZFBB0l/ncI
 3+VBIIj7n+qbUVNG6DEtPCPx3ZQywTaLCSDOKJ5AyWcU4vm5PdusJfhcmIeXvtQOIu
 /ByPOYwXdpMkQ==
Message-ID: <sashiko-outbox-283328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/disp: Ignore ACPI_VIDEO_NOTIFY_PROBE for
 other GPUs
To: "Shivam Kalra" <shivamkalra98@zohomail.in>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-nouveau-acpi-probe-filter-v1-1-bad7230b6774@zohomail.in>
References: <20261222-b4-nouveau-acpi-probe-filter-v1-1-bad7230b6774@zohomail.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:15:03 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/nouveau: acpi_dev_is_video_device() gating misses
  non-video dGPUs
- [Medium] drm/nouveau: non-unique acpi_device_bid() matching in ACPI
  notifier
- [Low] drm/nouveau: data race on adev->pnp.bus_id in
  nouveau_display_acpi_ntfy()
--

commit 15214c09d6e875636e9149f89253eac98e42ec89
Author: Shivam Kalra <shivamkalra98@zohomail.in>

drm/nouveau/disp: Ignore ACPI_VIDEO_NOTIFY_PROBE for other GPUs

This commit filters ACPI_VIDEO_NOTIFY_PROBE events in
nouveau_display_acpi_ntfy() by comparing info->bus_id against the
device's ACPI companion bus_id when the companion is an ACPI video
device.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/=
nouveau/nouveau_display.c
> index 07882624a7f6f..ae397a73ac5da 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_display.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_display.c

[ ... ]

> @@ -517,6 +519,12 @@ nouveau_display_acpi_ntfy(struct notifier_block *nb,=
 unsigned long val,
> =20
>  	if (!strcmp(info->device_class, ACPI_VIDEO_CLASS)) {
>  		if (info->type =3D=3D ACPI_VIDEO_NOTIFY_PROBE) {
> +			struct acpi_device *adev =3D ACPI_COMPANION(drm->dev->dev);
> +
> +			if (acpi_dev_is_video_device(adev) &&
> +			    strcmp(info->bus_id, acpi_device_bid(adev)))
> +				return NOTIFY_DONE;
> +
>  			ret =3D pm_runtime_get(drm->dev->dev);
>  			if (ret =3D=3D 1 || ret =3D=3D -EACCES) {
>  				/* If the GPU is already awake, or in a state

[Severity: Medium]
Does gating the mismatch check on acpi_dev_is_video_device(adev) miss
discrete GPUs that have no ACPI_VIDEO_HID companion?

Discrete PCIe GPUs often have no ACPI companion or only power/DSM
methods, so acpi_dev_is_video_device(adev) returns false (as
vga_arb_integrated_gpu() expects).  Since acpi_video_bus_notify() only
binds to ACPI_VIDEO_HID devices, such a GPU cannot emit these events.

Falling through on those systems still wakes the dGPU from D3cold and
returns NOTIFY_BAD, blocking amdgpu_acpi_event() when nouveau registers
first.

Conversely, acpi_is_video_device() sets ACPI_VIDEO_HID for _ROM alone
even without _DOD/_DOS.  On Optimus laptops where firmware sends hotplug
probes via the iGPU video node, a _ROM-only dGPU companion now drops
the event instead of waking the dGPU and vetoing KEY_SWITCHVIDEOMODE.

[Severity: Medium]
Can strcmp(info->bus_id, acpi_device_bid(adev)) falsely match another
GPU when two ACPI video devices share a leaf name?

acpi_device_get_busid() sets pnp.bus_id to the 4-character leaf name
(ACPI_SINGLE_NAME), which is not unique across PCI bridges.
acpi_video_bus_probe() only deduplicates literal "VID" and "VGA" names,
and only after the second device probes.

If both GPUs use a common leaf name such as GFX0 or PEGP under separate
bridges, nouveau_display_acpi_ntfy() still matches the other GPU's
event, wakes the dGPU from D3cold, and returns NOTIFY_BAD, starving
amdgpu_acpi_event().

Since struct acpi_bus_event and acpi_notifier_call_chain() are
kernel-internal, passing the emitting struct acpi_device pointer or
acpi_handle on the event would identify the source uniquely.

[Severity: Low]
Is there a data race on adev->pnp.bus_id[3] between this strcmp() and
acpi_video_bus_probe()?

When acpi_video_init() defers acpi_video_register() (such as under
intel_opregion_present() until i915 registers it), nouveau already has
drm->acpi_nb registered.  Once the first video device installs
acpi_video_bus_notify(), a probe event can race with probing the second:

CPU0                                    CPU1
acpi_video_bus_probe(dev2)              acpi_video_bus_notify(dev1)
  mutex_lock(&probe_lock)                 acpi_notifier_call_chain(...)
  ...                                       nouveau_display_acpi_ntfy()
  dev2->pnp.bus_id[3] =3D '0' + instance;       strcmp(info->bus_id,
                                                     acpi_device_bid(dev2))
                                                     <-- data race

The notifier holds only acpi_chain_head.rwsem, whereas
acpi_video_bus_probe() holds probe_lock and device_lock.  For duplicate
VID/VGA devices this races on pnp.bus_id[3], and reading the un-renamed
name transiently causes a false match, waking the dGPU with NOTIFY_BAD.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-nouveau=
-acpi-probe-filter-v1-1-bad7230b6774@zohomail.in?part=3D1
