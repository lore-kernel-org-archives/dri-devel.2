Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FF2606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=XpOpE7wb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AC6810E716;
	Sun, 13 Dec 2026 14:03:24 +0000 (UTC)
Received: from mout.web.de (mout.web.de [212.227.17.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B369110E716
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:03:17 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797170596; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=web.de;
 s=s29768273:rsa-sha256:iag/kvQMlmBzoA4X2bxmYR/AKqK5
 7mNk0RPORg+PuyfDJktUE8HHYxi/DrHgiAEun6NSULrz+GUwL75+MdmvZoGSxBB2HLfRXh3SMp0
 bl10TIgwJyN6GF1L2i4kZRNgktg1044re/pcq3nUGuAJv4LZfOGepTn0SiBitwBscpUewt2kmHz
 dmIeAu6LW3SjTSfuf2Sl56lKkvGC5nDQQRIMMy0347/iQXy+midK/bhyykVE2+zcE1WzzbzcqWU
 p2QtLFjuOLHh1fKIMp5re1zgQXm1xQ2M2bhjE+j0aoiXeG3m44aUWopcuiXtSBwLlWTYOKWchhB
 9dbf/WpU6RWauw==;
Message-Instance: m=1; h=sha256: XZrrgYYjqR7GPtLWJ+cWDO5two6z+Eu016do/e6KOwc=:
 od350Dge7wFebuWeylpj5G+f+dPdg0m9AyZ8JfCC3mA=, sha512:
 gjdIJNsuL/CtdaQvcatQln/GseqhFMS+pGXQ7zapkIdIAmHdf9L+5jwtjVLg7W9pg6lUEEEWFJILv3OD5QHkug==:
 sN+16TQZzjI6r6CjcOqmVhWOv78qAqd0/t7677FGT9Sr1T8sMpDOXmfc5nYqXHIST+qcCYNeJGeU8SoZ4djUtg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1797170596; x=1797775396; i=markus.elfring@web.de;
 bh=CX2NkP6YNgAkH8/A0N8fTCU6Ixe/U2FoNftC49mauuo=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=XpOpE7wbHVe9AtVgxbZGKPWvzTnaAq/MQwzpCVTpz8bXNFbdhbTDFSP+wyJaOzrv
 Pi4wPvVHppamerSsEaIRRjTnimAmkwZ4FOT3RqTecz/DJgjmNiFsD+xtGOAlivxeN
 6sHSwUCCO31DdTJAsbV49K4WyHKBCtmQjDiSrZnY0untFvqMIP/gQPCK8UCWtVHzU
 voLyCiU1Au48hlHVyFMeP3y6uvp3dMkhN72do0/7dUe39QuqHbKzAUyEMw6kfZtLK
 HdCfDMJE4/ZNmfKL8QDMf1435/X8FdojdrocRGcbzl/1s2QU9rtIOndi4ojHVu37x
 PPVIA9FDAWe6tF9nyQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M5j1c-1xVcdN3NJy-007AJL; Sun, 13
 Dec 2026 15:03:16 +0100
Message-ID: <dd9fd831-ba89-4284-ace6-0cfa2b350573@web.de>
Date: Sun, 13 Dec 2026 15:03:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Sebastian Reichel <sebastian.reichel@collabora.com>,
 dri-devel@lists.freedesktop.org, kernel@collabora.com,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Andrzej Hajda <andrzej.hajda@intel.com>,
 Andy Yan <andyshrk@163.com>, Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, Robert Foss <rfoss@kernel.org>,
 Rob Herring <robh@kernel.org>, Sandy Huang <hjc@rock-chips.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: LKML <linux-kernel@vger.kernel.org>, Alexey Charkov
 <alchark@flipper.net>, Cristian Ciocaltea
 <cristian.ciocaltea@collabora.com>, Damon Ding <damon.ding@rock-chips.com>,
 Dmitry Baryshkov <lumag@kernel.org>
References: <20261212-synopsys-dw-dp-improvements-v13-14-0570a9844237@collabora.com>
Subject: Re: [PATCH v13 14/23] drm/bridge: synopsys: dw-dp: Add Runtime PM
 support
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-14-0570a9844237@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:yzOWpH5Smvdzz2L7kVW5DBHyVWtoTxF5Z8ac4TeUu+uLNGJjiHR
 aHVZ0s7Khw9Us7gWW63JWDWuj6rTzPycAjTcxKdeYMt6YY842jExv1QnuKmblCrRyFBZF7D
 uXzlukghO29TgY8csEs2FBZWYzsGeurqKmJB4xEzMaDVv+PcgHh6dxT2cVzoT3AmG6kAK7r
 TqEew/p8Na0Af2aAdiQlw==
UI-OutboundReport: notjunk:1;M01:P0:aRW4SOhl6Q0=;tEJlhrY4tVKEZfxSu0KZpTzrGNf
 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
 jqw=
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
=E2=80=A6
> @@ -2020,6 +2069,11 @@ static void dw_dp_hpd_work(struct work_struct *wo=
rk)
>  	bool long_hpd;
>  	int ret;
> =20
> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dp->dev, pm);
> +	ret =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (ret)
> +		return;
> +
>  	mutex_lock(&dp->irq_lock);
>  	long_hpd =3D dp->hotplug.long_hpd;
>  	mutex_unlock(&dp->irq_lock);
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(mutex, &dp->irq_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/cleanup.h#L=
325-L328

Regards,
Markus
