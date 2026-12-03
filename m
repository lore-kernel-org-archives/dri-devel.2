Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2405C606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NMDpdqRx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E81110E344;
	Thu,  3 Dec 2026 03:48:16 +0000 (UTC)
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9F2F10E344
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 03:48:10 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b315dd057bso85779057b3.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 19:48:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269689; cv=none;
 d=google.com; s=arc-20260327;
 b=Cuu7DB2vbIKaenEZZh6WvFHK5zzYEpg3sNvK1QIEp1KGyzznA/a7y9sYJRhyqJrgfe
 7RJfBOlpj7RkcPJSBfEcrqAP1c9udTaWQciaesKYeV0K8vNHGHUCtxZBgbWoujC02pSI
 vBCdLQNGcZKR9MRkOPMpb9ZoOMpqM0+sA/SLaIobN5/u+wDy3uAaxj0LF+7QMnMnX962
 4zocFAIRNUYukQhiF51oq7jw7XgMmKGwVGbN74PKr16ruY7VMvzx8JcW88Pz8MAqzbQm
 1e2Ukd0j3dxrVrQzIqbBTyR/zO8Wv960Yd5ARNn3fBto6A3TxPn+ahTGurQKpvzmt5Wc
 3JJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=pFM6a+9+0ArO1Ud7ElfgWMAMzOXUxljC1MQmP1sXapE=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=OC8uG910eHA7R37BT5Dp7dTRR+WjQOeVMoBOygBjDEcvbPbDSeyYVRpTyda0UCZ/PD
 GQQ81wlcAesKQ8gj4PR7KtiLi+uE0kfcKF6Ln5rTBVGDA8A1h3kPBKoWjThMNetgWPqS
 cP5PePACWAzEc0JcDK0B3iDeHdudxS3uogBsnSUip4BrSS593BLa6mq38MZzsk29ASQL
 LrzZoCyc7SVjYKbgAs+WEM2Yi0C557GsC2GV4H6DTZP7waLYxewiMTBAONbny41sYo0M
 9mgVOUH3zQQs8IkT04n8RJAYvRBpe3FRei4NzO4dniEexDP+rnDExzQcbqi2nhQJy2Ob
 K2nA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796269689; x=1796874489;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pFM6a+9+0ArO1Ud7ElfgWMAMzOXUxljC1MQmP1sXapE=;
 b=NMDpdqRx8G6K3Xr8j3kG6dBUfmBAm0UUtMcC1p4ie8DWnWx7cbiFx01ylcVM1s2j9G
 r3F+yfGJHtG4STXlTd1sLk9JBXihcSAhk/fqenri7JRzru6HGfdPmSZ8dCWGEO3dD3y6
 dnF2XA1qrU/oX+0c+9CD8giINqFl5KRgo0qz4L/ndF7wC5HT0XcEP23mc+b6v2Li7DhS
 Z81/EArMAMbNhOERhvSGwwqgwipWPPJ1qtpMkmOPCWN4H0KgdVI6/2mEJiaPeyQG53F1
 5+GZmMJITe/j+6JUomGTwlt+vZxQrEjPG15kgZvujseM/ZoOmpbShHCpHHJMl4s0cA36
 FK+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796269689; x=1796874489;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pFM6a+9+0ArO1Ud7ElfgWMAMzOXUxljC1MQmP1sXapE=;
 b=feZ38B0l6ZmNZ8bTsSTU8OUB+17FDPEAagrPTXB5Dfv5j9yTPNHDUdWfafIBeG2hVI
 DDR1bAk8gBcJBiBUNjmWYnxZsU6KDyEdlux01/vIK0EADN7gUgzB/Hx9XWNJBK8ckX70
 5zqxHWuz8/3FG0AR7bLY6LX7J6fm2HUMzB3yheFaH16f1Uq/wuMk1JI3U4wwf2stjeTi
 50tCRncE0csqXaOqVeGcVLfIVAzTBKBT673My3xDGJtv5f5P44wjLlL04TzCockX+4Xh
 FZBQIbS7Gfx28ip8UOboO0u7XIAcYeonJVIwrIWxqJ66IXak5lj/DJG9LOZWDHXkWQIT
 H55A==
