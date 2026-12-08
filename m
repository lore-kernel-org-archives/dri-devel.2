Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1083F606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0NDI5YI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73A5C10F9E6;
	Tue,  8 Dec 2026 11:55:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3609010F9E6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:55:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1F8BF43CE8;
 Tue,  8 Dec 2026 11:55:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47D21F0092B;
 Tue,  8 Dec 2026 11:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730900;
 bh=fqf2F0hJvdTCHRtw5huf0wSPFyugo63kDY0XntFpGgU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R0NDI5YIJqoJm9ljWwjxOiAWI3cM6JF2aIIAwl5PZgGHUWFUHhaPBcQ+gPt2ieAzd
 NTY8clcUn2XkV0ECWXLe5kG5WKKCTGrNykLMHgbGB/DgFwj2+Rcl74l4YT69Uk5ar1
 1sVBAAh3hWHBhijjx6M9cg7rhYRKHRt1YoHeYARD0l8PnIDww5wP+1SNG8kU7X7vW1
 rQfUvcUsTL3M4umPBrMaMom2FYtNk+qT0OPU7yxz0UxM1afHBGBXLMLmq9/rjJ/t/O
 IjIfEs/Aau538WkizDrKLuKCJjNVOH2CvC9TNGOf+dFuTCIpDBdIv/skKPDeKnSwY9
 47vB2H8LugBsg==
Message-ID: <sashiko-outbox-256367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 29/31] soc: qcom: pmic-glink-altmode: skip retimer
 reset on DP IRQ
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-29-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-29-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:54:59 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soc: qcom: pmic_glink_altmode_enable_dp() races on
  port->orientation
- [Medium] soc: qcom: pmic-glink-altmode: retimer cache desyncs and
  skips chained mux
--

commit 398839196b033a284d985ee2290a5e8a23e612e3
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

soc: qcom: pmic-glink-altmode: skip retimer reset on DP IRQ

This commit caches the last DP mode, HPD state, and orientation
successfully programmed into the Type-C retimer in pmic_glink_altmode,
and skips calling typec_retimer_set() when a DP HPD IRQ arrives with the
same state.  The cache is invalidated on non-DP transitions and on
retimer configuration errors.

> diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmi=
c_glink_altmode.c
> index fa7ff8b929e33..383fa4d49371e 100644
> --- a/drivers/soc/qcom/pmic_glink_altmode.c
> +++ b/drivers/soc/qcom/pmic_glink_altmode.c

[ ... ]

> @@ -200,10 +207,31 @@ static void pmic_glink_altmode_enable_dp(struct pmi=
c_glink_altmode *altmode,
>  	port->retimer_state.alt =3D &port->dp_alt;
>  	port->retimer_state.data =3D &dp_data;
>  	port->retimer_state.mode =3D TYPEC_MODAL_STATE(mode);
> +	retimer_state_unchanged =3D port->retimer_dp_valid &&
> +		port->retimer_dp_mode =3D=3D mode &&
> +		port->retimer_dp_hpd_state =3D=3D hpd_state &&
> +		port->retimer_dp_orientation =3D=3D port->orientation;
> +
> +	/*
> +	 * An HPD IRQ is a sink-side DP interrupt, not a Type-C routing change.
> +	 * Avoid rewriting an already configured retimer while DP link training=
 or
> +	 * video transmission is in progress. The DRM HPD IRQ notification below
> +	 * is deliberately still delivered.
> +	 */
> +	if (hpd_irq && retimer_state_unchanged)
> +		return;

[Severity: Medium]
Can this consumer-side retimer cache go out of sync with UCSI or skip
chained mux notifications?

The ucsi and altmode auxiliary devices in pmic_glink share connector
fwnodes, so UCSI altmodes bind to the same typec_retimer.  If UCSI calls
typec_altmode_set_retimer() with TYPEC_STATE_SAFE, this cache stays
valid and skips typec_retimer_set() on later HPD IRQs.

Returning early also bypasses retimer->typec_mux forwarding for chained
PHYs like phy-qcom-qmp-combo, where qmp_combo_typec_mux_set() can defer
a mode switch while returning 0 (for example when qmp->dp_powered_on is
set).

Caching the programmed hardware state inside the retimer driver (such as
ps883x_configure(), matching nb7vpq904m and ptn36502) would avoid
cross-consumer desync while preserving downstream mux forwarding.

> =20
>  	ret =3D typec_retimer_set(port->typec_retimer, &port->retimer_state);
> -	if (ret)
> +	if (ret) {
> +		/* A failed write may have left the retimer only partly configured. */
> +		port->retimer_dp_valid =3D false;
>  		dev_err(altmode->dev, "failed to setup retimer to DP: %d\n", ret);
> +	} else {
> +		port->retimer_dp_valid =3D true;
> +		port->retimer_dp_mode =3D mode;
> +		port->retimer_dp_hpd_state =3D hpd_state;
> +		port->retimer_dp_orientation =3D port->orientation;
> +	}

[Severity: Medium]
Does reading port->orientation directly race with incoming RPMSG
notifications?

pmic_glink_altmode_worker() passes mode, hpd_state, and hpd_irq by
value, but pmic_glink_altmode_enable_dp() re-reads port->orientation
after sleeping in typec_retimer_set() (and earlier in the mux/switch
calls), while pmic_glink_altmode_sc8280xp_notify() overwrites it:

CPU0                                CPU1
pmic_glink_altmode_worker()
  typec_switch_set(..., O1)
  pmic_glink_altmode_enable_dp()
    typec_retimer_set(...) [sleeps]
                                    pmic_glink_rpmsg_callback()
                                      pmic_glink_altmode_sc8280xp_notify()
                                        alt_port->orientation =3D O2
                                        queue_work(..., &alt_port->work)
    retimer_dp_orientation =3D O2     <-- caches O2, retimer has O1

If the second notification is a DP HPD IRQ with the same mode and
hpd_state, the next worker run sees retimer_dp_orientation =3D=3D O2 and
skips typec_retimer_set(), leaving the retimer on O1.  The same race can
also skip typec_retimer_set() between typec_switch_set() and the check.

Snapshotting orientation in pmic_glink_altmode_worker() and passing it
by value to both typec_switch_set() and pmic_glink_altmode_enable_dp()
would keep the cached orientation consistent with what was configured.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D29
