Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7343D606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TpGk4MZv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB92410E996;
	Fri, 11 Dec 2026 14:29:16 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AE3B113435
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:29:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9F354C000A4;
 Fri, 11 Dec 2026 14:29:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9BE2260223;
 Fri, 11 Dec 2026 14:29:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C335111ED084C; Fri, 11 Dec 2026 15:29:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796999346; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=2BqfHnvDN9x+GgU+8o9Rw6LpfxYuhqTDPak8rWoqchI=;
 b=TpGk4MZvPt+SLRpiXwRE28GbYEhoEbUQJJJ/O2EbaHtf/iFBybwSb9oMm6azr/fF7+qRGh
 UFvykeS3ANAd+KEzuHias7Ga7lmKP5yYYv8dF6+LiwSTKxAbVTqbTbfxgnVYxNdwS7UD8w
 CiCjKYn4fe3qbzJJqAVUrmYc34wKhFvAVzMA6vCPpUBerkTgFS7NmYCavpv8MuO5scX5bI
 j8Ls0dcHazOSBsf7/y8XpM3vpBPeQuGxjJFPUJnikSXjfVtewztrxyQhB4iIxEur4Fq+7d
 KnkJpH8aDEJfgNkKauiTM3KbfyM4ALse5Tr+GDvtTVwF3hi6b/86+D/5IRafiw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 13/21] phy: cadence-torrent: rework ref clock init and
 probe cleanup
Date: Fri, 11 Dec 2026 15:29:03 +0100
Message-ID: <vfWwh1swTBWjC5lzT0ZyDQ@bootlin.com>
In-Reply-To: <sashiko-outbox-261756@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261756@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 10, 2026 at 6:34=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> > +static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *=
clk, const char *name,
> > +			   enum cdns_torrent_ref_clk *p_ref_clk_rate)
> >  {
> > -	unsigned long ref_clk1_rate;
> > -	unsigned long ref_clk_rate;
> > +	struct device *dev =3D tp_data->dev;
> > +	u32 ref_clk_rate;
> >  	int ret;
> > =20
> > -	ret =3D clk_prepare_enable(tp_data->clk);
> > +	ret =3D clk_prepare_enable(clk);
> >  	if (ret) {
> > -		dev_err(tp_data->dev, "Failed to prepare ref clock: %d\n", ret);
> > +		dev_err(dev, "Failed to prepare %s ref clock: %d\n", name, ret);
> >  		return ret;
> >  	}
> > =20
> > -	ref_clk_rate =3D clk_get_rate(tp_data->clk);
> > +	ref_clk_rate =3D clk_get_rate(clk);
> >  	if (!ref_clk_rate) {
> > -		dev_err(tp_data->dev, "Failed to get ref clock rate\n");
> > +		dev_err(dev, "Failed to get %s ref clock rate\n", name);
> >  		ret =3D -EINVAL;
> >  		goto disable_clk;
> >  	}
> > =20
> >  	switch (ref_clk_rate) {
> >  	case REF_CLK_19_2MHZ:
> > -		tp_data->ref_clk_rate =3D CLK_19_2_MHZ;
> > +		*p_ref_clk_rate =3D CLK_19_2_MHZ;
> >  		break;
> >  	case REF_CLK_25MHZ:
> > -		tp_data->ref_clk_rate =3D CLK_25_MHZ;
> > +		*p_ref_clk_rate =3D CLK_25_MHZ;
> >  		break;
> >  	case REF_CLK_100MHZ:
> > -		tp_data->ref_clk_rate =3D CLK_100_MHZ;
> > +		*p_ref_clk_rate =3D CLK_100_MHZ;
> >  		break;
> >  	case REF_CLK_156_25MHZ:
> > -		tp_data->ref_clk_rate =3D CLK_156_25_MHZ;
> > +		*p_ref_clk_rate =3D CLK_156_25_MHZ;
> >  		break;
> >  	default:
> > -		dev_err(tp_data->dev, "Invalid ref clock rate\n");
> > +		dev_err(dev, "Invalid ref clock rate: %u Hz\n", ref_clk_rate);
> >  		ret =3D -EINVAL;
> >  		goto disable_clk;
> >  	}
>=20
> [Severity: Low]
> Should ref_clk_rate remain unsigned long to match clk_get_rate()?  On 64-=
bit
> platforms, narrowing it to u32 truncates any misconfigured rate >=3D 2^32=
 Hz,
> which could silently match a valid REF_CLK_* case or log a wrong frequenc=
y.

In v4 ref_clk_rate type will be changed to "unsigned long" to prevent that.
=20
> Also, the default branch omits name from the error message, losing the
> distinction between the main and PLL1 reference clocks.  Using unsigned l=
ong
> for ref_clk_rate and printing name with %lu Hz would address both.

In v4 the clock name will be printed for the "Invalid ref clock rate"
error message.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



