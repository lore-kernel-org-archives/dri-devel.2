Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7128606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OGsHNyWz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02A4510E3A9;
	Mon, 21 Dec 2026 15:11:12 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AA5210E3A9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:11:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id C86CE1A1B85;
 Mon, 21 Dec 2026 15:11:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9BEF760360;
 Mon, 21 Dec 2026 15:11:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CD987103C1D12; Mon, 21 Dec 2026 16:11:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797865862; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=eJGsDx9d4/vxc6dZ7v3H6SxVhNaPrgWgB7t4LhnUyV0=;
 b=OGsHNyWzGXVAV79Mp8aa5NItMCyYYmgdTkTrWCk0wPrg5gv0jSibgi05+iO5zlOYZdxiuC
 CtDRHDLrPg6JuDdLogA763v0RelLa24Kz7S16OudLC2ntPX6LYvx5swmGxt7R7zd6P7Y4a
 JOj0iEp3HPnW1RPKjiQlXtrKe4wXWUfv0gJuHAXOItrfngFrjEKmDzRX0TbIJHqI9QC+1F
 UCI6OjusZ1DizrCFjEgRwE7Q+VPkMPgTtcIs7pApOjYV8ET3B5CWKejX6LExbJ5wBZVYw+
 sQyBr2qIWi06BMyKA1ZHcvPXHXGDPWmuDM6O6YBBG2t7YDd4TVQjYqTbHUf7/w==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 18/21] phy: cadence-torrent: rework suspend/resume to
 restore link config
Date: Mon, 21 Dec 2026 16:10:59 +0100
Message-ID: <xV_kce24S6KX-MezD1K1dA@bootlin.com>
In-Reply-To: <sashiko-outbox-261880@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-18-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261880@kernel.org>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 10, 2026 at 7:53=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] phy: cadence-torrent: tp_resume_noirq() accesses DPTX MMIO
>   while DP PD is off
> - [Medium] phy: cadence-torrent: uninitialized rst_asserted deasserts
>   unpowered links
> - [Medium] phy: cadence-torrent: tp_resume_noirq() error path desyncs
>   rst_asserted
> - [Medium] phy: cadence-torrent: tp_resume_noirq() unconditionally
>   restarts active links
> - [Medium] phy: cadence-torrent: tp_resume_noirq() skips
>   tp_dp_phy_init() on DP restore
> - [Medium] phy: cadence-torrent: tp_suspend_noirq() disables refclks
>   before apb_rst
> - [Medium] phy: cadence-torrent: missing mutex in tp_suspend_noirq() /
>   tp_resume_noirq()
> --
>=20
> commit aed2a1e02c4eadc3e997fcd621cc12f48450b2d5
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: rework suspend/resume to restore link config
>=20
> This commit reworks suspend and resume to track PHY and link reset
> states via rst_asserted flags, keep reference clocks enabled when links
> remain powered on, and reconfigure and restart links on resume when
> needed.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 6e36a19053dfa..5b159aa156337 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -2817,18 +2867,20 @@ static int cdns_torrent_phy_probe(struct platfo=
rm_device *pdev)
> > =20
> >  	tp_data->already_configured =3D tp_is_already_configured(tp_data);
> >  	if (!tp_data->already_configured) {
> > -		ret =3D tp_ref_clks_init(tp_data);
> > +		bool ref_clk_changed =3D false;
> > +
> > +		ret =3D tp_ref_clks_init(tp_data, &ref_clk_changed);
> >  		if (ret)
> >  			goto cleanup;
> > =20
> >  		/* First be sure that all the links and the torrent PHY are in reset=
 */
> >  		for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> > -			ret =3D reset_control_assert(tp_data->links[i].lnk_rst);
> > +			ret =3D tp_control_link_reset(&tp_data->links[i], true);
> >  			if (ret)
> >  				goto cleanup;
> >  		}
> > =20
> > -		ret =3D reset_control_assert(tp_data->phy_rst);
> > +		ret =3D tp_control_phy_reset(tp_data, true);
> >  		if (ret)
> >  			goto cleanup;
>=20
> [Severity: Medium]
> Can leaving rst_asserted false when already_configured is true cause
> tp_resume_noirq() to deassert resets for unpowered links?
>=20
> Because tp_data is zero-allocated and the already_configured branch
> skips tp_control_link_reset() and tp_control_phy_reset(), rst_asserted
> stays false for the PHY and every link even when nb_phy_on is zero.  On
> a multilink PHY where one link is powered on and off while another is
> never used, tp_resume_noirq() restores resets from !rst_asserted and
> deasserts the unused link's lnk_rst while phy_rst stays asserted.  If no
> link was ever powered on, both phy_rst and lnk_rst are deasserted on
> resume and left deasserted when the next tp_suspend_noirq() cuts the ref
> clocks and asserts apb_rst.

In v4, when suspending put the already configured links into reset when no
consumer is holding them powered on, so they can be re-initialized
properly on resume.
There is not much we can do here, and this is the safest option.

