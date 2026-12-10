Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E416606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFBm4bZq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8329910ED9C;
	Thu, 10 Dec 2026 18:53:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 061A610ED9C
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:53:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BEC3D600FD;
 Thu, 10 Dec 2026 18:53:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A93C1F00A15;
 Thu, 10 Dec 2026 18:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796928792;
 bh=Q8XBKGdJwGg1fuJgoUzR/y+FPtjLRdXt33R85GVZyhc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MFBm4bZqaC22fOpTqUPn07nubfOuy1b505gKpddWz0i+VY+5wv5/1QXLaquU2w8Fc
 HUAnVmsEFQn3y7iLocpjp5pNLjCOBP4NKrj3YMFz98QQXmi+pXUaijhC/0MY8m8Avw
 0t25nN6S2Hz+H+Mzah5MtsmEsdvm/uyAMD1UHwcdNx+3jzcmcggB0mQtHvRSnfIZVN
 aK4DalJs2PCihYoZhxyemoA7Rw/QNRaRpXulXWJNThMMN38KBjrPpjEQwHGgeuOsvW
 dOAk4/JHgMU5K/AJUcW4uJbGWmf29MxQzRBQoE8R9u4KoOkkAQ5APnFxCbKRpuFvQC
 hR1Tz1DY6BjlQ==
Message-ID: <sashiko-outbox-261880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/21] phy: cadence-torrent: rework suspend/resume to
 restore link config
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-18-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-18-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:53:11 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] phy: cadence-torrent: tp_resume_noirq() accesses DPTX MMIO
  while DP PD is off
- [Medium] phy: cadence-torrent: uninitialized rst_asserted deasserts
  unpowered links
- [Medium] phy: cadence-torrent: tp_resume_noirq() error path desyncs
  rst_asserted
- [Medium] phy: cadence-torrent: tp_resume_noirq() unconditionally
  restarts active links
- [Medium] phy: cadence-torrent: tp_resume_noirq() skips
  tp_dp_phy_init() on DP restore
- [Medium] phy: cadence-torrent: tp_suspend_noirq() disables refclks
  before apb_rst
- [Medium] phy: cadence-torrent: missing mutex in tp_suspend_noirq() /
  tp_resume_noirq()
--

commit aed2a1e02c4eadc3e997fcd621cc12f48450b2d5
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rework suspend/resume to restore link config

This commit reworks suspend and resume to track PHY and link reset
states via rst_asserted flags, keep reference clocks enabled when links
remain powered on, and reconfigure and restart links on resume when
needed.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 6e36a19053dfa..5b159aa156337 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -2817,18 +2867,20 @@ static int cdns_torrent_phy_probe(struct platform=
_device *pdev)
> =20
>  	tp_data->already_configured =3D tp_is_already_configured(tp_data);
>  	if (!tp_data->already_configured) {
> -		ret =3D tp_ref_clks_init(tp_data);
> +		bool ref_clk_changed =3D false;
> +
> +		ret =3D tp_ref_clks_init(tp_data, &ref_clk_changed);
>  		if (ret)
>  			goto cleanup;
> =20
>  		/* First be sure that all the links and the torrent PHY are in reset */
>  		for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> -			ret =3D reset_control_assert(tp_data->links[i].lnk_rst);
> +			ret =3D tp_control_link_reset(&tp_data->links[i], true);
>  			if (ret)
>  				goto cleanup;
>  		}
> =20
> -		ret =3D reset_control_assert(tp_data->phy_rst);
> +		ret =3D tp_control_phy_reset(tp_data, true);
>  		if (ret)
>  			goto cleanup;

[Severity: Medium]
Can leaving rst_asserted false when already_configured is true cause
tp_resume_noirq() to deassert resets for unpowered links?

Because tp_data is zero-allocated and the already_configured branch
skips tp_control_link_reset() and tp_control_phy_reset(), rst_asserted
stays false for the PHY and every link even when nb_phy_on is zero.  On
a multilink PHY where one link is powered on and off while another is
never used, tp_resume_noirq() restores resets from !rst_asserted and
deasserts the unused link's lnk_rst while phy_rst stays asserted.  If no
link was ever powered on, both phy_rst and lnk_rst are deasserted on
resume and left deasserted when the next tp_suspend_noirq() cuts the ref
clocks and asserts apb_rst.

[ ... ]

