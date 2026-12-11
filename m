Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4382606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=GoKMYzs+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1456910E926;
	Fri, 11 Dec 2026 09:12:32 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5F6210E2DB
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:12:25 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc22955e6cso7191435e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 01:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796980344; x=1797585144; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aHId/spzyJpIGOXmg/A+NNdk2O0xp+ZLhvrfrIkRCME=;
 b=GoKMYzs+rVZdoA+0t6KiZHCzilHCWZjj4wds5ILeUi+++b2/8HUmglgHmT0T8zvkKo
 oFlHmn8vg+cEWc2RJVGytuzi6Bj9Sp6wYNiHe0pHhvZ746Q1ppcrrJAS2tV6y65LZ1Ti
 JmUL9xCQXnzDgQzV+lhbfrV4enT+Fugu5Wsoxwca31JY/95TPCrdJNVfeUcBYDUMZVyy
 i1LKEJi5ivHYDlkZHLW/U7D/sTZvCs6MbyAq9gzHgTZrYOZvb7R2KJ4R6wWaE67quyIX
 XhuPp4bhCzjVYN6mohwCNxQz1ZBWlKuxTo1SlF7H2/ZtbhwVZ5TfPjX+9oaCF1e8hG7g
 Y7Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980344; x=1797585144;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aHId/spzyJpIGOXmg/A+NNdk2O0xp+ZLhvrfrIkRCME=;
 b=axGKaKvMhvpn3yuE33J2mGL943AMUSDOHWvxvULtNWf+c7JlRvgE+NAZ6LciBxB7O9
 f0HR5tEoANoq3J77dEZKJV2ThFftV1XB4UotRdrsMINA/FbXgN9Uklr7HZS87HY2x7om
 Qr43HB4gHKQo0l1x2CJENWpGfOPWwrtaxqxR7M1/wG3YVeqn8Ov/wYKomReRktinDLbU
 xeCeHghE50Wi2dYFamI7jUmRHuuerKXLKvfQQm3MBgDnAhQhVwKYmnOtctTMpV9JQ8wE
 FwBrCbgG9cczFeXBSQpVAMu0C0OhUFCvAU0yvhi1KwP9Wye3owKDuUhWfml7RIewtvgZ
 TF4Q==
X-Gm-Message-State: APuU4Z+SQIWMh4Gt7cL44V+kkhKL5F2lNwhikwRU95JTdEG5Ep2OFXZy
 ckavs4x6YAMeyLwM1fJxii4zzo77Vuc957EJCBspUcbchRVh2bWPDTHQhCYkWI2pFtE=
X-Gm-Gg: AZFdTZeiP1pGt3RQTLAN2Jmc0cp+g6rupc7uoyTiolsZALm7MyRh+mSFPsiIJYaK7tv
 VhUwVW3Fj/ARn5flu8NnLT9kY39N6IkZujNuFRSvc2xnhVEJB9DPLRaH4IRVRwjq/HVdW/8zEI0
 ly6BvjCHNXF/i1ULIfLrGJ/Hy4TkLoRUn8hhn2BVBN95J4QT8KxIP8Z3psGMTNNiE589o/n+6Zd
 4L30WsbPCAGiFv3tEl2VJ3BdVnl1tx8AMTItxITn/c6cERAucl4gXFucAcIp7gWFLry0YCVjOoB
 hvwW+k1E8mNIwv0HF0T4mSwiwUlvv8KxLL4wVDNuBWlLkoiL7K+/U9YHtbOecxkFiHF4aW69TWt
 PfuHZ+fuDdGuM7N7NHgrtOH/Gu7ehxsE6iTNrhdEy3B9BIGkqpDW1/g9n4Inff7e60TSf0wELuu
 Yipjf4nMQagybTb0SDFZcsCeXGcRnyBA1cIdV5KO093fzCsZfz8Ww5IgX5+ZuQkhWQhEfMLN35z
 aN3pF4CN+kUv6MBl1WZtIp0gRNgDVP8MYWiqczRHQHRlbm6bvpPIIwFosrbxMgPxgWVoeYKQ7ci
 CQE6/jLY0zFGpIONMeL5WOjG1U07dwu/P9k9/MFpPwAk+w==
