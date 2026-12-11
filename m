Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC58F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZlLQCRu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32B421131BA;
	Fri, 11 Dec 2026 10:44:30 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68BBD1126CD
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:44:24 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-3874cf7625cso748417eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:44:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985864; cv=none;
 d=google.com; s=arc-20260327;
 b=MUHe4h3awyZ2AKR0hpPEjJaPbLsdiMCcT1nEE9vtywHXh5rcZX7lE4uxqZFLg03Lnv
 tN9UCx4FNrRYRpsNyMtW07dFMjrL/bWjS2ff4EzuIcnhNXAW3jeEOi6C4McMNvSK+08n
 KaJcjDfTuxPI/UDX67r9bd1rHqZLDsIgjKL0h6V3yZu/FNKguWnSTE8rPc3mZbGHcCRr
 AXSlYt1nIC0O1tCTI/f2iyII+3OwNkokRlnL/zaLCvfXulLjgPfcOUHd24aF1qmLy5yy
 MM0FTj/cPGjLkC4j6PR3TC76feeRHiA3AVIKj7mz527nE+olwhqeMKR2pzLpqFR6+SN/
 7qNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
 fh=+R/yCZ31CXdiOo7g59+7uXEVf0iadwzyGBBEGgPoAC8=;
 b=LTT3v0xKFkKMolDgNQ9bwWmtc+MwbwwDzF/uqVkKjQ+UUk31kmtvBQ15Vv93AwDuD+
 Tn22ZVGbc+WPW4EgPlDogpcXNNx0LbNvmOlDn5zJs8Jxf2grD6S2wxAiyTtnCmgyIWZE
 1giZHKDwr6SCSdMZwiAcTENQn75Xs8PkaqL3jjBu5pQUtafIHXOcYRm5tZhCEP7x+nYi
 zHEvM95LXoB1Mep2HZ4wJ5hw2nbjlz5wHkQGXxKJ32RvvxUpNbEZjR+dGlxysMeRSB3F
 Q9+0+kId/IeBofiZMHK7nng97wksv+Emtw0JzKj2HrnFTGLQnvSajy7q4UAUCIxeULYD
 4WfA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796985864; x=1797590664; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
 b=GZlLQCRuskub2TbxA/1WTeFqQDgu/NSmmLicKj4/GnoVdSqyji/lGWVay6Jop05jiQ
 5oHzheqWVbte/cL7jHe++4XZsY4ShPhg8o08+hxEkhpjWIf/mALv9IYKEJe0Meb8mGzc
 dvopRrcfWOKlEjd8fQ25+IsWxM8rtQ0cdpl5yB9SXSBNWd4Wi6WlJ7RqKr0stKZyR3O9
 VjOG8pw+0dbQ7RzHPjtTcri+qP/rWXGvtHp+Y6un9jE1005OEu9jPclQDhFWqolozLR/
 k++/AapZ0apNGmic4LBdT1Jak+iwDxUUx1XAaOl8zCPugOZrHV9H/bWlOiWBkKIK9rQx
 bZVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796985864; x=1797590664;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
 b=tEiU9PgKiqlIWvs8N98O3Mazvmhi8c7yrqESAKxQdg6io+mx9f04X5zLS72bT+fxFm
 yxjWgNPwdUXiILRw4zGFHzn05pm+gIPAS3uY4Wd4dM6FRwu9J3UJfQM+4bSus/Mt/vMX
 LOD+Qc3TkliNIweIfT9ON+93fN3Y0JuF+aUvzSUEbCjC6zCpliQnBQvQpsHlWwVxp9Jr
 bRWjaG8jxWbRhY0uh1jB2Kjf5p1aclTnFWNIu9CvqFyZdiMTDx6vkC4tBERf/Nephehd
 ltg1epMpVl/VEMyPHjhhxBZ0QcGi0eYnKwqugblQwJdNwtQAU2D6Ag1fwN9MuBmhoy9w
 OiZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGoRuwAD56visd45PRoHSQVSa71ro59SLg7dE2xO3AoMbQ6PC+VVwYRVFQpOZ0y/vry49Q5OJ03euw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpGdgqb1e5uluoTXw9aD6Rz0vIlVOjodVxyQYft9NT0kNqjhUC
 sJN9YOzrMfZdgojUgXMYrtVmtWp+pilscqx3NCMtG4XtHZ6icULexPoiT9ACKVgvBFgrKZTxQBA
 4NzSskaqttH+9y9oo7cZ0uXtWKf5JpQg=
X-Gm-Gg: AZFdTZcGuyOWZ2C6Ga7dFx390Z3z4284ACnEKcYMRF3oEUhCfElUK7xwZZbONDgB5yI
 07++uFaLIezFH48SOKNdMv5fniKoGZwPcMLor9s/uLAeUSGeU6dF9Yl5UDfJPUmDsCRVCoSsRd3
 Ts3Tvvn17gdibsBFuSxuHa1mxSaWyQLSsam+unpm2ZPT7eZkgigtSmAqDnwG4WHbWFUA9kS4r9V
 sBQI/OLsGprrPX1VbKhz44n9WCjSpZIzyd9Xcz3/NgHSH0FT/Hu+MIPQoJY5KZTeNW4ARxBn8jd
 PUTRA+yvnmeMg5mA3wtMOpnqrk7/MSrloRPNykMuNhGiBorgteGUXmjncAm1/Grc8u9fKk6uXdF
 IgSn3INoR/QkCsyk10Csdg1gMx3YzPrJxt7WCmtfn3UsPI8vr8BiTSxgWRFA1893I6eYN1Q==
