Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978D5606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 08:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYkOg3zm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD00910E079;
	Sat,  5 Dec 2026 08:44:20 +0000 (UTC)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DEDB10E079
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:44:14 +0000 (UTC)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b5d5df1f13so1784050c88.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 00:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460253; cv=none;
 d=google.com; s=arc-20260327;
 b=sYjZEXQuQ1oQsjelqE70Xh/wkSQuzdwYCIvn7KjhOex+6UaOKkuAjpw81qsGSFj4+3
 2dmQxtjTN299WP3vlZpGwkA3ZhWoiZhqvTmgsJTRhytAlH2RYcWTE2zNDB3fRk2Yoq4i
 4kwWcO3yQMPirvU2okQ/eu3YUKeUODnOKIqX9e+92o4Efb34xkC5FAM4je97nDegk1uW
 qjLaAtbrNJdb9E3XqF/75c7kg07ywQXVBKT6oohn0viqY9l1ZR90qWdRNQdrcAtg+dvk
 sCi07xP1epmQ8+IGBb7qHhxGtDInGVlX68aFQToRIelp2X3i1wgJ9AfRYnXEhrXdqJ+E
 RO+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
 fh=Xc22MDgQKjlXhGV9wdpk31BfH+H2uETuDemV+7xwHBs=;
 b=WVnT7pAD50N4R5YY98hgf5/g/8xGI//eyomfaKzhqUkIQ3wzcmRwSop/rY/RFwtJVV
 rEAzNRWiWGRYCykqCGDsP+H3gAedyTvdd0dFORaILr8sF6SNZsJLu5O8PYB+Z0FJ7VwY
 THLOd6rV8upe0QuQVlBqLwbR3bbjbM4yaxJ+LANEhNLL71s6/qrU5c5Tlg6R3IisCPZE
 2+0YzIm9mjt6evjutd92X3EMjavEsBlwmrRyaCwsCQngRMgy1hH8wKNPDw6Ne7Dujnc5
 HWgw9t9M2mGo1XGTWRlejttWiQ9Tvs67ZwUjm7Q1kkslrzrHBr9jQ0nRNsEysvf7XNEm
 s3LA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796460253; x=1797065053; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
 b=gYkOg3zmHIXhleOmHqINMg6aIv79UcWCKuIA2v3VOKcqu8580BM1PgOfc+IUi5TPtv
 TyAXcy+qfbQ/LVOKnsrNijjCtjAXFIaiob/+7IZCXkxlcdA7YEoWdnDyKHfVERftDvW4
 lPNxbzwDVkRFn225hlIMZCOx21TFyVwbiTDCgZaqN7mXAGjmEca3sc7OYDKy451v/Eu4
 aP5ZtMoYXEuXXhjdh+mTb9sQt77IEMBvXJu6R0mJgmge4BRzPka/zpRf3WnLW9FfEuoN
 vBdk6gYXjB6tg2GVhv7yWD3ELocZsxs/EooDd0+0SAgJ8Cd2mzVv0d1WRp1/zqMHYFd+
 8ZyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796460253; x=1797065053;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hzpenVGSg3RAREEkakb+yFRK3yQ7NLsWp1I5UNvthjs=;
 b=xQ7kFBATDazDv02fOeAhAuK3QmZ7N/MypxvkzTDyZ2s3cdPs16JWClNyEZRwLGCRlQ
 F6vsXQ34zLN0V8KwPqOknTsPX8Ih6rUmAxsA5is/yQ0MZrS7CXN+QGIbpry4OZQb7cOr
 iHG+DD1d+rp0UbnzPqugbt/8zM2r9pzby9VJB0RkznHdeGUNUQQlIKry9Yj4iK3m7lFw
 Zs0/Yzd6v28RLhaftUgknBFSVBmjBySKQFdJY7x25D6mm4obV3vf4fv+BMOQJR8zNBV9
 5yop3R+UiVjIgW/68K/CLPBk3JGkojAHeTwHVXut4OyLSUPbKVHt+jdnR09HgOfLV9R+
 xetA==
X-Forwarded-Encrypted: i=1;
 AL+hErG2TGFoaKMSYUyU5Jm2dVSKABiWs88aIRtWWSFtaWb/d3MS0hY2VczOznH/zZ/y9rNl1G8RRJJKu34=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHL4RecRerOWKMAntJ57/teJRQ1E9TVNoVQqWvR4HJ5BsqIYKO+
 /I+VBNTW5eLOb+FiDCURJecMI/E+hghhm/twJZpWNW++VmfFsPcbIjGs7vCv5b+OlkSP375BBAm
 byJtIvtMFTuWGxhVuZjiufphj4dbMS7XpRQ==
