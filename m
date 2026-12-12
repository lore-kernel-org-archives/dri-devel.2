Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1630606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 00:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=deBSsxF+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FEB310E158;
	Sun, 13 Dec 2026 00:37:14 +0000 (UTC)
X-Greylist: delayed 908 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 00:37:06 UTC
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com
 [165.173.182.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7A8210F190
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 00:37:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797121312; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=RBwMtkjfGIyiNQmLHDGyPzNAG3U6qfbN3d8l2ZDQhdsHjDEHcxq8QUcSs4vHrft2gYVA0oOtO7dfVQsTYZxyCVehCcTlrAmzZCbWrlhdGJQojpKTjI98xOB8+1IiMjnRThs5/oO1a2DmWO++0lfUqGiU1kJK6r4wchZQ6956nXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797121312;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=pLJaGaDDIGijzW/rQ9VDHYaUD5oJ/QMQSjlKlJZGAoQ=; 
 b=V0eQmKSjz+5MT5UwneHOqdGwTpyezFoXjWpFPg6/4gcdDg8xerkfWbUKv8Ws+qEmME4QJ/S2vBRTwQSEYYMBsqsTMXyOzYOA0j6sWMqf/j8scKjl9AgDViFffICNbBi2JyqwYyH1i7Ri5Z98ba5fLAyv3wTGHTFYURRlp9uWiiU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
 dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=deBSsxF+3NFTI4vCLhc6o5WkV6ArPrVLnNBvMC32PhSw3Z1GaTrQv2s3VN1pecwvMje2mCPFTjww/1Q7lUpOf85ZFWom4eXQKqEnrczL/lhjmUCnQX9KwkhVS3OHXVBogmYvKT1x4KYnvJ0jsa+gRvsh3/DHc60bSETGWaj9TWs=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=pLJaGaDDIGijzW/rQ9VDHYaUD5oJ/QMQSjlKlJZGAoQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797121308676517.845103412875;
 Sat, 12 Dec 2026 16:21:48 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
 id 356B1DBA307; Sat, 12 Dec 2026 19:14:50 +0100 (CET)
Date: Sat, 12 Dec 2026 19:14:50 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sandy Huang <hjc@rock-chips.com>, 
 Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>,
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Jonas Karlman <jonas@kwiboo.se>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, 
 kernel@collabora.com, linux-arm-kernel@lists.infradead.org, 
 Igor Paunovic <royalnet026@gmail.com>
Subject: Re: [PATCH v12 14/23] drm/bridge: synopsys: dw-dp: Add Runtime PM
 support
Message-ID: <ax2LoOcb78ToHyfo@saturn>
References: <20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com>
 <20261114-synopsys-dw-dp-improvements-v12-14-d42d3dc5bdd4@collabora.com>
 <20261122152148.GC2881876@killaraus.ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="r7dyhwjghclvhdfo"
Content-Disposition: inline
In-Reply-To: <20261122152148.GC2881876@killaraus.ideasonboard.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.98.2
X-ZohoMailClient: External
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_INVALID,DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--r7dyhwjghclvhdfo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v12 14/23] drm/bridge: synopsys: dw-dp: Add Runtime PM
 support
MIME-Version: 1.0

Hi,

