Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19729606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oblQubg2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8181710E90E;
	Fri, 11 Dec 2026 11:47:24 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87CB710E90E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:47:18 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38747f42472so1199325eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:47:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989638; cv=none;
 d=google.com; s=arc-20260327;
 b=s++XINuK8/ckCVFov9Km3iYcp9JgjGK/KNPCrMyCAgeI7fopY/TpEhXUa7V2+/eTMr
 PW/je9N63aEWO2nDqtKwgtLjac1Z7yWCkzvRlWdGo5YbcehZjyzz+OyT7jXMC7RKnyQn
 8zpQQWFd+Ux8fKPpHzLSTJEwM9+Tnoi8I8c7UPS2CLhME2624v27BkBQ03K9g2Z2bTS3
 ehkitdP5/4WUqCIoCdu54bHx7A9KzmdiZxtFZYnnhS7wpkZR9OdQ8N152RUczh1thVzs
 aXwsrwRs7JyNptxOV4Bz1AE+XZ+LsdH6zINrdxrGi4a5skNcoLDbIJCGjb/lQeTMkG6U
 H3bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=m+pXP+etNr6OY6UJIWwZXESHJE6sk1VYwnPwxeamr38=;
 fh=dvD24+pnY8JsSamZHTsDRIR/fLpcdLCu5ViWWxgyESs=;
 b=dYjD+I2Dab3p7YPSp6CaNSij/K9UfA4fCaPgmKMn+7mIwOAh6CxVvJxWCD5ljKjTT+
 xtPov6p48Q+AIqSLLcd8S/jiYiPtosCS7loe4dJkP7Idu67sPwFphvQSxyD+KQ2S6DzL
 0tpMwOg2e8PWDO8YT12LFYP8l/JuS3IgH/egTE8J8C8HriNYkbUS1fxGJUZ+BEJXRudJ
 j2bKxXN8NLH5QyR0QJZPiK3xF3oJ8tuzjIsv6r/YFiUeJ9pgun71q3odZirnRlgRRDdP
 3LlK4/otg89bO7A+z2sbJwK/96wvcv8pHbB0T1yENe+D7PyIAEL9syQr9mdEnkeuq2sD
 YCoA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796989638; x=1797594438; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=m+pXP+etNr6OY6UJIWwZXESHJE6sk1VYwnPwxeamr38=;
 b=oblQubg2yYUyYpfQhMpUY5WbEKKupzRod0oBkU5gaVg9soY9oDOlEHchD+i2X7jxs/
 b6NFm+AL5/4GflZ+O9oQAu4JASiczN5mwKbf1gvGszWH+To250ltMg2zgRB/Fy7hwGME
 wO71iN3d+6eKDpeXarnrdbg4rxdSWLTnsG95BkU8RnM1EHENnIUnMMBN2AXQ4GU9DLwr
 fZgks8uMvLYY/vN4fw8ISRgwQXLg+7RDXg+JHNfh1WpecWNqwQ7vzWY6DFwZ+mADzw4j
 Y9DChLqWg8xwYd5AV6jToG0uzzktK9PmzPPfc4MY7waEGpp1vSdMrPZqV+D7+wn04puq
 rfJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796989638; x=1797594438;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=m+pXP+etNr6OY6UJIWwZXESHJE6sk1VYwnPwxeamr38=;
 b=wVBhgDdD6pXtMzsCXuRP9MTeqf2exiWtFVYmRbNXVWBAHmX4n//8u29TZBAdFI5nJC
 Yn+sSeRAeTMAAe1gXYUfnbN6amXQwxalWusXs8kqyp8s7KsynKqxhMfheRM23QYpGGgx
 ziWpvqJ9bdPzER/lbqEGyUEUxa4PkXGoa2qM05wwT1K3Tx5QlpMz+kYteONuGsfIHkts
 viRTzPLuGMKKvZak/xtGrUNam42CT5aHgqRXljxkQFZFQAJaw5wGk/3LtAhPT7zvjYSO
 jV+aG5uDoj1IUCYlYYPs1vgIvTSXJGh4tPzxEhFNuxzCwa+qJB07V4mHAKbNb2M1Z5fR
 BIqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFIoFUa+VAq4ReOTrmEOHqVdNOw4fghkmUrptIdVSr345dz5PK8VL2xMe1F82pK7E3TSyRhGgpKQF4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHFFme2QbpdG9y9CanuGuMzhW0VbExNolcZ4M9Jk7BwBmsuBbGz
 PtMe/fjsnwHKUo3RTDN1KOqOPFnq2D0vts0URjgPt+Iz6Yj2y6cTO0eY81KL6fq0rAQAPQt4P1u
 uDA6ZhwcnAUnAuYGUhjpdceV2DrT+GW8=
