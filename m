Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2FF606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHrDcrVi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44D0110F4C9;
	Tue, 29 Dec 2026 10:23:30 +0000 (UTC)
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com
 [209.85.217.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08BF710EAA0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 23:24:54 +0000 (UTC)
Received: by mail-vs1-f50.google.com with SMTP id
 ada2fe7eead31-7df93b15ae4so307784137.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 15:24:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798500293; cv=none;
 d=google.com; s=arc-20260327;
 b=nxH00K/3gCrcgWoWMC6nk0gd2k4ji4o3BSFMwfyAJN7dw8d0MhRheJXJhp2yde61nN
 1KaPeaY4ihfyjZXhKAWIOfMNvvPcdpXZ6YDAXgnFM77W8tx/pLUxGtJttoz7KevsEW3C
 JptxR97unwwN8eKJ9RxMjh0J8m8sKTmm1NDmSnzAwcRXNJpMBjBKaNuLbbRyT2rduwP4
 Gp7pRIJyeJsYfScLt67MhT/Qvh//YCq4WfVG8sjX3G4hb4xCM4RIxRW7VD2kbEndZa0x
 04MC+nM+XvPWX7IHibRmpE3G6R89ov98dYNBy3JHSaO6fYMvojVVEtc+ggIToVyMisv8
 pQBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
 fh=Ohiy+tBLom4rplGOqtYtxbE1rkFONjsGZqNlbkXRwX8=;
 b=buv3+aLxkGiVv7cKcpOc6Kff5AcickryrViMo1fnP84/cxvNt8wUObscNhQR35Fgw3
 FSA0sq8jtAGLyD0LBftnFzLjgjPA4R+r+BsLlQ0W6Ju9GhcXW2QxTVCGomxlFqDCsp2S
 HOA2HUpcg/uDTz+KmcgGxYxULwhaQSRx5VbCmD4tDrG8sBxg/u9LVHDFcX6OuPGjcBzH
 YsP+xYbFcioBFg9rm8EvDXySzsDGNjpVDqJYp7gBfCkfahOFHZUX1GUPsnoX3R2bFHHJ
 YJRx2WDs1FzlzyPZDZMxOIxMXDBg72JkS2+YDXBmd7eAxtw/9jLMTOvuLRfoi7v9dmh3
 Xicg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798500293; x=1799105093; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
 b=qHrDcrVimU13YqyZ2lzwKGPgHuXoBNnG5ZRrwv7+B8zqLjWMNlA1E6rWnw0Cb33NmG
 rqAdjXw3mty41LiJcOwzk50g5Zr0umbQ8mKRdXnkSnaIVI/AKdLRXzP/w2G+IPsWyX/L
 bRWFba6/ihR1OXqymkEdq0eLs8MKPOxgV4nVAGCQgLaW7Wsddo8SWYj5w5LtOnxGvux4
 ZsgoHQ60xFAyepkho6IbSJn8hRSz1SGIjl9fUujhiRIYZ+gYSU4bK9DVuisewhsnlu6C
 uP+Vmb/W61K1uKmMKUzJ2CIoQfUpAV7lv/DYseDLKwiQZgU38f//I4KIJOPdGE4AMrgo
 uO+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798500293; x=1799105093;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=q+4Xo8+uhU7IY+IzyyIcnHs38kYkT2rTg8V5HckJYZk=;
 b=q8K9L+wW+UN5lBblT/C5fu3401MDhn4ueZ58rU3EgLuXsl5sZZ8PesGdekqrKrYAFS
 ITctnY2NNTKHo5oJvrIHd9+VTVWc4t+6BMU1TRYjbbTVlb0jC4C9Ga+xx6pLqyfh8bZ7
 BhrTiNqkOWOPip8tU/IZ95pKw7mz4NBZ5nOj4NSpXBcym107r/Yyf9581Bj5ipZE/0oa
 RrG3uaSxV9WvIyuKQYEBR21hBS60D/N6OFj66fZahV9J66Zv6s+WgA9HqlzrfHEjBGaM
 EOBMn7lEtkTDTANqtRMAj1ho7g3GjdcbsIKBmYCJCyNNx3oJFhqwJxysxu9ANsvtBGUA
 OdqA==
X-Gm-Message-State: AB4q+uGy+4QP+ZGu1QCTouv+sSaOXC+PnNrKxDPPTWMGTFv+bfW2JZYe
 FS8GTkq1aZrXx8TKMrKqjRGeAe3rlmMR+833CUw9sfYROvwoulCthAFGmI3LMasdh0es7opvVB4
 LBay/olpDsvAhePIOSTtJa/HlohDELPo=
X-Gm-Gg: AZFdTZelQUwyPjidUe0aixiAKizHymelDeJK3F1yJrnqsWsS+AplTw+2kbzBkgcx3mZ
 6vKguo2MPt0Q4xW8vdhPq8T1lHXhQB2wSJ3vX9vBt9F0MKOQVXE7AsxNeKNRikM6AB9zDKfSGiW
 apDvatRSsjJb95QNNFAr9OVThrSfmv3UzEUf9Ea9unhAyn/FVtWLYiB7Xcdzsf3zE5W6v7By5Dc
 zfACxn5+/VFs50lBbqFM+lyYxfdte6oCJWo5PnbzA9tfCqzUzi1cJcNaz2WioBKWlALxb/vMIY4
 yPwg/EJqorMfesAXEtHpAQCL210xh06RwEROFlzqZV+vw8otyq1rtffVjTaMcajeoTm0BOCUIjA
 NmVXjlZJx3io08Z7LgK07jz0g9dkaDt50HQKRY7DujGqoeqK/Z7oUvjFX7ouFmvLj1kCB7ElEQL
 DXk/3rsWLQSkBhMaOGa6ZX3NEdDPv6UVQlV+hxemMx/nU7rgCT7li9LA==
X-Received: by 2002:a05:6102:3f0c:b0:7cc:a3a4:2a04 with SMTP id
 ada2fe7eead31-7ddbfe5c9f8mr5096041137.3.1798500292585; Mon, 28 Dec 2026
 15:24:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
 <20261228224747.1196706-2-zack.rusin@broadcom.com>
In-Reply-To: <20261228224747.1196706-2-zack.rusin@broadcom.com>
From: Martin Minkus <martin.minkus@gmail.com>
Date: Mon, 28 Dec 2026 15:24:16 -0800
X-Gm-Features: Aa3M54r6yzQj5AbLBwcWm7ha5REAh63Qss8fidsItM_THubOvJnUhZjNHFWlmVM
Message-ID: <CAE4EYqPkRpjei0XBQcBdRnevFBpUKOwcDTNXuZKveNq2wVu1ZA@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/vmwgfx: Reset the device on probe if it is still
 configured
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: dri-devel@lists.freedesktop.org, bcm-kernel-feedback-list@broadcom.com, 
 linux-kernel@vger.kernel.org, Martin Minkus <martin.minkus@sonic.com>, 
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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

Hi Zack,

Tested with an unpatched old kernel (AlmaLinux 10.3, 6.12) and this
patch only in the next kernel (7.4.0). The old screen target table page
stays intact. Without the patch it is overwritten. Details are in my
reply to patch 3.

The page was filled with the test pattern before vmwgfx was loaded, so
for that page the result also covers the time between pci_set_master()
and the reset, which the review bot asked about.

Tested-by: Martin Minkus <martin.minkus@sonic.com>

Thanks,
Martin


On Mon, 28 Dec 2026 at 14:47, Zack Rusin <zack.rusin@broadcom.com> wrote:
>
> kexec doesn't reset the SVGA device, so the next kernel's vmwgfx finds
> it still using the previous kernel's object tables, in memory that the
> new kernel now owns. Setting up new object tables can make the device
> write cached resources back through the old ones, and unhiding the
> display while the old screen target table is still defined makes it
> reset that table, which overwrites a page of the new kernel's memory.
>
> If the device is still configured at probe, write 0 to
> SVGA_REG_CONFIG_DONE first, which makes it drop its object tables and
> guest-backed objects.
>
> Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
> Reported-by: Martin Minkus <martin.minkus@sonic.com>
> Closes: https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
> ---
>  drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> index 0f101aedb49a..78fa6a59a24d 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> @@ -995,6 +995,15 @@ static int vmw_driver_load(struct vmw_private *dev_priv, u32 pci_id)
>                 goto out_err0;
>         }
>
> +       /*
> +        * After a kexec the device can still use the previous kernel's object
> +        * tables, which are in memory that now belongs to this kernel. Clear
> +        * CONFIG_DONE before changing display visibility so the device drops
> +        * them.
> +        */
> +       if (vmw_read(dev_priv, SVGA_REG_CONFIG_DONE))
> +               vmw_write(dev_priv, SVGA_REG_CONFIG_DONE, 0);
> +
>         dev_priv->tdev = ttm_object_device_init(&vmw_prime_dmabuf_ops);
>
>         if (unlikely(dev_priv->tdev == NULL)) {
> --
> 2.53.0
>
