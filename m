Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC42606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgUXEsFZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25D9B10E2AF;
	Sun,  6 Dec 2026 08:32:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A32D410E2AF
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:32:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2848560E48;
 Sun,  6 Dec 2026 08:32:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37881F0093B;
 Sun,  6 Dec 2026 08:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796545940;
 bh=XD1S+PBBytz23qf+idun6LMxdIVSZn0HJ6NNTwMsGKQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KgUXEsFZrqQzsxcA5qblEniCL9K1+f1H7weZzTim8Dj0khy+5iD7vPDu9/DZzVVLB
 lTEyl/LFyoOQwudshxMbCSjOXGgwfzfoU6zabubQXSa+2+6gFgulZZyiuAgxKhr+y0
 gRcTSfycO5WNV0ZTdEaPmgShZLbFQQn+7CwTQSJ8+bsdHdxsNfzCbIHO579+gB+mGa
 9E7buELZZ+/2cWgdRodLFc0ng2jmnRIZZ+GAeQykSVHD/X+vPaoN54uFDsbKAOuYPG
 EJiBRakqbYT3xYzh8/OykS7OqT4zFMIuMmLH3gY2z53p4XTJon18l1BCsiAgEWUWey
 FHyWwVsd/jZcA==
Message-ID: <sashiko-outbox-252282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] drm/ms91xx: Add Kconfig and Makefile integration
To: "Ho Jie Feng" <hjf3108@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261206081017.109737-5-hjf3108@gmail.com>
References: <20261206081017.109737-1-hjf3108@gmail.com>
 <20261206081017.109737-5-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:32:20 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/ms91xx: unguarded ms91xx_stop_io() races with
  ms91xx_free_urbs()
- [Medium] drm/ms91xx: permanent needs_reset wedge when queued USB reset
  is skipped
- [Low] drm/ms91xx: 16-bit address wraparound in ms91xx_read_edid()
- [Low] drm/ms91xx: devm_mutex_init() destroys ctrl_lock before poll
  teardown
--

commit bf761b33975e3d3abcd32add39a97c77449ac585
Author: Ho Jie Feng <hjf3108@gmail.com>

drm/ms91xx: Add Kconfig and Makefile integration

This commit wires the MacroSilicon MS91xx USB display driver into the
DRM Kconfig and Makefile and adds a MAINTAINERS entry.

> diff --git a/drivers/gpu/drm/ms91xx/Makefile b/drivers/gpu/drm/ms91xx/Mak=
efile
> new file mode 100644
> index 0000000000000..98dac2602c135
> --- /dev/null
> +++ b/drivers/gpu/drm/ms91xx/Makefile
> @@ -0,0 +1,9 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +ms91xx-y :=3D \
> +	ms91xx_registers.o \
> +	ms91xx_connector.o \

[Severity: Low]
Can ms91xx_read_edid() in ms91xx_connector.c wrap the 16-bit register
address when reading extended EDID blocks?

_drm_do_get_edid() can pass block indices up to 255, and
ms91xx_read_edid() computes u16 address =3D MS91XX_REG_EDID_BASE +
block * EDID_LENGTH + i with no bounds check.  With MS91XX_REG_EDID_BASE
at 0xc000 and EDID_LENGTH at 128, block >=3D 128 wraps past 0xffff to
0x0000 and reads unrelated low device registers as EDID data instead of
returning an error.  Should ms91xx_read_edid() check the range before
the loop?

> +	ms91xx_transfer.o \

[Severity: Medium]
Can ms91xx->needs_reset in ms91xx_transfer.c permanently disable display
updates if the queued USB reset is skipped?

ms91xx_reset() sets needs_reset to 1 and calls usb_queue_reset_device(),
relying on unbind and rebind to clear needs_reset in ms91xx_usb_probe().
However, __usb_queue_reset_device() silently skips usb_reset_device()
when usb_lock_device_for_reset() fails with -EBUSY or -EHOSTUNREACH:

drivers/usb/core/message.c:__usb_queue_reset_device() {
    ...
	rc =3D usb_lock_device_for_reset(udev, iface);
	if (rc >=3D 0) {
		usb_reset_device(udev);
		usb_unlock_device(udev);
	}
    ...
}

If a bulk transfer error or timeout happens while ms91xx_usb_suspend()
holds the USB device lock waiting in drm_mode_config_helper_suspend(),
the queued reset is dropped without unbinding the driver.  On resume,
ms91xx_usb_resume() does not clear or re-queue needs_reset, so every
later ms91xx_get_next_urb() returns -EIO until the adapter is physically
replugged.

> +	ms91xx_drv.o

[Severity: High]
Can ms91xx_stop_io() race with ms91xx_free_urbs() on USB disconnect and
trigger a use-after-free on struct urb?

drm_ioctl_kernel() only checks drm_dev_is_unplugged() without entering
drm_dev_enter(), so drm_dev_unplug() does not wait for an in-flight
DRM_IOCTL_MODE_ATOMIC or DRM_IOCTL_MODE_SETCRTC call.  Neither
ms91xx_crtc_atomic_enable() nor ms91xx_crtc_atomic_disable() in
ms91xx_drv.c guards ms91xx_stop_io() with drm_dev_enter():

CPU0 (modeset ioctl)                 CPU1 (USB disconnect)
drm_ioctl_kernel()
  drm_dev_is_unplugged() =3D=3D false
                                     ms91xx_usb_disconnect()
                                       drm_dev_unplug()
                                       drm_atomic_helper_shutdown()
  drm_atomic_commit()
    ms91xx_crtc_atomic_enable()
      ms91xx_stop_io()
                                       ms91xx_free_urbs()
                                         usb_free_urb(transfers[i].urb)
        usb_kill_urb(urb)  <-- use-after-free

Once drm_atomic_helper_shutdown() releases the modeset locks, the
in-flight commit can run ms91xx_stop_io() while ms91xx_free_urbs() frees
transfers[i].urb.  Guarding the CRTC atomic enable and disable callbacks
with drm_dev_enter() and drm_dev_exit() would ensure drm_dev_unplug()
drains them before ms91xx_free_urbs() runs.

[Severity: Low]
Can devm_mutex_init() in ms91xx_usb_probe() destroy ms91xx->ctrl_lock
before drmm_kms_helper_poll_init() tears down output_poll_work?

devm_mutex_init() is registered on interface->dev after
devm_drm_dev_alloc(), so on a drm_dev_register() failure devres LIFO
unwinding calls mutex_destroy(&ms91xx->ctrl_lock) before
devm_drm_dev_init_release() runs drm_kms_helper_poll_fini().  Under
CONFIG_DEBUG_MUTEXES, output_poll_work can run ms91xx_detect() ->
ms91xx_read_byte() and lock ctrl_lock after it is destroyed.  Using
drmm_mutex_init(&ms91xx->drm, &ms91xx->ctrl_lock) would ensure poll
teardown finishes first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206081017.1097=
37-1-hjf3108@gmail.com?part=3D4
