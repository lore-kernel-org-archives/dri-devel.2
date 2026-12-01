Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45495606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=rKvC+gIt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A61C610E17D;
	Tue,  1 Dec 2026 08:20:19 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D69410E17D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=MIME-Version:Content-Transfer-Encoding:Content-Type:Date:Cc:To:
 From:Subject:Message-ID:From:Reply-To;
 bh=txElUkJU3IPPR4UmoPC1HGprcTa0GrV5MkD2IuMepg0=; t=1796113213; x=2111473213; 
 b=rKvC+gItE4kWXbDkmBT6uynSszJVNlLvLbQOUTXmOgJyWNESoAjOyIWZL8hR1pOO7oMU47hggr/
 YK3Ahk6s2VsyXVZsUNbfPYWmz4grL+9h+Wde3VrTrZtCY/cWpTqzBFylKbXamoCeG9F4NvCpKxSWG
 vHzxXucl5/i0cpIy1toW/dj8vsvZRdOXvyZZ3x9p4EpcIfNZwmDNtzmpQSv0S+bskla04GzlOAaBH
 O8gxtsCDRATpbBBpnJC1ihWHzj9fQcwzHp9+1IqYxWvlmHZeKF3bPQhHva04t3w8golLIj6Jx1X9w
 xlFYfMJhC+oGuGAYNg7D9aIvW2r4Ovwct1fw==;
Received: from [137.101.48.64] (helo=[192.168.0.17])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xYJ5v-00000000XTY-1sJ1; Tue, 01 Dec 2026 09:20:11 +0100
Message-ID: <db7b4d4b46f59eb1a95c10d72f344fcd936eb112.camel@igalia.com>
Subject: Re: [PATCH] drm/vc4: Use delayed_work for the BO cache timeout
From: Iago Toral <itoral@igalia.com>
To: =?ISO-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>, Dave Stevenson
 <dave.stevenson@raspberrypi.com>, Raspberry Pi Kernel Maintenance
 <kernel-list@raspberrypi.com>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com
Date: Tue, 01 Dec 2026 09:20:00 +0100
In-Reply-To: <20261130183424.185283-1-mcanal@igalia.com>
References: <20261130183424.185283-1-mcanal@igalia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks!

Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>

