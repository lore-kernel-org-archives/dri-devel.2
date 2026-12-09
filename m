Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD84606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iis3alqQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDF28112666;
	Wed,  9 Dec 2026 20:26:21 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE948112666
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 20:26:15 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-55d2b4a99d4so12878711cf.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 12:26:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847975; cv=none;
 d=google.com; s=arc-20260327;
 b=s0NUVQ68nnpQeSZNum/9ANka/H+C6YH/Ja11+KRqOYq9/y892bQVFpbEJjn7TwFh/6
 RDoryLxEaRXVYVMhG0dPyP/VGqEdyye0gXPppYnVwKyz19S5GbElUu+HrvvbPXB69DQa
 v57qtQrvb3EfiawtWa15png3T89y6sAPPY8r5FnhmU5kOVJyLhe4KzPawl+EyZbp2sLG
 6dOKu1+LUSa7G6GTwWbnArwWk9Pp4gto6qlGNdDrYYjbdYJz/COpHnq0PA+TQ4jpKTvP
 1Z7T/FL0f9BKo9ZbzyDMI7Ngj+t7unnLJh5O/aakC8bSwo+GVETDizsAHU/UUt6VGV7r
 XIQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=mMF1haTDLcK9o3rv7Mqdc//sLCuuV3o8GhaQxWCbGro=;
 fh=YcNiVbKEYbViFN6UlUtibbVfrlqr3Lj4MKsc9CSiyJU=;
 b=s8psamMXCzUZXq5R0zUVja/DOOtZuq1M/aEVeO8/nua75V13g0Qc3n4hCC7Wr2lkmE
 8sctXhXOaHZzW2EmMcr6IoaCoTJYmIhrsWrr0w77N4swtDniiQKWuvYO8UWXgSx2Rhs5
 5fEge6Bo2n6hqOuuNg8+lmVZ2DmZIsCO/+VTwOwexStNYbSwEIFy0fvPLiugMZzpPvhl
 v/6QkRAQqZZGUUiI8GTlGKBPUsCFleOuroI1HBIdc6dc7T9Ogoh3VUiiSuzbgogqXyzp
 kNBNPl5/FjVHFli8UTW1uSq9JnKG4JugTDg71QduCHNt8vwbXSbz6IB5UP+WxfsuTYur
 dY9g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796847975; x=1797452775; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mMF1haTDLcK9o3rv7Mqdc//sLCuuV3o8GhaQxWCbGro=;
 b=iis3alqQQ4fElePX4wYlhRIrSPVBOuQztVx4IsPYHNB1r7y6qHqPvJPQDJCAfVKbdQ
 HEkXZBQMM8ltxEOo1cE11cK68qdc0nKfjXM5qNqcX1S7cmzTFZTEYphu+n6W8RI80sv5
 wWTvXmgUUkCaeKCJDF9B0GDi8EgFDqG6QHJr7zV6MfPmbl3UX/gpuJhfwniDbflJNUfR
 61craYaMg0TkWm8EEYDQG/WLt/pPho4fSFFRq/7jntvRv5U9QBdNyKv3XtT5oNwzHhV4
 fXeh3f7HJEERMumJ6MQz072QkjGiP7SoPB83kw5grO/N8PIsbW5RZYoJhlY5b0uQlkLK
 yZlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847975; x=1797452775;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mMF1haTDLcK9o3rv7Mqdc//sLCuuV3o8GhaQxWCbGro=;
 b=tkmfX98lh+gsRlSGhDzilhPZ/vrKCtKB+DuACrmhp1vC05etqFThG6HOfrWNfaqrbY
 MtmMp938sAbbBxRU0v1XoGkWILiaSpYP/m/u5G8gBdVSqpckOHDINhiRL3Xh/pp6RCFd
 p8UrhSfSYNk5nbGfaHlR9M9woqXqYoIqu8ZkwL+5vy9yR75WfxxPfnq/oj5gre0qa2Ey
 mya6vlD6Mtzqnw8TA17SVnpyHWzTEllHqhAKhA7sOBpdaPC4LXoJlPUo3ae2rZORIho1
 v4u7q6R7srkGdwiZ076rsN46NJwtxlyr08/jia4gbHNNm2t6ESoK8I5vhvRQ51u0qefw
 4ORg==