X-Received: by 2002:a05:7300:4312:b0:386:c6e4:5732 with SMTP id
 5a478bee46e88-389e34ca652mr2237667eec.3.1796985863436; Fri, 11 Dec 2026
 02:44:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-4-445fc6eacddf@igalia.com>
 <7ab4bc55cf16d34f76c7a4c8757e9a76aa0124ec.camel@pengutronix.de>
In-Reply-To: <7ab4bc55cf16d34f76c7a4c8757e9a76aa0124ec.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 11:44:11 +0100
X-Gm-Features: Aa3M54pJ5SgGB63VQeSb1RBPLmRY3zQLhoS2bvbJ_nZroxIOQBXovhu7kcWyRGw
Message-ID: <CAH9NwWcJ=8HcK59L+gCq6RmKH3K=vTSrZuXoh4NdRiFBD=NU4A@mail.gmail.com>
Subject: Re: [PATCH 4/7] drm/etnaviv: Don't change the clock of a suspended GPU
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

>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > pm_runtime_suspended(..) only looks at the runtime PM status and takes
> > no reference. It returns false while a suspend or resume is in flight,
> > and nothing stops a suspend from starting right after the check. So the
> > cooling device can write the clock while the GPU turns its clocks off.
> >
> > Check gpu->state under gpu->lock instead. The state is RESET or higher
> > only after the runtime resume or the init reset has programmed the
> > clock. A GPU that is suspended or not reset yet only stores the new
> > scale, and the next resume or the init reset applies it.
> >
> > Take gpu->lock in every place that sets the state below RESET:
> > etnaviv_gpu_rpm_suspend(..), etnaviv_gpu_unbind(..) and the failure
> > path of etnaviv_gpu_init(..). etnaviv_gpu_init(..) also keeps
> > the lock from its state change until the init reset is done. Otherwise
> > a cooling request during the reset is not applied until the next
> > resume.
> >
> > Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
> > Cc: stable@vger.kernel.org # 6.6+
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> > ---
> >  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 14 ++++++++++++--
> >  1 file changed, 12 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > index 0a28e21feb8b..c819f5fc4418 100644
> > --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > @@ -886,9 +886,12 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >           (gpu->identity.minor_features10 & chipMinorFeatures10_SECURITY_AHB))
> >               gpu->sec_mode = ETNA_SEC_KERNEL;
> >
> > +     /* the cooling device may change the clock from here on */
>
> Again, this comment describes one specific issue that is fixed by this
> commit, but really the implications are much broader: The GPU state
> should only be manipulated under the GPU lock to avoid all places that
> check the GPU state to race against the state manipulation.
>

Agreed. I will drop the comment here and document the rule at the
state field instead.

> The code change is very much correct, but the comment make the
> implications seem a lot smaller than they really are.
>
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > -
> >       ret = etnaviv_hw_reset(gpu);
> > +     mutex_unlock(&gpu->lock);
> > +
> >       if (ret) {
> >               dev_err(gpu->dev, "GPU reset failed\n");
> >               goto fail;
> > @@ -952,7 +955,9 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >
> >  fail:
> >       /* the GPU is not used, a resume must not set it up */
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +     mutex_unlock(&gpu->lock);
>
> This doesn't do anything. A single value update is always atomic and
> can not race. If we really fear a race of something against the init
> path, which I do not see right now, the mutex scope must be much
> broader to cover the identify and reset stages of the init, as they
> mutate the GPU state.
>

The lock is not there to make the store atomic. The cooling path
checks gpu->state and writes the clock under gpu->lock. Taking the lock
for the store makes it wait for a cooling request that has already
passed the check. Without it, that request can still write
VIVS_HI_CLOCK_CONTROL after the state went down.

But you are right that the scope is too small. In v2 the lock will
cover the identify and reset stages in etnaviv_gpu_init(..), and
etnaviv_gpu_hw_suspend(..) in etnaviv_gpu_rpm_suspend(..).

> >       pm_runtime_mark_last_busy(gpu->dev);
> >  pm_put:
> >       pm_runtime_put_autosuspend(gpu->dev);
> > @@ -1792,7 +1797,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
> >       }
> >
> >       gpu->freq_scale = state;
> > -     if (!pm_runtime_suspended(gpu->dev))
> > +     /* a suspended or not yet reset GPU picks up freq_scale later */
> > +     if (gpu->state >= ETNA_GPU_STATE_RESET)
> >               etnaviv_gpu_update_clock(gpu);
> >       mutex_unlock(&gpu->lock);
> >
> > @@ -1888,7 +1894,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
> >       }
> >
> >       /* the GPU is not initialized any more, a resume must not set it up */
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +     mutex_unlock(&gpu->lock);
>
> Same, single value updates can not race with anything. On unbind there
> is a very real possibility that there are still things in flight which
> might check the GPU state, so the mutex scope should probably just
> cover the whole function.
>

Will do.

> >
> >       if (gpu->mmu_context)
> >               etnaviv_iommu_context_put(gpu->mmu_context);
> > @@ -2031,8 +2039,10 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
> >
> >       etnaviv_gpu_hw_suspend(gpu);
> >
> > +     mutex_lock(&gpu->lock);
> >       if (gpu->state != ETNA_GPU_STATE_UNKNOWN)
> >               gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > +     mutex_unlock(&gpu->lock);
> >
> >       return etnaviv_gpu_clk_disable(gpu);
> >  }



-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
