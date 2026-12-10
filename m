Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD82606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEegTRkt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8C5110E8B1;
	Thu, 10 Dec 2026 10:03:29 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0FF1112898
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:03:23 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-3874cf36e63so739033eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:03:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897003; cv=none;
 d=google.com; s=arc-20260327;
 b=M8PiANx/zatK4P3MXQdL1iWvOUa+uw9/izbaylncX92b2oW1qPpjhTAQjbT5aDHXqp
 Whju6rpl7HMmW9om8rgYQr6Hsoqx0swdkHl52xUXjbGsHQh1rib2XdADV1LXGzovTZ19
 vbxQ/qAyJBkHu+C1WftkKOtOQrc9DmCMllKyDV9QyJaNTW2+XiKgVeb6XLrs949988T7
 Vpeq4pTVduf+q78a9AFsQxBd9gbXd3uP1imXmfyh/VA0F/q7zyqXIrlSdAIQ82rImhLP
 wX0r4MuRFFLZx7V6NxxB57Ti9Fhqd1xgixn+tpXRalWlleuadu3hLacC6nawGJxEwYZo
 M/zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
 fh=KjpVsTYbJ+CaWO7Vah6nYL/TqvnBmPZyIO0/lVNOebk=;
 b=OGzNXVpTSrpjN03Lj0I9dPY4sPVypKM4u3kOuM1le+OnuZyYuBFCVHhS67miBMI1NI
 7e0z4lEsq247OO1hrl2REC4pN5u5VCS7EhTSyZGgrUQkO6RtCgsI+tR4fxdQeCKo6fQk
 4++tMmYs56AZwN7bzD8FADP3hPpkC1mrKHfDV9wUB6HuDCWhygyb8JWBSKjx/LROBG7e
 TyailIalvbYCe7nrpRaWuxL9LtQVHY7OAn9GCOaBJgnw0/TId9ZJn4GrsVzZq95+M/Is
 NgTaRrP3yxOFa1l6dEyXBpjrTrasPamO99XMhQ8iVmSQnWeGYlg9m35cWtuOGDM0fJij
 +NVA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796897003; x=1797501803; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
 b=HEegTRktSAG4dxjVA6e4L9cbLnwX2SDpmNPIVZuBSIg3AIFutyZAC6SNAGXrdEQlbK
 T3bnRt4DTbDrMV6QvjxYulaTNXlyi1scna14FPhZNkPLzfV5S30RwutKNUTAuOZ0RHeI
 6b/HHMYQWZo1SpLPfMf5dZ6p1fbyJ1AkHnp+ctR/qsdvYOegfeRA5Zkfyw3iMdP4sIKf
 PFCYosrvp3CazZIyYNNQ+FtK5m5hyU8AUBhlxMnLw/RY7WvWq7/b82twv5gw6JzUwtOS
 HQaNVef0fC4AtGPFYK/+oiLTTK7My+JtUk6fkqRhOXrPTJYXefgxmUU2TWme8mrr1TMv
 MvGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897003; x=1797501803;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
 b=cticdB09opK6fxHj04NRMFYCvalXZjcsOwoENlv1h8RtNTv7GqLHVd1tcEmwQq+jVq
 sAnkZSI4ZHR0axHCpcmde7d0eq+b3VgdoCz7q+hKj/cqAPXhZ2trl7ntuyeSWJyPKwSI
 9NAZ+UbA+pdMCcOcRvSd5XjIlh6zlA6aK149z0dXKUQypy/515YjxyPUDU5n/s+REx3+
 VBrwf3PV+RjD+WotDQy9soH7ScsFlo5Snls1PvPnU1u2kqUXuz8VB6WQQMKioP89gSS7
 q/hcWLMlA5bYz5GUWBxCtRyJsDD6xk6qEuP8Pd40kDKhjPAAVv4CAG+Fq3p8mGq4vqT7
 2x1g==
X-Forwarded-Encrypted: i=1;
 AL+hErGeQtPQVSoIWKRhJWTu6/cHqLHf2e0Rt7cx3GKsKOUGEZ2ag4cdYj2Uv8fgOohB0CnwC0fAOrIeqz0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFBOU3nqbEJUOs7zmFsqalfOVSPK7R8Ozmrf/8srzRgeH/3Pob3
 lktsAWjjhkZ6v/Q4xt1OQaBRCjE/Mag4gb8OmBDtk8fZ5ILj5gffmTnZ0jpmsn8kRZGXTCcGldR
 WcYIfJ550liG36osddGX0LjymNVHO2Mk=
