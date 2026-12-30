Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A68606A685
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 01:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34udbjg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8945E10E255;
	Wed, 30 Dec 2026 01:20:11 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5322910E255
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:20:05 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso52589855e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798593603; x=1799198403; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=d1pkVo4dooJKVTW/9pqY8Q4Rl9Q6pKYwnQKyeLT7ICM=;
 b=G34udbjgyKVT1YXjkAJKX/sS2f2DaKeeizDV7sJstXd3fQ7gwjf40iR1ZLJChuqPAZ
 ojz8UD8//rS41slHOCZtHZfGWtd0CjTN6dBJcCa+JiBy5MnOU+i/TG1DCqDJ2nMunyhK
 8VwioT5dkGxuiw98/79xubJxAAvk/90KRWinK/60gim8mQkfC/K7kiNhhUtg5OLzJElW
 n6V8XoeUUlzy4m8MkaBX6u7pAVtVA/2Ht+qxuEx/d76e6kxifLOXS++7S4T/SL6hYKb1
 rcMMGI/UYgB2QzFh73yvogkh2P+gw5TojXBHjdmH2WMI0UltalASnnDqEa6OLKtJ5Jap
 efpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593603; x=1799198403;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d1pkVo4dooJKVTW/9pqY8Q4Rl9Q6pKYwnQKyeLT7ICM=;
 b=CdGIfW6rL1gMbznGownigjT736sRr1zmHvElfqfOjpLUJJ2ysCAcVZ9OIO9KvR/Tk9
 2AIIkb5PS6wNgUQi3S/AiAE6HcLk1/+dE0HOV0zWZf1Df41cPLby2XTQXJgbqnkoM7up
 wYKAkRl34Ha6K3t24lui359ta8eepcd+MKhV9XBlxh1Ierwz2IU3f2Nac1833cqBB7JO
 tsFnp0KpJxohCojt7242TuSaTNEPYel6AWa2BPTZjI5fdjud/0/S+boByFZFN0EWvN23
 0qUlV+xeISD+07FpSnK+ynYQKbpvEuWo6x0zEhe3n18o5cbeav8L/E56lWLarwJ/AbSr
 UiUw==
X-Forwarded-Encrypted: i=1;
 AL+hErHg6iml61g/vZT557AiRJD/GpujLgl0Fnlpsi6C4s5UxZWKd36kOXR1tw60xjfiIliIIZ51Ip5J+Ik=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uETF2Bu9R8NER9Ad2m4AJTwrceofUj8JJUu2i0D+c43ZV78PBPu
 c6DVpWL8UZu+ENOHWIluSRNzWgZXd8dp4u5owaRqY+zwKZZAH2+7GBvh
X-Gm-Gg: AZFdTZfRzZIYfbAWH//a9gC8j4c7fLa6AUB+NM9opCgKtdKtLtUlIoA+pTwKvg5RZYi
 ZFTz2sHfN7tzGtsNiLgcmGlh+fdzzsBgYm6JPh+5pzy38pZLMbBT4j88Zpvj+eZjoE7Q/PmKZ/5
 C5Or82RRtPiaJXhBsfinZ5aOHGGiIMF8tKP0qbO49rlp0Mhj8V07vGT0HRx/y7VCvK0kzFJFPAT
 cMLzBqpLnFLAYMD2lBWSFkF/qv0qNDVd9x96nR0w/YW+EITEzFrSOObhRJJUaOm6ukmThW5zXiq
 GZH30CXSiQ7uUNyuW9kXUrCLkHiJzqbSf1pH/KGn3QZ2pVQkCvzJn1KyiO+y6kdSj3Vx6tZ/+mn
 tUO2Ug6465y0foN23QW09YTXcaJA4pP4SS1tkAbj63cFVMy0LvweYinguvKXX2pjHtNvfEFhDOp
 LZctVppSTG/mby3yay9x4AvF3GkzzCOHBzWjul/xG0dNZhb4e3aYPLm5d++JcTuOwNsTFzxfkAm
 0NF5D7yvpycPcqvD6QfET4+2QUYTQ+fRdWBxZvTiShasKx4JifPr5VK1fK+r6fzb77ZTqvj7eCq
 VXL2dJ3x2h+U7yJw+/3tY+5dRP3vsn6qEF0nnG52i+VybTqhMXwDmWWWsLqD
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id
 5b1f17b1804b1-4bdcf85bc2emr371570935e9.4.1798593603568; 
 Tue, 29 Dec 2026 17:20:03 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf43731596sm10754415e9.3.2026.12.29.17.20.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:20:03 -0800 (PST)
Message-ID: <c5ac9aa02bad30dde14273cb0654b6e710895e4c.camel@gmail.com>
Subject: Re: [PATCH v2 1/2] drm/amdgpu: don't set the valid bit for
 GDS/GWS/OA PTEs
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Gyula Sebok <gyula.sbk@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>,  Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Natalie Vock <nat@pixelcluster.dev>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 stable@vger.kernel.org
Date: Wed, 30 Dec 2026 02:20:02 +0100
In-Reply-To: <20261229124042.63203-2-gyula.sbk@gmail.com>
References: <20261229124042.63203-1-gyula.sbk@gmail.com>
 <20261229124042.63203-2-gyula.sbk@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-29 at 13:40 +0100, Gyula Sebok wrote:
> When userspace maps a GDS, GWS or OA BO into its VM we write a valid
> PTE for it. GDS, GWS and OA are on-chip memory and not VRAM, but the
> PTE still gets a VRAM address and ends up pointing at the start of
> VRAM, at memory owned by other BOs.
> radv maps every BO it creates, GDS and OA included, so we can't just
> refuse the mapping. Leave the valid bit off instead.

Adding Natalie on the CC because it seems like this is the kind of
problem she would be interested in.

That sounds like there is a RADV bug as well. It looks like RADV indeed
allocates VA space and maps these BOs. I was under the impression that
GDS can indeed be mapped into the address space (otherwise the mapping
would be refused). If GDS in fact can't be mapped into the GPUVM
address space, then I think we need to decide what to do. I think we
can handle it in one of the following ways:

(1) the proposed solution to not set the valid bit would work, but it
feels wasteful as the end result is the same as leaving the PTEs
unmapped

(2) we could refuse the mapping, which feels like the correct thing to
do, but as you noted, it would break RADV (though I think we also need
to acknowledge that RADV is wrong to try to map these BOs in the first
place, if they in fact cannot be mapped)

(3) we could make the mapping a no-op for memory domains that cannot
actually be mapped and return 0 without actually writing anything to
the page tables

I would personally lean towards suggesting (3) but would also accept
the other solutions. I'm curious what Natalie and Christian think about
this issue, maybe they will have a different idea.

Thanks & best regards,
Timur

>=20
> Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
> ---
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index 9ad3b6fa6853..91b43c3a8815 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -1451,7 +1451,11 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt
> *ttm, struct ttm_resource *mem)
> =C2=A0{
> =C2=A0	uint64_t flags =3D 0;
> =C2=A0
> -	if (mem && mem->mem_type !=3D TTM_PL_SYSTEM)
> +	/* GDS, GWS and OA offsets are not memory addresses */
> +	if (mem && mem->mem_type !=3D TTM_PL_SYSTEM &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_GDS &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_GWS &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_OA)
> =C2=A0		flags |=3D AMDGPU_PTE_VALID;
> =C2=A0
> =C2=A0	if (mem && (mem->mem_type =3D=3D TTM_PL_TT ||
