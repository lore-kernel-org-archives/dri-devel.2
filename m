Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5F5606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 11:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=BTYDU4b5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8CE810E564;
	Sun, 13 Dec 2026 11:51:04 +0000 (UTC)
Received: from mout.web.de (mout.web.de [212.227.15.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2C0A10E564
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 11:50:58 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797162657; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=web.de;
 s=s29768273:rsa-sha256:ETQzq0+QmXCJzpaoIlcyqYMbn1gW
 yuMqRXoW1d5BB/sGX83piwt6XTNicf5GOOf3xFUIJXSPazyFFPFANVFAa6GMV99ZvIbgh2HYg5J
 u74ptij3Nwk2vpTDpo4QVvjvUr24qTjT89MlerkPfvB8D9gKTCkXEHplYRD3WpaEvxbFc1AnQVx
 pqEzoCCDF81VjWpb46KWQJ4kBKAerJAPJA8RjRguKxIOev7FCu/X1e9H3T9n42WO1fcU11e0hPV
 GVdlRndm+papUGlKUuaZiLj/nJ2Vj4pJ+UnvrtgK+RowDRjYNkfRxfrSa5VLuTJYr2o0FiHPhxW
 qH5FLaJ01T9CqQ==;
Message-Instance: m=1; h=sha256: 8E/WxkIcjedX+HmVwVuvacmV7fhkXJ2BXck7X8+T01w=:
 A9vmkL3NBwcPiRehScGsM114J8Fq37713rAh2es7Vsk=, sha512:
 MqwolIzMXQufkbv/9IJzGYmpv+Rlezjt4JxX/3WanX6Cw/7c3VD3FIOaVXM1oGQZsfOWKTUfv/0nWhUccSpVmw==:
 Jrd5JQMr51lkWZ0ZVMZVsiY/9ZkgggmPO0KPxQU241+gebKABB/1y3WYshzsACmvHywwCd2sHV/TZD0Hi5Pn8A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1797162656; x=1797767456; i=markus.elfring@web.de;
 bh=lFr39gTrkMjN7kf9VqEr0dy7YdFXmMoOBOs1+r7Hrrg=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=BTYDU4b5Fy2/H2+X9xuUTm46FqIDhao3jAp/k6FzyBE0vdE7hX+kj73CAuvnM/dD
 Xi96JGc7oNWLvf+PB+CVpAnrAe/5I079pU0NGwRclkDxh4uCkUtE56gSEQUuxzMZN
 p4QSTvmrrsYZ3qd6yeddUzBUNGu7XBdkUzOPwGlXhmL7u5eKbaefhD3SuSXFN/ZE0
 XrR+YJ8SdAHg1iRQdqLxlAULnW5m23Ae+FfVyBEzD70xulqTQp7tth/NdDwtLbwG4
 ZM2qEQVoeSWYJrvfvzOKUC4lgAWAemse9gPFKeOls6vungN9bhc4bK5xbz7fj/+BP
 7iIhbEYr+cj8r8+CSA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MpCmZ-1yCeLf1vix-00b2c0; Sun, 13
 Dec 2026 12:50:56 +0100
Message-ID: <75d0f3c9-5427-4e25-943b-7745de608511@web.de>
Date: Sun, 13 Dec 2026 12:50:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Lucas Tanure <tanure@linux.com>, dri-devel@lists.freedesktop.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
 mfd@lists.linux.dev, Brian Masney <bmasney+clk@redhat.com>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Stephen Boyd <sboyd@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Ulf Hansson <ulfh@kernel.org>,
 Vinod Koul <vkoul@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>
References: <20261213100421.907799-15-tanure@linux.com>
Subject: Re: [RFC PATCH 14/22] drm/meson: add a driver for the T7 VPU and HDMI
 TX
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261213100421.907799-15-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:jMSEenNN8d9M2nmNwJBaUN3XazKlrhKnoWZv4jzdsI4UQRq3sdk
 p+cfIoc54b+w9uVcJ90AOjajd1zzlxaupHQaEtnv2RJwHpzziH22krpz9g+TyVSLFoW428Q
 wijySj0zb7lzrw+o9pWttaY1DmmraPRvJdDK2DHzIoPPcoWvMvvtR/e3rx+aZgIySx3JZn6
 GPDhMKJ9QgQh7EMmbiTgw==
UI-OutboundReport: notjunk:1;M01:P0:xGUNG+46Iq0=;HVu+5/idX32vyHEz40YXPbVytpu
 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
 TMyIWOTSKqvN+FWWp0jHCOQOUcbXmRnmI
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
> +++ b/drivers/gpu/drm/meson/meson_t7_hdmi.c
> @@ -0,0 +1,454 @@
=E2=80=A6
> +u32 meson_t7_hdmi_hpd_irq_status(struct meson_t7_drm *t7)
> +{
=E2=80=A6
> +	mutex_lock(&t7->tx_lock);
> +	st =3D top_rd(t7, HDMITX_TOP_INTR_STAT) &
> +	     (HDMITX_TOP_INTR_HPD_RISE | HDMITX_TOP_INTR_HPD_FALL);
=E2=80=A6
> +	mutex_unlock(&t7->tx_lock);
> +
> +	return st;
> +}
=E2=80=A6

Under which circumstances would you become interested to apply a statement
like =E2=80=9Cguard(mutex)(&t7->tx_lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/mutex.h#L25=
3

Regards,
Markus