> @@ -3054,52 +3106,100 @@ static int tp_refclk_driver_resume(struct tp_dat=
a *tp_data)
> =20
>  static int tp_suspend_noirq(struct device *dev)
>  {
> +	int ret =3D 0;
>  	struct tp_data *tp_data =3D dev_get_drvdata(dev);

[Severity: Medium]
Should tp_suspend_noirq() and tp_resume_noirq() acquire tp_data->lock?

All phy_ops callbacks serialize register writes and state updates with
tp_data->lock.  The DisplayPort consumer cdns-mhdp8546 has no PM
callbacks and queues hpd_work on the non-freezable system_wq, so a work
item queued before suspend_device_irqs() can race with noirq suspend or
resume:

CPU0                              CPU1
tp_resume_noirq()                 cdns_mhdp_hpd_work()
  reset_control_assert(phy_rst)     ...
  tp_configure_links()                phy_configure()
    tp_reg_set_bits(...)                tp_phy_configure()
                                          guard(mutex)(&tp_data->lock)
                                          tp_dp_set_rate(...)  <-- race

Unsynchronized register read-modify-writes, reset toggles, and accesses
to nb_phy_on and rst_asserted can corrupt PHY configuration or cause
tp_resume_noirq() to time out and fail resume.

>  	tp_data->already_configured =3D false;
> -	tp_ref_clks_uninit(tp_data);
> +	if (!tp_data->nb_phy_on) {
> +		tp_ref_clks_uninit(tp_data);
> +		ret =3D reset_control_assert(tp_data->apb_rst);
> +	}
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
Does this leave the reference clocks permanently disabled if
reset_control_assert(tp_data->apb_rst) fails?

When a suspend_noirq callback returns an error, device_suspend_noirq()
aborts without setting is_noirq_suspended, so tp_resume_noirq() will not
run to re-enable the clocks.  Because tp_ref_clks_init() is never called
from tp_phy_on(), subsequent phy_power_on() calls will time out waiting
for CMN ready.  Asserting apb_rst before calling tp_ref_clks_uninit()
and clearing already_configured avoids this.

[ ... ]

> +		/* Then configure all the registers */
> +		ret =3D tp_configure_links(tp_data);
> +		if (ret)
> +			goto failed;

[Severity: Medium]
Does restoring a DisplayPort link here miss tp_dp_phy_init()?

cdns-mhdp8546 calls phy_init() only during probe and has no PM callbacks
to re-invoke it on resume.  tp_configure_links() reprograms the SD0801
CDB registers, but tp_dp_phy_init() is the only place that enables DP
AUX (PHY_AUX_CTRL), configures active lanes via tp_dp_set_lanes(), and
deasserts DPTX PHY_RESET.  If the DPTX block lost power during suspend,
tp_start_link() -> tp_dp_run() will time out and fail resume.

[ ... ]

> +	/* For each link, if it was powered on and not held in reset,
> +	 * wait for the link to start up.
> +	 */
> +	for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> +		const struct tp_link *link =3D &tp_data->links[i];
> +
> +		if (link->phy->power_count && !link->rst_asserted) {
> +			ret =3D tp_start_link(tp_data, link);
> +			if (ret)
> +				goto failed;
> +		}
> +	}

[Severity: High]
Can calling tp_start_link() from tp_resume_noirq() access DPTX MMIO
registers while the DisplayPort power domain is still powered off?

On TI K3 SoCs such as J721E and J784S4, the Torrent PHY's dptx_phy
region resides in the MHDP power domain, separate from the serdes power
domain.  Because cdns-mhdp8546 keeps the PHY powered on across suspend
and has no PM callbacks, genpd_suspend_noirq() powers off the MHDP
domain during suspend, and on resume the supplier serdes4 runs
tp_resume_noirq() before consumer mhdp runs genpd_resume_noirq() to
power it back on.  tp_start_link() -> tp_dp_run() then accesses
tp_data->base while that power domain is off, which can cause an
external abort (SError) or hang the interconnect.

[Severity: Medium]
Should this tp_start_link() loop be inside the reconfiguration if-block
above?

When the PHY keeps its configuration across suspend (such as during
s2idle), the reconfiguration block is skipped, yet this loop still
runs.  Because tp_suspend_noirq() clears already_configured,
tp_start_link() calls tp_dp_run() on active DisplayPort links and cycles
live POWERSTATE_A0 lanes through POWERSTATE_A2 and back without consumer
link retraining, disrupting active display output.

[ ... ]

> +failed:
> +	for (u8 i =3D 0; i < tp_data->nb_links; ++i)
> +		tp_control_link_reset(&tp_data->links[i], true);
> =20
> +	tp_control_phy_reset(tp_data, true);
>  	return ret;
>  }

[Severity: Medium]
Does updating rst_asserted to true in this error path desynchronize it
from nb_phy_on and power_count?

When tp_resume_noirq() fails with nb_phy_on > 0, the PM core logs the
error and continues resuming.  Leaving phy_rst asserted with
rst_asserted =3D=3D true while nb_phy_on stays non-zero causes later
tp_phy_on() calls on sibling links to skip deasserting phy_rst and time
out, and causes future suspend/resume cycles to leave powered-on links
permanently stuck in reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D18
