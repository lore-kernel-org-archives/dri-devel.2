Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B77606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UqQh2J5o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FB341132D6;
	Fri, 11 Dec 2026 10:03:07 +0000 (UTC)
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de
 [185.203.200.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FFBA1132D1;
 Fri, 11 Dec 2026 10:03:00 +0000 (UTC)
Received: from [IPv6:::1] (ptz.office.stw.pengutronix.de
 [IPv6:2a0a:edc0:0:900:1d::77])
 (Authenticated sender: lst@pengutronix.de)
 by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 10DF4202AE3;
 Fri, 11 Dec 2026 11:02:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
 s=20260414; t=1796983378;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xKV/WARW4brk2QKHIWmkL90zNRChnw5gDixpw+ukpKw=;
 b=UqQh2J5oPM6eQEzsPh8/hwEMcok7EH3YQEfmjjV8yx5FOnKOA/VP01YvKnZWWtdfEAJqyI
 U7z3/2ukYS81FdaeOSPhpalI4r6ib4SKNfXdCcS9hKurbv9TsaukjouGsH9F76PFkfferx
 Q+lJGI+mohfzZ/A/w3//xFvSEufYfZmKbG53y9zWfFM5Obg10tQ267QntfGfctOlUJNewL
 aTWqbUkWpSYbPpxcG6fByINAMZfgNSXOV+fSjwDwvwK8DC/camtiNU5w87SpIvBkzD610O
 r78oP5eLLcwuReoDC779ppgCD1Bxy9fmHpokgBP/N1hj9cDvTrRVdokTaOVBkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de; 
 s=20260414; t=1796983378;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xKV/WARW4brk2QKHIWmkL90zNRChnw5gDixpw+ukpKw=;
 b=bZPe0wPiQ+5+mapa1gHiu8t0TgPGyvi5Sb52ZeIp2/G2zcSUyXsZ1hrvIRT5JVD3NjyWgD
 K9WAnjZho8CVHiMY6SA3x7S6VzH67zYa3T2Bg0vtzSiVoGdAOVJ6lYCJ5347wqMHFS4z8/
 2OHytLLVIafkCIbDc/AOcvGuQ25eGb2uy/QjvJ25Y5QLys2EmA0vmkUODx7Nj7KNZIzTLe
 httgnRjup+mCkcdaOt9ZmioqaFN5Rk2Eymxgh/4+vfXaWqrB3TWDgkN4MMyMUWxwK/fIaa
 TVEhHa+IcrMdZxcjSBxre350m6bzGFT9ajp4P2uTuuw4QgghfMe1LtTECmEfrg==
ARC-Authentication-Results: i=1; ORIGINATING;
 auth=pass smtp.auth=lst@pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796983378; a=rsa-sha256;
 cv=none;
 b=GRlPnLyzuiH97luPnMHA0hIcOHLSuE+V0xZcEITAYvsZLvIbKyfiDDEQ5Nd63OT+JeyxVL
 QWP0cZzJ9ghQFAK8UGmlUIq4uOy8+GPCq6dkK1zlIwCng95y+gPGQVftUE/owlIqAWcvPp
 joMq97deqUKgTG52UFtZNKTJCZ7gpcHWbHGkZ3lBbVLT3T5ESHerYfIWuCneOrm7HzphR0
 jOLxVOGrqFIhvaGUHLBQ0Jk28JOfzIUcgS5jvGngHp/tm7uwyWqHbWf1OxcziKpOgypz60
 jtVOQx5zKeqRlpaPkHafcfnvgm6Un6G3o6+L3rWs00UaCfUV2rK82roru91ZTg==
Message-ID: <2c16c8f0a5bc44fdc767d7830781ca1ef943cb65.camel@pengutronix.de>
Subject: Re: [PATCH 7/7] drm/etnaviv: Add an ioctl to read back GPU clock
 changes
From: Lucas Stach <l.stach@pengutronix.de>
To: Christian Gmeiner <christian.gmeiner@gmail.com>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Christian
 Gmeiner	 <cgmeiner@igalia.com>
Date: Fri, 11 Dec 2026 11:02:57 +0100
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-7-445fc6eacddf@igalia.com>
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-7-445fc6eacddf@igalia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> From: Christian Gmeiner <cgmeiner@igalia.com>
>=20
> Userspace that converts GPU cycle counts to time needs the core clock
> rate a job ran at. The trace event has this information, but only a
> privileged tracer can read it.
>=20
> Keep the last 256 clock changes per GPU in a ring buffer, 10 KiB per
> GPU. A record is written together with the trace event. It has the
> same times and flags, the rate after the change and a sequence number.
> The ring only fills as fast as the thermal governor changes the
> cooling state.
>=20
> Add an ioctl that returns the records newer than a given sequence
> number. It also returns the newest sequence number the kernel has, so
> a reader knows when to call again. A reader that has fallen behind
> sees a gap in the sequence numbers. The caller passes the size of its
> record struct, so the record can grow later without a new ioctl. The
> first clock setup after bind is recorded too, so a new process can
> read the current rate.
>=20
> Bump the minor version so userspace can check for the ioctl.
>=20
How would userspace correlate the clock changes to when a job from its
context has actually run on the GPU? If we only change the clock
between jobs, why can't this be a per context ringbuffer with
statistical information about the actually executed jobs? An entry
could then be something like

fence ID (so userspace can match it with its submitted jobs)
start time (timestamp of the scheduled fence after the job is finished)
end time (timestamp of the finished fence)
clock rate (the GPU clock rate used during execution of this job)

Maybe throw in some reserved fields in the entry, so it is extensible
with more information if needed.

Regards,
Lucas

> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_drv.c | 20 ++++++++-
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 83 +++++++++++++++++++++++++++++=
++++++
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.h |  9 ++++
>  include/uapi/drm/etnaviv_drm.h        | 43 +++++++++++++++++-
>  4 files changed, 153 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etna=
viv/etnaviv_drv.c
> index ec1352c1b09f..317362137e4a 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> @@ -473,6 +473,23 @@ static int etnaviv_ioctl_pm_query_sig(struct drm_dev=
ice *dev, void *data,
>  	return etnaviv_pm_query_sig(gpu, args);
>  }
> =20
> +static int etnaviv_ioctl_clock_history(struct drm_device *dev, void *dat=
a,
> +	struct drm_file *file)
> +{
> +	struct etnaviv_drm_private *priv =3D dev->dev_private;
> +	struct drm_etnaviv_clock_history *args =3D data;
> +	struct etnaviv_gpu *gpu;
> +
> +	if (args->pipe >=3D ETNA_MAX_PIPES)
> +		return -EINVAL;
> +
> +	gpu =3D priv->gpu[args->pipe];
> +	if (!gpu)
> +		return -ENXIO;
> +
> +	return etnaviv_gpu_clock_history(gpu, args);
> +}
> +
>  static const struct drm_ioctl_desc etnaviv_ioctls[] =3D {
>  #define ETNA_IOCTL(n, func, flags) \
>  	DRM_IOCTL_DEF_DRV(ETNAVIV_##n, etnaviv_ioctl_##func, flags)
> @@ -487,6 +504,7 @@ static const struct drm_ioctl_desc etnaviv_ioctls[] =
=3D {
>  	ETNA_IOCTL(GEM_WAIT,     gem_wait,     DRM_RENDER_ALLOW),
>  	ETNA_IOCTL(PM_QUERY_DOM, pm_query_dom, DRM_RENDER_ALLOW),
>  	ETNA_IOCTL(PM_QUERY_SIG, pm_query_sig, DRM_RENDER_ALLOW),
> +	ETNA_IOCTL(CLOCK_HISTORY, clock_history, DRM_RENDER_ALLOW),
>  };
> =20
>  static void etnaviv_show_fdinfo(struct drm_printer *p, struct drm_file *=
file)
> @@ -515,7 +533,7 @@ static const struct drm_driver etnaviv_drm_driver =3D=
 {
>  	.name               =3D "etnaviv",
>  	.desc               =3D "etnaviv DRM",
>  	.major              =3D 1,
> -	.minor              =3D 4,
> +	.minor              =3D 5,
>  };
> =20
>  /*
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 03075f289c69..2af1af33287a 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -506,6 +506,80 @@ static void etnaviv_gpu_load_clock(struct etnaviv_gp=
u *gpu, u32 clock)
>  	gpu_write(gpu, VIVS_HI_CLOCK_CONTROL, clock);
>  }
> =20
> +static void etnaviv_gpu_record_clock(struct etnaviv_gpu *gpu, u32 flags,
> +				     u64 begin_ns, u64 end_ns,
> +				     unsigned long rate)
> +{
> +	spin_lock(&gpu->clock_lock);
> +	gpu->clock_seq++;
> +	gpu->clock_records[gpu->clock_seq % ETNA_NR_CLOCK_RECORDS] =3D
> +		(struct drm_etnaviv_clock_record){
> +			.begin_ns =3D begin_ns,
> +			.end_ns =3D end_ns,
> +			.rate =3D rate,
> +			.seq =3D gpu->clock_seq,
> +			.flags =3D flags,
> +		};
> +	spin_unlock(&gpu->clock_lock);
> +}
> +
> +static u64 etnaviv_gpu_clock_oldest(u64 last)
> +{
> +	if (last > ETNA_NR_CLOCK_RECORDS)
> +		return last - ETNA_NR_CLOCK_RECORDS + 1;
> +
> +	return 1;
> +}
> +
> +int etnaviv_gpu_clock_history(struct etnaviv_gpu *gpu,
> +			      struct drm_etnaviv_clock_history *args)
> +{
> +	u64 last, start;
> +	u32 size, n =3D 0, i;
> +
> +	if (args->flags)
> +		return -EINVAL;
> +
> +	/* records can grow, a reader gets the part of each one it knows */
> +	if (args->record_size <
> +	    offsetofend(struct drm_etnaviv_clock_record, pad))
> +		return -EINVAL;
> +	size =3D min_t(u32, args->record_size,
> +		     sizeof(struct drm_etnaviv_clock_record));
> +
> +	spin_lock(&gpu->clock_lock);
> +	last =3D gpu->clock_seq;
> +	spin_unlock(&gpu->clock_lock);
> +
> +	if (args->since_seq < last) {
> +		start =3D max(args->since_seq + 1, etnaviv_gpu_clock_oldest(last));
> +		n =3D min_t(u64, last - start + 1, args->count);
> +	}
> +
> +	for (i =3D 0; i < n; i++) {
> +		void __user *dst =3D u64_to_user_ptr(args->records +
> +						   (u64)i * args->record_size);
> +		struct drm_etnaviv_clock_record record;
> +
> +		spin_lock(&gpu->clock_lock);
> +		record =3D gpu->clock_records[(start + i) % ETNA_NR_CLOCK_RECORDS];
> +		spin_unlock(&gpu->clock_lock);
> +
> +		/* overwritten since clock_seq was read */
> +		if (record.seq !=3D start + i)
> +			break;
> +
> +		if (copy_to_user(dst, &record, size))
> +			return -EFAULT;
> +	}
> +
> +	args->count =3D i;
> +	args->record_size =3D size;
> +	args->last_seq =3D last;
> +
> +	return 0;
> +}
> +
>  /* begin_ns is when the switch, or the restart that includes it, began *=
/
>  static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu, u32 flags,
>  				     u64 begin_ns)
> @@ -538,6 +612,8 @@ static void etnaviv_gpu_update_clock(struct etnaviv_g=
pu *gpu, u32 flags,
> =20
>  	/* a resume or reset that keeps the rate is not worth a report */
>  	if (scaled || rate_before !=3D gpu->core_rate) {
> +		etnaviv_gpu_record_clock(gpu, flags, begin_ns, end_ns,
> +					 gpu->core_rate);
>  		trace_etnaviv_gpu_clock_change(gpu->dev, flags, begin_ns,
>  					       end_ns, rate_before,
>  					       gpu->core_rate);
> @@ -2008,8 +2084,15 @@ static int etnaviv_gpu_platform_probe(struct platf=
orm_device *pdev)
> =20
>  	gpu->dev =3D dev;
>  	mutex_init(&gpu->lock);
> +	spin_lock_init(&gpu->clock_lock);
>  	mutex_init(&gpu->sched_lock);
> =20
> +	gpu->clock_records =3D devm_kcalloc(dev, ETNA_NR_CLOCK_RECORDS,
> +					  sizeof(*gpu->clock_records),
> +					  GFP_KERNEL);
> +	if (!gpu->clock_records)
> +		return -ENOMEM;
> +
>  	/* Map registers: */
>  	gpu->mmio =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(gpu->mmio))
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.h
> index c8d537c3dee7..ac619f3020bb 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
> @@ -96,6 +96,7 @@ struct clk;
>  struct reset_control;
> =20
>  #define ETNA_NR_EVENTS 30
> +#define ETNA_NR_CLOCK_RECORDS 256
> =20
>  enum etnaviv_gpu_state {
>  	ETNA_GPU_STATE_UNKNOWN =3D 0,
> @@ -168,6 +169,11 @@ struct etnaviv_gpu {
>  	unsigned long base_rate_core;
>  	unsigned long core_rate;
>  	unsigned long base_rate_shader;
> +
> +	/* protects clock_seq and clock_records */
> +	spinlock_t clock_lock;
> +	u64 clock_seq;
> +	struct drm_etnaviv_clock_record *clock_records;
>  };
> =20
>  static inline void gpu_write(struct etnaviv_gpu *gpu, u32 reg, u32 data)
> @@ -237,4 +243,7 @@ void etnaviv_gpu_start_fe(struct etnaviv_gpu *gpu, u3=
2 address, u16 prefetch);
> =20
>  extern struct platform_driver etnaviv_gpu_driver;
> =20
> +int etnaviv_gpu_clock_history(struct etnaviv_gpu *gpu,
> +			      struct drm_etnaviv_clock_history *args);
> +
>  #endif /* __ETNAVIV_GPU_H__ */
> diff --git a/include/uapi/drm/etnaviv_drm.h b/include/uapi/drm/etnaviv_dr=
m.h
> index 83c58d94d36b..2f039836e7a9 100644
> --- a/include/uapi/drm/etnaviv_drm.h
> +++ b/include/uapi/drm/etnaviv_drm.h
> @@ -284,6 +284,45 @@ struct drm_etnaviv_pm_signal {
>  #define ETNA_CLOCK_RESET               0x0002
>  #define ETNA_CLOCK_BUSY                0x0004
> =20
> +/*
> + * The kernel also records the clock changes. The switch happens between
> + * begin_ns and end_ns. For RESUME and RESET the window covers the whole
> + * restart, from before the first reset attempt or the clock enable. Tha=
t
> + * is wider than needed, but no job runs in it.
> + *
> + * The first record is written when the GPU is initialized after it is
> + * bound. So a GPU has at least one record, unless its core clock rate i=
s
> + * unknown.
> + *
> + * DRM_IOCTL_ETNAVIV_CLOCK_HISTORY returns the records after since_seq, =
oldest
> + * first. It can return fewer than requested even if more exist, call it=
 again
> + * until the last returned seq reaches last_seq. A reader that fell behi=
nd
> + * sees a gap between since_seq and the first seq returned.
> + *
> + * record_size is the stride of the records array and at least the size =
of
> + * the record below. So that the record can grow, the kernel writes the
> + * smaller of record_size and its own record size to each element and re=
turns
> + * that size in record_size.
> + */
> +struct drm_etnaviv_clock_record {
> +	__u64 begin_ns;    /* CLOCK_MONOTONIC right before the switch */
> +	__u64 end_ns;      /* CLOCK_MONOTONIC right after the switch */
> +	__u64 rate;        /* core clock rate after the switch, in Hz */
> +	__u64 seq;         /* increments by one per record, starts at 1 */
> +	__u32 flags;       /* ETNA_CLOCK_x */
> +	__u32 pad;         /* out, zero */
> +};
> +
> +struct drm_etnaviv_clock_history {
> +	__u32 pipe;        /* in */
> +	__u32 count;       /* in, capacity of records, out, records returned */
> +	__u32 record_size; /* in, stride of records, out, bytes written each */
> +	__u32 flags;       /* in, must be zero */
> +	__u64 since_seq;   /* in, return records with seq > since_seq */
> +	__u64 last_seq;    /* out, newest record */
> +	__u64 records;     /* in, pointer to struct drm_etnaviv_clock_record */
> +};
> +
>  #define DRM_ETNAVIV_GET_PARAM          0x00
>  /* placeholder:
>  #define DRM_ETNAVIV_SET_PARAM          0x01
> @@ -298,7 +337,8 @@ struct drm_etnaviv_pm_signal {
>  #define DRM_ETNAVIV_GEM_WAIT           0x09
>  #define DRM_ETNAVIV_PM_QUERY_DOM       0x0a
>  #define DRM_ETNAVIV_PM_QUERY_SIG       0x0b
> -#define DRM_ETNAVIV_NUM_IOCTLS         0x0c
> +#define DRM_ETNAVIV_CLOCK_HISTORY      0x0c
> +#define DRM_ETNAVIV_NUM_IOCTLS         0x0d
> =20
>  #define DRM_IOCTL_ETNAVIV_GET_PARAM    DRM_IOWR(DRM_COMMAND_BASE + DRM_E=
TNAVIV_GET_PARAM, struct drm_etnaviv_param)
>  #define DRM_IOCTL_ETNAVIV_GEM_NEW      DRM_IOWR(DRM_COMMAND_BASE + DRM_E=
TNAVIV_GEM_NEW, struct drm_etnaviv_gem_new)
> @@ -311,6 +351,7 @@ struct drm_etnaviv_pm_signal {
>  #define DRM_IOCTL_ETNAVIV_GEM_WAIT     DRM_IOW(DRM_COMMAND_BASE + DRM_ET=
NAVIV_GEM_WAIT, struct drm_etnaviv_gem_wait)
>  #define DRM_IOCTL_ETNAVIV_PM_QUERY_DOM DRM_IOWR(DRM_COMMAND_BASE + DRM_E=
TNAVIV_PM_QUERY_DOM, struct drm_etnaviv_pm_domain)
>  #define DRM_IOCTL_ETNAVIV_PM_QUERY_SIG DRM_IOWR(DRM_COMMAND_BASE + DRM_E=
TNAVIV_PM_QUERY_SIG, struct drm_etnaviv_pm_signal)
> +#define DRM_IOCTL_ETNAVIV_CLOCK_HISTORY DRM_IOWR(DRM_COMMAND_BASE + DRM_=
ETNAVIV_CLOCK_HISTORY, struct drm_etnaviv_clock_history)
> =20
>  #if defined(__cplusplus)
>  }
