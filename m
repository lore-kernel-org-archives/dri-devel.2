Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8890E606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1nVERQ2o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED3BB10E27B;
	Wed, 16 Dec 2026 14:09:23 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59FB2112955
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:09:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9EA67C0728F;
 Wed, 16 Dec 2026 14:09:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 712F560887;
 Wed, 16 Dec 2026 14:09:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 033EC103C0FF8; Wed, 16 Dec 2026 15:09:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797430154; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=YTVzguScr+ZYufvyuxJEjQzcvEcHFGaCZQ2yFwFNCNE=;
 b=1nVERQ2oVDZ6BJ2sn5m+tM9dXSqc5PWfFqVh6HZKeOLV9Oo6nW7WzVj3YzeRzQ7cWrQv4r
 gmXgUuICqZ3b8cuanFg9gvIjeIY8HhHBApAJfNjVZE3NQu2JsASzhfbfFeE3R/HbI15z5C
 SW2ptoyZ4zFmDM7hy1KFpYB3/nFtX5GASNkyfW9mB8QP5rRXCc9AqGuPxu2RVUvnA2ZtW6
 3LXmhKfVMGeg/9lT3U0tgeOO7+FPL9r2ilLvrF7Xv1oGjEHouoQep0MAmXG0Vosg++SDu3
 zcJ+cI5nEA/5Euto4Am64pgBb/Qst9RJKvG6+1KWZalyMvaytWpPPM9rxGCP7Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Sandy Huang <hjc@rock-chips.com>,  Heiko =?utf-8?Q?St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,  Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,  David Airlie
 <airlied@gmail.com>,  Simona Vetter <simona@ffwll.ch>,  Chaoyi Chen
 <chaoyi.chen@rock-chips.com>,  Damon Ding <damon.ding@rock-chips.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] drm/rockchip: Release PX30 LVDS PHY on probe failure
 and remove
In-Reply-To: <AC6eV_C4qZVOjq8VRrUC_aQ_sIULUz513D3j7fnsz55KOGCmOTJhNPlqs9_JC_j48k_22hIyMjELmk2c0Eu-K_tOJeMzQx665erzXvoQL2M=@proton.me>
 (Minwoo Choi's message of "Wed, 16 Dec 2026 13:51:24 +0000")
References: <AC6eV_C4qZVOjq8VRrUC_aQ_sIULUz513D3j7fnsz55KOGCmOTJhNPlqs9_JC_j48k_22hIyMjELmk2c0Eu-K_tOJeMzQx665erzXvoQL2M=@proton.me>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:09:06 +0100
Message-ID: <87sdzx9v25.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 16/12/2026 at 13:51:24 GMT, Minwoo Choi <binast.c@proton.me> wrote:

> px30_lvds_probe() initializes the D-PHY, then sets its mode and powers
> it on. A mode or power-on failure leaves the PHY initialized. The
> successful path also has no matching power-off or exit when the device
> is removed.
>
> Register managed cleanup actions after initialization and power-on.
> Device resources run the power-off action before the exit action and
> also unwind initialization on later probe failures.
>
> An x86_64 QEMU KUnit test forced phy_set_mode() to fail in the actual
> probe helper. The PHY init count remained one after device cleanup
> before this change and returned to zero after it.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Fixes: cca1705c3d89 ("drm/rockchip: lvds: Add PX30 support")
>

No \n here

> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/gpu/drm/rockchip/rockchip_lvds.c | 21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/r=
ockchip/rockchip_lvds.c
> index 6b51fab44eb566ae332bb3ef0a761030a4179cbb..adc24b7c384843f9299bcaad8=
b755d7454ff0ab1 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> @@ -478,6 +478,16 @@ static int rk3288_lvds_probe(struct platform_device =
*pdev,
>  	return 0;
>  }
>=20=20
> +static void px30_lvds_phy_exit(void *data)
> +{
> +	phy_exit(data);
> +}
> +
> +static void px30_lvds_phy_power_off(void *data)
> +{
> +	phy_power_off(data);
> +}
> +
>  static int px30_lvds_probe(struct platform_device *pdev,
>  			   struct rockchip_lvds *lvds)
>  {
> @@ -498,12 +508,21 @@ static int px30_lvds_probe(struct platform_device *=
pdev,
>  	ret =3D phy_init(lvds->dphy);
>  	if (ret)
>  		return ret;

Missing \n (but that's not a big deal, because I propose to drop the
addition below).

> +	ret =3D devm_add_action_or_reset(&pdev->dev, px30_lvds_phy_exit,
> +					lvds->dphy);
> +	if (ret)
> +		return ret;

You don't need this one, you can call the phy_exit function directly in
the bellow error path.

>=20=20
>  	ret =3D phy_set_mode(lvds->dphy, PHY_MODE_LVDS);
>  	if (ret)
>  		return ret;
>=20=20
> -	return phy_power_on(lvds->dphy);
> +	ret =3D phy_power_on(lvds->dphy);
> +	if (ret)
> +		return ret;
> +
> +	return devm_add_action_or_reset(&pdev->dev, px30_lvds_phy_power_off,
> +						lvds->dphy);

And this one can call both phy_exit and phy_power_off(), which makes
more sense IMHO.

>  }
>=20=20
>  static const struct rockchip_lvds_soc_data rk3288_lvds_data =3D {
>
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d

Thanks,
Miqu=C3=A8l
