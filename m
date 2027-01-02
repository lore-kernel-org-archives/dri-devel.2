Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F9B606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnpyehAO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB12E10E57A;
	Sat,  2 Jan 2027 11:54:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E34810E57A
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 11:54:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D62654059A;
 Sat,  2 Jan 2027 11:54:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44231F000C4;
 Sat,  2 Jan 2027 11:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798890881;
 bh=DnLeT5INL/jGUHmkLNaMdBipuM6+tKrvdpfTETnmlWw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SnpyehAO1B08k63YgUEhaTQcpwzrmtrdW+m2gp98plOpL4KzS/qtajZN0JGQJHKZB
 nM8GXhAyQRzd970dfTb38osazW3mZrqfvY3xwJ4H4I1yRjNuM6smj0q/UL5ZEZRcVQ
 MJgoJGKxtLL+ZtY4AakoAKWolmWS5M8u6/un83lSj4d8EAo4Ex0bn25INaHa7Sn9Tz
 satb1SVABqtxt1Fu3quX/SH4xEfXKn+K/G57CkZUXAuS7APE2IjEineay4GKPnujlE
 12Sckm/tPdE4i5jqygmkq1S61OsaCI2mRvnaBTFa+7GBWwIYqayAFZmCjv5fgxIKgd
 pFjoglbeGrd0Q==
Message-ID: <sashiko-outbox-295381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] accel/ivpu: expose per-client drm-engine-compute
 usage in fdinfo
To: "Evgenii Smirnov" <for.e.smirnov@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270102-rfc-ivpu-fdinfo-engine-npu-v1-1-a979da06c0c8@gmail.com>
References: <20270102-rfc-ivpu-fdinfo-engine-npu-v1-1-a979da06c0c8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 11:54:41 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/ivpu: missing fdinfo documentation for drm-engine-compute
--

commit 031a7502646402979360182194349d2451cc396e
Author: Evgenii Smirnov <for.e.smirnov@gmail.com>

accel/ivpu: expose per-client drm-engine-compute usage in fdinfo

This commit adds per-client busy-time tracking to ivpu_file_priv and emits
drm-engine-compute in ivpu_show_fdinfo() alongside the existing memory
statistics.

> diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
> index 2c761a6aa6cad..a1034079394d9 100644
> --- a/drivers/accel/ivpu/ivpu_drv.c
> +++ b/drivers/accel/ivpu/ivpu_drv.c

[ ... ]

> @@ -633,6 +634,25 @@ static int ivpu_gem_prime_handle_to_fd(struct drm_de=
vice *dev, struct drm_file *
>  	return drm_gem_prime_handle_to_fd(dev, file_priv, handle, flags, prime_=
fd);
>  }
> =20
> +#ifdef CONFIG_PROC_FS
> +static void ivpu_show_fdinfo(struct drm_printer *p, struct drm_file *fil=
e)
> +{
> +	struct ivpu_file_priv *file_priv =3D file->driver_priv;
> +	ktime_t busy_time;
> +
> +	drm_show_memory_stats(p, file);
> +
> +	spin_lock(&file_priv->busy_lock);
> +	busy_time =3D file_priv->busy_time;
> +	if (file_priv->active_jobs)
> +		busy_time =3D ktime_add(busy_time, ktime_sub(ktime_get(), file_priv->b=
usy_start_ts));
> +	spin_unlock(&file_priv->busy_lock);
> +
> +	drm_printf(p, "drm-engine-compute:\t%llu ns\n",
> +		   (u64)max_t(s64, 0, ktime_to_ns(busy_time)));
> +}
> +#endif

[Severity: Low]
Should this patch also add driver-specific fdinfo documentation for the
new drm-engine-compute key?

Documentation/gpu/drm-usage-stats.rst specifies that each
drm-engine-<keystr> engine name should be documented in driver-specific
documentation and linked from its "Driver specific implementations" list
(as done for accel/amdxdna via amdxdna-usage-stats).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-rfc-ivpu-f=
dinfo-engine-npu-v1-1-a979da06c0c8@gmail.com?part=3D1
