Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE9D606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=b3xn9H7Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32C4F10F644;
	Mon,  7 Dec 2026 21:52:09 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1998B10F644
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:52:03 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6b8c60e0d39so4801432a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 13:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796680321; x=1797285121;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XZa+vEPWQfVzSwQmrivH7eZ22ZAsHfqYsEtHXo2Tu30=;
 b=b3xn9H7ZLgnTcoomz8MyumkUuuRbYH1j1zJNwepxF1FojtbNCAiukpXGtjYEgbJB76
 xbBn7IBcQnjNO9RjNe+rCE51qR0b0IFqochC+fngFlEG43HniixePqnw88x1V7TLuGGu
 +PZoWPl4BM/tYqX+bkFn0iik0FDnMdyoW1NMk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796680321; x=1797285121;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XZa+vEPWQfVzSwQmrivH7eZ22ZAsHfqYsEtHXo2Tu30=;
 b=RPEedeg7vOtByFtJsa0eoq2bS91wi6Wtj79KziGUEC7O43XUBgtxHT/kMNGD5Rs9EJ
 Kuk0jYlqA6UTOFbRst8HAKulbv9hPm8gzYi7QrzaK4SRWk1xkwwVw+3XZZ6hiaq+U4RJ
 V8ASQ6YxeyxsoimDpAUkYoLUT90uBkMIMueUbHJenMXBJu9Bagbl3tXSTYSNWFmv3rF4
 9UuO+syVxLmIJHfvoIwqo0q3AhujiaYtxisROd9SaWFcOTplnmYkUK8vC/zwKa1b2Ocd
 +E4QGOO6yftY2dGtFBkSX8T5q7Z8pzYqnJt8oIjd7w3D0HIH0CNHzswByCebpA3LX3UG
 e7Ug==
X-Forwarded-Encrypted: i=1;
 AL+hErFdXdb6D0bmnxjwMiu4OVgqurHz65sCngGp3Tq+uxt2utOqLIomQrbx+V6l9pRaYJw87a//44zWqI8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHuRG1wRGwvoVGDFCxVNVMCSU/jJIV8EOIUSe8V0wbtvYoHAEoF
 Vh7snWBFuHxma+xHN9RQ5lEpvpvTuWwQAhjcUFggLV+PoWc1EIDDu00cVqqOJAwdgeqE3pDstVt
 DCDARrg==
X-Gm-Gg: AZFdTZeEcSNgU7DyTVjSoIEFV3Mu3Pp1SQJB/2PScPWzJVXqAFRW3T857vuctU/+MQz
 igeROZYqgyiPfdtlIY3iHYYhjRxRd1+mv6a2JzJ0tXQnJ/Q12ofRcPCLsf/oVJrYciw+0THEVM8
 dxWXvK1JY0s6guRnH19JC523kVzxd1Shj89Ifd2eqk85wKNxpwuxvhzLeyWyBv/PCm3BvG38jff
 qRJGLbE4yO+FxasLoxPMvXlPWwCr/awCKLJyyUKwxPMItwk4cppLMb+0nv3SPRQ9uCb2zrwKAv7
 gi8ar01sxD5l3ZHY6rY6G5fYsPBHJ0gKzif9fdH/2PzfpXvLoc1Q2kj8VzyM1f0jH4lRRtpHJUC
 Fwfp8namDtekbOLRA7yx4tOMqUGnfEq92HmSbMM20x+OrYv/TX8jvvTM2xO9An0w7bSecgHlWNn
 +no33OXv/2Q2VwuZmtvGydEQkNKQDcobYb9MEG9mf8+joTXQcJmB5L/NVLFdWZNiJ+xjao0ZeTm
 i/flMy1waG6fX9JF4M6qWvgAy2AZSlXlYFXceOGQWzBSn5wQqs8gneWBBH6rhenHAqLX+pcgMu8
 pHvCoUjsl6wc6UEbt6NdcT8OvHfNjhYWycwvqu4IOeAXWVfZ1Kl2JNaOvah6+xjoUK0=