X-Gm-Message-State: APuU4Z+s5wM4hlP8a/+6M8Ri+IWW1MV79+OuuYI1nUZRjK9piyeWe6Re
 sQqypLailv9ngr0WCrSbE3Wx06cK/HGuRf1LD0SCCSRBZxz23bdqPEZ1ZhUZBkz3tPtjijhwJfB
 K382dsesov4/81uRlZ7FdkF7eqM1kvKu5pJsLh7hF/A==
X-Gm-Gg: AZFdTZfHSfwAH5SA9T0874RnKGywi1ozxU/Oo95jY8JOzRlzz4sHDyKzKxgMTdjlNYh
 VcgRdzBCQyTJgjpsGuD3IRrfRcMr8yAgBqb/AphoIkF2Zf9NBScuQFJ0cdBAHOxIiC2vq4pqOCL
 YyyFr+f/5WcaecY7QFLtMv7fUeGyyjy5OASZ4Bl5DRQ8+kBBTzmtgf8t7XsLmsFsnMGmPMg/VBG
 PWD3oQEKUGeMZqHjMStJZ5R3HbbauQzg2tlV1K5olqIpnXIC6Pb9B3wITQDrRcRu9OMyQSlxbQM
 sVYCBUpJqwsy6D51MUfzyNtWiiBH7PtViXcXXLCt0Ag7jtkF/9ZkzbH0lT5GepAWeGf9Nu2WsIw
 JZnejhLxFwFhtX7Ni1C9CN1vQpTELzR8Mmx7GRw==
X-Received: by 2002:a05:690c:610d:b0:8b3:5121:3d7d with SMTP id
 00721157ae682-8b520475df4mr190855777b3.30.1796269689542; Wed, 02 Dec 2026
 19:48:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-245686@kernel.org>
In-Reply-To: <sashiko-outbox-245686@kernel.org>
From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
Date: Thu, 3 Dec 2026 11:47:58 +0800
X-Gm-Features: Aa3M54pDknMtGnb8aUiwq6C4_C24ENG5wcANXGw_7F2InTit_4LDSDGWjI1N2dM
Message-ID: <CACNLgL1ivPVfXzK3c+xhP31zK4x+qiGrUXkwBQ9571Sig9LDgw@mail.gmail.com>
Subject: Re: [PATCH] drm/edid: prefer highest refresh mode within native
 resolution on eDP
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000c4274b0661b2a004"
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000c4274b0661b2a004
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

v2 of the patch, addressing the AI review of v1.

The review raised three points:

1. The preferred mode was promoted before validation, so a mode that is
   later rejected by ->mode_valid() could carry DRM_MODE_TYPE_PREFERRED.

   v2 no longer promotes blindly: a candidate is selected first and the old
   PREFERRED bit is cleared only after a different candidate has been
   confirmed. When the highest refresh mode is already the preferred one
   the mode list is left untouched. The remaining window, where the
   candidate itself is pruned later by ->mode_valid(), is inherent to
   running before drm_mode_prune_invalid() and can only be closed by a
   driver side fallback, which is outside the scope of this patch.

2. Modes that are not parsed from detailed timings could be promoted.

   Fixed: only modes carrying DRM_MODE_TYPE_DRIVER are considered, both
   when selecting the candidate and when clearing the flag. Inferred, CVT,
   standard timing and DisplayID modes are skipped.

3. A mode list without any PREFERRED bit, or with several of them, was
   mishandled.

   Fixed: the function returns early when no mode is preferred instead of
   forcing PREFERRED onto the first mode, and the whole list is scanned
   instead of breaking out on the first PREFERRED hit.

Validation: on eDP panels that report a 60Hz timing as preferred while
also supporting 120Hz at the native resolution, and on panels that already
report 120Hz as preferred, userspace now selects the 120Hz mode as
preferred in both cases.

