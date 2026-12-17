Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1352F606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVdrVNeB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7991710E480;
	Thu, 17 Dec 2026 10:16:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1990D10E480
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D210645671;
 Thu, 17 Dec 2026 10:16:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717251F00936;
 Thu, 17 Dec 2026 10:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797502597;
 bh=AeNGBOhfLuLsVbilb4JqcsK08QJ8LEzl38pCC9GpON0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XVdrVNeBMQS5roq8jO2QzKpIlaeKfA829wwyi4fJj+t1mG8p4B3uyMUKbrWiJuYqf
 PihWeVBpTxXxB5NIxOL3LGthDJ9XsVpjwJhnGj992Egdza9Qgd2o0X+S0KQSaSN7bR
 YyLFXNiI/WFr1plvrzvcFm7qVM5lnhDtKMzROzqjeX1P0+V6bIkyPrWSJFpZaa9/BG
 5/Eh47nmYPmihPmZq20OJruUB7NozRrUUgrAXIUmVqgvIRgu3vudBUnuh+5I5p0IHu
 sklclUiIPvxiY6/B7Utud9uMMiRnKtkK1EJbNqyuFnUvLHfi7ho53Lyw52qisJSY9s
 fCOjT3VAjDbQQ==
Message-ID: <sashiko-outbox-274967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:16:37 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] regulator: qcom-lcdb: qcom_lcdb_handle_sc() leaves sc_time 0
  in first second
--

commit 61d68eff0698a27d61e13b6fb2f18d83b4231468
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

regulator: qcom-lcdb: limit short-circuit restarts to ten per second

This commit updates qcom_lcdb_handle_sc() to only advance the short-circuit
window timestamp when resetting the counter, and changes the restart limit
check from '>' to '>=3D' so the outputs are kept off after ten restarts.

> diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/=
qcom-lcdb-regulator.c
> index bb2d4ee23ad5c..f7731f4e7ba54 100644
> --- a/drivers/regulator/qcom-lcdb-regulator.c
> +++ b/drivers/regulator/qcom-lcdb-regulator.c
> @@ -356,14 +356,14 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *l=
cdb)
> =20
>  	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_=
US) {
>  		lcdb->sc_count =3D 0;
> -	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
> +		lcdb->sc_time =3D ktime_get();
> +	} else if (lcdb->sc_count >=3D LCDB_SC_CNT_MAX) {
>  		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\=
n");
>  		lcdb->sc_disabled =3D true;
>  		return true;
>  	}
> =20
>  	lcdb->sc_count++;
> -	lcdb->sc_time =3D ktime_get();

[Severity: Medium]
Can this leave lcdb->sc_time at 0 if the first short-circuit fault occurs
within one second of boot?

qcom_lcdb_probe() zero-allocates lcdb, and qcom_lcdb_hw_init() sets
enabled_mask immediately when the bootloader left LCDB_MODULE_EN asserted.
If a fault arrives before uptime exceeds LCDB_SC_RESET_CNT_DLY_US, the
delta from 0 stays within the window and lcdb->sc_time remains 0.

Once uptime crosses one second, the next fault resets lcdb->sc_count
prematurely, allowing up to 20 restarts in under a second before
sc_disabled is set.  Checking !lcdb->sc_count alongside the delta using a
single ktime_get() snapshot would anchor the window on the first fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sm8150-dis=
play-card-v3-0-19c16f1f2afe@oss.qualcomm.com?part=3D2
