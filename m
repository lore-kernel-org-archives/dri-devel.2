Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ADD606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbhfA0zW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C5B910ECA5;
	Sat, 19 Dec 2026 21:53:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AAC110ECA5
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:53:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 078C843674;
 Sat, 19 Dec 2026 21:53:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCA551F000D9;
 Sat, 19 Dec 2026 21:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797717200;
 bh=TwLUBgCcFZjsCaHamH92PP6Hxt75PeI6fijWrfP9V0w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CbhfA0zWZCzg+81RfCSwUgsMK9chBz3l6ddpxgft6pg1hbAqBroylVNi8T5iOjHai
 PBSleyPdMdYWstsZt65pC58sBD9YRcOwY44J18mlsNdhiPj5uEULBYn/gnkmZsMJHd
 aZbp5lFYysuZlmG6gVuk8EYsHvT0kzvzi818jqFcDNwNYmC+NnHH5MqD/F4lx7cHat
 TuC0/5I94nQBMIuVXOj8g7nKCGJqL9HgM+Y+rMQDt1J4arJKK9HobHjEhJprgSoII4
 zBTftMJcttnEiZbWz9IDpFDf085HuhJC8QRqouMVg4KFwH2SvGHDH/qU9ZTzn4dB//
 gedrOJMu6DY8A==
Message-ID: <sashiko-outbox-279846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] drm/etnaviv: Add a GPU clock change trace event
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-6-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
 <20261219-etnaviv-gpu-freq-trace-v2-6-3cbae1b35172@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 21:53:20 +0000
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
- [Medium] drm/etnaviv: ignored clk_set_rate() error leaves core_rate
  stale
- [Medium] drm/etnaviv: unreverted freq_scale on event_alloc() failure
- [Medium] drm/etnaviv: TOCTOU race on gpu->state between rpm_resume and
  unbind
- [Low] drm/etnaviv: FSCALE core_rate calculation truncates
  base_rate_core
--

commit 35dcdd94dc2941d5cd5a2965e8d6bd6cab960c7e
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Add a GPU clock change trace event

