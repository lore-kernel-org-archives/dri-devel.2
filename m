Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D49D606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5D4JEzG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8FA410E035;
	Sun, 20 Dec 2026 22:33:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7867110E2EE
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:33:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B831D60D45;
 Sun, 20 Dec 2026 22:33:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BE3A1F000D9;
 Sun, 20 Dec 2026 22:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797805982;
 bh=82of0PA7AABT5jvw29Vt17EHEz33VLRqW69wcROCpnY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Z5D4JEzG8PeDfiS7rjjDyDn8EXgRznbXiWU+fsowTCPNji4X9jsn0v4NPEgwxzACn
 exVWiiQG8kyuYxgbUpx7znh/n0a6xhNZ1ySnbMq2wUCWuwn21e8S/eBxpa/DGlYdAb
 0Sb5h8C6dJypgm873TwolJBY1ct4ThyKX+MxLFAPsZTwWT5CcgAxq4yG0+oLmyn6hr
 T2juz4M50Be4e2njfdmonGrbiUzO+GhayRCcIyJ5s9Fq8PPzfV1DGippkIkJY7Rd8N
 Ewrf6W0B+aXK270CXETXJTVBpMHf5tNqc616Mn8zMtPZJeK42RkfRcNocn76jFlEiW
 5x2DGpKd4KYSg==
Message-ID: <sashiko-outbox-280689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] drm/etnaviv: Add a GPU clock change trace event
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-8-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
 <20261220-etnaviv-gpu-freq-trace-v3-8-87db5bb351af@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:33:01 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/etnaviv: unchecked clk_set_rate()/clk_get_rate() in clock
  update
- [Medium] drm/etnaviv: TOCTOU race on gpu->state in
  etnaviv_gpu_rpm_resume()
- [Low] drm/etnaviv: TRACE_SYSTEM and TRACE_INCLUDE_FILE inside include
  guard
--

commit fd20d9e674f05ad6a738c65051184038d5a991bf
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Add a GPU clock change trace event

This patch adds an etnaviv_gpu_clock_change tracepoint fired from
etnaviv_gpu_update_clock() whenever the tracked GPU core clock rate
changes across thermal cooling updates, runtime resume, or GPU reset.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index f2089d7c77a03..720057bb1377e 100644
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
> @@ -520,8 +531,15 @@ static void etnaviv_gpu_update_clock(struct etnaviv_=
gpu *gpu)
>  		clock &=3D ~VIVS_HI_CLOCK_CONTROL_FSCALE_VAL__MASK;
>  		clock |=3D VIVS_HI_CLOCK_CONTROL_FSCALE_VAL(fscale);
>  		etnaviv_gpu_load_clock(gpu, clock);
> +		end_ns =3D ktime_get_ns();
> +		gpu->core_rate =3D gpu->base_rate_core >> gpu->freq_scale;
>  	}
> =20
> +	if (rate_before !=3D gpu->core_rate)
> +		trace_etnaviv_gpu_clock_change(gpu->dev, flags, begin_ns,
> +					       end_ns, rate_before,
> +					       gpu->core_rate);
> +
>  	gpu->applied_scale =3D gpu->freq_scale;
>  	WRITE_ONCE(gpu->clock_change_pending, false);

[Severity: Medium]
Can an unchecked clk_set_rate() failure leave gpu->core_rate stale and
drop later clock-change trace events?

If clk_set_rate() fails transiently while throttling, clk_get_rate() still
sees the old rate but gpu->applied_scale advances anyway.  When a later
resume or reset applies the new rate, scaled is false so clk_get_rate() is
skipped, leaving gpu->core_rate stale and dropping the trace events.

Separately, clk_get_rate() can return 0 on a firmware RPC error (such as
clk_scu_recalc_rate() on i.MX8).  Storing 0 directly into gpu->core_rate
emits a bogus rate_after=3D0 event followed by a spurious 0-to-rate event on
the next resume or reset.

[ ... ]
> @@ -2096,7 +2119,7 @@ static int etnaviv_gpu_rpm_resume(struct device *de=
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
Can this unlocked gpu->state check race with etnaviv_gpu_unbind()?

In etnaviv_gpu_unbind(), pm_runtime_put_sync_suspend() leaves runtime PM
enabled with gpu->state =3D=3D ETNA_GPU_STATE_IDENTIFIED before acquiring
gpu->lock.  Because component unbind does not hold device_lock(gpu->dev),
a concurrent write of "on" to power/control can enter rpm_resume():

CPU0                              CPU1
etnaviv_gpu_unbind()              control_store()
  pm_runtime_put_sync_suspend()     pm_runtime_forbid() -> rpm_resume()
                                      etnaviv_gpu_rpm_resume()
                                        if (gpu->state =3D=3D ..._IDENTIFIE=
D)
  mutex_lock(&gpu->lock)                etnaviv_gpu_hw_resume()
  gpu->state =3D ..._UNKNOWN                mutex_lock_killable(&gpu->lock)
  gpu->core_rate =3D 0
  mutex_unlock(&gpu->lock)
                                          etnaviv_gpu_update_clock()
                                          etnaviv_gpu_hw_init()  <-- WARN_ON

etnaviv_gpu_hw_resume() does not re-check gpu->state under gpu->lock, so
it overwrites gpu->core_rate back to non-zero, emits a spurious trace
event on an unbound GPU, and hits the WARN_ON in etnaviv_gpu_hw_init()
before re-enabling interrupts.

Re-checking gpu->state =3D=3D ETNA_GPU_STATE_IDENTIFIED after taking gpu->l=
ock
in etnaviv_gpu_hw_resume() would close this window.

[ ... ]
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_trace.h b/drivers/gpu/drm/et=
naviv/etnaviv_trace.h
> new file mode 100644
> index 0000000000000..1232e2378bbb2
> --- /dev/null
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_trace.h
> @@ -0,0 +1,67 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (C) 2026 Mecha Systems Pvt Ltd
> + */
> +
> +#if !defined(_ETNAVIV_TRACE_H_) || defined(TRACE_HEADER_MULTI_READ)
> +#define _ETNAVIV_TRACE_H_
> +
> +#include <linux/device.h>
> +#include <linux/tracepoint.h>
> +#include <linux/types.h>
> +
> +#undef TRACE_SYSTEM
> +#define TRACE_SYSTEM etnaviv
> +#define TRACE_INCLUDE_FILE etnaviv_trace
[ ... ]
> +#endif /* _ETNAVIV_TRACE_H_ */
> +
> +/* This part must be outside protection */
> +#undef TRACE_INCLUDE_PATH
> +#define TRACE_INCLUDE_PATH .
> +#include <trace/define_trace.h>

[Severity: Low]
Should TRACE_SYSTEM and TRACE_INCLUDE_FILE be defined outside the
_ETNAVIV_TRACE_H_ include guard, with an #undef TRACE_INCLUDE_FILE?

include/trace/define_trace.h does not undefine TRACE_INCLUDE_FILE when a
trace header sets it, so combining etnaviv_trace.h with another trace
header in the same translation unit triggers a macro redefinition warning
or re-includes the wrong header when CREATE_TRACE_POINTS is set.

Moving #undef/#define TRACE_SYSTEM above the include guard and
#undef/#define TRACE_INCLUDE_FILE below it alongside TRACE_INCLUDE_PATH
matches samples/trace_events/trace-events-sample.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-etnaviv-gp=
u-freq-trace-v3-0-87db5bb351af@igalia.com?part=3D8
