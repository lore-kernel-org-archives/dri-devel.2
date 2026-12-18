Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40E8606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oUtK0OYS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7759510E5DB;
	Sun, 20 Dec 2026 11:04:11 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F8B510EAE5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:57:42 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so12311825e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797587861; x=1798192661;
 darn=lists.freedesktop.org; 
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=od/4TNxcQuFmXUtH61L39MAHq0k8LtET1YiUmSnBzN8=;
 b=oUtK0OYShqJAdgoKDuESWLTzJPJ1H7OD+XP3+WMaGozCg9KMgmQfuvxmZ7ZoUisGAI
 1vzqMu3fSd5GnNqcm6mEEIxtem97BcDzHS6vJRsrsA2bMOOrlRDjvgRzsjCSDiaAWMuH
 j+KrseS5p+RTwN4Ctm+6qLLL5oLEBLqq5+Q78BtslHcTbE8wl0UO45AOeHjQQ3dJdd5A
 VCtjYUXJK6U2Gf5eEMzbSwmnzXYlirSIlLLRAfWjGyURGkt8AHB43kGGw6RRoBaBrhKj
 iZKAn/RyyghSy92fqZUx+R+C+QTXgzjkm3r5xbDvoGCF3Oy/6SPwyF5UAmcLncoWVntJ
 wFgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587861; x=1798192661;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=od/4TNxcQuFmXUtH61L39MAHq0k8LtET1YiUmSnBzN8=;
 b=T2yFxk7ZMm8BYIw8DXoY2UB2cGCM/ivv6yUyAzzAlygLKsvTZ5zKKoUtdsdgqbNSWD
 0eR0MneHbKi/sj0jsTTQ6t/AQDV3pkmil3pBOfzLRUdEz1X1UWDd9liKaWl1rBejArbw
 K/YvNfN+UXvey9C+Iho2rI/8eGqhkfU1DnPopGwW+NrMc1BumpIcMl/RBaxtppKNS9sf
 cC+hNvP860rYdG3h+VrdgNTTuQquLsSmU7a7G4OCkoKGB+kkAgXRFPBDnfGrjkgf5+wR
 De2y4oZ2EpbOHAsIMhWv3fukUgYd0ctgXSfqaSdtV1sn2F+fwgeJuRCIZdvb/16yZxax
 eA0w==
X-Gm-Message-State: AB4q+uFxzu1mV5ZVHZMsxgvIo5d33ovKKHj5XLxWKkBmH1ArZBz15pRJ
 Uo/DUzzQFvxb/KL5oH5T64c3Yoot6PjvLQGnmTM+1XAy8X6hHVetb7JZYCN83yuJMOA8DOmxaW9
 DP8O7x7xf
X-Gm-Gg: AZFdTZes/2e/WDsC8eltluF40zzyzXk004vKlVbaQhlcuTfMnncXNyKskvfGsjZunlI
 uvgjol5Q0YTi8RN6DZBM03MguAqKKWqWqN6B972rNlJHRQQPpWnJzQcJOMe5e32rXrbfZexEw6S
 Qk67OqdLpd8An8tVLYgdQtvSxs081aW8L4R/8BiquiG9V5w3y8qYSrinDb6rEErDiM5qY7P2ISm
 dOIQtgVbB5wDpcNfdIaXd44s/QUaKxGZR6c+ecDT2STyR9H1tyB9jVZ6ln2cx6mFzDRyjdygT8h
 NVSjLlWBx1t32WaCtrEOrocWjahfgflbeZz3ZzXe+GAvJFdP/bUiddxFO2v5JuzaVsduWXvFhgm
 7OCuHKOo0CL5xQ6LJDz+z3hxeNpCAR1JgXuL/si8zOzjC0bF1oVei/ZJj0l4gp2HR6dVVVwlwMP
 ySNuWdo496W1EMR5Y0IvSn93Y8LV6Nx9cJgGUyX+qmiTZBRsLCIc/Ljic/o2K44YQRNxnaRDQOe
 Tjax85ZAjuUnYE8plcd2WZNcgvORMM32fkcfpRiwGIRadS4f7IZx11pjVpS/I/GcRV4AVPgw9ar
 gymmow+2CeEfMQfmGFzxU86HAEjsnOv/S5f3qJEXQ5JGhQJWqG8ygBGDaSK+BZNEp5CmDesd7MQ
 ncl4RsQqH
X-Received: by 2002:a05:600c:1d07:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bd9e0dc30emr85246655e9.28.1797587860552; 
 Fri, 18 Dec 2026 01:57:40 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com.
 [80.187.74.49]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41d11dsm21599203f8f.44.2026.12.18.01.57.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:57:40 -0800 (PST)
Message-ID: <2eaeb2a0716b3b6ccfc6147501503c8105b3c6b2.camel@amutable.com>
Subject: Re: [PATCH] accel/ivpu: store the user id as a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Karol Wachowski
 <karol.wachowski@linux.intel.com>, Andrzej Kacprowski
 <andrzej.kacprowski@linux.intel.com>, Dawid Osuchowski
 <dawid.osuchowski@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 10:57:38 +0100
