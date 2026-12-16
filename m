Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7BD606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7VfPrZT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E143A1125BF;
	Wed, 16 Dec 2026 08:50:13 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A52E1125B3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:50:08 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c5678b92ac1so43059466b.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:50:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411006; cv=none;
 d=google.com; s=arc-20260327;
 b=R+IHZH8nL713kwe/SZanh0fgnBYAe3qZucQHY2iyuvAoPFtoo+zAa0zDNEJUHiPWKb
 +pGA8LbgpvE4xdzpu74rLmp7QIUfb9PCcxSyotrGnyRM3N0RybGk5kIzvrjO4SAmU+ao
 3qeENN0BEuNfYhur5ntMZtaMEJvZi03+HFZww2v6RJPG0Kvi/XYYM92YzpBAi+h4MlrG
 +eDv9DKtMqW/niZIqD2LpuEL02MkZ1VxoE4wYHy9SF3BP/vWe7fq4a3A4PGDecsKtfKP
 5BMO3cNC59jZiLzwNc4w/gJioE1S3W3fk046M/6Me0fiG3RGGbdkJIz/uz5RFTcTN5Ct
 az1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
 fh=zHoLFoYbiBMpp2inklOHtxVmi5nx3CiR9E88WvofmiQ=;
 b=CrElE+KVV9BM/BYmcpOmxH0MmGJtECag5+dYkSyS4R0HlS1r7Idh4dJ/mbAyGQHvEe
 dl3g1dl+B9LDdNdI9i7tzvzDexm+R/yR2Yy1dVmpNtLHQLCRsVFjFTjiGsv11SWYstjX
 Pv3ogN5AN6ZFlxyAL0K1Cfj5veqCXi2Pdvx2qavs6wycmhCPKH7BxFTALAlg2xAYTBqd
 OV1S8/7eBywCz/+fOpYSq9bqO6a3PSExw+ME973PMdCESMnRbz2O0AOfmmnUjWPuL9Dh
 TrmEFYZPTnyB8oRQ3TGhrJqJ3zSFgyX66t0RK2yM2HzQJqIu/LgPsMoYhy4RttfdEbnm
 tgAA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797411006; x=1798015806; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
 b=q7VfPrZTPRUern4J4YIbifa/j2hg/zpH5aO8cQSYWrZ/p1UgiirBvf+w92zGNgaUi3
 sQnxy0K/ReLaddCdkMN+cOaWyLvwStcCYPXlG4ip9yqxu2mXUBjuAf/SGiKAIFUP7QsY
 airzuqSOjva9y2T5TtxC/aWOFBRdt5vxK+bZl8HtLyfYX1qd4XYsY2GBXRjDYFVB0aNv
 KFDsB8v6RqFC9viIb6ZCicVb8i9VV24WsbbGQfP5B0Cc1JrRarkQpK9Sa331BBQhqNDH
 1hv+aFd1vN1iQsjtbC1RJQPNuRXPKJ32pgo9xhlUTqGm5VpqtgjMXxsvNVY2ZcAUJtcs
 J8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797411006; x=1798015806;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
 b=QzsXKe6KYEtZN9Bw99vLPof/xAvTe/9wx9jA/W1TzBtKwrvlVKAFVQcpJUY5ltk0JN
 u3p6SWaoraz95LNTdeFp7zX/3KM92J8KWWsSf0cvl2gL9/sBE/tvJYy5hFX44aTjD+xB
 KmByowfjhMl9xwABO5Cij5l9nYw0YgOD+Ug+NF0NERlNrWhZFD1y/n3BuvGG2A3k77Ku
 KscYdnqctbAjVA9fVol+PqrHOCOrESxNbJjPSXgeYaxvdmD/GwBS0u4576+PQzZSorJW
 ihXZwG9NRHwcIwu7MnX1jRfofGCOEDriwm3B/2z+mODHkmQpWog0sTDfyKteaOosdRZ/
 3uew==
X-Forwarded-Encrypted: i=1;
 AL+hErG4dZouGvokiB4P2SbcS2/DT2KeroKyq8WjUR/c0MLO8bw8h8wRhO+i3E8oadQtYSGd8a9SEFucYk4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFU4kuwLWr2T/8UgcpDZb60K8/BlaUSTJVVSbuxF/rIyk93vmeo
 WlfiRwwWzc4b4gLl+UEneKM1bm0rUs+LRS+vik37kfp5h/8zUWFcOm2uHLXZXpV16rEqFm4y64J
 0erQbMCKCYALgC8C3HOpNqQDnXl7c/4g=
X-Gm-Gg: AZFdTZfoh4WwO3YlGk4biMdxz1GRbSnapRqt2JpaXxiGOupZyw7dgxi4n+Ve0rrUXLs
 eGnUiS/iiI5JRgUUghS7l2iAXyUhUhPsXGjVj41KY+iokfJ/beG+VM6cwG85WQcK+r1LyhN3cg/
 g0W0H6NjejtGBU1ia6bish//aq3w/8bm8nId/r+1bKB90NEwOo/a5LsmxYsN/JwhivwVTUHvaVM
 wSxLbT+LW/5IIzQ1O/c7gVK2X+cqe2+lRi2gYUN0Qvk/qXjfxajUOIrJ0NAk0H9jpFgJhG20v6m
 ayKyPB9sJBbhkPmZTJ3qrqOxheBkZWNwzKgDKGtITM2gKMih7wURxwMLSpD9QE6CrLxk+ACbM4L
 5HI5H8o2nAz50wMlRetBNWJ57y72I8B2160Z0kv3JDPrzaQDnrdVq5ijDdJc2NgonkdliuIQs6G
 rA9bIbZbKjyq977w==
