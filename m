Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B67606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dn4wU7C3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C17210F894;
	Mon, 14 Dec 2026 17:24:07 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3307210F85B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:23:35 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6bcbb79c939so5040745a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797269013; x=1797873813;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
 b=Dn4wU7C3kLOw+CAz1mOQkqJlIz2NWLehQjXx7qA6Nz2RNNQ0LMtm/KdhFZ/7a0Cwgo
 BpJPQxFp5BIr1W+Egk+YaNbhXs80GqDoXtTmzxPWiAkqhq/krCWV5waOqSJrkiQZ/TdU
 lpqDi58rL+apK7w6fTqQK3T3MkX+cvcrCUMxk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797269013; x=1797873813;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
 b=b/hAr5HUyvlWvK+ZucPZFjKeMhUngygwCr8u3Z/Jpt/DQLH9mLz8Jq1UAmOhNPbyd+
 ljqhAFIuvDBcuR66n61FvgQM4Vyn6vwtoz+j6SiXrBmZ+iLYLvdQbLGN/BgkPrGx4hl8
 HBoAOPmfjvYITiN+IyHe26GMl5jZhWlzds/8MLlv7Hvs+QWAagj+GqB8aDlKKKdB9Ew4
 xHUEk2JK5kAlm33iHyVxVXK/JdUbJyC0z9Fk2v+btnebq1aNeCrX5k3tDmy/EiVUquPO
 1gDnz2EC+UHoC/ExK6H7Hf4Ck9yQaylR2Cnz7MQPD5LNPmFsPhoUcxHeVBhfFbSGXAwS
 5RVA==
X-Gm-Message-State: AB4q+uET9x1E+KxCb0sQLmVikFMoWoMQlUuG883sj8LwFe0/+zb38U3o
 nly3rKvX5JlXdXXXE/S8muXFSN9qhrceg5PWpCXDBe/8HKJrcfuRitNULeIDwLZEqDp/WDch2Gq
 ZsnAyCQ==
X-Gm-Gg: AZFdTZeYeRO0Q21MBQQwLMoHQqK0oNcHk3P5AuQ6fXmopr+cAkNBRopcmiNC16YJJwn
 GaAlCM+Y9sf59hDJV+m065x2awOTfXwGoZ+nLx00rsQxVi0lbOPnkKRZiIqrTF5lk1PdFm90zAM
 Qv/0uvv9cP9NEzhSbpVaWbnrN8osgZ/nQA45FOSjOpCxt9DAMmzCLzLItXUuw7G8IaWJS8xDdhG
 UgoNDCOkBfxBycFPY4asVSj9VzzU6pPN7u/oh/9CjsCbOgLiFTRH6sl11lMlTDzSXPh+vv/ZGSh
 TSz4foYxk/3klmt6u3kMrRnstGkPXXlfzeykRZm3QticGh8WpRVXLQ1nutilG432xK8qOr9S9yR
 jxxvXWqKAZ49h454chbdIUQx0jKfFmEHoPMd6B+PaQgUmt7SifjOCUkEAnqhZQeu2mM9aRoi8Tu
 4Kvf2V+gj8KSgRuK7pNicLWnV6p5iiJWfjvAZ3p+G2gMf0bMqoSBAmRGsVs9KaRaghFu/UjbGS6
 +xp2WaNqoHl3Mr27SQ5+iQRr8w8ohbVsQQIm9bYYDvgInwydQ7STudx/dZrEvQqJteqAnsXq1Iv
 d81SEwe1+oVdSM7ybDqx95JJheW47Adg4yH07+0C/har5xjdCXSfeBAUjCwQG9x2UBfpcCPkNcR
 N/9u+1ImiZulj9w==
X-Received: by 2002:a05:6402:84c:b0:6c5:dff7:4f2b with SMTP id
 4fb4d7f45d1cf-6c5dff75361mr2212425a12.11.1797269012959; 
 Mon, 14 Dec 2026 09:23:32 -0800 (PST)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com.
 [209.85.128.41]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40dffd12csm2209700a12.27.2026.12.14.09.23.29
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 09:23:31 -0800 (PST)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so23615695e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:23:29 -0800 (PST)
X-Received: by 2002:a05:600c:4e89:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bc368bea5amr122368905e9.23.1797269008796; Mon, 14 Dec 2026
 09:23:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org>
In-Reply-To: <sashiko-outbox-267975@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 09:23:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Gm-Features: Aa3M54pvuksFZa3eibH7ofyQuYIvKWTBBDD2C2kJ0ucK200QX6Z1zuJOmePF4Nc
Message-ID: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 linux-arm-msm <linux-arm-msm@vger.kernel.org>,
 LKML <linux-kernel@vger.kernel.org>, tingwei.zhang@oss.qualcomm.com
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sun, Dec 13, 2026 at 11:25=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
>   hardcoded short delays
> --
>
> commit bf94fb289dd351d9e94c40399230f806b7c71166
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
>
> drm/panel-edp: Add Chrontel CH7513
>
> This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
> (panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
> delay_200_500_e50 timing profile.
>
> > diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/=
panel-edp.c
> > index 66bef06f2c5e3..26c288af9ee9b 100644
> > --- a/drivers/gpu/drm/panel/panel-edp.c
> > +++ b/drivers/gpu/drm/panel/panel-edp.c
> > @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
> >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140=
FHM-T0A"),
> >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116=
WH2-M32"),
> >
> > +     EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH751=
3"),
>
> [Severity: Medium]
> Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
> with hardcoded short delays?
>
> find_edp_panel() falls back to matching panel_id alone, so every CH7513
> reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
> unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
> desc->delay struct, wiping out DT HPD delay properties as well.
>
> Because CH7513 can drive arbitrary downstream LVDS panels that routinely
> require longer sequencing delays (for example 200 ms enable, 110 ms
> disable, and 1000 ms unprepare), forcing these short timings can cause
> visual glitches, power-off display flash, or failed power-cycle recovery.
>
> The commit message also calls delay_200_500_e50 "the generic delays",
> but it is one of the shortest panel-specific presets rather than the
> driver's generic fallback in panel_edp_set_conservative_timings().
>
> Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
> driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
> and panel each enforce their own power-sequencing constraints.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hamoa_co=
me_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=3D1

While I haven't dug into all the details of your bridge chip,
Sashiko's review here seems sensible. If you believe Sashiko is
incorrect, please let us know.

-Doug
