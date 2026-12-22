Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0425606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZlzZZeA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3965210FBD3;
	Tue, 22 Dec 2026 18:20:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D417310FBC8
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:20:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B35FB44536;
 Tue, 22 Dec 2026 18:20:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A071F000DC;
 Tue, 22 Dec 2026 18:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797963641;
 bh=s2EVJ6tiVaZFuRRlMqYBn/3hoa4yyaVmOIzNZvgbP9w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aZlzZZeAVgRBIEwQuCTvq6vddqc0tMToy90GejONmu5qF1Ffy9DAIz0FUVTusyQt4
 1c9SnVX+i+e87/X4PyTRi/LvCc8i/wzONzfVu9VdZejwdkUuL60S1Gs20Bn4rMyOBH
 iScRBHw40zOwvT0xHo8LZYW+H+1Dw/24W7DzbyLUcfvOOiujyXlsLv6OOa7sZzeIYf
 2bpGU8vXWsmLEdWJnq6zuyTehf8SjG/3ZfU6FYqg5V9cmjlBw7PjI0p3sVjY3Amk+C
 gEDT5DLxmgPjJzsBCXq7uljb456e/Er2OeItqxERnLIl9M0ff1/G9+Sg8slDdmVx0m
 VtXLOzxh3uuWw==
Message-ID: <sashiko-outbox-284802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 20/22] phy: cadence-torrent: rework suspend/resume to
 restore link config
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-20-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-20-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:20:40 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] phy: cadence-torrent: tp_phy_on() breaks already-configured
  DisplayPort links
- [Medium] phy: cadence-torrent: tp_resume_noirq() leaves active DP
  links unstarted
- [Medium] phy: cadence-torrent: tp_resume_noirq() error paths corrupt
  reset/clk state
- [Medium] phy: cadence-torrent: tp_phy_on() error path resets shared
  phy_rst prematurely
- [Medium] phy: cadence-torrent: missing rollback on reset error in
  tp_suspend_noirq()
- [Medium] phy: cadence-torrent: tp_phy_off() leaves link reset asserted
  on phy_rst error
- [Medium] phy: cadence-torrent: unlocked read of private
  phy->power_count in tp_resume_noirq()
- [Low] phy: cadence-torrent: tp_ref_clks_init() mutates ref_clk_rate
  before clk1 init
--

commit f67500bfb7965789d7c07f5b080ec1692a0dbe23
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rework suspend/resume to restore link config

This commit tracks PHY and link reset states to avoid tearing down
reference clocks and resets unnecessarily during suspend, reconfigures
the PHY on resume when needed, and moves DisplayPort initialization from
tp_phy_init() to tp_phy_on().

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 9785c453524ab..915fdca3be7b0 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -1579,44 +1585,61 @@ static int tp_phy_configure(struct phy *phy, unio=
n phy_configure_opts *opts)

[ ... ]