On Wed, Dec 2, 2026 at 8:18=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] drm/edid: edid_fixup_preferred_max_vrefresh() promotes
>   unvalidated mode
> - [Medium] drm/edid: edid_fixup_preferred_max_vrefresh() promotes
>   non-detailed modes
> - [Medium] drm/edid: edid_fixup_preferred_max_vrefresh() mishandles
>   multiple preferred
> --
>
> commit e313f14ca873716202a489a3beac07169e41bd70
> Author: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
>
> drm/edid: prefer highest refresh mode within native resolution on eDP
>
> This commit adds edid_fixup_preferred_max_vrefresh() to move
> DRM_MODE_TYPE_PREFERRED to the highest refresh rate mode sharing the
> preferred mode's resolution on eDP connectors.
>
> > diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> > index b8f882a17c8f1..e8a6bdc00e326 100644
> > --- a/drivers/gpu/drm/drm_edid.c
> > +++ b/drivers/gpu/drm/drm_edid.c
> > @@ -3076,6 +3076,53 @@ static void edid_fixup_preferred(struct
> drm_connector *connector)
> >       preferred_mode->type |=3D DRM_MODE_TYPE_PREFERRED;
> >  }
> >
> > +/*
> > + * Walk the mode list for connector and re-point the preferred status
> to the
> > + * mode with the highest vertical refresh rate among the modes that
> share the
> > + * resolution of the current preferred mode.
> > + */
> > +static void edid_fixup_preferred_max_vrefresh(struct drm_connector
> *connector)
> > +{
> > +     struct drm_display_mode *cur_mode, *preferred_mode;
> > +     int hdisplay, vdisplay;
> > +
> > +     if (list_empty(&connector->probed_modes))
> > +             return;
> > +
> > +     preferred_mode =3D list_first_entry(&connector->probed_modes,
> > +                                       struct drm_display_mode, head);
> > +     list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> > +             if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
> > +                     preferred_mode =3D cur_mode;
> > +                     break;
> > +             }
> > +     }
>
> [Severity: Medium]
> Does breaking on the first DRM_MODE_TYPE_PREFERRED mode miss preferred
> modes at a higher resolution from DisplayID extension blocks?
>
> drm_mode_displayid_detailed() adds modes with DRM_MODE_TYPE_PREFERRED
> after add_detailed_modes().  If the base EDID block has a fallback
> preferred mode and a DisplayID block has a higher-resolution preferred
> mode, this loop stops at the base EDID mode and only updates modes at
> that lower resolution.  Also, if no mode in connector->probed_modes has
> DRM_MODE_TYPE_PREFERRED set, preferred_mode falls back to
> list_first_entry() and receives DRM_MODE_TYPE_PREFERRED unconditionally
> at the end of the function.
>
> > +
> > +     hdisplay =3D preferred_mode->hdisplay;
> > +     vdisplay =3D preferred_mode->vdisplay;
> > +
> > +     list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> > +             if (cur_mode->hdisplay !=3D hdisplay || cur_mode->vdispla=
y
> !=3D vdisplay)
> > +                     continue;
> > +
> > +             cur_mode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> > +     }
> > +
> > +     list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> > +             if (cur_mode->hdisplay !=3D hdisplay || cur_mode->vdispla=
y
> !=3D vdisplay)
> > +                     continue;
> > +
> > +             if (drm_mode_vrefresh(cur_mode) >
> drm_mode_vrefresh(preferred_mode))
> > +                     preferred_mode =3D cur_mode;
> > +     }
> > +
> > +     preferred_mode->type |=3D DRM_MODE_TYPE_PREFERRED;
>
> [Severity: High]
> Can moving DRM_MODE_TYPE_PREFERRED to the highest refresh rate mode
> before mode validation leave connector->modes with no preferred mode or
> break drivers that latch the preferred mode from probed_modes?
>
> _drm_edid_connector_add_modes() runs during .get_modes(), before
> __drm_helper_update_and_validate() and drm_mode_prune_invalid().  If the
> highest-refresh mode exceeds the GPU dotclock, VBT limit, or available
> eDP link bandwidth, drm_mode_prune_invalid() removes it after
> DRM_MODE_TYPE_PREFERRED has already been cleared from the 60Hz mode.
>
> In addition, drivers such as i915 and amdgpu snapshot the preferred mode
> from connector->probed_modes right after drm_edid_connector_add_modes()
> before mode_valid() runs.  In i915, intel_edp_init_connector() ->
> intel_panel_add_edid_fixed_modes() stores that mode as the primary
> fixed_mode, and intel_dp_can_link_train_fallback_for_edp() rejects any
> link training fallback rate or lane count that cannot sustain
> fixed_mode->clock.
>
> > +
> > +     drm_dbg_kms(connector->dev, "[CONNECTOR:%d:%s] preferred mode: "
> > +                 DRM_MODE_FMT "\n", connector->base.id,
> connector->name,
> > +                 DRM_MODE_ARG(preferred_mode));
> > +}
> > +
> >  static bool
> >  mode_is_rb(const struct drm_display_mode *mode)
> >  {
> > @@ -7242,6 +7289,9 @@ static int _drm_edid_connector_add_modes(struct
> drm_connector *connector,
> >           drm_edid_has_internal_quirk(connector,
> EDID_QUIRK_PREFER_LARGE_75))
> >               edid_fixup_preferred(connector);
> >
> > +     if (connector->connector_type =3D=3D DRM_MODE_CONNECTOR_eDP)
> > +             edid_fixup_preferred_max_vrefresh(connector);
> > +
> >       return num_modes;
> >  }
>
> [Severity: Medium]
> Can calling edid_fixup_preferred_max_vrefresh() here promote an inferred
> VESA DMT mode over the panel's native detailed timing?
>
> At this point in _drm_edid_connector_add_modes(), add_cvt_modes(),
> add_standard_modes(), add_established_modes(), and add_inferred_modes()
> have already appended non-detailed modes to connector->probed_modes.  On
> a VRR eDP panel with DRM_EDID_FEATURE_CONTINUOUS_FREQ and a range
> descriptor extending above the DTD refresh rate (at a DMT resolution
> such as 1920x1200 or 2560x1600), drm_dmt_modes_for_range() adds higher
> refresh DMT timings that do not match the panel's blanking or sync flags,
> which then replace the panel's DTD as DRM_MODE_TYPE_PREFERRED and break
> exact timing checks such as i915's is_alt_drrs_mode().  Running this
> unconditionally after edid_fixup_preferred() also overrides
> EDID_QUIRK_PREFER_LARGE_60 and EDID_QUIRK_PREFER_LARGE_75 on eDP
> connectors.
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/20261202120153.1051508-1-cengjianeng@huaqi=
n.corp-partner.google.com?part=3D1
>