El lun, 30-11-2026 a las 15:25 -0300, Ma=C3=ADra Canal escribi=C3=B3:
> The BO cache pairs a timer with a work item whose only job is to
> schedule
> the work on expiry. The common kernel structure `delayed_work`
> provides
> this directly, so use it and drop the timer callback.
>=20
> No functional change.
>=20
> Signed-off-by: Ma=C3=ADra Canal <mcanal@igalia.com>
> ---
> =C2=A0drivers/gpu/drm/vc4/vc4_bo.c=C2=A0 | 24 +++++++-----------------
> =C2=A0drivers/gpu/drm/vc4/vc4_drv.h |=C2=A0 3 +--
> =C2=A02 files changed, 8 insertions(+), 19 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/vc4/vc4_bo.c
> b/drivers/gpu/drm/vc4/vc4_bo.c
> index da4b11b7ce9f..360518b46381 100644
> --- a/drivers/gpu/drm/vc4/vc4_bo.c
> +++ b/drivers/gpu/drm/vc4/vc4_bo.c
> @@ -526,9 +526,9 @@ static void vc4_bo_cache_free_old(struct
> drm_device *dev)
> =C2=A0		struct vc4_bo *bo =3D list_last_entry(&vc4-
> >bo_cache.time_list,
> =C2=A0						=C2=A0=C2=A0=C2=A0 struct vc4_bo,
> unref_head);
> =C2=A0		if (time_before(expire_time, bo->free_time)) {
> -			mod_timer(&vc4->bo_cache.time_timer,
> -				=C2=A0 round_jiffies_up(jiffies +
> -						=C2=A0=C2=A0
> msecs_to_jiffies(1000)));
> +			mod_delayed_work(system_percpu_wq,
> +					 &vc4->bo_cache.time_work,
> +				=09
> round_jiffies_up_relative(HZ));
> =C2=A0			return;
> =C2=A0		}
> =C2=A0
> @@ -608,8 +608,8 @@ static void vc4_free_object(struct drm_gem_object
> *gem_bo)
> =C2=A0
> =C2=A0static void vc4_bo_cache_time_work(struct work_struct *work)
> =C2=A0{
> -	struct vc4_dev *vc4 =3D
> -		container_of(work, struct vc4_dev,
> bo_cache.time_work);
> +	struct vc4_dev *vc4 =3D container_of(to_delayed_work(work),
> +					=C2=A0=C2=A0 struct vc4_dev,
> bo_cache.time_work);
> =C2=A0	struct drm_device *dev =3D &vc4->base;
> =C2=A0
> =C2=A0	mutex_lock(&vc4->bo_lock);
> @@ -677,13 +677,6 @@ void vc4_bo_dec_usecnt(struct vc4_bo *bo)
> =C2=A0	mutex_unlock(&bo->madv_lock);
> =C2=A0}
> =C2=A0
> -static void vc4_bo_cache_time_timer(struct timer_list *t)
> -{
> -	struct vc4_dev *vc4 =3D timer_container_of(vc4, t,
> bo_cache.time_timer);
> -
> -	schedule_work(&vc4->bo_cache.time_work);
> -}
> -
> =C2=A0static struct dma_buf *vc4_prime_export(struct drm_gem_object *obj,
> int flags)
> =C2=A0{
> =C2=A0	struct vc4_bo *bo =3D to_vc4_bo(obj);
> @@ -1037,9 +1030,7 @@ int vc4_bo_cache_init(struct drm_device *dev)
> =C2=A0	}
> =C2=A0
> =C2=A0	INIT_LIST_HEAD(&vc4->bo_cache.time_list);
> -
> -	INIT_WORK(&vc4->bo_cache.time_work, vc4_bo_cache_time_work);
> -	timer_setup(&vc4->bo_cache.time_timer,
> vc4_bo_cache_time_timer, 0);
> +	INIT_DELAYED_WORK(&vc4->bo_cache.time_work,
> vc4_bo_cache_time_work);
> =C2=A0
> =C2=A0	return drmm_add_action_or_reset(dev, vc4_bo_cache_destroy,
> NULL);
> =C2=A0}
> @@ -1049,8 +1040,7 @@ static void vc4_bo_cache_destroy(struct
> drm_device *dev, void *unused)
> =C2=A0	struct vc4_dev *vc4 =3D to_vc4_dev(dev);
> =C2=A0	int i;
> =C2=A0
> -	timer_shutdown_sync(&vc4->bo_cache.time_timer);
> -	cancel_work_sync(&vc4->bo_cache.time_work);
> +	disable_delayed_work_sync(&vc4->bo_cache.time_work);
> =C2=A0
> =C2=A0	vc4_bo_cache_purge(dev);
> =C2=A0	kvfree(vc4->bo_cache.size_list);
> diff --git a/drivers/gpu/drm/vc4/vc4_drv.h
> b/drivers/gpu/drm/vc4/vc4_drv.h
> index d428c10a7ae4..f122f2987853 100644
> --- a/drivers/gpu/drm/vc4/vc4_drv.h
> +++ b/drivers/gpu/drm/vc4/vc4_drv.h
> @@ -120,8 +120,7 @@ struct vc4_dev {
> =C2=A0		 * buffers.
> =C2=A0		 */
> =C2=A0		struct list_head time_list;
> -		struct work_struct time_work;
> -		struct timer_list time_timer;
> +		struct delayed_work time_work;
> =C2=A0	} bo_cache;
> =C2=A0
> =C2=A0	u32 num_labels;

