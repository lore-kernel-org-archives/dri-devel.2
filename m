Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAD8606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfsKk4z1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D43AB10E27F;
	Tue, 15 Dec 2026 11:17:08 +0000 (UTC)
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com
 [209.85.160.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D189610E27F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:17:02 +0000 (UTC)
Received: by mail-oa1-f43.google.com with SMTP id
 586e51a60fabf-4f5baa543baso391844fac.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:17:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797333422; cv=none;
 d=google.com; s=arc-20260327;
 b=jyf/XTVHgCeEsrMRaiiTJzJmASB//Paz6e0YtLX4/+JguDCvBeC6ahTYVKhkiSDcm5
 NRD6eLW9Zg44i63F9deahyYUah3AJhvt6m4SBAAz/OIFLaD6SJJBAPpPYhYb+l3YuUh3
 7AlrSZoXdStH7RaeyKu1Z2oelJeMAfThArhhK0T2qFiz4gpf/PLRMXW3hdVU3DqJgGD+
 4sJY/1ee4aeR8FFmq3U+hf7BA3SY2m39ZJ34Oqqqb/sYnTD7RVtgZMc5zX9FICijw/9/
 kc6139EPJKRZw/MPzAJ7sgulSr/uF2lkjoHwj4851xiKRvA7ZUMf3QYfPC8QUiLF7WLS
 MCJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=NrBu2WY2+gg91AjzvQo4sqPPbiqQSMlNwUl/iN18NMI=;
 fh=UOnkqk4e4HMEkS8IX9q8fKTh8bDihNy3aMTzgzXrY8c=;
 b=ctjr3+0B8vQFBAlvUP6NWBPRIdqwMiCg81XVuKdPZOMP5AP7LPmzOhxWUvfvfM3m4O
 JAYQb+RPhhLwdRoT0Gz6iB8EpI5A8UrXOZirjD4A5EE05tos9m+B8Emy0T3DhPhhaa0B
 n7Yuyuzz2aPkowEZgNGUGYG+/RMBXLBvxwJi/zDeTVyYzHN3vll5PZ7oNGsY0v44qLNb
 ufiJefr0v8hq5MiXsbr/vstI/lQ4OjsdUmstu5FWHnIfZ9UQhdtsZ12hmD6lkRMQBp/0
 N2ms3ndpEGF9R4VbhoJe4bk1CpL+5sqb6Jc4V6uOgs3C6Wna/gYFV94FLkYkpH/MbNf+
 SFzA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797333422; x=1797938222; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NrBu2WY2+gg91AjzvQo4sqPPbiqQSMlNwUl/iN18NMI=;
 b=IfsKk4z1IPscY71hLSjh/lNR8zbCFveTD+amneLbhmnx2ZQMFCdLKAiAiwr0ErA5Ai
 Jx78Mo63gJU1iW9+SdzVnOFTNx3Cs54JJ/xO7jF7f6+v0GB+uHgNv841kACUI8xfJ9pL
 dRmlDVfNL8pUaTp+etBKoII99yGAu6Jqh6tH+DKdrD5nwSkM78DuWksr5bQSdVd4CFQF
 AoFdjpSx3WLMEuApZmDWA+5LF/36FcugoHfA57XrDFL56B9FL/pZS6nNksJVS5DrH8BR
 JmG8H0feK1EOHnOhHS/eeUZAHyanYfvYyYOp978vH5gJ538imR3neugcAD2v30dQ+0Hb
 Os3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797333422; x=1797938222;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NrBu2WY2+gg91AjzvQo4sqPPbiqQSMlNwUl/iN18NMI=;
 b=s4LMTpTJKMkf4oIZa1WNoo2mvU2EWD3oqNWUGJTabqSNoXtD2QDmha34eQEWVi3aqK
 SYEkREWQ5EUPuUuVL2DHu4J7bl0jENTbjujEX5Far9XjFxof6ZWD2YMtXDPXKr8llx4a
 v32tr+BxwOVGPW01MmlPLGB22OwonLgsI779fIWkwP4RGIykf0Kxft6+AjBcolnf+kds
 9ZWzEbWg336z8/ydAghD/qqmHTyndTFJhKs5EzK0khB3ZC/qCjvLsxzTS+v9U0PxxwVs
 3Bhf3iIOeRhwqRSKFBQjWFJ3aFJOzLHA2gbX2tlmOabPU36DSf/rncy72ECEvhP94psp
 HBew==
X-Forwarded-Encrypted: i=1;
 AL+hErGdHfuW7/bj/CXZTMxy8LCEAUikPl884wFS1R0xvTLkX628agdsXgnhnSrolQGxopX5qs24g17m+wk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHXGMbi2rveE7xzPwZCVf65QdmrLd3D8yOkNZvQfl379aozPwhy
 FLp0PFMwDAGLRlv/vNglRT58sc2yF0KZLs42XX5a18A8nmCIJ8BN9EAlJLoQY4dSUCj/hwqTJfC
 /DhLUKQXgr93JP6I8MGhu4x3AZUxTf2s=
X-Gm-Gg: AZFdTZfm7IXTmD2FbosE27CT4yS2sN69zEc5X5U4OecbQlZzqvRtGMZma+Rf2RXuTq1
 5eZfIoHNni/AlyZPUh8d2aHAp0voW2Qvt0MyroS66OlbJVx+Vhf/aRCDhnHz4f8xQDLLTqhxtw9
 w8AZz+NFCcMcsy/tWnoo1Hx8+5npC5DIc4UckU6jxjtCJNz+Mhofoju+3EwcrAaF/Bs7XssgB6C
 /bdDQU4TMq+rnZTByDK3fQSlP6NykXWcAAyXxBR1/1H8ZzjICeQs4Gnzpk/0/pymwH/q5ZkiKIf
 nkLrW2WO+rDlD9YEMcxAmCptV31VgXBIANSq+f5Xew8fDBg3QxiMZxUpa9sRRtrKcFBgm8CTZxZ
 1MZXnRDDLz3bD7M+m+McLx3EIbbi646rnkVJrQhOD+xcQVIbnB0ncYqsY3Aw=
X-Received: by 2002:a05:6871:d213:b0:49e:472c:6b12 with SMTP id
 586e51a60fabf-506642df512mr1627112fac.52.1797333420385; Tue, 15 Dec 2026
 03:17:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261009235040.8059-1-isenasakujp@gmail.com>
In-Reply-To: <20261009235040.8059-1-isenasakujp@gmail.com>
From: =?UTF-8?B?5b6A6KaL54Cs5pyU?= <isenasakujp@gmail.com>
Date: Tue, 15 Dec 2026 20:16:49 +0900
X-Gm-Features: Aa3M54pDiysBD1I-cq75B9BvTBWq9ui6IEy0bKAje5Wy50IShKzNjZJzk2XCOS4
Message-ID: <CAPOZdS1gWXdaf8Cd0pSJ2J19iTG9rCf=RULarQ=uA54gRcoRsA@mail.gmail.com>
Subject: Re: [PATCH] drm: panel: quirks: Fix minimum backlight on MECHREVO
 GM5HG7A
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
 simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="00000000000010a96a0662aa4c40"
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000010a96a0662aa4c40
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

I'm following up on the GM5HG7A backlight quirk I submitted in October. Is
there anything I should clarify or test to help with review? I can retest
on the laptop and share the relevant logs if useful.

Thanks,
takanashi-tetsuya

2026=E5=B9=B410=E6=9C=8810=E6=97=A5(=E5=9C=9F) 8:50 takanashi-tetsuya <isen=
asakujp@gmail.com>:

> The MECHREVO Yilong15Pro Series GM5HG7A with a BOE NE153QDM-NZ1
> panel has an excessively high minimum screen brightness under Linux.
> The lowest brightness setting remains visibly brighter than it does
> under Windows.
>
> Add a panel backlight quirk to override the minimum brightness to zero,
> scoped to the specific DMI product name and BOE EDID identity.
>
> Tested on a GM5HG7A running Ubuntu kernel 7.3.0-9-generic. With the
> quirk applied, the backlight can be dimmed further while the image
> remains visible. The AMDGPU driver confirms the override with:
>
>     Applying panel backlight quirk, min_brightness: 0
>
> The quirk and commit description were prepared with ChatGPT assistance.
> The submitter reviewed the change and tested the module on hardware.
>
> Assisted-by: LLM
> Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
> ---
>  drivers/gpu/drm/drm_panel_backlight_quirks.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/drivers/gpu/drm/drm_panel_backlight_quirks.c
> b/drivers/gpu/drm/drm_panel_backlight_quirks.c
> index e417c75..96d85d7 100644
> --- a/drivers/gpu/drm/drm_panel_backlight_quirks.c
> +++ b/drivers/gpu/drm/drm_panel_backlight_quirks.c
> @@ -29,6 +29,16 @@ static const struct drm_get_panel_backlight_quirk
> drm_panel_min_backlight_quirks
>                 .ident.panel_id =3D drm_edid_encode_panel_id('B', 'O', 'E=
',
> 0x08df),
>                 .quirk =3D { .force_pwm =3D true, },
>         },
> +       /* MECHREVO Yilong15Pro GM5HG7A with BOE NE153QDM-NZ1 panel */
> +       {
> +               .dmi_match.field =3D DMI_SYS_VENDOR,
> +               .dmi_match.value =3D "MECHREVO",
> +               .dmi_match_other.field =3D DMI_PRODUCT_NAME,
> +               .dmi_match_other.value =3D "Yilong15Pro Series GM5HG7A",
> +               .ident.panel_id =3D drm_edid_encode_panel_id('B', 'O', 'E=
',
> 0x0c8e),
> +               .ident.name =3D "NE153QDM-NZ1",
> +               .quirk =3D { .min_brightness =3D 1, },
> +       },
>         /* 13 inch matte panel */
>         {
>                 .dmi_match.field =3D DMI_BOARD_VENDOR,
> --
> 2.55.0
>
>

--00000000000010a96a0662aa4c40
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi all,<br><br>I&#39;m following up on the GM5HG7A backlig=
ht quirk I submitted in October. Is there anything I should clarify or test=
 to help with review? I can retest on the laptop and share the relevant log=
s if useful.<br><br>Thanks,<br>takanashi-tetsuya</div><br><div class=3D"gma=
il_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">2026=
=E5=B9=B410=E6=9C=8810=E6=97=A5(=E5=9C=9F) 8:50 takanashi-tetsuya &lt;<a hr=
ef=3D"mailto:isenasakujp@gmail.com">isenasakujp@gmail.com</a>&gt;:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border=
-left:1px solid rgb(204,204,204);padding-left:1ex">The MECHREVO Yilong15Pro=
 Series GM5HG7A with a BOE NE153QDM-NZ1<br>
panel has an excessively high minimum screen brightness under Linux.<br>
The lowest brightness setting remains visibly brighter than it does<br>
under Windows.<br>
<br>
Add a panel backlight quirk to override the minimum brightness to zero,<br>
scoped to the specific DMI product name and BOE EDID identity.<br>
<br>
Tested on a GM5HG7A running Ubuntu kernel 7.3.0-9-generic. With the<br>
quirk applied, the backlight can be dimmed further while the image<br>
remains visible. The AMDGPU driver confirms the override with:<br>
<br>
=C2=A0 =C2=A0 Applying panel backlight quirk, min_brightness: 0<br>
<br>
The quirk and commit description were prepared with ChatGPT assistance.<br>
The submitter reviewed the change and tested the module on hardware.<br>
<br>
Assisted-by: LLM<br>
Signed-off-by: takanashi-tetsuya &lt;<a href=3D"mailto:isenasakujp@gmail.co=
m" target=3D"_blank">isenasakujp@gmail.com</a>&gt;<br>
---<br>
=C2=A0drivers/gpu/drm/drm_panel_backlight_quirks.c | 10 ++++++++++<br>
=C2=A01 file changed, 10 insertions(+)<br>
<br>
diff --git a/drivers/gpu/drm/drm_panel_backlight_quirks.c b/drivers/gpu/drm=
/drm_panel_backlight_quirks.c<br>
index e417c75..96d85d7 100644<br>
--- a/drivers/gpu/drm/drm_panel_backlight_quirks.c<br>
+++ b/drivers/gpu/drm/drm_panel_backlight_quirks.c<br>
@@ -29,6 +29,16 @@ static const struct drm_get_panel_backlight_quirk drm_pa=
nel_min_backlight_quirks<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 .ident.panel_id =3D=
 drm_edid_encode_panel_id(&#39;B&#39;, &#39;O&#39;, &#39;E&#39;, 0x08df),<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 .quirk =3D { .force=
_pwm =3D true, },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* MECHREVO Yilong15Pro GM5HG7A with BOE NE153Q=
DM-NZ1 panel */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.dmi_match.field =
=3D DMI_SYS_VENDOR,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.dmi_match.value =
=3D &quot;MECHREVO&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.dmi_match_other.fi=
eld =3D DMI_PRODUCT_NAME,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.dmi_match_other.va=
lue =3D &quot;Yilong15Pro Series GM5HG7A&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.ident.panel_id =3D=
 drm_edid_encode_panel_id(&#39;B&#39;, &#39;O&#39;, &#39;E&#39;, 0x0c8e),<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.<a href=3D"http://=
ident.name" rel=3D"noreferrer" target=3D"_blank">ident.name</a> =3D &quot;N=
E153QDM-NZ1&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.quirk =3D { .min_b=
rightness =3D 1, },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0},<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* 13 inch matte panel */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 .dmi_match.field =
=3D DMI_BOARD_VENDOR,<br>
-- <br>
2.55.0<br>
<br>
</blockquote></div>

--00000000000010a96a0662aa4c40--