X-Gm-Gg: AZFdTZcEuPtlbSYr/pMuuIhyX+4ny3JQW2PzxU4tUCqvAxRKny//4l/Jo6q04RRRdiN
 I/VySEBRchFRWVgBgHrU29Vw9Rcezt87Iv/Vi55Xwgx+3x8Iei7o8EX//5MgXOD41f8F8SuUC71
 gHtt5HJnj345ItKMbxIEP5e0W6DQOThLSw5OmpzPaGAu7Tzh9GwticsWrbQg3tKJxug8qrKzBGm
 Scyf7kHtx7nixnKo47gFdGJkBPl9FeIts4ASKYWxwI5mooTOr8OzMY0/FgLPLdJgLIs3Kt23slb
 mWYJs8ekrOq9YTbbxP2T6ZpU0bUv/fkO6pnHSYOpcgJQAafRNQxMtPtDJ0gOz8PGudA2oTP8CNQ
 y8vxJQylc4+b6Oqb6kLoIDczx3szGVYnrceuxCzI0T8MS61TXqGGkU2QCsASe5J7n+SxEMvTTWf
 Ia4QIkkQjsTwtfykmI6RWYiJxz9DPsqw==
X-Received: by 2002:a05:7301:10c7:b0:387:4c27:ccf4 with SMTP id
 5a478bee46e88-38751fe211cmr6070567eec.4.1796460253322; Sat, 05 Dec 2026
 00:44:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204060605.20688-1-clamor95@gmail.com>
 <20261204060605.20688-5-clamor95@gmail.com>
 <sashiko-outbox-249205@kernel.org>
In-Reply-To: <sashiko-outbox-249205@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 5 Dec 2026 10:44:02 +0200
X-Gm-Features: Aa3M54obz-GemfAjNUW0ccutuA1bCu_vYYLX1NLNIYqntBYy7rEpCjB_QKe2-CM
Message-ID: <CAPVz0n2noF_zfce5VEF3iDcQEZkP=cxCSGSi+1TgdgsH_GCaUQ@mail.gmail.com>
Subject: Re: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power
 supplies
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BF=D1=82, 4 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:19=
 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mfd: aat2870: combines MFD and regulator supply changes in one
>   commit
> --
>
> commit 2458ac83db273f6f53662923eee50f2fd8a3f3f6
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> mfd: aat2870: Add support for VIN and IN-LDO power supplies
>
> This commit enables the vin supply in the AAT2870 MFD core driver and
> wires up the in-ldo supply for the AAT2870 LDO regulators.
>
> > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > index f5409dd91efb3..9017960ee73b1 100644
> > --- a/drivers/mfd/aat2870-core.c
> > +++ b/drivers/mfd/aat2870-core.c
>
> [ ... ]
>
> > @@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *cl=
ient)
> >
> >       aat2870->reg_cache =3D aat2870_regs;
> >
> > +     ret =3D devm_regulator_get_enable(&client->dev, "vin");
> > +     if (ret)
> > +             return dev_err_probe(&client->dev, ret, "Failed to enable=
 regulator\n");
> > +
> >       aat2870->en_pin =3D devm_gpiod_get_optional(&client->dev, "enable=
",
> >                                                 GPIOD_OUT_HIGH);
> >       if (IS_ERR(aat2870->en_pin))
> > diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/=
aat2870-regulator.c
> > index c2d67f99498e5..aea9a5526a110 100644
> > --- a/drivers/regulator/aat2870-regulator.c
> > +++ b/drivers/regulator/aat2870-regulator.c
> > @@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] =
=3D {
> >  #define AAT2870_LDO(ids, match, vsel, vmask) {               \
> >       .name =3D #ids,                                   \
> >       .of_match =3D (match),                            \
> > +     .supply_name =3D "in-ldo",                        \
> >       .id =3D AAT2870_ID_##ids,                         \
> >       .n_voltages =3D ARRAY_SIZE(aat2870_ldo_voltages), \
> >       .volt_table =3D aat2870_ldo_voltages,             \
>
> [Severity: Low]
> As reported by Lee Jones on v7 [1], should this commit be split into
> separate MFD and regulator patches?
>
> The vin-supply lookup in aat2870_i2c_probe() and the in-ldo .supply_name
> entry in AAT2870_LDO have no build or functional dependency on each
> other.
>
> Even though the regulator hunk depends on commit "mfd: aat2870: Convert
> to use OF bindings", splitting them lets the MFD and regulator
> maintainers review and take the changes independently.
>
> [1] https://lore.kernel.org/r/20261126124719.GJ38590@joneslee-macbookpro.=
roam.internal
>

As I have answered in v7 this patch cannot be applied cleanly without
patch 3 of this series. So there is no point in splitting it into 2.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.20=
688-1-clamor95@gmail.com?part=3D4
