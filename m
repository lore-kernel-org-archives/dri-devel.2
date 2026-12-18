Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBEC606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoPABD+N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF2C210E56D;
	Fri, 18 Dec 2026 22:44:55 +0000 (UTC)
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com
 [209.85.215.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0778110E56D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 22:44:49 +0000 (UTC)
Received: by mail-pg1-f178.google.com with SMTP id
 41be03b00d2f7-ce3cb325425so1099563a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633888; cv=none;
 d=google.com; s=arc-20260327;
 b=FLeERKjtTXnx3H0x6al84vKkM71j8czZAzXqpfsyY9RkuYUGjYdjNnU9jIIZqJMXIN
 cQau24hSmImd4PIS+SXW/XeUzJ75incTbJz7c2xQDQhCjdFS8B46HMlegIqGcBscbOqn
 QpAch8U3FipjMdRBn7Q/4G26DY4XdY4qyVtsK6PLCkIBQqEPzUPRY5ppW94aXFOgHirt
 ojBrmjGH0hXJ8luBrYYrjb+mQjSFZRyRTxkFYqZ9lNZXzjdbhZA8x3FxKhegJsTqFMEm
 b8yR89WfBdLtqAchhqTpWjurVFRtb3jrNhyZUUdw5xxZ5GadG7ygUOUbUaBSkGJ594eW
 qZIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
 fh=pa+NWysmyA8c5A39pXd6S+iHk3TL+SxP9RPC3D9TCmE=;
 b=VbUPSub/1Loq/Bmq4vUVYpkrYtwur0dmAACsXbm3BTogC7A/Xt9HsdvRg3rMKy1Cxp
 4skSvl9mizA6FmrSMnIr5Ouxt+0YrbHOPoxBP9OxLSK80s0hFO1nlIguCCqETiNPtH7+
 OMymbQ+2nKdt2E3VYS05pChf66MO2ugOaeZrd7qMz2KPc1pdkOndY36mEYyPxxhIsAwT
 VuflzqY4H9ZlYuzTKAUfQ4VWrgZjt9tdgcUF3V8PVGe1z5x6+Iv0Nre45KXwk9Oi2aO+
 TwNY4nZBwAg4k1Zqe+mx4EG1EBWcDbY/f5XouFArA14FEajDsbcM+mwZbbsIhQKmHWIL
 lN2w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797633888; x=1798238688; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
 b=YoPABD+NIlAiBmICYIa7eqneYk6C4fWgt6Faj/XDhEZwpN2xTpWao/GaBIFyhan/+U
 Hjg3oFlCFp5t51d4YguiQ7KOgit9bWE/e0ZVoRSD5yzjfCy6SjzVMrZyVCWEk1Zi6X+8
 lm71J5UJRykeEEq87MIZhbjYEF4kHn8C6beZHxwUy2BDdxcjRyt6E34uXrE3yVtylXoO
 Y6TXtFVrCUs3BbnGkOr5+fO9TYNRNUb6lo06/3b+mfHJWau2r+Hm/DoHdkxTlcHC1QG0
 IZiLxNw+/isT2VAZcFmR7PhIdIWZBKhxEaSoYsUggGfKbhBRFphgoZ/y93dnBXdWtrMS
 0TRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797633888; x=1798238688;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
 b=P/qAgnGIO6Hk49xh+f79KRAkPi/RRXYZU3dtflbDv9rYZNrJaTCJYv+Xtsx1TSg/hL
 3sw/I9nlrHL/uodwhnmUWvFRV9r2hhnWbbx+wO+1ruHt+4ypM0QeUXJJkCJa86my6LzZ
 NN4oxTvGEpzpK5cgzWkoJvxaz46Bm54oNn2jY/AemDY2zLmHyhu/dpdNwV74kk8P4tzc
 4PzFCJRHy9zyzZPm28wCM8uLoS2Vos9ffCDgSzN+4l7B6x9TzDZ6F4k41Jwyi7UynPOb
 KBWR3XFwxOx0mSlB5bKg20ujr/jF9dolk3O2UbPYnJ4QlcFoI1s7ACUDGm2YOuvROU2A
 2skA==
X-Forwarded-Encrypted: i=1;
 AL+hErFjuZNW3yn8rQ2CNwaWplCtTcRIprXUES+rXB7rDn0Yuk3Icfy3kq9ISxLMoJwjyVbRZDXcQ5ZVQ/c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEHOt88R1y+Y91M2c4pnOrW6brdATHhG1VgZc62Z8sAmY1ihS4C
 bMLh172kBWAHOaeM72oxoQmlO9R+LauLFpDun3oqGMnjsPzGEAyE+M9wyRnr/KrJwUKaw+OMdcl
 qcw93gmw7GXhJOBODx70gEsonZkMVjS8=
X-Gm-Gg: AZFdTZdmkQyXrWNpau8cSNz0IA6EbMArQ2EJ49huBLLyVc8XdjqksmvAg8/nyIZeUtv
 dcqQwOCqteqvWD63Qlw01EZUPyCW9yZSPglXJ20pqwQas1CraQeX6jHW6bm8ECMtqAwMXRTedtd
 uIaWrJF4RP8oZv6rLEIohpVlWVUpt6YoHWIk4su7w67gACzdszAmBXsie2NsynaRytAJtdEAjyb
 DlVavLoVVVHtOsbaRvyr+UFVSUTXck6a66Q9HPnuOULC/SQExXtpRT6xquQQGszOQBAV3EMcmoO
 qPgSdPfHVdg6w73Zpp969JVmWeM2boLN5kXjSIuJfJtTzc4jl7ZNUAC5zfLi+o+nPOj8iLvrTUQ
 4uIKLdOwWAu4cvY68VxkzXfZFgP0pfS7H+NauCvq0oACWHzOirZZSTdeyN98/jNBKUQIknOHNPi
 Pk7XBnv31fHTf+WkugYcP5KbSgHwAJdCpX2M2txZ/BgyHzVYwPSsV2+k5GKTWTQVQJ
X-Received: by 2002:a05:6300:210d:b0:3f8:e0d0:1de3 with SMTP id
 adf61e73a8af0-42cb777ce59mr44500637.46.1797633888392; Fri, 18 Dec 2026
 14:44:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218215027.21486-1-janlugt@gmail.com>
 <20261218215027.21486-4-janlugt@gmail.com>
In-Reply-To: <20261218215027.21486-4-janlugt@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Sat, 19 Dec 2026 08:44:33 +1000
X-Gm-Features: Aa3M54oq7ci0id01RhlM1DhxKdhbIdR-quc-mrpHCcaBLeg8c-tpaapB2UOPyuc
Message-ID: <CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its
 first backing
To: Jan van der Lugt <janlugt@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>, 
 nouveau@lists.freedesktop.org, Dave Airlie <airlied@redhat.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Maxime Ripard <mripard@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Timur Tabi <ttabi@nvidia.com>, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, stable@vger.kernel.org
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

At least this one we've had patches on the list in the last week for this

https://lore.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com/T/#t

Dave.


On Sat, 19 Dec 2026 at 07:51, Jan van der Lugt <janlugt@gmail.com> wrote:
>
> Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
> buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
> reservation object, which also holds the fences of all GPU work
> submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
> unconditionally, so moving such a buffer waits for all outstanding GPU
> work in the VM, even when nothing on the GPU can be using the buffer:
> when it has no backing memory yet, or when it moves from SYSTEM to TT.
>
> ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
> long-running job is in flight, creating a new buffer therefore fails,
> and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
> in NVK).
>
> Skip the wait when the buffer has no previous placement, or when it
> moves out of SYSTEM placement into TT or has no pages allocated yet. In
> those cases the GPU cannot have pending accesses to the buffer's memory.
>
> Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
> benchmark whose compute jobs run for more than 15 seconds failed with
> VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.
>
> The cause was found and this patch and commit message were written with
> the help of an AI coding assistant; the testing above was done on real
> hardware.
>
> Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
> Cc: stable@vger.kernel.org # v6.6+
> Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
> ---
>  drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
> index 6dcb92575eb4..a5bfeac0870b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
>
>         drm_gpuvm_bo_gem_evict(obj, evict);
>         nouveau_bo_move_ntfy(bo, new_reg);
> -       ret = ttm_bo_wait_ctx(bo, ctx);
> -       if (ret)
> -               goto out_ntfy;
> +       if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
> +                        (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
> +               ret = ttm_bo_wait_ctx(bo, ctx);
> +               if (ret)
> +                       goto out_ntfy;
> +       }
>
>         if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
>                 ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> --
> 2.50.1 (Apple Git-155)
>
