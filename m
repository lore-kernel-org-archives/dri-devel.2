Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1743606A697
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKxct5lB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F77010E023;
	Thu, 10 Dec 2026 19:39:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42E2610E023
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:38:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 97DBB45388;
 Thu, 10 Dec 2026 19:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 223EE1F0092B;
 Thu, 10 Dec 2026 19:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796931533;
 bh=uGvkWjv9hFXJmAhniUglYS11/K7x/I6BcJ9FB1oY2ZY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iKxct5lBadQ5tFOWgce3c5Q08T0aervq+xdcfLmNTYv9XcbknzkxNe6XOexj+22Hv
 uc7bpCOQXcUhNamnv9fIZzg/KRWr+zwKpi1f21rDfsaj3BM9PQ3cizXCrGXyM7B11E
 pcjjoeD8OrKgTdPiIsUOT/z5RWRrykxUbpoyjTU6E4acb3CTO+xo460fh+H2nWfpHr
 vzbdTSmt+4gFJxeF0ap/Gdx6pMBsXR7tORbYtXEvaDGwndWot0VWoeYVWL6inpjQTk
 vb9WwTUdZgQciGqoyGvtRwsWpsPS/s5+6VVebgpCwbFVAhjbY+y89ZyYq6qmlKzIuC
 adVzLrxXz2yfg==
Message-ID: <sashiko-outbox-261937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 21/21] phy: cadence-torrent: allow forcing a PHY
 re-configuration
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:38:52 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: force_reconfigure omits APB/CDB and WIZ
  reset
--

commit 15b9641c81fa8a1dcb9bcfa997ed410743ec4439
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: allow forcing a PHY re-configuration

This commit adds a force_reconfigure module parameter to
phy-cadence-torrent so cdns_torrent_phy_probe() ignores the
already-configured state and runs the configuration path even when the
bootloader has already configured the PHY.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index fb5bacdda3afa..984d89b34df57 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -5132,7 +5137,12 @@ static int cdns_torrent_phy_probe(struct platform_=
device *pdev)
>  	if (ret)
>  		goto cleanup;
> =20
> -	tp_data->already_configured =3D tp_is_already_configured(tp_data);
> +	/* When forced, ignore a configuration left by the bootloader and always
> +	 * re-configure the PHY from scratch.
> +	 */
> +	if (!tp_force_reconfigure)
> +		tp_data->already_configured =3D tp_is_already_configured(tp_data);
> +
>  	if (!tp_data->already_configured) {
>  		bool ref_clk_changed =3D false;
> =20

[Severity: Medium]
Does forcing already_configured to false actually reset the CDB registers
back to hardware defaults?

When tp_force_reconfigure is set, cdns_torrent_phy_probe() asserts lnk_rst
and phy_rst before tp_configure_links(), without pulsing apb_rst.  Those
resets do not clear the CDB register bank (tp_phy_off() asserts both and
tp_phy_on() deasserts them without reprogramming CDB registers).

tp_configure_links() relies on power-on defaults and skips registers not
used by the target setup, such as unmatched lane registers in
tp_find_cfg_write_lanes_reg() and unused PLLs.  If the bootloader programmed
a different protocol or PLL mapping, stale values remain in those registers.

On TI K3 platforms, drivers/phy/ti/phy-j721e-wiz.c:wiz_probe() also checks
P_ENABLE and P_ENABLE_FORCE independently and skips wiz_init() (including
the por_en reset and lane mode setup), so force_reconfigure leaves the
parent WIZ wrapper unreset as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D21
