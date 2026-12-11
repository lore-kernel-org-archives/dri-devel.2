Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0642B606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdzXwnFq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 763B410E19F;
	Fri, 11 Dec 2026 10:37:40 +0000 (UTC)
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 869F110E19F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:37:34 +0000 (UTC)
Received: by mail-dl1-f48.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so1677374c88.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:37:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985454; cv=none;
 d=google.com; s=arc-20260327;
 b=lqBK6al0Dlx53lst+dw/0dJ0fLYshAj8i2Rt2y76reg5N/Y+4ixpzXZlr2ejbUN8RE
 C7tCM9CwIOcNMDsdmmGwgV4ko0+/xdBnBT+5CYWawI1/S4FGyYb3A9fjXYrCWITz0+AD
 4ZZ2MfFL72THWaAhoh3ec8j+Wi655uQmLt7tXOYMl3WQjh9t/CddqKarCciNuvr7kr/W
 P0wPB51elq6eSgl+f+JK9NxG3g5TUOl50Ss3Vfz0R2dy4skCkChhgr30mfiBoMwWS3ms
 /ALPf3OvvKhaVuKDctaHQoCFLun4qmTWNIiYQDqhvcQKJCvqtmIjDOeLhJZWlZVZN1fX
 LfBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
 fh=ChlptS+coNUt3PkRJi4/HwexZAnVMauPTvlzy5xvE/I=;
 b=RVbDB9j0OZDBwC528T3D1l4RNvEJPiRqS2QF6pyv8cUR+mZ7d7xe3++6vKz0Q9bbhb
 CmdU3tb1ECwmmILnO0cc+XtLo7mDuFMs2eyR/HQxbZj/gvfJHISfDxjWJCFZjpz3zFXM
 /OREbmYHBLFjRs7hWEo7Q7ww+u8aPCxtoKuLykroz/HOa9MR6S5rBXHQMMx+T4kYufNm
 s7pi4YpQSE+MeiNcbpEyws9rtwP8qnoLsc4VTNqLlJFaV94CSLsWcbDIDkTUVSzlFm5L
 oQG5gSWzikoYB0T+/Lz1Rs6MKMyOoK7T0lnjGjwlEZ5Tr0Xozpag2Uqf6M6I3IZIlatA
 aUmA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796985454; x=1797590254; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
 b=rdzXwnFqmOz5FbyrfjdjSDwSlDhrapl4ypgB5wv8sLcXTs699pscVYEgnBD55EEdOt
 wnggyFVvSAFElubhrO8J2VhsbZPer53jf9MAvMOQYHM/+8euChAzAaEr+oM1i57UZIrl
 zkTN7P0ZRTkCOvzmeGxfM+iZVOHQHfI89AZSs2zvIvUUGyjsTK7SQ9mTBAwBcZXgFXmf
 /T+A1Zzo9XNULK6S0W6W57tNOGubbbQfW604jY7PtvP9dqGdwprXpjRVMwzonI7yoOs4
 WKhr3yIdBbIqyeIUN58R4eypDqLD9uETrOzQYqxgGWNAA7k8TtJULWN1FbR04sSO9B7v
 TjwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796985454; x=1797590254;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
 b=oY5I7hsmcFNK1p3v7gvQgNk0ZowkwtRK1AQ6bgcVYOKIw9OPpCUgjGdllM/6+PIYF5
 hRvRjM9NjP9P/Q0RufOxwteJ5lY5JWvMVwrzaNo809m8tvg/PxQJvNyU3AES6lHiX73W
 du/WKx1WyiKKkWVpz5Kf89TwYevzfhPwPMmoXJJ0ccG6oRkyOgjZM+2fakO6Yrj/IKg/
 PSr+ZzSN9DX0cZDODoHzgvvTNVAfK39Vqg38RLRO1ucwJnPDCvTol5rCvqm8Q1hwIZTU
 ycT1ApKjEyDCU5cYQHIpSRjL/jp5jN4/DLSGT33oWdE7PDUqQdYtdHCIR2X2YtWl8pSg
 FwHw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhdwX1FvTLUe38pak32N0u3riBwDktcRlWgItgEn9AR7l+ffvcui29Zu5YtBTJGXJyvNbynDX5+Dg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9KoOVVGfbZSK7iKb2iCAcfZhgRfsTOlVgt1qBY9FNRQCfdBBb
 K9u3oFILbOfLwcnSkfFvbuDYg/2COWVp/GWMOSgqi/KHQ09GMK2vLh6yGw7egPHimMzHJd7o4fs
 3g14yOoagtFnj+HANgKZ8NJT/YQOgsG0=
