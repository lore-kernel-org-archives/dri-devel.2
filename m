Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E150606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJKcpTYc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3B4910E159;
	Thu, 31 Dec 2026 09:31:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CFA610E159
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 09:31:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CC57560D1A;
 Thu, 31 Dec 2026 09:31:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705B31F000DA;
 Thu, 31 Dec 2026 09:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798709466;
 bh=ca6mKf3mjzYmrHyDck0FlVGB1izu9QLIm+N7t56m7aI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CJKcpTYcSm/3y2bpAlJtiuqVHUbGzEQEY65YE6RS7mO084Sb9nmcYiu7Lo4JhLrfO
 sAgOH5lmdhk6BVEtDSPXNgp/7iAg4vqKEjMnuX/cQw8LqwPcRV0w5dFuRqUtf6IIgW
 wrCs8skvEAt77DsQjCX8qINH5iCRdNRx9vN5/Kis7daHpEozyHkmAiKgadFClXXUMJ
 DWfVqCvRVx1NPNneiqGawmNQAPLt5pQRZWEvWbh6zAI9fhmsZixr6Qjw8L7Adf0s4J
 MztrpZmf+zMiAmNp3XckP0Z2ItOGgfDz/X/VYkLkABmOLdCEQrGUfAxXJIVlwrVaL9
 nVlPQF9HTmk9w==
Message-ID: <sashiko-outbox-293782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] drm/imagination: re-check firmware idle state before
 runtime suspend
To: "Baihui Liang" <liangbaihui@linux.spacemit.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231-img-pm-autosuspend-v5-1-6220bba7b48f@linux.spacemit.com>
References: <20261231-img-pm-autosuspend-v5-1-6220bba7b48f@linux.spacemit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:31:06 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/imagination: autosuspend retry dropped when
  autosuspend_delay_ms is 0
- [Medium] drm/imagination: unbounded autosuspend retry loop if firmware
  stalls
--

commit 039f55022f806b68a68bd9880dc5c4f6b885502a
Author: Baihui Liang <liangbaihui@linux.spacemit.com>

drm/imagination: re-check firmware idle state before runtime suspend

This commit moves the firmware idle check from pvr_power_device_idle()
into pvr_power_device_suspend(), returning -EBUSY after refreshing
last_busy so the PM core retries autosuspend, and bypasses that check
during device removal.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/im=
agination/pvr_power.c
> index eb4b6ecdf4f4d..51f5a40fccdd0 100644
> --- a/drivers/gpu/drm/imagination/pvr_power.c
> +++ b/drivers/gpu/drm/imagination/pvr_power.c
> @@ -378,6 +378,20 @@ pvr_power_device_suspend(struct device *dev)
>  	if (!drm_dev_enter(drm_dev, &idx))
>  		return -EIO;
> =20
> +	/* Removal must still be able to request a forced firmware idle. */
> +	if (!READ_ONCE(pvr_dev->removing) && READ_ONCE(pvr_dev->fw_dev.initiali=
sed) &&
> +	    !pvr_power_is_idle(pvr_dev)) {
> +		/*
> +		 * The firmware has not drained the GPU yet. Refresh last_busy so
> +		 * the PM core reschedules the autosuspend and retries this callback
> +		 * until the firmware becomes idle.
> +		 */
> +		pm_runtime_mark_last_busy(dev);
> +		drm_dev_exit(idx);
> +
> +		return -EBUSY;
> +	}
> +
>  	if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
>  		err =3D pvr_power_fw_disable(pvr_dev, false, true);
>  		if (err)

[Severity: Medium]
Can autosuspend retry still be dropped when autosuspend_delay_ms is set
to 0 via sysfs?

In drivers/base/power/runtime.c, rpm_suspend() only jumps back to
re-arm the autosuspend timer when pm_runtime_autosuspend_expiration()
returns non-zero:

drivers/base/power/runtime.c:pm_runtime_autosuspend_expiration() {
	...
	expires  =3D READ_ONCE(dev->power.last_busy);
	expires +=3D (u64)autosuspend_delay * NSEC_PER_MSEC;
	if (expires > ktime_get_mono_fast_ns())
		return expires;	/* Expires in the future */

	return 0;
}

With autosuspend_delay set to 0, expires equals last_busy and is never
greater than ktime_get_mono_fast_ns(), so rpm_suspend() cancels pending
requests instead of retrying.  The GPU then stays runtime-active
indefinitely until another pm_runtime_get()/put() cycle arrives.

[Severity: Medium]
What stops this path from looping forever if the firmware stalls before
reaching ROGUE_FWIF_POW_IDLE?

Callers such as pvr_kccb_send_cmd() drop their runtime PM reference
right after queuing a KCCB command, leaving pending work with
usage_count at 0.  pvr_watchdog_worker() then sees
pm_runtime_get_if_in_use() return 0 and skips stall recovery.

Because pvr_power_device_suspend() unconditionally refreshes last_busy
and returns -EBUSY with no retry limit or timeout, the PM core re-arms
the 50 ms autosuspend timer indefinitely, keeping the GPU unrecovered
and preventing CPU deep idle with a 20 Hz wakeup loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-img-pm-aut=
osuspend-v5-1-6220bba7b48f@linux.spacemit.com?part=3D1
