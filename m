Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B7D606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 06:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsodyGpb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78C9810E407;
	Sat, 12 Dec 2026 06:39:39 +0000 (UTC)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com
 [209.85.218.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 373B210E407
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 06:39:32 +0000 (UTC)
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so315850666b.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:39:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797057571; cv=none;
 d=google.com; s=arc-20260327;
 b=oD8nrHhRMFZQssx1daW4FN/g7SofZwDEHMPPR16MfmfniQCTyr0XnDM+bkhQfX7QMS
 Q8yhizWHSPEWEq1lZTsNhA40NKLm4Vu1SnAQaadgAQWtDxDh7zOR22QV9dQVA8V7RUom
 lY+E81I4e/JWFvrHzjGAJik4oMjWeRUXiECwbiLYbeIa9D4dRGqNlbn/19Mzho7eQnRb
 qQHv2Y2OHCvtzIpwYf/XJmmUsSt2GmO/JysyodXe0CmH7fNZDgiSoDhCUv6Dg6C2Dn1a
 EDFO5GAoMhp/zmNgr+dQqgAmag4DwCenVhaOZWA9im6ngaLitcnHL2BzHUe3Y+W3L5Pk
 Mw3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1rC5tIthecBYk7UVJSO+fVYSlx6BVt+E8hYnbiiRi/Q=;
 fh=tjQl8RISSgQbVQTuqjbr3sR7vyBNL4xoC8UHL14qazg=;
 b=UbebaRWudkgeGtUOQiCAqHruvmrB5bwlu6vwdzuhTKa4NRw5n7lLH+uAo8jeFMAZqb
 BnliWHtE/N4IJXN5b/ToGVM2xAKBYhw3ZZfk/n13WGFr+NFFHc41X7GWTQKo+E0XShw4
 bVa7+UelNXLCe0U6NczE72yPzG9lZnyBzoheiGfRVIP7xJwSYs7TOiCFhf3MF5zKVsEh
 GWy0JeHeZN8p1fXo3AlmPTVOfa1N2D5ER+679OfcTjMjLu32Ea49PLUyg7GrfXXGPAOm
 ki6QuyJsGqdBAVCDwpErBepOiH9X78dJR1H2xBXWozBwkV5jHxJnEBdSXtZqpeE6Va/P
 Mzbw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797057571; x=1797662371; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1rC5tIthecBYk7UVJSO+fVYSlx6BVt+E8hYnbiiRi/Q=;
 b=WsodyGpbU3fgVeU+lLSIcJ6gXfTt+PXUavnH+6aNjvkfHdAkidu7yGPz4d3t3fKpKx
 /Nir1YJPqtpMn9YF5zuLQU/TTAZDtBQe5vzVMNnfUChicHLhRyPQ1hmXk7HgXZMauF9J
 VUEXiAnqHxAyEbXoXUDMiXeO5mk7mfSubMbhh4hjq5Z/0meQxS1YVkMC2UcttgU1y6Yn
 6C4QpszviEx5BUfgM/bJjC8RkEIr3jvTL0feGpzUqpBZfPO+adBKb/978L25jfB+N2jl
 WKm1eitX9MIlmvuQ1d2DXoXMgv3cYSQ1busdCp0ShF3yDxyrJUFTCE/UjLoUqE46JrHs
 hV1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797057571; x=1797662371;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1rC5tIthecBYk7UVJSO+fVYSlx6BVt+E8hYnbiiRi/Q=;
 b=hm3yaTLKOnhR+fKLP6+YIBKbqSWF90wBiUKNTDn0cOG8pag1d1pXeTUaucSa7717TI
 2LkNUU51xb8D5aRoVeLGW5DlaZ951glVKzz5XOGLDMH1IWxLnx3+UW66WsMuq7bWIRbo
 Rcz4qzhaRYkjgmoZy8dbmMzdX3AIdApyXQ0qH5nrZmGoseBz+HiZ021bL4976cj6WXcs
 U4IxKyGvt75F4zZUwvQzMc1/TB8qm1F4rYdJJdZuSMqAJiG0jwsQOeIVVPeXb7ihUO9z
 Q86Hb89xJLr1ZLA6qW/F9QJEw8UFPYrZ0jxDmsYCpn7695FclQEFCktrmFTyhftMbPZ8
 MGBw==
X-Gm-Message-State: APuU4Z8X/wnrgPg7tt8FnZf8L+30HdDUQiwatIhO7NylBCpV03UJjl2j
 XXQisDPBcIRWEZ/G6b/7gJQBaOrJ4FxCzoyPdYaA7cQnJApvXVbkriOklFMdUDo8SzxlITMYQqz
 Qm7GUs6EeyojOsOyrsQepxqfyxmeZzmg=
X-Gm-Gg: AZFdTZczJKgdj+AWfgjP83wEiwtII5SYvl5vWn4s1oJgOrEqe5XGBUPHZnrcCmB0vru
 kxvdL7XBwKYVrNJYCG6JYFpWnFboJchwY/h3LglomBRJJIkIYOML/fwzyGTR0NwNH2Z0Qj1P3DX
 Eo6Deg4mLFTaschZE/bmQEJDvPukLEcbKaP9W4Mvxpcm6ER0giE7Th8gC/TQB5OKqXfr5pz5Zn8
 Z1fIPiKUncI6nMScO72EhP0CWnaWcjJL5yaEj5NOd3GaCWhXRuWXIE6dDsFsT2QOeHrwyE6/69Z
 X5ueaawDW1PhcrfcER++Lse0ouFNTa8XXj+W8j5C2pex/I6lkHWB7kNAFW0UB3mZuOT7wdYGwEG
 UOgPV2NowPcc/X3oUBPiIlnl8ZlLwmXjr82uPsj2tu9jrqFypK0hSQYAvZmyzg/sLlvBs
X-Received: by 2002:a17:906:4795:b0:c55:699d:1b19 with SMTP id
 a640c23a62f3a-c55f397dfd3mr11208666b.21.1797057570990; Fri, 11 Dec 2026
 22:39:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261109103312.7235-1-inki.dae@samsung.com>
In-Reply-To: <20261109103312.7235-1-inki.dae@samsung.com>
From: Inki Dae <daeinki@gmail.com>
Date: Sat, 12 Dec 2026 15:38:54 +0900
X-Gm-Features: Aa3M54qvSECVrLbj6Y5qkjaaJOplzm1tEcuESVR-FQiIBzR6E2GxVpvyGWCvhyk
Message-ID: <CAAQKjZMYkjfTQRQKrjvK1yrBawv+DaBACTYh0jjjf1FvgFfW8g@mail.gmail.com>
Subject: Re: [GIT PULL] exynos-drm-fixes
To: airlied@linux.ie, daniel@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave,

I'm currently preparing a pull request and noticed that my previous
request doesn't seem to have been picked up yet.

Would you prefer that I resend it along with the patches that were
recently submitted for review?

Thanks,
Inki Dae

2026=EB=85=84 11=EC=9B=94 9=EC=9D=BC (=EC=9B=94) =EC=98=A4=ED=9B=84 7:33, I=
nki Dae <inki.dae@samsung.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Hi Dave and Daniel,
>
>    This pull request handles FIMD DP clock runtime resume failures and fi=
xes
>    a scaler runtime PM reference leak. It also fixes HDMI EDID and DPI pa=
nel
>    node reference leaks.
>
>    Please kindly let me know if there is any problem.
>
> Thanks,
> Inki Dae
>
> The following changes since commit 19e67d977d3d4d0c54f03906ef578578190db9=
e1:
>
>   Merge tag 'amd-drm-fixes-7.4-2026-11-05' of https://gitlab.freedesktop.=
org/drm/amdgpu/kernel into drm-fixes (2026-11-06 10:43:59 +1000)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos tags/e=
xynos-drm-fixes-for-v7.4-rc3
>
> for you to fetch changes up to 869fdc8ba846ee6fec452cc34cf104f9f7142113:
>
>   drm/exynos: dpi: fix panel node reference leak (2026-11-09 15:09:05 +09=
00)
>
> ----------------------------------------------------------------
> Fixups
> - Handle runtime resume failures before enabling the FIMD DP clock.
> - Free the EDID when the HDMI connector update fails.
> - Release the scaler runtime PM reference when reset fails.
> - Release panel node references after lookup and on DPI parse errors.
>
> ----------------------------------------------------------------
> Avi Weiss (1):
>       drm/exynos: hdmi: free EDID on connector update failure
>
> Jiale Yao (1):
>       drm/exynos: fimd: handle runtime resume failure for DP clock
>
> Wentao Liang (1):
>       drm/exynos: dpi: fix panel node reference leak
>
> Xiangwu Lai (1):
>       drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit
>
>  drivers/gpu/drm/exynos/exynos_drm_dpi.c    |  7 ++++++-
>  drivers/gpu/drm/exynos/exynos_drm_fimd.c   | 10 ++++++++--
>  drivers/gpu/drm/exynos/exynos_drm_scaler.c |  4 +++-
>  drivers/gpu/drm/exynos/exynos_hdmi.c       |  4 +++-
>  4 files changed, 20 insertions(+), 5 deletions(-)
