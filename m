Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAC0606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PITZAnPo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC2331125DD;
	Wed, 16 Dec 2026 09:04:27 +0000 (UTC)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com
 [209.85.218.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E399F1125D6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:04:20 +0000 (UTC)
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c567956a12fso57655966b.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:04:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411859; cv=none;
 d=google.com; s=arc-20260327;
 b=HRhgpc8BtPCMEl2r2BTgzbNGG1Z4lgj4iNVnEoPil43d60GMw3VBXPUS5gIrh84378
 g0cJdfR0nDKZsZ9N5vCaP0gi+aaJ6p5I/xtt39WY/3m8GzcEjGX4PnLOyAddb6+EHm/F
 KNuaF43ZDo2+iGBtWrofJFDXnEPZCeQjdTW0c9+R5i1Ue8deC3oLDZD561DeeEsEwu9E
 cI9swT4h2jfQNpagk7VA8qGKIl54L4mXfIIUnbggWMyfEcs4ZeAFpHSGEAr24pFIdQi5
 S07Fxvs/7p4uBknzY0Abr9bZ1dw8cPIVbyoKVxgiSPJ2jds25FpFAKIAG/eRNsmFaoq5
 vyyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
 fh=Q37kXebipeUJiGsUnaj4wx3d4XUxXbJx90EUUlSIVkc=;
 b=c2ibUBOLdToe9qAPxxTED1ZPj3Xdu8MlTiNp+Ge8J1Sfy71d79+tHgmGG5jV4q1rdT
 kB767vNv6+u3rikkRLlCxtA0+kwOS9IQ+n6yD6FA3DHOd6yXU3MyWdJIu0Wum2nE9FDs
 5unFGb80Nc1c1dByQ5G2RdhEwn1XSLpQX4H6lIiZQqV2B0puByVp+HJhnVTKcFSuVnHK
 av9BssKWZUZr2idBCPn2KoNdIopn9aTmQybjZjKqsSNmoM/d/YDbQiiUXt2VSDfP6JfS
 3Ef6TWcVbPVeEn5THcjV/6J2JO4pPu82xNkd/r0GCTTzYAXUM3y9UW6sLT9rBp2pWL5y
 99Ug==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797411859; x=1798016659; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
 b=PITZAnPouGgCKdmdvr4zR78VOfZdBCLAJbfFab1oS6XmmLi7MGguPGhQRCXrkOvduI
 wt264jQ5Nt80EKwxwuW2/9FD1VBIAnaF+IiUt0naBEdpNT0g/ut42OTgETnY/DGe470k
 9yzythrwxbbzwPqrjr5fr8QEtkC6Krrr+uhA43RZ68ChfXydb8UbDHY7wzcXhjtGagDz
 9b1WXqrzuKh2SpM7MvrP2ENajt+o7dzlX7YtYPp5KmvCRafp/M5hIJd0mX4ibKUBl8Xu
 +mqlip4794fD1cqQkMp259xQT0H6mTge/7dy1NkSkMkd1M+mG893DwUxAvXUTrIfqObe
 fb4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797411859; x=1798016659;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
 b=E93wa/NgxGRRev98xrnON100Mc3lkd1vmq+O/1rFb5hL9/E9yCWK0cHP4eds/meT9d
 WRqO0/xie+9sazqVYsiITU6ja29Vkf9yDhQBeJW5weCH2tIMfylro8lFcJ/MsW9RWM3o
 ZPiHo7LzvQ0Xc5Ipr5mxNDeTrIGQhqigVhLrw17zINwx6GUt3IOkv0ZSxE1D2xHwtqlS
 6lixWAoIVNXenaCZigKUVUgmAq0PR5xnL6dvcU3feHo7O3w7c8CxnGhC4KSaQW7Iov9D
 7m3LLgcNWLfGM5cbTJ3FR2O1IxpWkM/sgbwd45KEU1WCMUesyzxRv2FNHsOnsscb1CxD
 SVEw==
X-Forwarded-Encrypted: i=1;
 AL+hErFhvjHnt1fG/lHrUith+/0JbWR0sNZczHa8Vxq3YSnyPldRwgdfxgXavdcgnhtXRvL00C48BW9iAQo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEul+gfdgjZq1AQG3rsfHKlZ7I2oZwlewCkyxYHnxpCq7Old84n
 l/HxrXRQNfDI/sudnSO9pW/Z8u1TaLzyQ/3aA+76OmnfCYmPgp4Qp1K9iDD/V99r212j1rRBZqA
 I46q4qiFViR1yxDZGhFe2/oo67LYONojYjMqpQg/TzQ==
X-Gm-Gg: AZFdTZcZMyCJLJ6VPNZZ/mEX8LMKB0HEMnk0yxFWoZ0VfWXj2L53xLqiBkg8SzFBExd
 RK44qLMYUySnwVVRcc3awSZQx1QLtelupao6WEPPwpa//Q/DbXI0/Bm5QkFYWUGhJkKaysOfQac
 pkA0g0bvJIo4/6T/qo90kgsN/9hp6GDFzVpjB+x5DVtozzNMkGtnjch45YRmx3qxX80//IcV6zI
 xR2NdWc8U/62saqMs4u0K8lDv3Zhq/bbVmnldbS7zne26UW2+TwPhOjVLRb2oFqDA9GuLtLj+Kc
 vbhxL/mMelgxBdYMkhOKx0G34mEHf5DmWOvcG4MoT9I8DdNQB3xcID4/U9pYqhS1XKh7mclYkgD
 ZsgYXrxL8/p/N/3b5zzmY6KYf5HL5Z2YAgZpoX0J2w2lkJlT5ZPNKHwN51QYVQd5aCgyjH6TWOj
 hj548qqwoI0jjB
X-Received: by 2002:a17:906:d554:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c56751cf158mr106730466b.48.1797411858872; Wed, 16 Dec 2026
 01:04:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216084621.861491-1-wenst@chromium.org>
 <20261216084621.861491-2-wenst@chromium.org>
In-Reply-To: <20261216084621.861491-2-wenst@chromium.org>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 16 Dec 2026 18:03:40 +0900
X-Gm-Features: Aa3M54o00qqeQ4fB5-VA6OoZ2CwUjPQbXCUJRfD_zwR4ezisUcy927loAdlItQk
Message-ID: <CAAQKjZM5ESUQ_BcxA1dox4i8mYNp=n=ywoMiV6fYiD0=iK2D9w@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/exynos: hdmi: Move mode_valid to encoder and
 replace mode_fixup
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

Hi,

Moving mode_valid to the encoder and dropping the fallback logic
resolves the issues I raised in v1. This looks good to me.
You can ignore my review comment on v1.

Thanks,
Inki Dae

2026=EB=85=84 12=EC=9B=94 16=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 5:46, =
Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> hdmi_mode_fixup() currently scans all connectors looking for one whose
> legacy connector->encoder matches the HDMI encoder, and falls back to
> copying the first valid mode from connector->modes into adjusted_mode
> whenever the requested pixel clock is unsupported.
>
> This causes several issues under atomic modesetting:
> - On an initial enable from a disabled CRTC, legacy connector->encoder
>   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
>   validation on the first modeset.
> - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
>   ->mode_fixup() even when neither mode_changed nor connectors_changed
>   is set. On a subsequent non-modeset commit that includes the
>   connector, connector->encoder now matches and hdmi_mode_fixup() can
>   silently replace crtc_state->adjusted_mode without triggering a
>   modeset, leaving hardware state (such as Mixer's MXR_BIT_INTERLACE)
>   out of sync with adjusted_mode and skipping
>   drm_atomic_add_affected_planes().
> - Even on a real modeset, substituting a fallback mode into
>   adjusted_mode leaves the HDMI PHY and timing generator programmed for
>   the unadjusted crtc->state->mode (failing the PHY configuration
>   lookup) while Mixer uses the fallback adjusted_mode, and traverses
>   connector->modes without holding dev->mode_config.mutex.
>
> Move hdmi_mode_valid() from hdmi_connector_helper_funcs to
> exynos_hdmi_encoder_helper_funcs so both mode probing (via
> drm_mode_validate_pipeline()) and atomic modesets (via
> drm_atomic_helper_check_modeset()) validate the HDMI PHY pixel clock and
> reject unsupported modes cleanly. Replace hdmi_mode_fixup() with a
> minimal hdmi_atomic_check() that drops the broken fallback loop and only
> calls drm_mode_set_crtcinfo() when mode_changed or connectors_changed is
> set.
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
>  drivers/gpu/drm/exynos/exynos_hdmi.c | 65 +++++-----------------------
>  1 file changed, 11 insertions(+), 54 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb..149dcd9492df 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -930,10 +930,10 @@ static int hdmi_find_phy_conf(struct hdmi_context *=
hdata, u32 pixel_clock)
>         return -EINVAL;
>  }
>
> -static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connec=
tor,
> +static enum drm_mode_status hdmi_mode_valid(struct drm_encoder *encoder,
>                                             const struct drm_display_mode=
 *mode)
>  {
> -       struct hdmi_context *hdata =3D connector_to_hdmi(connector);
> +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
>         int ret;
>
>         DRM_DEV_DEBUG_KMS(hdata->dev,
> @@ -952,7 +952,6 @@ static enum drm_mode_status hdmi_mode_valid(struct dr=
m_connector *connector,
>
>  static const struct drm_connector_helper_funcs hdmi_connector_helper_fun=
cs =3D {
>         .get_modes =3D hdmi_get_modes,
> -       .mode_valid =3D hdmi_mode_valid,
>  };
>
>  static int hdmi_create_connector(struct drm_encoder *encoder)
> @@ -993,59 +992,16 @@ static int hdmi_create_connector(struct drm_encoder=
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
> -       struct drm_display_mode *m;
> -       struct drm_connector_list_iter conn_iter;
> -       int mode_ok;
> -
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
> -
> -       if (!connector)
> -               return true;
> -
> -       mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
> -       if (mode_ok =3D=3D MODE_OK)
> -               goto cleanup;
> -
> -       /*
> -        * Find the most suitable mode and copy it to adjusted_mode.
> -        */
> -       list_for_each_entry(m, &connector->modes, head) {
> -               mode_ok =3D hdmi_mode_valid(connector, m);
> -
> -               if (mode_ok =3D=3D MODE_OK) {
> -                       DRM_INFO("desired mode doesn't exist so\n");
> -                       DRM_INFO("use the most suitable mode among modes.=
\n");
> -
> -                       DRM_DEV_DEBUG_KMS(dev->dev,
> -                                         "Adjusted Mode: [%d]x[%d] [%d]H=
z\n",
> -                                         m->hdisplay, m->vdisplay,
> -                                         drm_mode_vrefresh(m));
> -
> -                       drm_mode_copy(adjusted_mode, m);
> -                       break;
> -               }
> -       }
> +       if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +               return 0;
>
> -cleanup:
> -       drm_connector_put(connector);
> +       drm_mode_set_crtcinfo(&crtc_state->adjusted_mode, 0);
>
> -       return true;
> +       return 0;
>  }
>
>  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> @@ -1580,7 +1536,8 @@ static const struct drm_encoder_funcs exynos_hdmi_e=
ncoder_funcs =3D {
>  };
>
>  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_=
funcs =3D {
> -       .mode_fixup     =3D hdmi_mode_fixup,
> +       .mode_valid     =3D hdmi_mode_valid,
> +       .atomic_check   =3D hdmi_atomic_check,
>         .enable         =3D hdmi_enable,
>         .disable        =3D hdmi_disable,
>  };
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>