This commit adds an etnaviv_gpu_clock_change trace event emitted from
etnaviv_gpu_update_clock() when the GPU core clock rate changes via
thermal cooling, runtime resume, or GPU reset.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 505caa3749eae..ef4c463814393 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -505,14 +506,24 @@ static void etnaviv_gpu_load_clock(struct etnaviv_g=
pu *gpu, u32 clock)
>  	gpu_write(gpu, VIVS_HI_CLOCK_CONTROL, clock);
>  }
> =20
> -static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu)
> +/* begin_ns is when the switch, or the restart that includes it, began */
> +static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu, u32 flags,
> +				     u64 begin_ns)
>  {
> +	unsigned long rate_before =3D gpu->core_rate;
> +	bool scaled =3D gpu->freq_scale !=3D gpu->applied_scale;
> +	u64 end_ns;
> +
>  	if (gpu->identity.minor_features2 &
>  	    chipMinorFeatures2_DYNAMIC_FREQUENCY_SCALING) {
>  		clk_set_rate(gpu->clk_core,
>  			     gpu->base_rate_core >> gpu->freq_scale);
> +		end_ns =3D ktime_get_ns();
>  		clk_set_rate(gpu->clk_shader,
>  			     gpu->base_rate_shader >> gpu->freq_scale);
> +		/* a rate read back may call firmware, do it only on a change */
> +		if (!gpu->core_rate || scaled)
> +			gpu->core_rate =3D clk_get_rate(gpu->clk_core);
>  	} else {
>  		unsigned int fscale =3D 1 << (6 - gpu->freq_scale);
>  		u32 clock =3D gpu_read(gpu, VIVS_HI_CLOCK_CONTROL);
> @@ -520,7 +531,15 @@ static void etnaviv_gpu_update_clock(struct etnaviv_=
gpu *gpu)
>  		clock &=3D ~VIVS_HI_CLOCK_CONTROL_FSCALE_VAL__MASK;
>  		clock |=3D VIVS_HI_CLOCK_CONTROL_FSCALE_VAL(fscale);
>  		etnaviv_gpu_load_clock(gpu, clock);
> +		end_ns =3D ktime_get_ns();
> +		gpu->core_rate =3D gpu->base_rate_core / 64 * fscale;
>  	}

[Severity: Low]
Does dividing base_rate_core by 64 before multiplying by fscale truncate
the lower bits of gpu->core_rate?

Since fscale is 1 << (6 - gpu->freq_scale), base rates not divisible by 64
(such as 500000000 Hz) lose up to 63 Hz even at freq_scale 0.  Using
gpu->base_rate_core >> gpu->freq_scale, matching the DFS branch above,
preserves the exact rate.

> +	gpu->applied_scale =3D gpu->freq_scale;
> +
> +	if (rate_before !=3D gpu->core_rate)
> +		trace_etnaviv_gpu_clock_change(gpu->dev, flags, begin_ns,
> +					       end_ns, rate_before,
> +					       gpu->core_rate);

[Severity: Medium]
Can an ignored clk_set_rate() failure leave gpu->core_rate stale and drop
trace events?

If clk_set_rate(gpu->clk_core, ...) fails transiently when freq_scale
changes, clk_get_rate() reads back the unchanged rate, yet applied_scale
still advances to freq_scale.  When a later resume or reset retries
clk_set_rate() and succeeds at the same freq_scale, scaled is false and
gpu->core_rate is non-zero, so clk_get_rate() is skipped.

gpu->core_rate then stays at the old frequency and
trace_etnaviv_gpu_clock_change() is dropped for both the throttle and the
later return to the original rate.  Checking the return value of
clk_set_rate(gpu->clk_core, ...) and only updating gpu->applied_scale on
success would avoid this.

[ ... ]

> @@ -1808,7 +1829,7 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_co=
oling_device *cdev,
>  	 * hang the GPU.
>  	 */
>  	if (gpu->state =3D=3D ETNA_GPU_STATE_INITIALIZED)
> -		etnaviv_gpu_update_clock(gpu);
> +		etnaviv_gpu_update_clock(gpu, 0, ktime_get_ns());
>  	if (gpu->state !=3D ETNA_GPU_STATE_RUNNING) {
>  		mutex_unlock(&gpu->lock);
>  		return 0;

[Severity: Medium]
If event_alloc() fails below this hunk, does gpu->freq_scale stay updated
to the requested state without throttling the GPU?

drivers/gpu/drm/etnaviv/etnaviv_gpu.c:etnaviv_gpu_cooling_set_cur_state() {
	...
	if (state =3D=3D gpu->freq_scale) {
		mutex_unlock(&gpu->lock);
		return 0;
	}

	gpu->freq_scale =3D state;
	...
	ret =3D event_alloc(gpu, 1, &event);
	if (ret)
		return ret;
	...
}

When the thermal core or sysfs retries the same state after an
event_alloc() error, the early state =3D=3D gpu->freq_scale check returns 0
without queuing sync_point_clock_change(), leaving the hardware at the old
frequency until a later suspend or reset.

[ ... ]

> @@ -2080,6 +2103,7 @@ static int etnaviv_gpu_rpm_suspend(struct device *d=
ev)
>  static int etnaviv_gpu_rpm_resume(struct device *dev)
>  {
>  	struct etnaviv_gpu *gpu =3D dev_get_drvdata(dev);
> +	u64 resume_ns =3D ktime_get_ns();
>  	int ret;
> =20
>  	ret =3D etnaviv_gpu_clk_enable(gpu);
> @@ -2088,7 +2112,7 @@ static int etnaviv_gpu_rpm_resume(struct device *de=
v)
> =20
>  	/* Re-initialise the basic hardware state */
>  	if (gpu->state =3D=3D ETNA_GPU_STATE_IDENTIFIED) {
> -		ret =3D etnaviv_gpu_hw_resume(gpu);
> +		ret =3D etnaviv_gpu_hw_resume(gpu, resume_ns);
>  		if (ret) {
>  			etnaviv_gpu_clk_disable(gpu);
>  			return ret;

[Severity: Medium]
Can this unlocked gpu->state check race with etnaviv_gpu_unbind() and
resume an unbound GPU?

component_unbind_all() does not hold device_lock(gpu->dev), and
etnaviv_gpu_unbind() leaves runtime PM enabled in ETNA_GPU_STATE_IDENTIFIED
between pm_runtime_put_sync_suspend() and acquiring gpu->lock.  A
concurrent sysfs power/control write can interleave as follows:

CPU0                              CPU1
etnaviv_gpu_unbind()              control_store()
  pm_runtime_put_sync_suspend()     pm_runtime_forbid()
                                      etnaviv_gpu_rpm_resume()
                                        gpu->state =3D=3D IDENTIFIED
                                        etnaviv_gpu_hw_resume()
  mutex_lock(&gpu->lock)                  mutex_lock_killable(&gpu->lock)
  gpu->state =3D UNKNOWN
  gpu->core_rate =3D 0
  mutex_unlock(&gpu->lock)
                                          etnaviv_gpu_update_clock()
                                            <-- overwrites core_rate
                                          etnaviv_gpu_hw_init()
                                            <-- WARN_ON, state=3DINITIALIZED

Because etnaviv_gpu_hw_resume() does not re-check gpu->state after taking
gpu->lock, it clobbers gpu->core_rate back to non-zero (emitting a spurious
trace event), trips WARN_ON in etnaviv_gpu_hw_init(), re-enables GPU
interrupts, and leaves the unbound GPU in ETNA_GPU_STATE_INITIALIZED.
Re-checking gpu->state =3D=3D ETNA_GPU_STATE_IDENTIFIED under gpu->lock in
etnaviv_gpu_hw_resume() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-etnaviv-gp=
u-freq-trace-v2-0-3cbae1b35172@igalia.com?part=3D6