X-Received: by 2002:a17:907:e98b:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c5674ff9e4cmr97096466b.13.1797411006317; Wed, 16 Dec 2026
 00:50:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215072415.2975393-1-wenst@chromium.org>
 <20261215072415.2975393-2-wenst@chromium.org>
In-Reply-To: <20261215072415.2975393-2-wenst@chromium.org>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 16 Dec 2026 17:49:26 +0900
X-Gm-Features: Aa3M54ouXAvwPUDbZECSchlSMxyoj1B7N_CCXT3R-EJiNJ9CXpT-8Hy5cCSBXfo
Message-ID: <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to
 atomic_check
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu Tsai,

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 4:24, =
Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> hdmi_mode_fixup() currently scans all connectors looking for one whose
> legacy connector->encoder matches the HDMI encoder, and runs on every
> atomic commit that includes the connector.
>
> This causes two issues under atomic modesetting:
> - On an initial enable from a disabled CRTC, legacy connector->encoder
>   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
>   adjustment on the first modeset.
> - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
>   ->mode_fixup() even when neither mode_changed nor connectors_changed
>   is set. On a subsequent non-modeset commit that includes the
>   connector, connector->encoder now matches and hdmi_mode_fixup() can
>   silently replace crtc_state->adjusted_mode with a fallback mode from
>   connector->modes without triggering a modeset, leaving hardware state
>   (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode and
>   skipping drm_atomic_add_affected_planes().
>
> Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
> directly instead of scanning legacy connector->encoder pointers, and
> return early when neither mode_changed nor connectors_changed is set so
> adjusted_mode is only modified during actual modesets. Also call
> drm_mode_set_crtcinfo() after copying a fallback mode into
> adjusted_mode.
>
> This bug was identified and the fix and commit message were drafted with
> an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
> arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
>
> Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config =
helper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
>  1 file changed, 14 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb..a961bf3718e3 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder=
 *encoder)
>         return ret;
>  }
>
> -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> -                           const struct drm_display_mode *mode,
> -                           struct drm_display_mode *adjusted_mode)
> +static int hdmi_atomic_check(struct drm_encoder *encoder,
> +                            struct drm_crtc_state *crtc_state,
> +                            struct drm_connector_state *conn_state)
>  {
> -       struct drm_device *dev =3D encoder->dev;
> -       struct drm_connector *connector;
> +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct drm_connector *connector =3D &hdata->connector;

Using the HDMI connector directly fixes the first enable, when the
legacy connector->encoder pointer may still be NULL.

>         struct drm_display_mode *m;
> -       struct drm_connector_list_iter conn_iter;
>         int mode_ok;
>
> -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> -
> -       drm_connector_list_iter_begin(dev, &conn_iter);
> -       drm_for_each_connector_iter(connector, &conn_iter) {
> -               if (connector->encoder =3D=3D encoder)
> -                       break;
> -       }
> -       if (connector)
> -               drm_connector_get(connector);
> -       drm_connector_list_iter_end(&conn_iter);
> +       if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +               return 0;

This early return preserves adjusted_mode on commits that leave the
mode and connector configuration unchanged.

>
> -       if (!connector)
> -               return true;
> +       drm_mode_set_crtcinfo(adjusted_mode, 0);
>
>         mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
>         if (mode_ok =3D=3D MODE_OK)
> -               goto cleanup;
> +               return 0;
>
>         /*
>          * Find the most suitable mode and copy it to adjusted_mode.

The fallback below walks connector->modes. That list is protected by
mode_config.mutex, which the encoder atomic check need not hold.
Connector probing can sort the list after dropping the connection
lock. If we keep the fallback, how do we protect this walk against
reprobe?

> @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *e=
ncoder,
>                         DRM_INFO("desired mode doesn't exist so\n");
>                         DRM_INFO("use the most suitable mode among modes.=
\n");
>
> -                       DRM_DEV_DEBUG_KMS(dev->dev,
> +                       DRM_DEV_DEBUG_KMS(hdata->dev,
>                                           "Adjusted Mode: [%d]x[%d] [%d]H=
z\n",
>                                           m->hdisplay, m->vdisplay,
>                                           drm_mode_vrefresh(m));
>
>                         drm_mode_copy(adjusted_mode, m);
> +                       drm_mode_set_crtcinfo(adjusted_mode, 0);

This updates adjusted_mode, but hdmiphy_conf_apply() still looks up
state->mode.clock. The check can therefore pass with a fallback mode
and fail to find a PHY configuration at enable time. Could v2 validate
the clock the PHY will use and return -EINVAL if it is unsupported?

That would also let us drop the fallback walk. If we keep it, the PHY
and HDMI timings both need to use the selected mode.

>                         break;
>                 }
>         }
>
> -cleanup:
> -       drm_connector_put(connector);
> -
> -       return true;
> +       return 0;

If the fallback stays, please return an error when the loop finds no
usable mode. This return currently reports success in that case too.

>  }
>
>  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> @@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi_e=
ncoder_funcs =3D {
>  };
>
>  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_=
funcs =3D {
> -       .mode_fixup     =3D hdmi_mode_fixup,
> +       .atomic_check   =3D hdmi_atomic_check,
>         .enable         =3D hdmi_enable,
>         .disable        =3D hdmi_disable,
>  };
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>