X-Gm-Gg: AZFdTZeGyy3RdCA4tz7w9j6bmd/b/SmGzzIDjMsYuBgfihxyc1WkFwEZEUlj6l7IvMU
 8LIkAFwjtCFCgxKtSDOJ9mLXoIQXywZkgDyaXC4jIv6pI9Cb7+aF/5YiY6RazUyU8fs/hnWh6VF
 ADgASBVNpNWEskQj3cPgb2wp3txPSndSAyxalHmBpDWPV51d/damqac+nINgRc5TScpsiTB0F5T
 1ZU31LogD8/87H+VgeXV4Mn3h9LGxagy3TcWd4edeVztH4XLg6o1GyQOWIpGA25krlvhyiyjprY
 IAupIpUg7Nf1yvhzJP3SJQjuKbiqt0vlyXKh1eMUyxoVak+MXF9Tn0jSW0ECQ///AO4IN45fcDi
 WN7xHZBuMSuXovSjSkFRGr4ZIDHeyuvzm7MbUy9VzQNuA0aWrcBhlIEvIuGA4cvaB50Ln6A==
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id
 5a478bee46e88-389e34ca79bmr2381779eec.2.1796985453567; Fri, 11 Dec 2026
 02:37:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-1-445fc6eacddf@igalia.com>
 <33cecbe10f52b5af38e2cf965b75e65ce51b69fb.camel@pengutronix.de>
In-Reply-To: <33cecbe10f52b5af38e2cf965b75e65ce51b69fb.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 11:37:21 +0100
X-Gm-Features: Aa3M54qzKZyjjxvqcXP4iC4pIPDYG2HAEDzTK-EGV1pdWlBInSLmbN7zQOUQt6E
Message-ID: <CAH9NwWdEHARViba8R=E6d-Q9qYiB4uRccciW7Nh91N5_UD1s5g@mail.gmail.com>
Subject: Re: [PATCH 1/7] drm/etnaviv: Don't set up a GPU on resume that is not
 initialized
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 kernel-dev@igalia.com, 
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>,
 stable@vger.kernel.org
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

Hi Lucas,

Thanks for taking the time to review this series!

>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > etnaviv_gpu_init(..) can fail, for example for a VG core with FE2.0,
> > which is ignored on purpose. The device stays bound and is runtime
> > suspended and resumed later.
> >
> > etnaviv_gpu_rpm_suspend(..) sets the state to identified without
> > looking at the old state. So the next resume programs the clock and
> > runs etnaviv_gpu_hw_init(..) on a GPU that is not initialized. An
> > unbound GPU keeps the identified state as well, so the next bind sets
> > it up before it is reset.
> >
> > Go back to the unknown state when etnaviv_gpu_init(..) fails and in
> > etnaviv_gpu_unbind(..), and keep it in etnaviv_gpu_rpm_suspend(..).
> >
> > Seen on an i.MX6Q with its ignored GC355, and with its GC320 on every
> > bind after the first.
> >
> > Fixes: 647d817d8071 ("drm/etnaviv: better track GPU state")
> > Cc: stable@vger.kernel.org # 6.6+
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> > ---
> >  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > index 6a4aab75ebba..2a15ae6135f5 100644
> > --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > @@ -951,6 +951,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >       return 0;
> >
> >  fail:
> > +     /* the GPU is not used, a resume must not set it up */
>
> I don't really like the resume part of the comment. That's the issue
> you are fixing here, but the GPU state is supposed to be a global
> thing. Maybe just say the driver should treat the GPU as in unknown
> state if the init failed?
>

Agreed, I will change it in v2.

> > +     gpu->state = ETNA_GPU_STATE_UNKNOWN;
> >       pm_runtime_mark_last_busy(gpu->dev);
> >  pm_put:
> >       pm_runtime_put_autosuspend(gpu->dev);
> > @@ -1874,6 +1876,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
> >               etnaviv_gpu_clk_disable(gpu);
> >       }
> >
> > +     /* the GPU is not initialized any more, a resume must not set it up */
> > +     gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +
> >       if (gpu->mmu_context)
> >               etnaviv_iommu_context_put(gpu->mmu_context);
> >
> > @@ -2019,7 +2024,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
> >
> >       etnaviv_gpu_hw_suspend(gpu);
> >
> > -     gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > +     if (gpu->state != ETNA_GPU_STATE_UNKNOWN)
>
> The GPU states are ordered, so I think it would be clearer to write
> this as
>

Yes, that reads better. Will do.

> if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
> > +             gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> >
> IMHO this better tells that the suspend drops the GPU down into
> identified state, when it was in a higher operation state before.
>


-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
