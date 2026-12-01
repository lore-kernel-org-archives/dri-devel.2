Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE01606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=trDI711A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4361710F837;
	Tue,  1 Dec 2026 12:24:57 +0000 (UTC)
Received: from mout.web.de (mout.web.de [212.227.17.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C038B10E22D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 12:24:49 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796127888; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=web.de;
 s=s29768273:rsa-sha256:jCCK+NZ3VKlk1LJTXmnnpnf4azFt
 37vAgmu52vAfFKpQKbnP4xLf/RxDZ5bbQRLnKM2GoGOnn1zYwiQ8m7LGdSaf1YnhwoHlDl1Wb3c
 81K53YhWoKzidhcQfBBFBr6R4nkqmOlqLuj/kloiJ5sTmqndQKIFGwrySLzs71ThLmQ7IJrbSJG
 AmlDcIgwxTkXVVWXcFb/5NRZafQzaDFUJquocC+kr45jew5B4ES7HIogvoHEsecvOn9ot42DnDj
 bI+jB9B7zpWo05FgkfInTnOHwXlT+YV5miWgzvgmSOZkDJSOIdYwbFCg3xHayFkfaLqn2ePVHz8
 jWBX0uO4L6v5lw==;
Message-Instance: m=1; h=sha256: 0lslFRlWLkAnYi7PiAl7GhiimfcfCB2o0g0JHzK6LkI=:
 GGh/37ESnb4+xIV7QI2cNkicR9GmT4Q+/9lZhB7EwZY=, sha512:
 cwIXKbwkQAR1YNWdD0pTfxOu7Df/uOdqV1gTC/wf91fx31fAQAzLImBAMxHKl/UxR9hLKkEEF6h1CR0jqT4Fmg==:
 47EmLF+7flAeOM7C7XIOzcpLekgo9ZXhTwFvGqX0JNzHE3boT/d/bmbBlSL3UJHtiQXzuytIPPCNns4wSP3BeQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1796127880; x=1796732680; i=markus.elfring@web.de;
 bh=GGh/37ESnb4+xIV7QI2cNkicR9GmT4Q+/9lZhB7EwZY=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=trDI711AmvezqgX2zA678i4HGfTE0u5e49ZxLI4tENNF5dn1qOg6zbymbwRi+z89
 huGXN5efeorfIVg/VnsZ5wRJnCmbKx7v9WhzTUHS6oxFgnz0P7kmz1QRqJh/50NFC
 4R5eE76nhviMUbaA5r8jVpGGIzOAGxZ49U/5NHw/DrIViFr4JlaXMkAslTL999gKz
 EJt8BgBhIykA/Xehm/FQgJpiNtquOqQDyjLNfJ92RIGtEplbumnML+Xz/5Lu8EZb2
 SZfZLlidmwKzzBcE+oDaIK3lHfnehEho0ok8R4A6fPGDCGg57ugzBkUNJBrhdGDVc
 Pw9djFXw8JvT/qh6lw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MnpGi-1yHotB3TUQ-00oYz1; Tue, 01
 Dec 2026 13:24:39 +0100
Message-ID: <a7394e7b-d501-42a7-8987-0690175ea3af@web.de>
Date: Tue, 1 Dec 2026 13:24:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jiawen Liu <1298662399@qq.com>, dri-devel@lists.freedesktop.org,
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: LKML <linux-kernel@vger.kernel.org>,
 Douglas Anderson <dianders@chromium.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
References: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
Subject: Re: [PATCH] drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM
 setup fails
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TYdsSGnAxmRqCzD8gOP8Ik8H0D3+8hSSR9hGkvNI+ATBCB0O5Ch
 ULXiTqzufb72lc956xW+BaWol6hYPXWQkwZWhO8HokMg79A3oxLyQbFgHJLYjSjk3OooqGz
 ZtaRgfmKYnGcuJYx0LXZcQXo4iEc5FSHOYKOoAD7f3fwV/1Q+IjP3OVpwsil7/DzJTuaaTD
 BcnyQ0YpUgH/sxOHBdQIg==
UI-OutboundReport: notjunk:1;M01:P0:mcr5ZIR/ytM=;u86ubQhad7srEDe4r54xylbudqa
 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
 ==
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> Propagate the runtime PM setup error before registering the PWM chip.

Would you become interested in further source code analysis approaches?

Example:
[RFC] Detecting unchecked return values (with SmPL)?
https://lore.kernel.org/kernel-janitors/31f114eb-f7bc-4160-bf05-3229980c95=
1f@web.de/

Regards,
Markus