--000000000000c4274b0661b2a004
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">v2 of the patch, addressing the AI review of v1.<br><br>Th=
e review raised three points:<br><br>1. The preferred mode was promoted bef=
ore validation, so a mode that is<br>=C2=A0 =C2=A0later rejected by -&gt;mo=
de_valid() could carry DRM_MODE_TYPE_PREFERRED.<br><br>=C2=A0 =C2=A0v2 no l=
onger promotes blindly: a candidate is selected first and the old<br>=C2=A0=
 =C2=A0PREFERRED bit is cleared only after a different candidate has been<b=
r>=C2=A0 =C2=A0confirmed. When the highest refresh mode is already the pref=
erred one<br>=C2=A0 =C2=A0the mode list is left untouched. The remaining wi=
ndow, where the<br>=C2=A0 =C2=A0candidate itself is pruned later by -&gt;mo=
de_valid(), is inherent to<br>=C2=A0 =C2=A0running before drm_mode_prune_in=
valid() and can only be closed by a<br>=C2=A0 =C2=A0driver side fallback, w=
hich is outside the scope of this patch.<br><br>2. Modes that are not parse=
d from detailed timings could be promoted.<br><br>=C2=A0 =C2=A0Fixed: only =
modes carrying DRM_MODE_TYPE_DRIVER are considered, both<br>=C2=A0 =C2=A0wh=
en selecting the candidate and when clearing the flag. Inferred, CVT,<br>=
=C2=A0 =C2=A0standard timing and DisplayID modes are skipped.<br><br>3. A m=
ode list without any PREFERRED bit, or with several of them, was<br>=C2=A0 =
=C2=A0mishandled.<br><br>=C2=A0 =C2=A0Fixed: the function returns early whe=
n no mode is preferred instead of<br>=C2=A0 =C2=A0forcing PREFERRED onto th=
e first mode, and the whole list is scanned<br>=C2=A0 =C2=A0instead of brea=
king out on the first PREFERRED hit.<br><br>Validation: on eDP panels that =
report a 60Hz timing as preferred while<br>also supporting 120Hz at the nat=
ive resolution, and on panels that already<br>report 120Hz as preferred, us=
erspace now selects the 120Hz mode as<br>preferred in both cases.<br></div>=
<br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=
=3D"gmail_attr">On Wed, Dec 2, 2026 at 8:18=E2=80=AFPM &lt;<a href=3D"mailt=
o:sashiko-bot@kernel.org">sashiko-bot@kernel.org</a>&gt; wrote:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">Thank you for your contribu=
tion! Sashiko AI review found 3 potential<br>
issues to consider:<br>
- [High] drm/edid: edid_fixup_preferred_max_vrefresh() promotes<br>
=C2=A0 unvalidated mode<br>
- [Medium] drm/edid: edid_fixup_preferred_max_vrefresh() promotes<br>
=C2=A0 non-detailed modes<br>
- [Medium] drm/edid: edid_fixup_preferred_max_vrefresh() mishandles<br>
=C2=A0 multiple preferred<br>
--<br>
<br>
commit e313f14ca873716202a489a3beac07169e41bd70<br>
Author: Jianeng Ceng &lt;<a href=3D"mailto:cengjianeng@huaqin.corp-partner.=
google.com" target=3D"_blank">cengjianeng@huaqin.corp-partner.google.com</a=
>&gt;<br>
<br>
drm/edid: prefer highest refresh mode within native resolution on eDP<br>
<br>
This commit adds edid_fixup_preferred_max_vrefresh() to move<br>
DRM_MODE_TYPE_PREFERRED to the highest refresh rate mode sharing the<br>
preferred mode&#39;s resolution on eDP connectors.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c<b=
r>
&gt; index b8f882a17c8f1..e8a6bdc00e326 100644<br>
&gt; --- a/drivers/gpu/drm/drm_edid.c<br>
&gt; +++ b/drivers/gpu/drm/drm_edid.c<br>
&gt; @@ -3076,6 +3076,53 @@ static void edid_fixup_preferred(struct drm_con=
nector *connector)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0preferred_mode-&gt;type |=3D DRM_MODE_TYPE_P=
REFERRED;<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +/*<br>
&gt; + * Walk the mode list for connector and re-point the preferred status=
 to the<br>
&gt; + * mode with the highest vertical refresh rate among the modes that s=
hare the<br>
&gt; + * resolution of the current preferred mode.<br>
&gt; + */<br>
&gt; +static void edid_fixup_preferred_max_vrefresh(struct drm_connector *c=
onnector)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0struct drm_display_mode *cur_mode, *preferred_mod=
e;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0int hdisplay, vdisplay;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (list_empty(&amp;connector-&gt;probed_modes))<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0preferred_mode =3D list_first_entry(&amp;connecto=
r-&gt;probed_modes,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struc=
t drm_display_mode, head);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0list_for_each_entry(cur_mode, &amp;connector-&gt;=
probed_modes, head) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (cur_mode-&gt;type=
 &amp; DRM_MODE_TYPE_PREFERRED) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0preferred_mode =3D cur_mode;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
