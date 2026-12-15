Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EA0606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZY5UBuj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C033210E4D3;
	Tue, 15 Dec 2026 07:04:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B43E10E4D3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:04:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7D1BE60A7A;
 Tue, 15 Dec 2026 07:04:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20C901F01564;
 Tue, 15 Dec 2026 07:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797318289;
 bh=oUhKQdaqKbs7AZHwbdBot72zR2dRukk/2+7As40178A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GZY5UBujIjmtHQUpQqZWqMUYWKxyHQdouEXdsPs1kPWDWKcaeINXVLvaWYau4UXsx
 E5+ezgeBPVrfS0OS8vC3ECwO6zLOPI1P7zNqoqClxGM/Rfms5oAfrTIkq0H0zXfpDK
 5oT3EoIgY7gMqjP/7LHUCDF6dV/++ML4GxJPMW8mNvYab98bvQOZGH5saSeLdBXSU7
 soGuJY15/9dX64YwV8zhoFIkjvhiRYj3j67WYOpLgt+C7MW/mCEgd184znyhA9gYFp
 odbkN1+n2ZVfbBCm2cLcrps45n4HLNIcuIcWPBfQO8xc7hWsXFeJdsjC/wtBC0da8V
 vSmB+0eKEaXpw==
Message-ID: <sashiko-outbox-270099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panthor: Report the OPP frequency to devfreq
To: "Weihong Guan" <weihong.guan@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215065505.2002257-1-weihong.guan@gmail.com>
References: <20261215065505.2002257-1-weihong.guan@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 07:04:48 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panthor: redundant current_frequency cache in
  panthor_devfreq
--

commit 9f1bfede52c0b541e4e535bf90654d9b38000e60
Author: Weihong Guan <weihong.guan@gmail.com>

drm/panthor: Report the OPP frequency to devfreq

This commit caches the last-set OPP frequency in struct panthor_devfreq
and returns it from panthor_devfreq_get_cur_freq(), while switching
panthor_devfreq_get_freq() to read the core clock rate directly.

> diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/=
panthor/panthor_devfreq.c
> index 8b215e24b02c3..6c4e493de9e35 100644
> --- a/drivers/gpu/drm/panthor/panthor_devfreq.c
> +++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
> @@ -36,6 +36,16 @@ struct panthor_devfreq {
>  	/** @last_busy_state: True if the GPU was busy last time we updated the=
 state. */
>  	bool last_busy_state;
> =20
> +	/**
> +	 * @current_frequency: The OPP frequency last set.
> +	 *
> +	 * The clock may not run at the OPP's exact rate (396 MHz for 400 MHz
> +	 * on RK3588), and devfreq expects get_cur_freq() to return a frequency
> +	 * from its table. Written under devfreq's lock, read from sysfs
> +	 * without it.
> +	 */
> +	unsigned long current_frequency;
> +
>  	/**
>  	 * @lock: Lock used to protect busy_time, idle_time, time_last_update a=
nd
>  	 * last_busy_state.
> @@ -73,6 +83,11 @@ static int panthor_devfreq_target(struct device *dev, =
unsigned long *freq,
>  	dev_pm_opp_put(opp);
> =20
>  	err =3D dev_pm_opp_set_rate(dev, *freq);
> +	if (!err) {
> +		struct panthor_device *ptdev =3D dev_get_drvdata(dev);
> +
> +		WRITE_ONCE(ptdev->devfreq->current_frequency, *freq);
> +	}
> =20
>  	return err;
>  }
> @@ -118,7 +133,7 @@ static int panthor_devfreq_get_cur_freq(struct device=
 *dev, unsigned long *freq)
>  {
>  	struct panthor_device *ptdev =3D dev_get_drvdata(dev);
> =20
> -	*freq =3D clk_get_rate(ptdev->clks.core);
> +	*freq =3D READ_ONCE(ptdev->devfreq->current_frequency);
> =20
>  	return 0;
>  }

[Severity: Low]
Does panthor need its own current_frequency cache and
panthor_devfreq_get_cur_freq() at all?

When profile->get_cur_freq is NULL, the devfreq core already tracks the
last-set OPP frequency in devfreq->previous_freq (initialized from
profile->initial_freq, updated in devfreq_set_target(), kept across
devfreq_monitor_resume(), and returned by cur_freq_show()).

Now that panthor_devfreq_get_freq() calls clk_get_rate() directly,
panthor_devfreq_get_cur_freq() is the only reader of current_frequency.

Dropping panthor_devfreq_get_cur_freq() and leaving .get_cur_freq unset, as
before commit 3dd4844ba04b ("drm/panthor: call into devfreq for current
frequency"), avoids duplicating devfreq->previous_freq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215065505.2002=
257-1-weihong.guan@gmail.com?part=3D1