X-Gm-Message-State: APuU4Z/ZrUKSFvMPzO+H/VJ+S3oGD4mQBpHPDaW8Cc+QBdZ7YelhWIdx
 2vvbgtWVDdKzW5BiD1OAjHjyQaz+fARxU7GIXy2PdXUl88+LEH3VWiLBNNjPoOpLwIGiiFj3xtP
 gQY2jv+eFgXcYVGDCQN+ifddJw9mnGYM=
X-Gm-Gg: AZFdTZcj6MeYufAAjm4YPHi4TYGIcw7nvviWj6vYhx4B4kPAwdt83hXzkdL/WK6xWJw
 8f68+ATtydTWqDxdSFrDx1SCaBtVVifBrK1dCf2Z+47xOk+jx9U3t1VfMuky/nl8sj5RIL3Te0D
 nmfQ8khuKoC9cYfN8S1wWe4H3bIaIgAb5dbZzhmQNosHp2+6BmoE/igVzd5cvdnVIZgVSzBNde7
 wlOYs5TvERQ28AkOE2n2cpzoPZXXioU2eroNYRY/9KcM21wgmw7BHNHJGceNU9FqDbZgdr5iFmR
 gtr2SoRxBL9mdE3YGeGF4E7Itnj//EGqJZw2afLTx940gOW40QotzDt2Vqgm/9V8/Ci6swpbEsq
 tDR3dlWVHTlpvXo1Lfuh90NYp3zSIxfKLqgYCy1k1hYVjmpGWxUCTb6EjuSVDCiXN4Fs5MA==
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id
 d75a77b69052e-55e7d8ca179mr57338691cf.3.1796847974646; Wed, 09 Dec 2026
 12:26:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
 <20261203143607.7351-2-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203143607.7351-2-tvrtko.ursulin@igalia.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Wed, 9 Dec 2026 21:26:00 +0100
X-Gm-Features: Aa3M54pk3_hzuzx8nmojtJ_S16L5qsOMj7a-pLzEJrE63gCHu1ocu_WRsOZpOIY
Message-ID: <CAH9NwWc-PxsJJbuYU-u5CQDw7xzpQymG=+W2CE8pJbP1_RNiqA@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/etnaviv: Check drm_sched_entity_init() return
 value
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com, 
 Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 etnaviv@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Check drm_sched_entity_init() return value since ever since commit
> fd177135f0e6 ("drm/sched: Account entity GPU time")
> drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
> the input parameters.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")

Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

> Cc: Lucas Stach <l.stach@pengutronix.de>
> Cc: Russell King <linux+etnaviv@armlinux.org.uk>
> Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
> Cc: etnaviv@lists.freedesktop.org
> Cc: <stable@vger.kernel.org> # v7.2+
> ---
> Compile tested only.
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_drv.c | 22 +++++++++++++++-------
>  1 file changed, 15 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> index 7bd7aef723c3..53003c31d7f9 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> @@ -83,21 +83,29 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
>         }
>
>         for (i = 0; i < ETNA_MAX_PIPES; i++) {
> -               struct etnaviv_gpu *gpu = priv->gpu[i];
>                 struct drm_gpu_scheduler *sched;
>
> -               if (gpu) {
> -                       sched = &gpu->sched;
> -                       drm_sched_entity_init(&ctx->sched_entity[i],
> -                                             DRM_SCHED_PRIORITY_NORMAL, &sched,
> -                                             1, NULL);
> -               }
> +               if (!priv->gpu[i])
> +                       continue;
> +
> +               sched = &priv->gpu[i]->sched;
> +               ret = drm_sched_entity_init(&ctx->sched_entity[i],
> +                                           DRM_SCHED_PRIORITY_NORMAL,
> +                                           &sched, 1, NULL);
> +               if (ret)
> +                       goto out_entity;
>         }
>
>         file->driver_priv = ctx;
>
>         return 0;
>
> +out_entity:
> +       while (i--) {
> +               if (priv->gpu[i])
> +                       drm_sched_entity_destroy(&ctx->sched_entity[i]);
> +       }
> +       etnaviv_iommu_context_put(ctx->mmu);
>  out_id:
>         xa_erase(&priv->active_contexts, ctx->id);
>  out_free:
> --
> 2.56.0
>


-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
