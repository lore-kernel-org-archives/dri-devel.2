Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF1F606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOv8BGdM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5C3210E990;
	Tue, 22 Dec 2026 08:28:58 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 769C310E9B9
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:28:52 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38a456f1491so1461890eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928132; cv=none;
 d=google.com; s=arc-20260327;
 b=mLqbCjmaun8LGJWOCdQy61+SJ6oH13+hQQQRMbFQgf8qHbQ+Nmf8bPO1QxNRj5wqM8
 Uy3IAu3DyCJmm+l//8ogJyDyRO6eW5xUOHxsOHSubb0OcHnndz9HpqQ6QU0h4rzLaTfM
 +UHnNEyF7WwZO3ul6YJ8bTz2nTYb9FJZT3zjcxpdOaRI9qgXNXHvtUKPVfhsM7tQHuAS
 oTpN2DO2jaDakfpP0PKWFEI5uS/yzWMbo7Pk7dWKYefLiwo0w+HG57ryToChsZ9+j+uC
 IqfEPak1tfh3tax2VMyEIcidULqYZdBsMCq7RPumL54yj878XQBJCflk3bykVcf3QhLe
 in6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
 fh=w7smSppIkSo5ZXh+gntY5FaLDQUeBEtPpdSuDs28WhI=;
 b=MQE4iyrgunqp5K7kgnWmcLexjOL06yYJTmgejqERCSXSHDUnXZNfB8bRSYCrkd8C+7
 J7XmWolc6p8rDQtAEACC8dlaNnZpccXLTrlb+B6cag82S3RNutfrhsMv817TMz9zn1L+
 l/3AP7eR+Fp4+S6BlDzx/qMGAfuy2bJKuZeZzv7Cy+Jx7g3hgggaAYMPlJqmJ57u1DtS
 JxMifWZ3gx1vkd2YRx8CRB50mDfMqEjZvZmq52IQx0YDgj1XS2ktj8W4nQJqjVqpIPAB
 f6HZ9lEZVJmnglKB5Qzffh6oFxjQiMr1akxx6U3tjWPMQ3mSPxpYbBod3+GzKyBFsZSd
 upMA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797928132; x=1798532932; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
 b=gOv8BGdMjtxlWoou3a+UzAgpkl6AztGjT7H41m7mlIjZ7zeRJWktsrQ1qrZ2xB/5ww
 q7FuMgXLaNjtETgGN9a3wNN+hQYOHJLAJbisFIRnGZ/XEjVfG5yIEIvM98mcZbTZO9tn
 +mn7yC2JmN8b2eoBOuEfNcr9JNFdtAIDo2AYgfNd0gtORpiCdG1U8l3d3BGOpPRFvP4H
 HPEiM/8Femb9MAi4IbKJlNb9reIKZPH6mM7eFT6A03EbWaXKmbEz54JSbYf43BvDIfkG
 K7af66w3NicABEqmMMZIyGS0gePrM8mjXQotdw29YgHABSWAeTo5VIPobyhMgoyPqYoP
 CboQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797928132; x=1798532932;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
 b=C5AKdC/Acjt9LuRO5CRra0sgEwWos+stphl0t5QWv8KfyyKWo5aAWTFSJHRYcxjLBq
 HrvbATSZ915WMCU6L/JlB8PHHDXqCWKe5WzXH/mBwUM/m1GmU+vxWFe/vhW8zOegFguZ
 Sp2vV7PBpk5bDTmn5BeaywmEjnGamaF26uX7SAwuNMnnegaj6j2f7ZivxkHPkyygq0X8
 7oIWJm0cEEqhfJkgkS9x2PvYCLwJIMMU6nUDExZqrqAn1JswFpqtlxO1cn0oAq30N7Qw
 anSOUq2xQbMa3Ozxyd3O4kCFA+V6Y7MQnti3ULXnIv4tWSK8HHdB4HTTMXr7BqAXIMEi
 nTFA==
X-Forwarded-Encrypted: i=1;
 AL+hErHvGnwu0/34GSBXG8zP2hdvv6BKF87YxXWFKS1dGfrq+F5fhupbMp14hf+LdvkJ0JCGpHmWWOzM5PY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHxkY+xXuVm5lTfYk6BE5Vu/3uWM8js7WngWrkIHvY6+tyhIbeN
 OgTE4yNaOENKYcTblSpPw9iQSMxIta5DxFnKqaqo4V1RVsJEesYaqSwleUqqYBkDcz8BDkhyZnR
 JSwTuv3j1koNDLkazr9co0bBAm5svkuo=
X-Gm-Gg: AZFdTZdIO8HhcCNuhm04MX5bX7eXKNsmjbJMtd7/J95uS7GImO4mRWHNH3s/NfT3VKB
 W9IWqHzwvZAtSWb/s68sRAAJdc/fxnXiL1eHq9ISCEsVEsOtUDj2lHhDQuzQG8doPIdt76MA/SI
 l60gyclWt+ckyphHIdJQfl2pQ+N2S3ryHvGT71Q8so42klEuKLesOpS9GVsih0z7ZT1gAhkyPnk
 5rO2fuf8TDVNwnYFtBYoW2byNinQPI5UPh5u6rC4sfvbCfRP2lMmpI/3LmnG44zvGmSPIVrNUgw
 cQMpbA9Mixf05/p9ligHOpaxFW1k8g8DFeFKCWM5Hv4iNUURMQZOcTURl2jt4lcA2zjKIqzh4eJ
 7gSZkkLPDaAqVwkSnEN4GHtGuu1qcZCTrA3EFwLP9cWp6HfvY1RFia3a3ZpxUnJv/CjgdtCwucO
 AwBvJrWB674yhN/eetXlAfZDBwfFqPJ8GHRSAE4QSOb30FnbR6t+g=
X-Received: by 2002:a05:7300:8c2c:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-38b182d3a6dmr1843736eec.17.1797928131208; Tue, 22 Dec 2026
 00:28:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:28:40 +0200
X-Gm-Features: Aa3M54rOQoWyV1HVUq48zgXEhfzzhedwz6XeC3IvGa81-l7iD0T2D8WZJTiTr2Q
Message-ID: <CAPVz0n3hJnDo62HhtyZ6qnvUuG5mAFV72MiaiJY3=tqpwvqkfQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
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

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LG LH500WX1-SD03 is the 5" 720x1280 DSI panel of the NVIDIA SHIELD
> Portable. panel-simple only powers it up and relies on the bootloader
> setup, so the picture is smeared after a reset or power cycle.
>
> Add a dedicated MIPI-DSI driver with the init sequence from the NVIDIA
> downstream kernel, both supplies, and the reset line (requested as
> GPIOD_OUT_LOW in probe and pulsed in prepare).
>
> Remove the panel-simple entry, as the SHIELD Portable is its only user.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  drivers/gpu/drm/panel/Kconfig                  |  12 ++
>  drivers/gpu/drm/panel/Makefile                 |   1 +
>  drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c | 223 +++++++++++++++++++=
++++++
>  drivers/gpu/drm/panel/panel-simple.c           |  31 ----
>  4 files changed, 236 insertions(+), 31 deletions(-)
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
