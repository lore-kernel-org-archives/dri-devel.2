Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D74B606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlkvcUy1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E8A4113B9A;
	Fri, 18 Dec 2026 23:35:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E286E113B9A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:35:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2F07761D63;
 Fri, 18 Dec 2026 23:35:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C5E1F000D9;
 Fri, 18 Dec 2026 23:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636899;
 bh=Vr3eVGbVFb0RoMtbtstQxtL2jCVcPWf3vhS4Vh5J/bE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BlkvcUy1eDMcKP+BeqJqlSCenRxOO1ZHMkcBdelyfKpjvj4RD0TEcecfPvuPhLKW9
 emVXbUYcxRH/haNBLK7eN86VIOwlox6+zxl6vbyqPQyZvQ5AOwKwxQIcnV0lT72VpI
 z83+eel1PO+rIaCll3wlsT4PDQ2BlMRQ/vYayzxkNZKlVs9dCzoKPsOJTl38Gvz2AX
 peULdGC134wKD9Xc9f2FKeohZi2F8IONeHHXwj2bKt9C81Pla0Vy4CM67o7WJKaIkB
 Tl0p2Ky5rTRbtzeCLg3hmV+wt1F+RA3hmXnw/8VkE68ulC9IKFvzmx8h2lheMCuiTp
 l1tmICm/lb28Q==
Message-ID: <sashiko-outbox-278809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 50/70] cpufreq: qcom-osm: add SDM630 and SDM660 support
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-50-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-50-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:34:59 +0000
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
- [Medium] cpufreq: qcom-osm: bogus SEQ_MEM_ACC_LVAL write in
  qcom_osm_write_lut()
- [Medium] cpufreq: qcom-osm: UAF/NULL deref in qcom_osm_recalc_rate()
  vs cpu_exit()
--

commit c829d184a975812b14f6d399e03221200f72386e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

cpufreq: qcom-osm: add SDM630 and SDM660 support

This commit adds SDM630 and SDM660 support to the Qualcomm OSM v1 cpufreq
driver, including a PLL override lookup table, fallback MEM-ACC pair
programming when level 3 is not reached, and optional ACD initialization.

> diff --git a/drivers/cpufreq/qcom-cpufreq-osm.c b/drivers/cpufreq/qcom-cp=
ufreq-osm.c
> index 13741d242b44d..4176cb893ea76 100644
> --- a/drivers/cpufreq/qcom-cpufreq-osm.c
> +++ b/drivers/cpufreq/qcom-cpufreq-osm.c

[ ... ]

> @@ -794,12 +859,20 @@ static int qcom_osm_write_lut(struct device *cpu_de=
v,
>  		acc_val[acc_idx++] =3D i;
>  	}
> =20
> -	if (acc_idx < SEQ_MEM_ACC_MAX_LEVELS) {
> -		dev_err(&pdev->dev, "Only found %d of the two mem-acc crossovers\n",
> -			acc_idx / 2);
> +	if (acc_idx < 2) {
> +		dev_err(&pdev->dev, "No mem-acc crossover found\n");
>  		return -EINVAL;
>  	}
> =20
> +	/*
> +	 * Some speed bins never reach MEM-ACC level 3. Program the second
> +	 * pair the way the vendor driver does in that case.
> +	 */
> +	if (acc_idx < SEQ_MEM_ACC_MAX_LEVELS) {
> +		acc_val[2] =3D 0;
> +		acc_val[3] =3D 1;
> +	}

[Severity: Medium]
Does setting acc_val[3] =3D 1 here cause qcom_osm_write_lut() to program
SEQ_MEM_ACC_LVAL with the L-value of corner 1?

Later in qcom_osm_write_lut(), SEQ_MEM_ACC_LVAL is written whenever
acc_val[3] is in range:

drivers/cpufreq/qcom-cpufreq-osm.c:qcom_osm_write_lut() {
    ...
	/* The L value of the first corner at MEM-ACC level 3, if any */
	if (acc_val[3] < lut->num_rows) {
		acc_lval =3D FIELD_GET(LUT_L_VAL, lut->rows[acc_val[3]].freq_lut_val);
		ret =3D qcom_osm_seq_write(seq, SEQ_MEM_ACC_LVAL, acc_lval);
    ...
}

Because qcom_osm_gen_params() requires at least two OPPs and neither
sdm630_cpr_desc nor sdm660_cpr_desc sets mem_acc_threshold (so lut->acc_vc
remains -1), speed bins that never reach MEM-ACC level 3 always pass
1 < lut->num_rows.  The sequencer register then gets programmed with a
MEM-ACC level 1 frequency's L-value on every boot of affected parts.

Should that guard also check that a level-3 corner actually exists, for
example (acc_idx =3D=3D SEQ_MEM_ACC_MAX_LEVELS || lut->acc_vc >=3D 0)?

[ ... ]

>  static const struct of_device_id qcom_osm_match[] =3D {
>  	{ .compatible =3D "qcom,msm8998-cpufreq-hw", .data =3D &msm8998_soc_dat=
a },
> +	{ .compatible =3D "qcom,sdm630-cpufreq-hw", .data =3D &sdm630_soc_data =
},
> +	{ .compatible =3D "qcom,sdm660-cpufreq-hw", .data =3D &sdm660_soc_data =
},
>  	{}
>  };

[Severity: Medium]
Can qcom_osm_recalc_rate() race with qcom_osm_cpu_exit() and hit a
use-after-free on policy->freq_table?

This race comes from commit "cpufreq: qcom: Add CPRh aware OSM driver for
MSM8998" and also affects the SDM630 and SDM660 platforms enabled here.
qcom_osm_recalc_rate() runs under the clock prepare lock and passes the
unpinned data->policy pointer to qcom_osm_get_freq(), while offlining the
last CPU in a cluster runs qcom_osm_cpu_exit() under policy->rwsem without
synchronizing against clock callers:

CPU0                                CPU1
clk_get_rate()
  qcom_osm_recalc_rate()
    policy =3D data->policy
                                    __cpufreq_offline()
                                      qcom_osm_cpu_exit()
                                        data->policy =3D NULL
                                        kfree(policy->freq_table)
    qcom_osm_get_freq(policy)
      policy->freq_table[index]     <-- use-after-free

The same race can hit a NULL pointer dereference after __cpufreq_offline()
clears policy->freq_table, or a use-after-free on policy itself during
qcom_osm_remove(), which unregisters the cpufreq driver before devres
tears down the clock provider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D50
