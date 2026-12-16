Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFAD606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OMyGKqIA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C3F01125E2;
	Wed, 16 Dec 2026 09:07:56 +0000 (UTC)
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com
 [74.125.224.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92A331125E2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:07:50 +0000 (UTC)
Received: by mail-yx1-f53.google.com with SMTP id
 956f58d0204a3-67990a45e02so1807724d50.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797412069; cv=none;
 d=google.com; s=arc-20260327;
 b=NkoXADrbA50EpbMKe+KEJp4p1Zm16rqh1DLln82dI9Nb5R2Y+bCkO8QoapxOrm4XOV
 fBer44wgA7iJLZlHwPqGkAxr/ndAowyg2miwVwjvnyAbm6iA79wxgxi1cSlrsIPS5SkA
 elMLUq3aaQAGNqVoIf+YOsIe3eFT6BciYcv5F4j2jwpDFI43EQ/RdmSR3cOYzNem3Jsu
 lHSpJzYk6X6SpwuXANeBfsOpqWbvLCcp7+nCQ6ERlg+MjHQ9N9gk7UZe8PlxstY6WR/m
 oOMXPLJ+a0gbOsl3rh0Cj5nug88mXtV79paRn0QZV3+UHYy5pqKtCTTIqhTltQyYXTbC
 HEEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
 fh=/EMsCiKaR38o/ak5s/z17bnCZprlHWLXWUCYNrIN2y4=;
 b=o+c+C79dFkFRuzHWGQl/LcZEwuxKiJFVFTT0G7SVa2otBKHiyFXFtIf3/CHH8h3VGi
 U9/AG0OFn7MeaIQ29/ygmu/BeguNCwzU/suAGp3C88wDhTYHViigFyUGYCyoiAvDdvc8
 plczHXsgMl3zgzz2SvlYTWrGDwYfT+vlOMTzYC9KuLneJDtWAptH5w1MU9cyPmHLFGQA
 BO/xwDX4tOhKuH6w7gqC0O5uJYxm4X/qxSiKu4ugCUBUBZWXYp2H01QsCVHs/T4TZKdB
 /6gLVu0RPJtSIUz2V/od3ySOnkCwpaN4H0Se523NjCloXQlHFpdtnc35Kxrma5IoOBQx
 YfgQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797412069; x=1798016869;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
 b=OMyGKqIARDpTcXs7fy0SZ5XJ4Aow5mRRC9epmk5V1qmp85pp5LFUgnAvm+BCa+meJX
 Zg5J9n0zeuhkOecxfHKOMmjDZ7+EtVXx1NMa3IkwlnobqPwGOIQrzP/YQVrpN04v2+qd
 YIHkt6omEbTU4mx8ssyaFKw1EZeL8cwAv8vgM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797412069; x=1798016869;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
 b=y1cTqWgD8dcEgETohnBOPLR2Xyuthq0NLNH7cFJLZ1+LivygcGwcdxszZarWBIbsjE
 GMmQiDdi0XZQz5FFthfudyoLcvylW2nPvNp2nAc0cY2NcoZRd2I/m/b9bx4m6TMSJJgw
 wEPtI8CcC7qaOCpOb/29jLbol6zqjpIPAiXamg56l0aDofMQJIGd35wOdmaJXT330Zz/
 7DEjEWs0T+lCRQKzbLasFD+uMhG69DCyWku1lJl4kkewGMFETdFnHtFrJYec0mFwcyte
 x3YK0MrFrzGd4rh8QkloXjaQYG6h3S4OFVIMidN9uU5nKwMIQj9fp03+TYnhRBXv5m11
 jO1w==
X-Forwarded-Encrypted: i=1;
 AL+hErHu+P0Azyj19D+z1ut4/qerby2B2m4WabyQVoKW52QFDrsgr9WzQslZokMZioXh9eNPqVqFAvevLqA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHwfm2iIg23ttXtK0jaXjcgzf88VUYxzPYg/LVJhEKr2PwLxn3u
 +H3ACbQAl3z31yWSuwc8Ef0ey/AU/fj0N9+C8LLbqd9hdhNiRTGnhQ7tsxIMhzJIiPhUOkmAkDc
 5GdMFo1+0LYOl3jBE95yx/QtZrQzsrknWpC/OZMc9
X-Gm-Gg: AZFdTZfsgkYNKkGzYkJ0TlR07A8n4liCCX/R5dI3jtq3XIfb6eOGiwRA9rwyBdZFXjF
 HVdE4sQQp+lqoPeUnA2ZsosyRmzgb3t/o1NUXcP/JBfkUd1NQi6NEJFFE0J/sIFuvEoH9KwrIa3
 +vU9Zh+MUApmTfpl8wMkhBacJVL0OMDbcFcmii4UwfaP9UKtcPPrGrKVC6pGsF3W5DBfS7Sfgv/
 n9AY+VzV+NiZkT+CUzlxYDs28YMLxXFJ/i0F0Y15z3tFm0zemuViv3sZea8pXodT2EoDjU0JdMe
 t333SDOcXgaraKxC5Y0CWCtlLkjKlZ1ZhSENiLX9OYW1E+fqtm8IERK817qh2l9Gyq/B5O487ru
 oEQHLmYPND0m9xO15P51X07UEBIStYzp22TpzfL5Nx0p/yIPm4Le+boaWktQfbPjYThKhGrLjts
 Yp4I3iR6KNxyZw
X-Received: by 2002:a05:690e:4193:b0:67d:c29e:944e with SMTP id
 956f58d0204a3-680a445da40mr591527d50.48.1797412069508; Wed, 16 Dec 2026
 01:07:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215072415.2975393-1-wenst@chromium.org>
 <20261215072415.2975393-2-wenst@chromium.org>
 <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
In-Reply-To: <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Wed, 16 Dec 2026 17:07:37 +0800
X-Gm-Features: Aa3M54q0eIKBDOvUiU3Da--5W26GtUy7paIfuPiaUthegwYcBFZs8qWDulUsXe4
Message-ID: <CAGXv+5EfD8Cyze3Pzqx36NtgSHyf_3=FooCSVFhDYYg-89Ti4A@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to
 atomic_check
To: Inki Dae <daeinki@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:50=E2=80=AFPM Inki Dae <daeinki@gmail.com> wrote:
>
> Hi Chen-Yu Tsai,
>
> 2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 4:24=
, Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> >
> > hdmi_mode_fixup() currently scans all connectors looking for one whose
> > legacy connector->encoder matches the HDMI encoder, and runs on every
> > atomic commit that includes the connector.
> >
> > This causes two issues under atomic modesetting:
> > - On an initial enable from a disabled CRTC, legacy connector->encoder
> >   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
> >   adjustment on the first modeset.
> > - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
> >   ->mode_fixup() even when neither mode_changed nor connectors_changed
> >   is set. On a subsequent non-modeset commit that includes the
> >   connector, connector->encoder now matches and hdmi_mode_fixup() can
> >   silently replace crtc_state->adjusted_mode with a fallback mode from
> >   connector->modes without triggering a modeset, leaving hardware state
> >   (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode an=
d
> >   skipping drm_atomic_add_affected_planes().
> >
> > Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
> > directly instead of scanning legacy connector->encoder pointers, and
> > return early when neither mode_changed nor connectors_changed is set so
> > adjusted_mode is only modified during actual modesets. Also call
> > drm_mode_set_crtcinfo() after copying a fallback mode into
> > adjusted_mode.
> >
> > This bug was identified and the fix and commit message were drafted wit=
h
> > an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested fo=
r
> > arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
> >
> > Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_confi=
g helper")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> > ---
> >  drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
> >  1 file changed, 14 insertions(+), 26 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exy=
nos/exynos_hdmi.c
> > index ad36446c6bbb..a961bf3718e3 100644
> > --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> > +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> > @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encod=
er *encoder)
> >         return ret;
> >  }
> >
> > -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> > -                           const struct drm_display_mode *mode,
> > -                           struct drm_display_mode *adjusted_mode)
> > +static int hdmi_atomic_check(struct drm_encoder *encoder,
> > +                            struct drm_crtc_state *crtc_state,
> > +                            struct drm_connector_state *conn_state)
> >  {
> > -       struct drm_device *dev =3D encoder->dev;
> > -       struct drm_connector *connector;
> > +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> > +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjuste=
d_mode;
> > +       struct drm_connector *connector =3D &hdata->connector;
>
> Using the HDMI connector directly fixes the first enable, when the
> legacy connector->encoder pointer may still be NULL.
>
> >         struct drm_display_mode *m;
> > -       struct drm_connector_list_iter conn_iter;
> >         int mode_ok;
> >
> > -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> > -
> > -       drm_connector_list_iter_begin(dev, &conn_iter);
> > -       drm_for_each_connector_iter(connector, &conn_iter) {
> > -               if (connector->encoder =3D=3D encoder)
> > -                       break;
> > -       }
> > -       if (connector)
> > -               drm_connector_get(connector);
> > -       drm_connector_list_iter_end(&conn_iter);
> > +       if (!crtc_state->mode_changed && !crtc_state->connectors_change=
d)
> > +               return 0;
>
> This early return preserves adjusted_mode on commits that leave the
> mode and connector configuration unchanged.
>
> >
> > -       if (!connector)
> > -               return true;
> > +       drm_mode_set_crtcinfo(adjusted_mode, 0);
> >
> >         mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> > -
> >         if (mode_ok =3D=3D MODE_OK)
> > -               goto cleanup;
> > +               return 0;
> >
> >         /*
> >          * Find the most suitable mode and copy it to adjusted_mode.
>
> The fallback below walks connector->modes. That list is protected by
> mode_config.mutex, which the encoder atomic check need not hold.
> Connector probing can sort the list after dropping the connection
> lock. If we keep the fallback, how do we protect this walk against
> reprobe?
>
> > @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder =
*encoder,
> >                         DRM_INFO("desired mode doesn't exist so\n");
> >                         DRM_INFO("use the most suitable mode among mode=
s.\n");
> >
> > -                       DRM_DEV_DEBUG_KMS(dev->dev,
> > +                       DRM_DEV_DEBUG_KMS(hdata->dev,
> >                                           "Adjusted Mode: [%d]x[%d] [%d=
]Hz\n",
> >                                           m->hdisplay, m->vdisplay,
> >                                           drm_mode_vrefresh(m));
> >
> >                         drm_mode_copy(adjusted_mode, m);
> > +                       drm_mode_set_crtcinfo(adjusted_mode, 0);
>
> This updates adjusted_mode, but hdmiphy_conf_apply() still looks up
> state->mode.clock. The check can therefore pass with a fallback mode
> and fail to find a PHY configuration at enable time. Could v2 validate
> the clock the PHY will use and return -EINVAL if it is unsupported?
>
> That would also let us drop the fallback walk. If we keep it, the PHY
> and HDMI timings both need to use the selected mode.

Indeed this is what v2 (sent a few minutes before your reply) does.
The list is no longer walked, and invalid clocks are rejected in
hdmi_mode_valid(), which is now an encoder callback.

v2: https://lore.kernel.org/all/20261216084621.861491-1-wenst@chromium.org/


> >                         break;
> >                 }
> >         }
> >
> > -cleanup:
> > -       drm_connector_put(connector);
> > -
> > -       return true;
> > +       return 0;
>
> If the fallback stays, please return an error when the loop finds no
> usable mode. This return currently reports success in that case too.
>
> >  }
> >
> >  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> > @@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi=
_encoder_funcs =3D {
> >  };
> >
> >  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helpe=
r_funcs =3D {
> > -       .mode_fixup     =3D hdmi_mode_fixup,
> > +       .atomic_check   =3D hdmi_atomic_check,
> >         .enable         =3D hdmi_enable,
> >         .disable        =3D hdmi_disable,
> >  };
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
> >