>  	if (link->phy_type =3D=3D TYPE_DP) {
> -		if (!link->already_configured) {
> +		/*
> +		 * DPTX registers should not be accessed from resume_noirq. In practic=
e this
> +		 * should never happen, either phy_power_off() was called before going=
 to
> +		 * suspend, or the link does not need to be reconfigured/re-started.
> +		 */
> +		if (!link->already_configured && !from_resume) {
>  			ret =3D tp_dp_run(tp_data, link);
>  			if (ret < 0) {
>  				dev_err(tp_data->dev, "Failed to start DisplayPort link\n");
> -				goto reset_link;
> +				return ret;
>  			}
>  		}

[Severity: Medium]
Does skipping tp_dp_run() when from_resume is true leave active
DisplayPort links unstarted after suspend/resume?

The comment assumes a DP consumer either calls phy_power_off() before
suspend or does not need reconfiguration on resume, but cdns-mhdp8546
only calls phy_power_on() in cdns_mhdp_probe() and has no PM
suspend/resume callbacks.  On TI K3 platforms, parent wiz_resume_noirq()
resets the SERDES via wiz_init(), so tp_resume_noirq() sees
!tp_is_already_configured(tp_data), asserts resets, reprograms the CDB
registers, and calls tp_start_link(..., true), which skips both
tp_dp_phy_init() and tp_dp_run().  Since cdns-mhdp8546 never calls
phy_power_on() again, the DisplayPort link stays dead with its PLL and
lanes disabled while resume returns 0.

Even without hardware state loss, a DP link probed as already_configured
starts with ref_clk_rate =3D=3D CLK_ANY, so the first tp_resume_noirq() sets
ref_clk_changed and triggers the same reset and reconfiguration path.

[ ... ]

> @@ -1627,23 +1650,60 @@ static int tp_phy_on(struct phy *phy)

[ ... ]

> +static int tp_phy_on(struct phy *phy)
> +{
> +	struct tp_link *link =3D phy_get_drvdata(phy);
> +	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
> +	int ret;
> +
> +	mutex_lock(&tp_data->lock);
> +
> +	/*
> +	 * Initialize the DPTX registers from phy_power_on() rather than phy_in=
it():
> +	 * their state may not survive suspend, and phy_init() only runs once a=
t probe time.
> +	 */
> +	if (link->phy_type =3D=3D TYPE_DP) {
> +		ret =3D tp_dp_phy_init(tp_data, link);
> +		if (ret)
> +			goto done;
> +	}

[Severity: High]
Will calling tp_dp_phy_init() unconditionally here break
already-configured DisplayPort links?

Previously tp_phy_init() only called tp_dp_phy_init() when
!link->already_configured.  When cdns_torrent_phy_probe() detects an
already-configured PHY, it skips tp_ref_clks_init(), leaving
tp_data->ref_clk_rate at CLK_ANY (now 0).  When cdns_mhdp_probe() then
calls phy_power_on(), tp_dp_phy_init() rejects CLK_ANY with -EINVAL,
failing probe.

Even without the ref clock check, tp_dp_phy_init() calls
tp_dp_set_lanes(), which pulses lane reset and clears
PHY_PMA_XCVR_PLLCLK_EN and PHY_PMA_XCVR_POWER_STATE_REQ, while
tp_start_link() skips tp_dp_run() because link->already_configured is
still true, tearing down the live DisplayPort link.

[ ... ]

>  reset_link:
> -	reset_control_assert(link->lnk_rst);
> +	tp_control_link_reset(link, true);
>  phy_reset:
>  	if (tp_data->nb_phy_on =3D=3D 0)
> -		reset_control_assert(tp_data->phy_rst);
> +		tp_control_phy_reset(tp_data, true);
>  done:

[Severity: Medium]
Can the phy_reset error path assert the shared phy_rst while sibling
bootloader-configured links are still active?

On a multilink already-configured PHY, tp_data->nb_phy_on starts at 0
while all links have already_configured set.  Unlike tp_phy_off(), which
checks !has_already_configured_link(tp_data) before asserting
tp_data->phy_rst, this path only checks tp_data->nb_phy_on =3D=3D 0, so a
failure in tp_control_link_reset() or tp_start_link() on the first link
resets the shared PHY and disrupts the other live links.

[ ... ]

> @@ -1666,12 +1726,12 @@ static int tp_phy_off(struct phy *phy)
> =20
>  	guard(mutex)(&tp_data->lock);
> =20
> -	ret =3D reset_control_assert(link->lnk_rst);
> +	ret =3D tp_control_link_reset(link, true);
>  	if (ret)
>  		return ret;
> =20
>  	if (tp_data->nb_phy_on =3D=3D 1 && !has_already_configured_link(tp_data=
)) {
> -		ret =3D reset_control_assert(tp_data->phy_rst);
> +		ret =3D tp_control_phy_reset(tp_data, true);
>  		if (ret)
>  			return ret;
>  	}

[Severity: Medium]
If tp_control_phy_reset(tp_data, true) fails here, does link->lnk_rst
remain asserted while phy->power_count and tp_data->nb_phy_on stay at 1?

Because phy_power_off() does not decrement phy->power_count when
ops->power_off() returns an error, returning without rolling back
tp_control_link_reset(link, true) leaves link->rst_asserted true while
the link is still accounted as powered on.  Subsequent phy_power_on()
calls will then skip ops->power_on(), and tp_suspend_noirq() will skip
ref-clock teardown because nb_phy_on is still non-zero.

[ ... ]

> @@ -2568,27 +2623,38 @@ static int tp_ref_clk_init(const struct tp_data *=
tp_data, struct clk *clk, const
>  	return ret;
>  }
> =20
> -static int tp_ref_clks_init(struct tp_data *tp_data)
> +static int tp_ref_clks_init(struct tp_data *tp_data, bool *changed)
>  {
> +	enum cdns_torrent_ref_clk ref_clk_rate;
>  	int ret;
> =20
>  	if (tp_data->ref_clks_initialized)
>  		return 0;
> =20
> -	ret =3D tp_ref_clk_init(tp_data, tp_data->clk, "main", &tp_data->ref_cl=
k_rate);
> +	ret =3D tp_ref_clk_init(tp_data, tp_data->clk, "main", &ref_clk_rate);
>  	if (ret)
>  		return ret;
> =20
> +	if (ref_clk_rate !=3D tp_data->ref_clk_rate) {
> +		tp_data->ref_clk_rate =3D ref_clk_rate;
> +		*changed =3D true;
> +	}
> +
>  	if (!tp_data->clk1) {
> -		tp_data->ref_clk1_rate =3D tp_data->ref_clk_rate;
> +		ref_clk_rate =3D tp_data->ref_clk_rate;
>  	} else {
> -		ret =3D tp_ref_clk_init(tp_data, tp_data->clk1, "PLL1", &tp_data->ref_=
clk1_rate);
> +		ret =3D tp_ref_clk_init(tp_data, tp_data->clk1, "PLL1", &ref_clk_rate);
>  		if (ret) {
>  			clk_disable_unprepare(tp_data->clk);
>  			return ret;
>  		}
>  	}

[Severity: Low]
Should tp_data->ref_clk_rate and *changed be updated only after clk1
initialization succeeds?

If tp_ref_clk_init() fails for tp_data->clk1 after main clk changed
rate, tp_data->ref_clk_rate is already overwritten while
ref_clks_initialized stays false.  On a later retry where clk1 succeeds,
tp_resume_noirq() would not see *changed set and could miss
reconfiguring the PHY for the new main clock rate.

[ ... ]

> @@ -3091,56 +3159,131 @@ static int tp_suspend_noirq(struct device *dev)

[ ... ]

> +	for (u8 i =3D 0; i < tp_data->nb_links; i++) {
> +		struct tp_link *link =3D &tp_data->links[i];
> +
> +		if (link->already_configured) {
> +			ret =3D tp_control_link_reset(link, true);
> +			if (ret)
> +				return ret;
> +
> +			link->already_configured =3D false;
> +			already_config_link_reset =3D true;
> +		}
>  	}
> =20
> -	tp_ref_clks_uninit(tp_data);
> -	return 0;
> +	/* Put the torrent PHY in reset if all links are in reset */
> +	if (already_config_link_reset && !tp_data->nb_phy_on) {
> +		ret =3D tp_control_phy_reset(tp_data, true);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
If tp_control_link_reset() fails on a later link or
tp_control_phy_reset() fails here, shouldn't the already-reset links be
rolled back?

When suspend_noirq returns an error, device_suspend_noirq() aborts
suspend without setting is_noirq_suspended, so tp_resume_noirq() never
runs for this device.  Earlier already-configured links are then left in
reset with already_configured cleared while tp_data->phy_rst stays
deasserted and ref_clks_initialized remains false, breaking subsequent
phy_power_on() calls.

[ ... ]

>  static int tp_resume_noirq(struct device *dev)
>  {
> +	int ret;
> +	bool ref_clk_changed =3D false;
>  	struct tp_data *tp_data =3D dev_get_drvdata(dev);
> -	int node =3D tp_data->nb_links;
> -	int ret, i;
> =20
>  	mutex_lock(&tp_data->lock);
> =20
> -	ret =3D tp_refclk_driver_resume(tp_data);
> +	/* Enable APB unconditionally */
> +	ret =3D reset_control_deassert(tp_data->apb_rst);
>  	if (ret)
>  		goto done;
> =20
> -	ret =3D tp_ref_clks_init(tp_data);
> +	ret =3D tp_refclk_driver_resume(tp_data);
>  	if (ret)
> -		goto done;
> -
> -	/* Enable APB */
> -	reset_control_deassert(tp_data->apb_rst);
> +		goto failed;
> =20
> -	ret =3D tp_configure_links(tp_data);
> +	ret =3D tp_ref_clks_init(tp_data, &ref_clk_changed);
>  	if (ret)
> -		goto put_lnk_rst;
> +		goto failed;
> =20
> -	goto done;
> +	/*
> +	 * Check if the torrent PHY needs to be reconfigured:
> +	 *  - If the PHY are in reset, it is safer to force a re-configuration =
in this case,
> +	 *  - If the reference clock frequency was initialized or changed,
> +	 *  - If the configuration was lost.
> +	 */
> +	if (tp_data->rst_asserted || !tp_data->nb_phy_on || ref_clk_changed ||
> +	    !tp_is_already_configured(tp_data)) {
> +		/* First be sure that all the links and the torrent PHY are in reset */
> +		for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> +			ret =3D reset_control_assert(tp_data->links[i].lnk_rst);
> +			if (ret)
> +				goto failed;
> +		}
> =20
> -put_lnk_rst:
> -	for (i =3D 0; i < node; i++)
> -		reset_control_assert(tp_data->links[i].lnk_rst);
> -	reset_control_assert(tp_data->apb_rst);
> +		ret =3D reset_control_assert(tp_data->phy_rst);
> +		if (ret)
> +			goto failed;
> =20
> -	tp_ref_clks_uninit(tp_data);
> +		/* Then configure all the registers */
> +		ret =3D tp_configure_links(tp_data);
> +		if (ret)
> +			goto failed;
> =20
> +		/* Restore resets in previous state */
> +		if (!tp_data->rst_asserted) {
> +			ret =3D reset_control_deassert(tp_data->phy_rst);
> +			if (ret)
> +				goto failed;
> +		}
> +
> +		for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> +			struct tp_link *link =3D &tp_data->links[i];
> +
> +			if (!link->rst_asserted) {
> +				ret =3D reset_control_deassert(link->lnk_rst);
> +				if (ret)
> +					goto failed;
> +			}
> +		}
> +	}
> +
> +	/*
> +	 * For each link, if it was powered on and not held in reset,
> +	 * wait for the link to start up.
> +	 */
> +	for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> +		const struct tp_link *link =3D &tp_data->links[i];
> +
> +		if (link->phy->power_count && !link->rst_asserted) {
> +			ret =3D tp_start_link(tp_data, link, true);
> +			if (ret)
> +				goto done;
> +		}
> +	}

[Severity: Medium]
Is reading link->phy->power_count here a data race with phy-core?

phy->power_count is a private phy-core field updated under phy->mutex
after phy->ops->power_on() or power_off() has released tp_data->lock,
while tp_resume_noirq() only holds tp_data->lock (and cannot take
phy->mutex without inverting the lock order).

CPU0                              CPU1
                                  phy_power_on()
                                    mutex_lock(&phy->mutex)
                                    tp_phy_on()
                                      mutex_unlock(&tp_data->lock)
tp_resume_noirq()
  mutex_lock(&tp_data->lock)
  if (link->phy->power_count ...)   ++phy->power_count  <-- data race

Because of_phy_get() creates no PM device link and devm_of_phy_get()
ignores device_link_add() failures, an unlinked consumer calling
phy_power_on() during async noirq resume can race with this read and
cause tp_start_link() to be skipped or run spuriously.  Tracking a
per-link powered flag in struct tp_link under tp_data->lock would avoid
both the race and reaching into struct phy internals.

> +
> +	goto done;
> +
> +failed:
> +	for (u8 i =3D 0; i < tp_data->nb_links; ++i)
> +		tp_control_link_reset(&tp_data->links[i], true);
>  done:
>  	mutex_unlock(&tp_data->lock);
>  	return ret;

[Severity: Medium]
Does the error path in tp_resume_noirq() leave reset and clock state
desynchronized from the hardware?

If tp_configure_links() or reset_control_deassert(tp_data->phy_rst)
fails while tp_data->rst_asserted is false and nb_phy_on is non-zero,
hardware phy_rst stays asserted (from the earlier raw
reset_control_assert()) while tp_data->rst_asserted stays false.
Sibling tp_phy_on() calls then skip deasserting phy_rst because
nb_phy_on !=3D 0 and time out waiting for CMN ready.

There are several related issues on these error paths:

- The failed: label calls tp_control_link_reset(..., true) on every
  link, setting link->rst_asserted =3D true even for powered-on links so
  future resumes skip deasserting lnk_rst and skip tp_start_link().
- The failed: label no longer calls tp_ref_clks_uninit() or
  reset_control_assert(tp_data->apb_rst), leaving clocks enabled and APB
  out of reset when resume fails with nb_phy_on =3D=3D 0.
- A failure in tp_start_link() jumps straight to done:, leaving the
  failed link out of reset and skipping startup for any remaining
  powered-on links.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D20