On Sun, Nov 22, 2026 at 05:21:48PM +0200, Laurent Pinchart wrote:
> Hi Sebastian,
>=20
> Thank you for the patch.
>=20
> On Sat, Nov 14, 2026 at 06:00:47AM +0100, Sebastian Reichel wrote:
> > Add runtime PM stubs to the Synopsys DesignWare DisplayPort bridge
> > driver. Support is not enabled automatically and must be hooked up
> > in the platform specific glue code.
> >=20
> > The early bits of the dw_dp_probe function are split into a new
> > function called dw_dp_alloc, so that the platform driver can assign
> > it before running dw_dp_probe. This is necessary because the runtime
> > PM resume/suspend events land at the platform driver and must be
> > forwarded to the helper once runtime PM is enabled in the middle
> > of the probe function.
> >=20
> > Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
> > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/dw-dp.c   | 207 ++++++++++++++++++++++=
+++-----
> >  drivers/gpu/drm/rockchip/dw_dp-rockchip.c |   8 +-
> >  include/drm/bridge/dw_dp.h                |   7 +-
> >  3 files changed, 187 insertions(+), 35 deletions(-)
> >=20
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/=
bridge/synopsys/dw-dp.c
> > index b4eed4d0a520..4d61ca8f0174 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > @@ -329,6 +329,9 @@ struct dw_dp {
> >  	struct dw_dp_plat_data plat_data;
> >  	struct drm_bridge *next_bridge;
> >  	u8 pixel_mode;
> > +	bool usbc_mode;
> > +	bool usbc_hpd;
> > +	bool pm_active;
> > =20
> >  	DECLARE_BITMAP(sdp_reg_bank, SDP_REG_BANK_SIZE);
> >  };
> > @@ -1466,6 +1469,11 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_=
aux *aux,
> >  	if (WARN_ON(msg->size > 16))
> >  		return -E2BIG;
> > =20
> > +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dp->dev, pm);
> > +	ret =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> > +	if (ret)
> > +		return ret;
> > +
> >  	reinit_completion(&dp->complete);
> > =20
> >  	switch (msg->request & ~DP_AUX_I2C_MOT) {
> > @@ -1681,6 +1689,13 @@ static void dw_dp_bridge_atomic_enable(struct dr=
m_bridge *bridge,
> >  	struct drm_connector_state *conn_state;
> >  	int ret;
> > =20
> > +	ret =3D pm_runtime_get_active(dp->dev, RPM_TRANSPARENT);
>=20
> What's wrong with the usual pm_runtime_resume_and_get() (which
> does not set RPM_TRANSPARENT)?

I wrote the bridge layer in a way that it works with or without
runtime PM support. It is only enabled when the platform sets
plat_data.autosuspend_delay. The RPM_TRANSPARENT means that the
call succeeds when RPM is not enabled instead of failing with
-EACCESS.

Note that the helpers like PM_RUNTIME_ACQUIRE_AUTOSUSPEND do
the same. So RPM_TRANSPARENT is used throughout the driver and
not just here.

> The pm_active logic seems overly complicated. Runtime PM is
> reference-counted, if you need more than get/put, please explain
> why.

The complexity is due to atomic_enable being void and me not simply
ignoring the failed state and running into SErrors as a follow-up.
See also Dmitry Baryshkov's talk at LPC:

https://www.youtube.com/watch?v=3D5Ell3CpdCr4

> > +	if (ret) {
> > +		dev_err(dp->dev, "runtime PM failure\n");
> > +		return;
> > +	}
> > +	dp->pm_active =3D true;
> > +

[...]

> > @@ -2208,39 +2283,67 @@ struct dw_dp *dw_dp_probe(struct platform_devic=
e *pdev, const struct dw_dp_plat_
> >  	dp->rstc =3D devm_reset_control_get(dev, NULL);
> >  	if (IS_ERR(dp->rstc)) {
> >  		dev_err_probe(dev, PTR_ERR(dp->rstc), "failed to get reset control\n=
");
> > -		return ERR_CAST(dp->rstc);
> > +		return PTR_ERR(dp->rstc);
> >  	}
> > =20
> >  	dp->irq =3D platform_get_irq(pdev, 0);
> >  	if (dp->irq < 0)
> > -		return ERR_PTR(dp->irq);
> > +		return dp->irq;
> > =20
> >  	ret =3D devm_request_threaded_irq(dev, dp->irq, NULL, dw_dp_irq,
> >  					IRQF_ONESHOT | IRQF_NO_AUTOEN, dev_name(dev), dp);
> >  	if (ret)
> > -		return ERR_PTR(ret);
> > +		return ret;
> > +
> > +	/*
> > +	 * Disable IRQ a second time; this ensures the interrupt is only
> > +	 * enabled when the bridge is attached AND runtime PM is enabled.
>=20
> I's quite unusual to disable interrupts manually when runtime-suspending
> a device. Please explain why this is needed.

It ensures there are no issues with spurious interrupts. Running the
interrupt handler while the device is runtime suspended is a safe
way into an SError. FWIW I don't expect any spurious interrupts to
arrive, but it's also not very expensive to handle it in an
always-safe manner.

> > +	 * Also register a devm action to restore the correct balance during
> > +	 * device removal.
> > +	 */
> > +	disable_irq(dp->irq);

Greetings,

-- Sebastian

--r7dyhwjghclvhdfo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsdjxYACgkQ2O7X88g7
+pr44A//e3nJWz/E3m7VCWqqMVfrrcRp0DgR6mr6Mm6NQYWJHRWIztruJh97gL/Z
VJETc6ldbA/38eAL9FsNsScMySHC6ADxXtTTneVq32h/1P62gjD9SFkDCAg9ocNm
yrR0Vv+ENdHDbbUPVABxBrQdg88qvjhMS2QH4iRKfdyXWLS8OdkT6Z84SPYXjqH2
wp+jLi493vwwncvFJ7uuCQhIwkLsAL0zDoTVCVIMGfXfx6nFS8hQ3rQj8de963e8
e/6rvbIdoBebMweY2H1XZfTIXOTmGG1F4a+hmKzQTUzDEAIvmNmfeqLQmBfivrT3
NF6o7j7jGLhukJ4Jl7HVLIsAnA4oIHKXodJCjMx92spWWeTBisy8eHw8an+eVhos
NK2rNwcWRXolwR2+6DQv4AjrVvsk6z55OoY5bLA+iS7y8q84+1XYdpp69GytRUOm
GDch+D8EXwwvyQtxv/Vp7qcxN8JNMJt73g73td71Ip4vsXCcANxmS3VBmUuEq+w2
8Z8KfcVLaZHQXbYF9k+8BY+6vo+oK2M4/u9OurySScVY9HxyCYEMeZcwncWE90+T
JmXCi39Sod62C/EuIgbpl7+qRYlECIBj6iNrgZBaQNNDOF1XUC1PzGgLrqmVtVv1
gtNqzmOL8wCRBJiZFz7MLPYTE4ui+OdKsYHael9SnlIxihpz3gE=
=wdUF
-----END PGP SIGNATURE-----

--r7dyhwjghclvhdfo--