> > @@ -3054,52 +3106,100 @@ static int tp_refclk_driver_resume(struct tp_d=
ata *tp_data)
> > =20
> >  static int tp_suspend_noirq(struct device *dev)
> >  {
> > +	int ret =3D 0;
> >  	struct tp_data *tp_data =3D dev_get_drvdata(dev);
>=20
> [Severity: Medium]
> Should tp_suspend_noirq() and tp_resume_noirq() acquire tp_data->lock?
>=20
> All phy_ops callbacks serialize register writes and state updates with
> tp_data->lock.  The DisplayPort consumer cdns-mhdp8546 has no PM
> callbacks and queues hpd_work on the non-freezable system_wq, so a work
> item queued before suspend_device_irqs() can race with noirq suspend or
> resume:
>=20
> CPU0                              CPU1
> tp_resume_noirq()                 cdns_mhdp_hpd_work()
>   reset_control_assert(phy_rst)     ...
>   tp_configure_links()                phy_configure()
>     tp_reg_set_bits(...)                tp_phy_configure()
>                                           guard(mutex)(&tp_data->lock)
>                                           tp_dp_set_rate(...)  <-- race
>=20
> Unsynchronized register read-modify-writes, reset toggles, and accesses
> to nb_phy_on and rst_asserted can corrupt PHY configuration or cause
> tp_resume_noirq() to time out and fail resume.

This is indeed an issue. In an early version of the series, the lock was
taken but this was dropped. It will be fixed in v4.

> >  	tp_data->already_configured =3D false;
> > -	tp_ref_clks_uninit(tp_data);
> > +	if (!tp_data->nb_phy_on) {
> > +		tp_ref_clks_uninit(tp_data);
> > +		ret =3D reset_control_assert(tp_data->apb_rst);
> > +	}
> > =20
> > -	return 0;
> > +	return ret;
> >  }
>=20
> [Severity: Medium]
> Does this leave the reference clocks permanently disabled if
> reset_control_assert(tp_data->apb_rst) fails?
>=20
> When a suspend_noirq callback returns an error, device_suspend_noirq()
> aborts without setting is_noirq_suspended, so tp_resume_noirq() will not
> run to re-enable the clocks.  Because tp_ref_clks_init() is never called
> from tp_phy_on(), subsequent phy_power_on() calls will time out waiting
> for CMN ready.  Asserting apb_rst before calling tp_ref_clks_uninit()
> and clearing already_configured avoids this.

I guess I can change that in v4, since failing to reset APB is not that
important (the reset is optional): We can ignore the return value of
reset_control_assert(tp_data->apb_rst).

>=20
> > +		/* Then configure all the registers */
> > +		ret =3D tp_configure_links(tp_data);
> > +		if (ret)
> > +			goto failed;
>=20
> [Severity: Medium]
> Does restoring a DisplayPort link here miss tp_dp_phy_init()?
>=20
> cdns-mhdp8546 calls phy_init() only during probe and has no PM callbacks
> to re-invoke it on resume.  tp_configure_links() reprograms the SD0801
> CDB registers, but tp_dp_phy_init() is the only place that enables DP
> AUX (PHY_AUX_CTRL), configures active lanes via tp_dp_set_lanes(), and
> deasserts DPTX PHY_RESET.  If the DPTX block lost power during suspend,
> tp_start_link() -> tp_dp_run() will time out and fail resume.

In v4 tp_dp_phy_init() will be called from phy_power_on().

> > +	/* For each link, if it was powered on and not held in reset,
> > +	 * wait for the link to start up.
> > +	 */
> > +	for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> > +		const struct tp_link *link =3D &tp_data->links[i];
> > +
> > +		if (link->phy->power_count && !link->rst_asserted) {
> > +			ret =3D tp_start_link(tp_data, link);
> > +			if (ret)
> > +				goto failed;
> > +		}
> > +	}
>=20
> [Severity: High]
> Can calling tp_start_link() from tp_resume_noirq() access DPTX MMIO
> registers while the DisplayPort power domain is still powered off?
>=20
> On TI K3 SoCs such as J721E and J784S4, the Torrent PHY's dptx_phy
> region resides in the MHDP power domain, separate from the serdes power
> domain.  Because cdns-mhdp8546 keeps the PHY powered on across suspend
> and has no PM callbacks, genpd_suspend_noirq() powers off the MHDP
> domain during suspend, and on resume the supplier serdes4 runs
> tp_resume_noirq() before consumer mhdp runs genpd_resume_noirq() to
> power it back on.  tp_start_link() -> tp_dp_run() then accesses
> tp_data->base while that power domain is off, which can cause an
> external abort (SError) or hang the interconnect.

This code path should never be reached. The DP phy consumer must call
phy_power_off() before going to suspend.
In v4, a check will be added to skip tp_dp_run() when executed from
tp_resume_noirq().

> [Severity: Medium]
> Should this tp_start_link() loop be inside the reconfiguration if-block
> above?
>=20
> When the PHY keeps its configuration across suspend (such as during
> s2idle), the reconfiguration block is skipped, yet this loop still
> runs.  Because tp_suspend_noirq() clears already_configured,
> tp_start_link() calls tp_dp_run() on active DisplayPort links and cycles
> live POWERSTATE_A0 lanes through POWERSTATE_A2 and back without consumer
> link retraining, disrupting active display output.

No. From tp_resume_noirq() we should wait the link to be ready even if
the torrent PHY was not re-configured. However, for the special case of DP,
we should not try to call tp_dp_run() as explained above.

>=20
> > +failed:
> > +	for (u8 i =3D 0; i < tp_data->nb_links; ++i)
> > +		tp_control_link_reset(&tp_data->links[i], true);
> > =20
> > +	tp_control_phy_reset(tp_data, true);
> >  	return ret;
> >  }
>=20
> [Severity: Medium]
> Does updating rst_asserted to true in this error path desynchronize it
> from nb_phy_on and power_count?
>=20
> When tp_resume_noirq() fails with nb_phy_on > 0, the PM core logs the
> error and continues resuming.  Leaving phy_rst asserted with
> rst_asserted =3D=3D true while nb_phy_on stays non-zero causes later
> tp_phy_on() calls on sibling links to skip deasserting phy_rst and time
> out, and causes future suspend/resume cycles to leave powered-on links
> permanently stuck in reset.

If resuming failed, it is highly unlikely that the links will be
operational. However, it is not necessary to put the Torrent PHY in
reset when resume fails, so in v4, tp_control_phy_reset(tp_data, true)
will not be called.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