In-Reply-To: <20261215-b4-ivpu-kuid-v1-1-5171ee0e741b@bacik.io>
References: <20261215-b4-ivpu-kuid-v1-1-5171ee0e741b@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> ivpu_user_limits_get() stores the raw value of a kuid_t in a uid_t,
> and
> takes 0 for root.=C2=A0 If somebody makes kuid_t bigger, that cuts it off=
,
> and
> other users could get the limits of root.
>=20
> Use kuid_t and its helpers instead.=C2=A0 No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0drivers/accel/ivpu/ivpu_drv.c | 16 ++++++++--------
> =C2=A0drivers/accel/ivpu/ivpu_drv.h |=C2=A0 2 +-
> =C2=A0drivers/accel/ivpu/ivpu_job.c |=C2=A0 2 +-
> =C2=A03 files changed, 10 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/accel/ivpu/ivpu_drv.c
> b/drivers/accel/ivpu/ivpu_drv.c
> index 247ed6b2ff62a..f1bab656841a0 100644
> --- a/drivers/accel/ivpu/ivpu_drv.c
> +++ b/drivers/accel/ivpu/ivpu_drv.c
> @@ -109,7 +109,7 @@ static int ivpu_ip_gen_init(struct ivpu_device
> *vdev)
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> -static struct ivpu_user_limits *ivpu_user_limits_alloc(struct
> ivpu_device *vdev, uid_t uid)
> +static struct ivpu_user_limits *ivpu_user_limits_alloc(struct
> ivpu_device *vdev, kuid_t uid)
> =C2=A0{
> =C2=A0	struct ivpu_user_limits *limits;
> =C2=A0
> @@ -123,7 +123,7 @@ static struct ivpu_user_limits
> *ivpu_user_limits_alloc(struct ivpu_device *vdev,
> =C2=A0	limits->uid =3D uid;
> =C2=A0
> =C2=A0	/* Allow root user to allocate all contexts */
> -	if (uid =3D=3D 0) {
> +	if (uid_eq(uid, GLOBAL_ROOT_UID)) {
> =C2=A0		limits->max_ctx_count =3D
> ivpu_get_context_count(vdev);
> =C2=A0		limits->max_db_count =3D
> ivpu_get_doorbell_count(vdev);
> =C2=A0	} else {
> @@ -131,7 +131,7 @@ static struct ivpu_user_limits
> *ivpu_user_limits_alloc(struct ivpu_device *vdev,
> =C2=A0		limits->max_db_count =3D ivpu_get_doorbell_count(vdev)
> / 2;
> =C2=A0	}
> =C2=A0
> -	hash_add(vdev->user_limits, &limits->hash_node, uid);
> +	hash_add(vdev->user_limits, &limits->hash_node,
> __kuid_val(uid));
> =C2=A0
> =C2=A0	return limits;
> =C2=A0}
> @@ -139,15 +139,15 @@ static struct ivpu_user_limits
> *ivpu_user_limits_alloc(struct ivpu_device *vdev,
> =C2=A0static struct ivpu_user_limits *ivpu_user_limits_get(struct
> ivpu_device *vdev)
> =C2=A0{
> =C2=A0	struct ivpu_user_limits *limits;
> -	uid_t uid =3D current_uid().val;
> +	kuid_t uid =3D current_uid();
> =C2=A0
> =C2=A0	guard(mutex)(&vdev->user_limits_lock);
> =C2=A0
> -	hash_for_each_possible(vdev->user_limits, limits, hash_node,
> uid) {
> -		if (limits->uid =3D=3D uid) {
> +	hash_for_each_possible(vdev->user_limits, limits, hash_node,
> __kuid_val(uid)) {
> +		if (uid_eq(limits->uid, uid)) {
> =C2=A0			if (kref_read(&limits->ref) >=3D limits-
> >max_ctx_count) {
> -				ivpu_dbg(vdev, IOCTL, "User %u
> exceeded max ctx count %u\n", uid,
> -					 limits->max_ctx_count);
> +				ivpu_dbg(vdev, IOCTL, "User %u
> exceeded max ctx count %u\n",
> +					 from_kuid(&init_user_ns,
> uid), limits->max_ctx_count);
> =C2=A0				return ERR_PTR(-EMFILE);
> =C2=A0			}
> =C2=A0
> diff --git a/drivers/accel/ivpu/ivpu_drv.h
> b/drivers/accel/ivpu/ivpu_drv.h
> index a713f3645bfd1..d3b7f5ee6d51b 100644
> --- a/drivers/accel/ivpu/ivpu_drv.h
> +++ b/drivers/accel/ivpu/ivpu_drv.h
> @@ -131,7 +131,7 @@ struct ivpu_user_limits {
> =C2=A0	struct kref ref;
> =C2=A0	u32 max_ctx_count;
> =C2=A0	u32 max_db_count;
> -	u32 uid;
> +	kuid_t uid;
> =C2=A0	atomic_t db_count;
> =C2=A0};
> =C2=A0
> diff --git a/drivers/accel/ivpu/ivpu_job.c
> b/drivers/accel/ivpu/ivpu_job.c
> index 3d1ba1aa7eeae..033ad13124571 100644
> --- a/drivers/accel/ivpu/ivpu_job.c
> +++ b/drivers/accel/ivpu/ivpu_job.c
> @@ -219,7 +219,7 @@ static int ivpu_register_db(struct ivpu_file_priv
> *file_priv, struct ivpu_cmdq *
> =C2=A0
> =C2=A0	if (atomic_inc_return(&limits->db_count) > limits-
> >max_db_count) {
> =C2=A0		ivpu_dbg(vdev, IOCTL, "Maximum number of %u
> doorbells for uid %u reached\n",
> -			 limits->max_db_count, limits->uid);
> +			 limits->max_db_count,
> from_kuid(&init_user_ns, limits->uid));
> =C2=A0		ret =3D -EBUSY;
> =C2=A0		goto err_dec_db_count;
> =C2=A0	}
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ivpu-kuid-e67f2cf6b1d7