X-Received: by 2002:a05:600c:3ba4:b0:49f:e772:6ddf with SMTP id
 5b1f17b1804b1-4bc27a4ef4bmr37573725e9.32.1796980343670; 
 Fri, 11 Dec 2026 01:12:23 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4a86fcsm35264315e9.10.2026.12.11.01.12.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 01:12:23 -0800 (PST)
Message-ID: <8a9fca7c-1f20-4ede-b1f6-f12a0177f022@ursulin.net>
Date: Fri, 11 Dec 2026 09:12:22 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Andi Shyti <andi.shyti@kernel.org>, Ian Romanick <ian.d.romanick@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/12/2026 19:59, Rodrigo Vivi wrote:
> The i915 request watchdog (20 s default) has two problems that break
> long Vulkan compute, e.g. llama.cpp on DG2, ADL and MTL:
> 
> 1. A cancelled request records no reset. ANV returns VK_SUCCESS and
>     apps silently get wrong results.
> 2. Time spent queued counts. Short requests queued behind others get
>     cancelled, while xe only counts time spent running.

Yes, and e8dbb566b338 that is referenced in patch 1 recorded that I was 
raising this issue from the start, but we still had to do it like it was 
done. :( Ie. tie it to dma-fence lifetime and not the actual execution.

It could be that changing this requires revisiting the top level 
DRM/dma-fence discussion. Sounds like xe is already not compliant with 
the rules mandated back in late 2020/early 2021?

Regards,

Tvrtko


> Patch 1 reports the cancel as a context reset, so ANV returns
> VK_ERROR_DEVICE_LOST. It's the stable fix.
> 
> Patches 2-3 stop counting queued time. A single request running past
> the timeout is still cancelled, now with an error.
> 
> Why not exactly like xe: xe counts the context's own runtime, using a
> marker written into the context image on every restore. That is a
> bigger change to every context than this needs. Here, time preempted
> by other clients still counts, so it is never stricter than today.
> 
> Testing on DG2 (Arc A370M, GuC), GPU capped at 900 MHz, same kernel,
> only i915.ko swapped. llama.cpp GLM-OCR on a full page, 3 runs each:
> - no patches: garbage output, exit 0, watchdog cancels in dmesg
> - patch 1 only: ErrorDeviceLost
> - all patches: correct text, no cancels
> - xe (job timeout 10 s): correct text, byte-identical to i915
> 
> A synthetic Vulkan test gives the same results. Short jobs are
> unaffected and IGT BAT is identical. Not tested: execlists and
> virtual engines.
> 
> Tool use: the analysis, the patches and this letter were written
> with Claude Code (Claude Opus 5.5) and reviewed by me.
> 
> Link: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16166
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> 
> Rodrigo Vivi (3):
>    drm/i915/gt: Report request watchdog cancellation as a context reset
>    drm/i915/gt: Record request start time in the initial breadcrumb
>    drm/i915: Don't count queued time in the request watchdog
> 
>   drivers/gpu/drm/i915/gt/gen8_engine_cs.c    | 14 +++++-
>   drivers/gpu/drm/i915/gt/intel_gt_requests.c | 15 +++++++
>   drivers/gpu/drm/i915/gt/intel_reset.c       | 18 +++++++-
>   drivers/gpu/drm/i915/gt/intel_reset.h       |  1 +
>   drivers/gpu/drm/i915/i915_request.c         | 50 +++++++++++++++++++++
>   drivers/gpu/drm/i915/i915_request.h         |  1 +
>   6 files changed, 96 insertions(+), 3 deletions(-)
> 
> 
> base-commit: e83cb74fcf79862fb1034af8c6584ad407f01ed4

