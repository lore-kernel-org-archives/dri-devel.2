Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42457606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAxgraq7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 868F310EB94;
	Fri, 18 Dec 2026 23:26:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8120113B88
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:26:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8F874403A3;
 Fri, 18 Dec 2026 23:26:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21ADF1F000DA;
 Fri, 18 Dec 2026 23:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636405;
 bh=z52oCxj6YJMr/6BFXwjEXtmNr+nXSUY8iKqRpHgl8Ws=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PAxgraq7R32w0L4zlK6VMut3mO82MdjCxxPaHe/SDvfNHA50XmjPnZQN9Y4uVVmAU
 dL3L5klm+emFtPwaUULrQTodXscPxhVsnCkz6fnScfhEpnE7T0mYsmsXP+Rcwd3MAC
 u2B+OBFvAxWSOSvsxx+XDUoR1R7BGP9wGoKsHhx/sEGU1RLsg8+MKukw4CoEojXQ2w
 wJNaQ1YFWNjTVP4ayUarKjBA7XqDIQhnKpjocIEuZ6MTMYbJivZwDQxj1wlADHwwHe
 cWP9QF6LRtq+U5MvtagVV5YqIIv5P1ZiqgS+tbz4TYIeZeqecfAIvkSrerUW1VskKQ
 ukitpmnzkKoqA==
Message-ID: <sashiko-outbox-278778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 09/70] regulator: add a driver for the MSM8996 Kryo
 CPU cluster LDO
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-9-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-9-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:26:44 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] regulator: qcom-kryo-ldo: kryo_ldo_set_bypass() inverts mode
  on error
- [Low] regulator: qcom-kryo-ldo: duplicate
  regulator_get_bypass_regmap() helper
--

commit 4092cbaaed93b10ca287ce814b23b8ed297d9964
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

regulator: add a driver for the MSM8996 Kryo CPU cluster LDO

This commit adds a regulator driver for the Qualcomm MSM8996 Kryo CPU
cluster LDOs, supporting linear voltage selection and switching between
the LDO and the block head switch (BHS) bypass path to the CPU rail.

> diff --git a/drivers/regulator/qcom-kryo-ldo.c b/drivers/regulator/qcom-k=
ryo-ldo.c
> new file mode 100644
> index 0000000000000..bc6ce45e203a6
> --- /dev/null
> +++ b/drivers/regulator/qcom-kryo-ldo.c
> @@ -0,0 +1,213 @@

[ ... ]

> +/* Bypassing the LDO closes the block head switch (BHS) to the CPU rail =
*/
> +static int kryo_ldo_switch(struct regmap *map, bool bhs)
> +{
> +	u32 sts;
> +	int ret;
> +
> +	ret =3D regmap_update_bits(map, APC_PWR_GATE_MODE, APC_PWR_GATE_MODE_BH=
S,
> +				 bhs ? APC_PWR_GATE_MODE_BHS : 0);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_read_poll_timeout_atomic(map, APC_PGSCTL_STS, sts,
> +					       !(sts & APC_PGSCTL_STS_FSM), 1,
> +					       APC_PGS_SWITCH_TIMEOUT_US);
> +}
> +
> +static int kryo_ldo_set_bypass(struct regulator_dev *rdev, bool enable)
> +{
> +	struct regmap *map =3D rdev_get_regmap(rdev);
> +	int ret;
> +
> +	ret =3D kryo_ldo_switch(map, enable);
> +	if (ret) {
> +		dev_err(&rdev->dev, "switch to %s failed: %d\n",
> +			enable ? "BHS" : "LDO", ret);
> +		kryo_ldo_switch(map, !enable);
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Can kryo_ldo_set_bypass() switch a live cluster off the CPU rail onto an
unconfigured LDO when an already-matching bypass request fails?

kryo_ldo_probe() leaves the cluster in BHS bypass mode with
APC_PWR_GATE_MODE_BHS set.  When the first consumer calls
regulator_allow_bypass(ldo, true), regulator core still invokes
kryo_ldo_set_bypass(rdev, true) because bypass_count starts at zero.

In kryo_ldo_switch(), regmap_update_bits() skips the write when the bit
is already set, yet it still polls APC_PGSCTL_STS_FSM.  If that times
out, the error path calls kryo_ldo_switch(map, false), switching the
cluster onto the LDO and risking undervolting or hanging it.

Using regmap_update_bits_check() to check whether APC_PWR_GATE_MODE_BHS
changed would avoid polling or rolling back when the mode already
matches.

> +
> +static int kryo_ldo_get_bypass(struct regulator_dev *rdev, bool *enable)
> +{
> +	u32 val;
> +	int ret;
> +
> +	ret =3D regmap_read(rdev_get_regmap(rdev), APC_PWR_GATE_MODE, &val);
> +	if (ret)
> +		return ret;
> +
> +	*enable =3D val & APC_PWR_GATE_MODE_BHS;
> +
> +	return 0;
> +}
> +
> +static const struct regulator_ops kryo_ldo_ops =3D {
> +	.list_voltage =3D regulator_list_voltage_linear,
> +	.map_voltage =3D regulator_map_voltage_linear,
> +	.set_voltage_sel =3D regulator_set_voltage_sel_regmap,
> +	.get_voltage_sel =3D regulator_get_voltage_sel_regmap,
> +	.set_bypass =3D kryo_ldo_set_bypass,
> +	.get_bypass =3D kryo_ldo_get_bypass,
> +};

[Severity: Low]
Can this use regulator_get_bypass_regmap() instead of open-coding
kryo_ldo_get_bypass()?

Setting desc->bypass_reg to APC_PWR_GATE_MODE and desc->bypass_mask to
APC_PWR_GATE_MODE_BHS lets kryo_ldo_ops reuse
regulator_get_bypass_regmap() directly, matching the regmap voltage
helpers already used here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D9
