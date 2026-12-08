Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1A2606A6A1
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=buTr+T3E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C27E10FDAD;
	Tue,  8 Dec 2026 19:30:14 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E42610FDAD
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:30:07 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c52748f6330so13420866b.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796758205; x=1797363005;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
 b=buTr+T3EAmW+up6TfUa2pOhy1EI+rImeu2LSd7xqACnSJKzy+P+rbq50SpIssFYkY9
 h8z1MhNJ5eWwZ8zYDTHOTznLe4BKfMXx02iQ/mlYX45RaOHG3hsy7bQRV9zxb19jriIM
 cIxNgTSgyYo3DGeKikKJR0taK8j3DI9cfugtE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758205; x=1797363005;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
 b=SKcFYwiOasy2F3b3+Gt9StR4NLntzFgX9vWO7aDSU/QqS4iuss5mlWD4E3qOeX61kC
 JpvfXhFQC2LnFQ2pNAaV/s8a3x8zTgrvxNFSp62NZ3Q09BVrJBNPQkI99xwAr0wg26dw
 WMGYNbqX5E4wcz9YetBcGMKlIutkckz3wJjvcoIsS3lUTZ45EjtYcSb68o8x+cLvywIz
 Rsl7Mb2NjTGhHoMFjfdrbz3ZTzfmVXURCV73tSyAdEpOdCCrLvJbZGa5aoehRiEKOCUm
 41tSgBzdrCGCxvD3aRxZvk9g2QYHj+ygpZ1N/BhOZfyQUzgcf0TF6+N1RAmnqRrZBCp0
 VaRw==
X-Forwarded-Encrypted: i=1;
 AL+hErHlL0ZIktMnkkybElwps3/G6fyr/S09gUcqM15aB9IHYgrVNJcBV9s6Xy6tq34QyOfzqvQ1D97rr6Q=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+6eoOOjtqYvQMmVegH4Detm7slVova0ucS79SngqPt8nvIySp5
 rT+hig53lONw5LL98ROo8meP2LrvrZ1FHFPa3Wloi93BxAkVllqLfpTVnAWa2d1WOqSHFF8iGeA
 vgTAvQ3d1
X-Gm-Gg: AZFdTZdt976Wf83ctIf/q+1POpYW9Mj/ukCGfGLoYICoGLDAvzLSRTcZbWHbfAShRnH
 VweWLmJ8X1A4mJozlkooajBWMU/tJoLTszrfQT+5XBiWdcp0FgcU+UtssSDukh6OhnoEXoEmH0R
 BbJRV2pAcPTM5Gxyi8ggm8ABn/GNfQrfBXFRXNgUm78JBLrfQNoqR/Es/16hBaSd2PceoXESFiM
 HSGygT2qnO/FjB18SJWKV2/oc64a/ohFNVJpazvK6PbNRzWj1J4KuNT13DO2u+7RZYl2R4bs4dA
 1SltuWHYzWlMkLn1uAaVLaM+VDCUv2bdzSSMMW242oI17aotlNeFcDxlFAXNtQ3WamsLwTpZVs0
 IRXGIS1l0gFqssc+1ukMK7w3X2QOGQ5ysQqCvCQa/yDYvn8tLxHsUspUESGNB/NcXKiT7e+nTVJ
 Frh/jkY3KYcBQaz2soSFhePVJaNOapOvCKdQl7B/i3XZMBBTFj7C1YtNTkNjaqVGjZq5d2UTsKY
 eXc7FcI6aBSl73MYHphl9ZBo4J7ylJAHmS2QDxMcLkSbplfbMzsNGwPLy+3RHrfDsGkrj1Oiv0w
 l7xc0blkpJaA5VaqyeRlCWUcdmMqijWyGx2dCFdJJjy71oKXiqwFyoYIXTURdrTG9Loa
X-Received: by 2002:a17:907:9452:b0:c55:5e88:2e59 with SMTP id
 a640c23a62f3a-c55961dfc37mr50612466b.36.1796758205404; 
 Tue, 08 Dec 2026 11:30:05 -0800 (PST)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com.
 [209.85.221.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bc7c1esm5843166b.21.2026.12.08.11.30.04
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 11:30:04 -0800 (PST)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso152718f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:30:04 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErF2RPwaTUttPVaNl9XlGBegp0KtxPiUjGBiiU2kgsSRjPhslFSSuue4R7IL5nMBCxxh8z+hz/yI+MY=@lists.freedesktop.org
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bc0ed3d1e2mr6885765e9.23.1796758203262; Tue, 08 Dec 2026
 11:30:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:29:51 -0800
X-Gmail-Original-Message-ID: <CAD=FV=X+Yra26iOocqzDUZhR=zkHWBesR9EPwx4qw1VeVmJtdw@mail.gmail.com>
X-Gm-Features: Aa3M54rKpr41ADhx1EPdlNg5f1MuofJ7uHMIBoml3_0FOBm61NIHlL3xI2mySZE
Message-ID: <CAD=FV=X+Yra26iOocqzDUZhR=zkHWBesR9EPwx4qw1VeVmJtdw@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] drm/panel-edp: put panel delays in lexical order
To: tb@a-marquet.fr
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
 Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Lukas Timmermann <linux@timmermann.space>, 
 Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
 Nikita Zhandarovich <n.zhandarovich@fintech.ru>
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

Hi,

On Sat, Dec 5, 2026 at 3:44=E2=80=AFPM Alexandre Marquet via B4 Relay
<devnull+tb.a-marquet.fr@kernel.org> wrote:
>
> From: Alexandre Marquet <tb@a-marquet.fr>
>
> No functional change. Ordering is actually pseudo-lexical, as numbers
> are compared as a whole (to get 1-2-10-20 rather than 1-10-2-20).
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 136 +++++++++++++++++++-------------=
------
>  1 file changed, 68 insertions(+), 68 deletions(-)

Thanks for doing this!

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[3/4] drm/panel-edp: put panel delays in lexical order
      commit: 570d9191b150d6bafe1c85ba9b36d01990c88179