X-Received: by 2002:a05:6402:c749:b0:6bc:772e:d2b1 with SMTP id
 4fb4d7f45d1cf-6bcc0d6bc67mr7115390a12.18.1796680321315; 
 Mon, 07 Dec 2026 13:52:01 -0800 (PST)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com.
 [209.85.221.48]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbeb4a07sm3141806a12.1.2026.12.07.13.51.59
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 13:52:00 -0800 (PST)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so2407733f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 13:51:59 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErH8eFUg2ytahlTMuTwkcREPdVe7ri0VcGdNvaXHzQOKqF3r3UAnOGkWpZ9R15+VFF2JXq2GJYUv9ss=@lists.freedesktop.org
X-Received: by 2002:a05:6000:29d6:b0:4a6:5a2a:f5a3 with SMTP id
 ffacd0b85a97d-4d1e2b07835mr16096540f8f.3.1796680318696; Mon, 07 Dec 2026
 13:51:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130124711.75164-1-hppiscas@163.com>
 <CAD=FV=Wr4nT5Md8Tz_DSCwJRB7cK7XDr0937ivDDxBvMWdK3Tw@mail.gmail.com>
In-Reply-To: <CAD=FV=Wr4nT5Md8Tz_DSCwJRB7cK7XDr0937ivDDxBvMWdK3Tw@mail.gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 7 Dec 2026 13:51:47 -0800
X-Gmail-Original-Message-ID: <CAD=FV=W55FV6iPdTmY5unTpmki3VToLcNqcDsEZPi0zE43KF6A@mail.gmail.com>
X-Gm-Features: Aa3M54qUU-g1O8mi2J-FsEK_eK_oqaDNYJVyTsMKKXT3FZLEFP-q6M_6RLuCLUE
Message-ID: <CAD=FV=W55FV6iPdTmY5unTpmki3VToLcNqcDsEZPi0zE43KF6A@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: parade-ps8640: select REGMAP_I2C
To: Pengpeng Hou <hppiscas@163.com>
Cc: neil.armstrong@linaro.org, lumag@kernel.org, rfoss@kernel.org, 
 Laurent.pinchart@ideasonboard.com, jernej.skrabec@gmail.com, 
 luca.ceresoli@bootlin.com, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Nov 30, 2026 at 2:19=E2=80=AFPM Doug Anderson <dianders@chromium.or=
g> wrote:
>
> Hi,
>
> On Mon, Nov 30, 2026 at 4:47=E2=80=AFAM Pengpeng Hou <hppiscas@163.com> w=
rote:
> >
> > parade-ps8640.c initializes an I2C regmap using
> > devm_regmap_init_i2c(), but DRM_PARADE_PS8640 does not select
> > REGMAP_I2C. The driver can therefore be enabled without the required
> > register-transport implementation and fail to build.
> >
> > Select REGMAP_I2C so the backend is enabled at the linkage level
> > required by this consumer, rather than relying on another driver to
> > pull it in.
> >
> > The issue was found by our static-analysis tool and manually reviewed.
> >
> > Fixes: 692d8db0a5ca ("drm/bridge: parade-ps8640: Use regmap APIs")
> > Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> > ---
> > AI assistance: gpt 5 (patch preparation and review).
> >
> >  drivers/gpu/drm/bridge/Kconfig | 1 +
> >  1 file changed, 1 insertion(+)
>
> Reviewed-by: Douglas Anderson <dianders@chromium.org>
>
> Unless something else comes up (or someone else feels like landing it
> sooner), I'll plan to apply this to drm-misc-next next week. This
> doesn't feel important enough to land in drm-misc-fixes.

Pushed to drm-misc-next:

[1/1] drm/bridge: parade-ps8640: select REGMAP_I2C
      commit: 992dbbb0ad85ccc1e86df6d9e34955c93e65b367
