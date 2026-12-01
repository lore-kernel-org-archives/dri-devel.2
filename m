Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E72606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztDetDN9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9A7D10E9D8;
	Tue,  1 Dec 2026 14:40:16 +0000 (UTC)
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com
 [209.85.161.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 120F810F955
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:40:11 +0000 (UTC)
Received: by mail-oo1-f51.google.com with SMTP id
 006d021491bc7-71ae8568d90so734176eaf.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136010; cv=none;
 d=google.com; s=arc-20260327;
 b=qr6F3pq/Jbv+kFJtIrImUj9YNz5m1+gxjYq8OyFL6Xs0k/ZRUcXBydc6ovLPMLJOve
 MEh8QW+1Ggjhjzf1KcIzeTuJs0eu1Tozk24mgMZ1fdbXBBkt0nICPJhG2jOlVtqkImhJ
 Dn5n28NEtn1d/cAgWNVPkLcvJuGdqkDQYz1UEH35f3RPGpbt4Ja0QLWo5ggtnKO29gJQ
 lYvNKNToIFRQB4LnQzfAlNCH0YyJJ5+a3JOLs0GYSMHDWD2tLl+aAkYxQHeWaObCOKIF
 ctIVpzHTQMiomKLaHEV4NqJZtbkFRmaJd2nlv+7CKwd5bVflvI64Ucq55wqRRNRgUTKf
 cyDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
 fh=+tkDP7klbh/K4tLIU/0m9qStRcJLOKpb8ZXTf+0BKDY=;
 b=AFDQodQwlDX7amM9jkLlVkI/Shki/SS1FlXhbS4Q9ltYqGK6hDzCqbIwKghVlQk1CG
 dMoV4/26ary5g0Rvm3qO2rb7L9F0GLrNZ+8TEhz2K2wW19c1RtN54n8SZn5sr8R6kMoR
 odIN03D6coNPfU7BNkfyipodzoolz+of80dD/3vyH/Cni8avzXkxy2j1PCIBda9dT44d
 bwBp+M5i+B8mAPwrSGBi08IlJDJ0REdMlaZEr5MGE/5s3kC8BA7GOa6z7LEfrrVTfR9G
 qCyzqz1+UNBSLU56UD6u5PA8W7N8PAHLfgQq+X4iFzlkcrmYm2tmkkQ8kEvhZtU9sJL1
 pRtg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136010; x=1796740810; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
 b=ztDetDN9rHVv1oSu7SQ6uzGD9j2heWLRccZiF5jYj5qzH/rWA86+hqaCIyTIh3uOgg
 bAaV7eFmDPQnVz8C87L5LORHxvN1Z8hrK9BTlj2ij+6/qv7WpGrfeG0gV3O9O3ojDDHE
 n1S5Mhxfol5AVg3Vy2Ug9RBV02SttIwkeS6DomtvGPUhKkCiwGVHYmZvKvRyUCUYvtBJ
 uje/OMDCw+bF8XqkDa54/0jiTR32zY5HRAljrr+VZSvCGmlrAo/X7Xk4atbmMQSwRCBt
 kej37Gz9wZaCqkQwFJBOTbj96yOsjL2hxVly//mVzfMUndgUP8iHgrQUVEO2/0kTHoDE
 2KBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136010; x=1796740810;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
 b=gSkzqkBO7tvP53jcJfBH9iBa7cohlV4BIV3outJk3dQ5v/zxWZCCL8k1wtREvlxCcf
 tYE54Vn8MesmTWW5ers63SjleDLyeOwhn/gPN3LSB44qmjgg9lAJqEzjWjmhVcIe6dV5
 I3Y3kq5mWVBZq9WOmIAM7PEPnx77ScPlaKKl5wo38afSCZ/6l1IhYuO5JaDYe5MsWNpc
 ZzdGCwnOJYH8sc1DQKVEgO5XeFbqIlGuSHT99oVWG3Xa4zfMUFkbGt1EnzH2ZcCvTCQi
 PrtsK/TDxRVtx3Y0Gii02wkkphVx21zSiuLcT04YDvz8Qq2Q2wjejXvbdr94m0S6KjGU
 +rGA==
X-Forwarded-Encrypted: i=1;
 AL+hErHUdwkZBeDoty7EEuOxAw24nlM8GnBmxCkyAr+Z95aKGGAu7Hdmd+4FY+tkmRWUMGv3ML9zxGf8uac=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z820haCWPdsJkTUDtYi9KRzLY+6lUIhbdiNAXE+8RkbV8rE+XBq
 KbNz7+GDj7SFAZq6NcKh7ivFiU3Qd63tILVZ1+51AGj+brQcftTuT2J5rQby7XNARq5aJBwEYsJ
 0Y+knHCnc+PVoBrGpIbiyQZ+9Et09kcM=
X-Gm-Gg: AZFdTZf+X/6rX3cMgygNfZeEZ5y+falNx0108uc+mKkiE7+Sg1fIxGMKNgVQcGGEEvH
 k98e2rHuKyhNO3OFPQL6AkjBsO+sqIJjqIwg4AWQM8ipmFksAhqhOvgWvtEi1A+5oVlUDSTl5Dv
 9Qtnj61NcD96LMkssG1+h0hNWfofYJnO4qSfbDGBlfWYl4ykCrIGdoykrFoKKemlTQ4PhcNwKY0
 etHP5lzBv8//LG+/DkqCC2rwWr7/IzImSV6UDasIHnn9PjLVfP7ewxmfLE6gAkZHCdQTtz/wOI5
 K+6FcUYg+Oit34nzjLEFNhd5eeeQ1TTxX9fZFdbGg0Xc/s/oby0+AzCzO7VIYoQ7Esgeyq8kzML
 WH7pb2hFvLAahDn/TF/2ahmrZzwJ0rLzatGDBOqlD8NAPmtNvVK+4j/npOo8I47iO9Djq7nqTty
 54Tnk/gygQ/9PH2a4QB1nQWT5AfF9YsxvvbfPomvSIDMGa6VW3SICqcry5IbY27noYOpO4t+TWT
 XzfpqFg
X-Received: by 2002:a05:6820:7089:10b0:71a:e6d2:1e80 with SMTP id
 006d021491bc7-71b394307dcmr37198617eaf.2.1796136010021; Tue, 01 Dec 2026
 06:40:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201091609.898205-1-arnd@kernel.org>
In-Reply-To: <20261201091609.898205-1-arnd@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 09:39:57 -0500
X-Gm-Features: Aa3M54r252m8ydF2JSGqhS9WMzDxRfjPTaFoZcWITdMl2Y-vuN8e4xnT1uQ2kFE
Message-ID: <CADnq5_OR0EgTxhs=XjeeDhKbZ2FBHrzVv8sDRRPi4h=w=DOr=A@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: avoid uninitialized pointer use
To: Arnd Bergmann <arnd@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nathan Chancellor <nathan@kernel.org>, Hawking Zhang <Hawking.Zhang@amd.com>,
 Likun Gao <Likun.Gao@amd.com>, 
 Frank Min <Frank.Min@amd.com>, Arnd Bergmann <arnd@arndb.de>, 
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
 Justin Stitt <justinstitt@google.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:26=E2=80=AFAM Arnd Bergmann <arnd@kernel.org> wrot=
e:
>
> From: Arnd Bergmann <arnd@arndb.de>
>
> clang warns about passing an uninitialized pointer into another
> function, even when that function does not access the pointer:
>
> drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'data' is =
uninitialized when used here [-Werror,-Wuninitialized]
>   264 |                         program_imu_rlc_ram(adev, data, (const u3=
2)size);
>       |                                                   ^~~~
>
> Presumably there are plans to add an actual register array later that wou=
ld
> make this similar to other versions of the imu code.  In the meantime,
> remove the unused/uninitialized pointer and just pass a hardcoded NULL/0
> argument to program_imu_rlc_ram.
>
> Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Already fixed and squashed into the original patch.

Thanks,

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/imu_v13_0.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/imu_v13_0.c
> index aea418be444a..660bd587c7d7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> @@ -252,8 +252,7 @@ static void program_imu_rlc_ram(struct amdgpu_device =
*adev,
>
>  static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
>  {
> -       u32 reg_data, size =3D 0;
> -       const u32 *data;
> +       u32 reg_data;
>         int r =3D -EINVAL;
>
>         WREG32_SOC15(GC, 0, regGFX_IMU_RLC_RAM_INDEX, 0x2);
> @@ -261,7 +260,7 @@ static void imu_v13_0_program_rlc_ram(struct amdgpu_d=
evice *adev)
>         switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
>         case IP_VERSION(13, 0, 1):
>                 if (!r)
> -                       program_imu_rlc_ram(adev, data, (const u32)size);
> +                       program_imu_rlc_ram(adev, NULL, 0);
>                 break;
>         default:
>                 BUG();
> --
> 2.53.0
>
