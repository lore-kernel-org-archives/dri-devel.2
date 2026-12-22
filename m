Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F0B606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkzEc+t/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 687C610FBDB;
	Tue, 22 Dec 2026 18:31:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DB7410EA5E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:31:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3B5094121A;
 Tue, 22 Dec 2026 18:31:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B1B1F000D9;
 Tue, 22 Dec 2026 18:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797964282;
 bh=wBNKU4T33t9iV2eegrexChyGePVgVEJtJkMnl8i2iXM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fkzEc+t/GVISCW/lmRQgdK/fU/VmiRG+1O8K0mlfSUUjHQR0c2A2IRoHTj/zKjGGS
 AyvHGZVvkkge0XDZRSZcMRW2t+NwI7/z5fX7meXLkjXASRfR6g0EfNnlS1lKVf/DF+
 t+QjPAbC+RqEQ/aQyFAyQMG96RO7rW/4k3QdvExbVklrW5cFqPYfVB0uYIlBPc1Dkx
 bUlSKKptANSkOKdUwYrG38grSZDTypI6Jf83o7rOI9ZGiNFo61Uc5zSNbaNBqvkf64
 nne3zCXAor6a4M7xjgMNBEsrMl3DoMj9n1TqYJ272Hfq69KCYWiSb4VYTxKZmk2WbH
 gxh870ncOCb4w==
Message-ID: <sashiko-outbox-284813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 22/22] phy: cadence-torrent: allow forcing a PHY
 re-configuration
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-22-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-22-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:31:21 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] phy: cadence-torrent: apb_rst pulse wipes refclk_driver
  parent state
- [Medium] phy: cadence-torrent: apb_rst pulse races with published
  clock ops
- [Medium] phy: cadence-torrent: ignored reset_control_assert() error in
  probe
- [Medium] phy: cadence-torrent: missing hold delay in apb_rst pulse at
  probe
- [Medium] phy: cadence-torrent: apb_rst pulsed before asserting phy and
  link resets
--

commit 9f0c876526cc5e445ee34601586eb49452f830d8
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: allow forcing a PHY re-configuration

This commit adds a force_reconfigure module parameter to the Cadence
Torrent PHY driver so probe can pulse the APB reset and reconfigure the
PHY from scratch even if it was already configured by the bootloader.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 70bc6952e7acf..3585650b9ded8 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -5178,6 +5183,13 @@ static int cdns_torrent_phy_probe(struct platform_=
device *pdev)
>  	if (ret)
>  		goto cleanup;
> =20
> +	/*
> +	 * Pulse the APB reset so the PHY is reconfigured from a clean state.
> +	 * Ignore the returned error: the APB is deasserted right after.
> +	 */
> +	if (tp_force_reconfigure)
> +		reset_control_assert(tp_data->apb_rst);
> +
>  	/* Enable APB */
>  	ret =3D reset_control_deassert(tp_data->apb_rst);
>  	if (ret)

[Severity: Medium]
Does pulsing apb_rst here wipe the CMN_CDIAG_REFCLK_DRV0_CTRL_4 setting
programmed earlier by tp_clk_register()?

tp_refclk_driver_register() writes 1 to CMN_CDIAG_REFCLK_DRV0_CTRL_4 to
select derived_refclk before devm_clk_hw_register(), so CCF caches
derived_refclk as the parent.  Pulsing apb_rst resets the register to 0
(received_refclk), and unlike tp_resume_noirq() probe never restores it.

Because clk_core_set_parent_nolock() returns early when core->parent
matches the requested parent, hardware and CCF stay out of sync.  Moving
tp_clk_register() after APB reset and PHY setup avoids wiping the clock
state.

[Severity: Medium]
Can asserting apb_rst here race with clk_ops callbacks on the clocks
already published by tp_clk_register()?

CPU0                              CPU1
cdns_torrent_phy_probe()
  tp_clk_register()
    devm_of_clk_add_hw_provider()
                                  clk consumer / clk_summary
                                    tp_refclk_driver_is_enabled()
  reset_control_assert(apb_rst)
                                      tp_reg_field_read() <-- APB in reset
  reset_control_deassert(apb_rst)

Because the clock provider is live before the reset pulse, a concurrent
consumer can run unlocked readw()/writew() accesses to APB registers
while APB is in reset, or have its clock settings wiped.  Moving
tp_clk_register() after APB reset and PHY setup closes this window.

[Severity: Medium]
Should the return value of reset_control_assert(tp_data->apb_rst) be
checked instead of ignored?

When the optional torrent_apb reset is absent from DT, apb_rst is NULL
and reset_control_assert() already returns 0.  A non-zero return means
asserting a present reset actually failed, such as -ENOTSUPP on a
pulse-only reset controller where reset_control_deassert() returns 0.

Ignoring the error leaves the CDB registers in their bootloader state
while probe continues silently as if a clean reset occurred.

[Severity: Medium]
Is a hold delay needed between reset_control_assert() and
reset_control_deassert(), or should this use reset_control_reset()?

MMIO reset controllers such as reset-simple perform immediate writes in
.assert() and .deassert() with no internal delay, so back-to-back calls
can produce a reset pulse too brief to reset the synchronous APB
registers back to their defaults.

[Severity: Medium]
Doesn't pulsing apb_rst before asserting lnk_rst and phy_rst invert the
driver's reset order?

Both cdns_torrent_phy_remove() and tp_suspend_noirq() assert all lnk_rst
handles first, then phy_rst, and apb_rst last.  Here apb_rst is pulsed
while a bootloader-configured PHY still has its links and PLLs out of
reset, resetting CDB registers underneath active lanes.

In addition, if tp_read_techno_revision(), tp_find_link_cfg(), or
tp_ref_clks_init() fails afterwards, probe aborts with CDB registers
wiped while phy_rst and lnk_rst were never asserted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D22
