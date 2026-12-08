Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065FA606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nJp86pc/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68F9B10E4A0;
	Tue,  8 Dec 2026 08:55:38 +0000 (UTC)
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com
 [74.125.224.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBDD910E165
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 08:55:31 +0000 (UTC)
Received: by mail-yx1-f54.google.com with SMTP id
 956f58d0204a3-677d35fd1d2so4321944d50.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 00:55:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720131; cv=none;
 d=google.com; s=arc-20260327;
 b=qa0HUHGg4mrlM+duP+2bVOP35P85iA+I65K9+T48B7WwnLAgwkorKPhp21hFZspZsR
 QAK78UtzOH7/h/gEa9PtGEHTBYm3PRuBioWi/Gw+/GRgw7YhOfTq0Q36R7uMqVYTRHGk
 xTHABHwKGxnLCnaFegKfRnEdpHUWZGBGISEIUXc0ZD0H/scE2ntvIFjcmKI+og1l5/2F
 kuFv8f8qivo5O5d2gD+6TGwFldS3ekvEcxDkFzaIhJqAOpuXyAl6IdsmuKS0JgQN3VKE
 +6G9j7Zwljw3xUz38HUEifgUqXGEmmEOjfslmuzpNtaIDEKBOV+xe1qxePdi2YQjzXaF
 CxnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
 fh=wpnjg9Dhuse2hjwtXON/BloZ/IaGxFL7Ap9oTvput18=;
 b=cv3rjG3bN+zJEkO6CJCtDwHliB1mmU46/jSW+fJBNOX2jJg2eYh10ujNfIsuvK6PIB
 dhJ8encbM6QdClG8ky5klZb95t04SpFX/BkRJktrrZUvTb8Gs8N8J2sGQWUjxJNoCrN6
 0V9G75z63ebMl2A1aRAGbKUwQUWMNNJkVkYpphQG72Bo9lr+kP2/67DzVuwwtpXD0FdJ
 BawRG1c0SagsbOYpoI0dp6H+d+o1cL2bsZ0ptvOnccj8sl/Fkj8UCbaWjRE+Nydos23P
 k6WswjIDnfCNiO9DJXR5khCdqo/eB/nwFDNLs1XLtIj/kF7cqqmOtpvIHJ1bM+fJmRD+
 zUhg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796720131; x=1797324931;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
 b=nJp86pc/y+OfRIRiDjeBaoEi8zUKEix3DX7K11ETT0JhKOiUwewZEJiZxPYpBTNXX4
 E4g/jk/h2jnxLzp6QyKqe6EiYrK1CTR/9PaPlUFnwkuTp8TwQ/94c8WUr4BNJPGfxuLr
 /GfWoYb0Z1fSls5jLQuuovlxnPKHS4WMvJqfE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720131; x=1797324931;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
 b=qocYpTMk++YK/6Ennq9WWP1VxboiijZHgEyvRiJ53Ix63DjEGdmVOEX/1w2+4MfvC6
 nQN+uWhVKq9KFBznkzB5dvwiZu554KMgbaCHne7OD6aSMnY+clGzOOs39GYc6/lyVzld
 lT2y24IgoL59ADv2DMjQNRE2GnNnbrorkzZd+RDiEg8v542zLe0qme/RXL2zGgYU1/cp
 NOlV2R7Yq+v5H5CWJnePfstcPvGXhG6ZhHInPD6j41//za24eTSsSgt23QEZNrxTt68X
 qc3MJH4cnlZUydKulO4WNF7/8Tisx7JKiq358yMwlHwFcZK208hDDwiA3cHMt4sVwvjM
 cDWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHjuY3CkO1TzJpExH+z/WVxOiQtCCHqXrpZppcV6hY203FNbFzUj8s1baPg4IwwajYz00xKlM3ddqM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHwvuwOCyS6ZzWA2g4FOU+yDvynibdbnq7UIKZGNlFad6sIYBQJ
 jYLQfm0w8xk0VEQruHpsoS05yHhMxDMl2LvWny3GWiZf0b0kMui9q3/bCmC6Hkjkbnfw+fzPk5G
 aQ4sh95CQf6R3YX5Rgo4933xAJbmCQ4dfZCYSc8ve
X-Gm-Gg: AZFdTZet0tISM4E+LsqZNvoZcCP4GHk32wbnKhGu5NHqcX/e/GW8UPt5YHg0GRHG40w
 IJC93Z4aSV/0ShEfV7YQN1j2RMxnzoRLVPsmiApBMrwrHv5CO9seNbY2di8D/OONyQxqG7pM/ov
 nbdUXgiUQlk6DYFUX1qqz9JxChtIGpy5NzPBqi+VMewAC+XWhDCqqo+vu3NNzzWbBTRwqNHjLlE
 bUSjMbCU6j2vmKoDgqB1mxWxia1HM2uDHUAxmh+mZUsgyXHfVQMSvIUln7RCne90Kkn6pvJpKy1
 Uzt6linbCqxJz5SW3FVc6C9estuF+qsl+WFtoy+hihasKEw+yyNX25nk0yoOxUrTKvPWkKWXI7S
 ZD61sPr7L4mcXPUXjPjSecPE+n3rUOBEOQVjULg==
X-Received: by 2002:a05:690e:144b:b0:67d:bbf9:11d6 with SMTP id
 956f58d0204a3-67f7241ca97mr5192095d50.60.1796720130851; Tue, 08 Dec 2026
 00:55:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123072951.2239442-1-wenst@chromium.org>
In-Reply-To: <20261123072951.2239442-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 17:55:20 +0900
X-Gm-Features: Aa3M54q_QuGNNzVMpoYRvTGb9DEhXBc5Wj1TVmmU2aZUdQrj-wdIJMQE3jVoJpk
Message-ID: <CAGXv+5H+RP6Q5p_e_eReLnqE54m_e0Zsw0sG5OrP7=YqRvp6=A@mail.gmail.com>
Subject: Re: [PATCH RESEND] drm/exynos/gem: Drop extra "0x" prefix in front of
 "%pad" format
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Inki,

Ping?

On Mon, Nov 23, 2026 at 4:29=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org> w=
rote:
>
> The recent size_t format string fix for exynos DRM driver left the "0x"
> prefix in front of "%pad" format around. Since the pointer format output
> already provides "0x" prefix, this ends up adding an extra prefix.
>
> Drop the redundant "0x" prefix".
>
> Fixes: 3470274dca48 ("drm/exynos: fix size_t format string")
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_drm_gem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_gem.c
> index 0208c9259572..acb8def747de 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_gem.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_gem.c
> @@ -80,7 +80,7 @@ static void exynos_drm_free_buf(struct exynos_drm_gem *=
exynos_gem)
>                 return;
>         }
>
> -       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(0x%pad), size(0x%zx)\n",
> +       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(%pad), size(0x%zx)\n",
>                           &exynos_gem->dma_addr, exynos_gem->base.size);
>
>         dma_free_attrs(drm_dev_dma_dev(dev), exynos_gem->base.size, exyno=
s_gem->cookie,
> --
> 2.56.1.831.g720f3f5937-goog
>
