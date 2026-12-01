Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1043B606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEC7uNPN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7435810E558;
	Tue,  1 Dec 2026 05:09:44 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F78D10E0A5
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 05:09:38 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so97676675e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796101777; x=1796706577; darn=lists.freedesktop.org;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=viEgZcXaRsC7SDKlfzxPQjCqHj30r4od4ysMtLEa6yA=;
 b=DEC7uNPNQEKwOLPmIEpE2sa0duk8V7Zzs8PwH0dqZolA9jBtC+Zyb/y2VLIYa9/GWs
 QzkEWof+gpbuXrYuulNxbCDAFqSEVk359FsxlJW/mcbR0MHf4NvM8lmVf9qnox5Vbxj7
 ji261cI1iBTSBRxf/uQGZjJtuJlRA1XJ6SrdCofOkZ7Ca5wMMtPKX69NuDxwewYPRNPt
 J38zOrRr3ObDe3Q/fpfMUAtuD4nZezFDxrspUfMu0bPKI2q/9Ze4HCB4q3UBKJBkJgqv
 eopE7TjYUVJMuuM846V14ZLZtCxgV6E3fPzHkYxM3BywzJjJBmJIhPWlrU/KJbOXQH4N
 fKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796101777; x=1796706577;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=viEgZcXaRsC7SDKlfzxPQjCqHj30r4od4ysMtLEa6yA=;
 b=ZDSodWh5gZ4HP1+GGsDay+PrbbtOoxoTvmpIqWtN2LNzmtb3DvvOx/h4ykVVxMwyjE
 5/HQcF+OQ3683zmiQndU1oDQwUFvnrgwwYAR0EJ+ZXKUt9qYYSHo87Ql/GSFVZ31WxMm
 /LwErplPF7iahb1vtoWaeavI+XBYoHsHLp5xNHiWTT5ozF1xpkg32PKwdYwnwaVjfxCd
 cSQ5FavGTP1OfrtXojbAvT7yJFwCH/bxpToIOpXdldSfV1yRA1cFDIK7Tnf3eSAEkEQe
 QJ17BLTJgS6wchTBfuLdy1l1IyZ59+7r7Q0vddOnyq6QZ5Mxp6FPd4vcYPjsPwG3zglp
 j94A==
X-Gm-Message-State: APuU4Z8TBfmk0oxUaSSWo5dBqkLbCAD1Figgdkoocs2fALLQnKX9p1kQ
 s3p4cUg7om0bQ1xq+HpaRZ1ge/pN1l6UUloQSi91u8jCkZ1tDlo0meyC
X-Gm-Gg: AZFdTZdCRI7/A1EHYxC4+DRi2o4ADKERHB9tSCwJPqLDff9Br+bPYT0rOEiYeNxJq4L
 pQOlgjXicPUxySoabXuWhvGlfdauTViml6EYBFjX3dNdEsaq6K5phguFic5nhMv2RhKi5jq+6+1
 WP98vR9sQV4TmCOKyYn1yZPXfg7f3jffUsBdHg4DzBix4koFxOCKx19LqUNljpCPjaIX5Bb5G5t
 tjFASfSZxfl0TnaUDz6JfX7NjtGyJFWFeLK41AvjeQx7kvIxWVSxRBhdSNUw+eeTjkEFAWssgZq
 1qTyE2Q+vTznvdzkNhJN1RX5vkIgiLGoiEnEogDcXW/uNqIb2kbw6B7xy0+2pcptnsmKCo2WowK
 6jxN99nQb9AP65YJUX1JSUsQ0d1KY+H3flU1anpFJ9GoxOtC8Az2aC4bdQru29Pv3BtnzxiDnJe
 qwz/75Edbisu5eLUqCtXPuFusxaFRZBwkTXbw8W68Cfe6C9sY52J68wvRiYkkjIrk7QDAyS5V/j
 zF8w3cTAEbtKMFrZ/3KYwfcvyt4AP15dpALHG33TAe3hV6IkBK0dv5GGFqp85qgfm7JAY5LZsBG
 jnXVmH+uCWjq47VXRg35BV+dAFUMzLsPmlY7tv3ts2DM9ApQEr1JSnAffogZm/xLRPkVuQ+2FL2
 7iD/Z77/hp14mauLd6aC5RodSmhSok/LmnSirX8b4v7u2Gy/+Y//YrlRZ7RX/deKsrAQnaBK15b
 RThML5/JUQhADciqfR+vf4yO/kXHRexU7nVuR1BrHXjbnA7FjD79nG8cmLRhf7yELFh9jOPbbW7
 SJQsRKFmLreqC/9u52SHHsvHkxRTOENsLeNYlTxFjeqi/9qK934inHulYJEgaSr
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bb8881b52dmr654243365e9.23.1796101776843; 
 Mon, 30 Nov 2026 21:09:36 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net.
 [77.38.7.250]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1547481935e9.14.2026.11.30.21.09.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 21:09:36 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>,
 Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <u.kleine-koenig@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] drm/sun4i: Don't include <linux/mod_devicetable.h>
Date: Tue, 01 Dec 2026 06:09:35 +0100
Message-ID: <WMLtCK3qTbqqTj2rfLl4QQ@gmail.com>
In-Reply-To: <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
References: <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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

Dne ponedeljek, 30. november 2026 ob 22:24:29 Srednjeevropski standardni =
=C4=8Das je Uwe Kleine-K=C3=B6nig napisal(a):
> <linux/mod_devicetable.h> provides many *_device_id structs, the sun4i
> drm driver only uses struct of_device_id. (See
>=20
> 	git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_i=
d|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_=
device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_=
device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_=
id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device=
_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf=
_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_de=
vice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_d=
evice_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_servi=
ce_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vch=
iq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_=
id|zorro_device_id|cpu_feature)\>" drivers/gpu/drm/sun4i/
>=20
> .)
>=20
> So only include <linux/device-id/of.h> which is enough to provide
> struct of_device_id and doesn't introduce all the other structs and thus
> reduces the build dependencies.
>=20
> With the goal to remove <linux/mod_devicetable.h> this brings us one
> step further.
>=20
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_frontend.h | 2 +-
>  drivers/gpu/drm/sun4i/sun4i_tcon.h     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.h b/drivers/gpu/drm/sun=
4i/sun4i_frontend.h
> index 61c24088772c..760590f67862 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_frontend.h
> +++ b/drivers/gpu/drm/sun4i/sun4i_frontend.h
> @@ -8,7 +8,7 @@
>  #define _SUN4I_FRONTEND_H_
> =20
>  #include <linux/list.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/of.h>
> =20
>  #define SUN4I_FRONTEND_EN_REG			0x000
>  #define SUN4I_FRONTEND_EN_EN				BIT(0)
> diff --git a/drivers/gpu/drm/sun4i/sun4i_tcon.h b/drivers/gpu/drm/sun4i/s=
un4i_tcon.h
> index fa23aa23fe4a..ee2c9927a941 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_tcon.h
> +++ b/drivers/gpu/drm/sun4i/sun4i_tcon.h
> @@ -14,7 +14,7 @@
> =20
>  #include <linux/kernel.h>
>  #include <linux/list.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/of.h>
>  #include <linux/reset.h>
> =20
>  #define SUN4I_TCON_GCTL_REG			0x0
>=20
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
>=20