<br>
[Severity: Medium]<br>
Does breaking on the first DRM_MODE_TYPE_PREFERRED mode miss preferred<br>
modes at a higher resolution from DisplayID extension blocks?<br>
<br>
drm_mode_displayid_detailed() adds modes with DRM_MODE_TYPE_PREFERRED<br>
after add_detailed_modes().=C2=A0 If the base EDID block has a fallback<br>
preferred mode and a DisplayID block has a higher-resolution preferred<br>
mode, this loop stops at the base EDID mode and only updates modes at<br>
that lower resolution.=C2=A0 Also, if no mode in connector-&gt;probed_modes=
 has<br>
DRM_MODE_TYPE_PREFERRED set, preferred_mode falls back to<br>
list_first_entry() and receives DRM_MODE_TYPE_PREFERRED unconditionally<br>
at the end of the function.<br>
<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0hdisplay =3D preferred_mode-&gt;hdisplay;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vdisplay =3D preferred_mode-&gt;vdisplay;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0list_for_each_entry(cur_mode, &amp;connector-&gt;=
probed_modes, head) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (cur_mode-&gt;hdis=
play !=3D hdisplay || cur_mode-&gt;vdisplay !=3D vdisplay)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0continue;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cur_mode-&gt;type &am=
p;=3D ~DRM_MODE_TYPE_PREFERRED;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0list_for_each_entry(cur_mode, &amp;connector-&gt;=
probed_modes, head) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (cur_mode-&gt;hdis=
play !=3D hdisplay || cur_mode-&gt;vdisplay !=3D vdisplay)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0continue;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (drm_mode_vrefresh=
(cur_mode) &gt; drm_mode_vrefresh(preferred_mode))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0preferred_mode =3D cur_mode;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0preferred_mode-&gt;type |=3D DRM_MODE_TYPE_PREFER=
RED;<br>
<br>
[Severity: High]<br>
Can moving DRM_MODE_TYPE_PREFERRED to the highest refresh rate mode<br>
before mode validation leave connector-&gt;modes with no preferred mode or<=
br>
break drivers that latch the preferred mode from probed_modes?<br>
<br>
_drm_edid_connector_add_modes() runs during .get_modes(), before<br>
__drm_helper_update_and_validate() and drm_mode_prune_invalid().=C2=A0 If t=
he<br>
highest-refresh mode exceeds the GPU dotclock, VBT limit, or available<br>
eDP link bandwidth, drm_mode_prune_invalid() removes it after<br>
DRM_MODE_TYPE_PREFERRED has already been cleared from the 60Hz mode.<br>
<br>
In addition, drivers such as i915 and amdgpu snapshot the preferred mode<br=
>
from connector-&gt;probed_modes right after drm_edid_connector_add_modes()<=
br>
before mode_valid() runs.=C2=A0 In i915, intel_edp_init_connector() -&gt;<b=
r>
intel_panel_add_edid_fixed_modes() stores that mode as the primary<br>
fixed_mode, and intel_dp_can_link_train_fallback_for_edp() rejects any<br>
link training fallback rate or lane count that cannot sustain<br>
fixed_mode-&gt;clock.<br>
<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0drm_dbg_kms(connector-&gt;dev, &quot;[CONNECTOR:%=
d:%s] preferred mode: &quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DRM_MOD=
E_FMT &quot;\n&quot;, connector-&gt;<a href=3D"http://base.id" rel=3D"noref=
errer" target=3D"_blank">base.id</a>, connector-&gt;name,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DRM_MOD=
E_ARG(preferred_mode));<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 static bool<br>
&gt;=C2=A0 mode_is_rb(const struct drm_display_mode *mode)<br>
&gt;=C2=A0 {<br>
&gt; @@ -7242,6 +7289,9 @@ static int _drm_edid_connector_add_modes(struct =
drm_connector *connector,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0drm_edid_has_internal_quirk(co=
nnector, EDID_QUIRK_PREFER_LARGE_75))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0edid_fixup_prefe=
rred(connector);<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (connector-&gt;connector_type =3D=3D DRM_MODE_=
CONNECTOR_eDP)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0edid_fixup_preferred_=
max_vrefresh(connector);<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return num_modes;<br>
&gt;=C2=A0 }<br>
<br>
[Severity: Medium]<br>
Can calling edid_fixup_preferred_max_vrefresh() here promote an inferred<br=
>
VESA DMT mode over the panel&#39;s native detailed timing?<br>
<br>
At this point in _drm_edid_connector_add_modes(), add_cvt_modes(),<br>
add_standard_modes(), add_established_modes(), and add_inferred_modes()<br>
have already appended non-detailed modes to connector-&gt;probed_modes.=C2=
=A0 On<br>
a VRR eDP panel with DRM_EDID_FEATURE_CONTINUOUS_FREQ and a range<br>
descriptor extending above the DTD refresh rate (at a DMT resolution<br>
such as 1920x1200 or 2560x1600), drm_dmt_modes_for_range() adds higher<br>
refresh DMT timings that do not match the panel&#39;s blanking or sync flag=
s,<br>
which then replace the panel&#39;s DTD as DRM_MODE_TYPE_PREFERRED and break=
<br>
exact timing checks such as i915&#39;s is_alt_drrs_mode().=C2=A0 Running th=
is<br>
unconditionally after edid_fixup_preferred() also overrides<br>
EDID_QUIRK_PREFER_LARGE_60 and EDID_QUIRK_PREFER_LARGE_75 on eDP<br>
connectors.<br>
<br>
-- <br>
Sashiko AI review =C2=B7 <a href=3D"https://sashiko.dev/#/patchset/20261202=
120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com?part=3D1" rel=
=3D"noreferrer" target=3D"_blank">https://sashiko.dev/#/patchset/2026120212=
0153.1051508-1-cengjianeng@huaqin.corp-partner.google.com?part=3D1</a><br>
</blockquote></div>

--000000000000c4274b0661b2a004--