X-Gm-Gg: AZFdTZcRuy7GYx2NNyzs6p5TyDoDMslWlG44zrvfsuZ9s42eVlMrUlBUsB5GGKIfphE
 7p8agzPrn5QYIef6IbDIy0jKXL+UFB137ZTabE9zHwHTl1jpcoNvgMGmim6VVyCD8FR0WnE6PFE
 YZLcWseMDIyBWaec8V8+9rt178GAmjCPtFJgFOx/1oznebonNW+jL1j6JwEmFPWPhAqBZrPLRTF
 tVcZ87M/j9OaO1FxfiAVLsecr+mRWJAgBfXNINgJR5lHKmRWD0Lx/avzqk0kGVMKuoAibe6tT+A
 y5rviFGHibdSczJKE4j+2DeFYCY14zU9AtRnzFvgF6wE+RRnBJkooKNkmRePsXFiEu9p5/5i3um
 mq70urHe9uyXmCoTSvYOID6eWSnN01JEDdkbTnTdb6U2/B5Y8sQHSMx5zxQuBiBzhsWQxJBh9t7
 ZesByURpjLqvn0gnQ=
X-Received: by 2002:a05:7300:b505:b0:367:185e:867a with SMTP id
 5a478bee46e88-389e36af60cmr2674092eec.38.1796989637608; Fri, 11 Dec 2026
 03:47:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-5-445fc6eacddf@igalia.com>
 <0efd463c05e57955f8e5790563c155dfdd247f74.camel@pengutronix.de>
In-Reply-To: <0efd463c05e57955f8e5790563c155dfdd247f74.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 12:47:05 +0100
X-Gm-Features: Aa3M54oYP6YUsHjw9mWJltEDZU1L5A_3ubDSd13mlisw6xg2wX9nqg_v4dauy24
Message-ID: <CAH9NwWdLDeP5PF3k=8M956=tJ0AWASmvuqhHR5fp5vmjTH8RTA@mail.gmail.com>
Subject: Re: [PATCH 5/7] drm/etnaviv: Change the GPU clock between jobs
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 kernel-dev@igalia.com, 
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>, 
 stable+noautosel@kernel.org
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Fr., 11. Dez. 2026 um 10:51 Uhr schrieb Lucas Stach <l.stach@pengutronix.de>:
>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > Thermal throttling changes the core clock while a job is running. This
> > can hang the GPU. On a GC7000 rev 6009 I toggled the cooling state
> > every 200 ms during glmark2 runs and got 25 hang recoveries in 24 runs.
> > With this change I got none in 34 runs.
> >
> > Hold back new jobs in etnaviv_gpu_submit(..) and wait for the queued
> > ones before changing the clock. A hang recovery counts the dropped
> > jobs as completed, so it ends the wait too. If the GPU suspends while
> > we wait, the resume applies the new scale.
> >
> > The wait gives up after one job timeout. Then the clock changes while
> > a job is running, as it did before. The timeout is needed because a
> > hang recovery stops the scheduler, which waits for the run_job work,
> > and this work can be the job held back in etnaviv_gpu_submit(..).
> >
> > drm_sched_wqueue_stop(..) is no alternative. The hang recovery uses
> > the same pause_submit flag and resubmits jobs without looking at it.
> >
> > A cooling request now blocks until the GPU is drained, up to one job
> > timeout, and with it the thermal zone if a governor made the request.
> > The held back submit blocks the scheduler workqueue, which also cleans
> > up finished jobs. So the IRQ handler wakes the waiting clock change
> > itself.
> >
> Why can't this whole thing reuse the event/etnaviv_sync_point machinery
> used by the perfmon samplers, where we already have a clean way to stop
> the GPU between jobs, do some things and then restart processing?
>

Good point, I did not think of it. Will try that out for v2.

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