X-Gm-Gg: AZFdTZfZuGjg9nruNfQauLWMUeFBFQXkywlZnCbKQbRtdAoL2ILcQIE1m6l/JPAQJ+i
 gffozVMdSs9fQ7BKrU4ed8vr8qBrBUYgLo5ZMlHXW6CI8LAALEhDQJVWw9YXfwvJresx2l5DIJw
 Sk8q+hxIEG2uFSzjbAYqZqFmz/Vg5wEYp6OKbPCxhpJtcEVNK2QTZg++6LdFb386E6qWK7NZukM
 AarK/6qWw3fUslodeinklAuEXXfsAPaYrw94vmWPjxQCBtqr0Z7vlu419DhzmM9pkzketHXdoof
 jwr+Sf79t9F1AFvpgJqmWXBqzGPDKw9YoSro9FOz4HSA6WI4RCWxODz34qHXimSW0vFDUx1SbbA
 lMnB4E+1TcBiqxzgZ4TmHmEx5KZOWPaxN4LCaHUtoVQKCw+J0AUmnU4Lho05wwHCOFsBz/Q==
X-Received: by 2002:a05:7300:b0a9:b0:389:abd8:9f87 with SMTP id
 5a478bee46e88-389bc3c65e2mr4807667eec.29.1796897002797; Thu, 10 Dec 2026
 02:03:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 11:03:11 +0100
X-Gm-Features: Aa3M54rwcIxZI78zv-bvc6bWh2EHDKmJjg_Tbs60OTbUDpCtNlhkJ65CF0GgyRI
Message-ID: <CAH9NwWdkEozfRH+eVHBFozebL0U6FcKN_vp72XQCQsEvv_UNSQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/etnaviv: Report GPU clock changes to userspace
To: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

>
> Userspace that converts GPU cycle counts to time, like Mesa, needs the
> core clock rate a job ran at. The thermal cooling device can change
> this rate at any time, and userspace has no way to learn about it.
>
> This series adds a CLOCK_HISTORY ioctl that returns the last clock
> rate changes of a GPU with their timestamps. Userspace compares them
> with the fence timestamp of a job and knows the rate the job ran at.
> A trace event reports the same changes.
>
> For this a job must run at a single rate. Today the cooling device
> changes the clock while a job is running, which can also hang the GPU.
> On a GC7000 rev 6009 I toggled the cooling state every 200 ms during
> glmark2 runs and got 25 hang recoveries in 24 runs. With this series I
> got none in 34 runs. So the first patches fix the cooling device:
>
> - Patch 1 fixes the GPU state after a failed init and after unbind.
>   Patch 4 uses this state to decide if the clock can be changed.
> - Patches 2-4 change the order of the cooling device registration,
>   skip requests that keep the clock and close a race with runtime
>   suspend.
> - Patch 5 makes a clock change wait for the queued jobs.
> - Patch 6 adds the trace event.
> - Patch 7 keeps the last 256 changes in a ring buffer and adds the
>   ioctl to read them.
>
> Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
> GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
> FSCALE path).
>
> Link to the Mesa MR implementing the userspace side:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538
>
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> ---
> Christian Gmeiner (7):
>       drm/etnaviv: Don't set up a GPU on resume that is not initialized
>       drm/etnaviv: Register the cooling device last and unregister it first
>       drm/etnaviv: Skip cooling requests that keep the clock
>       drm/etnaviv: Don't change the clock of a suspended GPU
>       drm/etnaviv: Change the GPU clock between jobs
>       drm/etnaviv: Add a GPU clock change trace event
>       drm/etnaviv: Add an ioctl to read back GPU clock changes
>
>  drivers/gpu/drm/etnaviv/Makefile               |   5 +-
>  drivers/gpu/drm/etnaviv/etnaviv_drv.c          |  20 ++-
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 240 ++++++++++++++++++++++---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |  12 ++
>  drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  62 +++++++
>  drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 +
>  include/uapi/drm/etnaviv_drm.h                 |  62 ++++++-
>  7 files changed, 378 insertions(+), 32 deletions(-)
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Gentle ping - I would love to land this work in the next kernel version (7.5).

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
