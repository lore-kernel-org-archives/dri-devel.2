Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A9B606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 09:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=jan.claussen10@web.de header.a=rsa-sha256 header.s=s29768273 header.b=bcMfh0i4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F40AA10E0B6;
	Sun,  6 Dec 2026 09:07:07 +0000 (UTC)
Received: from mout.web.de (mout.web.de [212.227.15.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF5D310E0C4
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 09:07:01 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796548020; mf=PGphbi5jbGF1c3NlbjEwQHdlYi5kZT4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=web.de;
 s=s29768273:rsa-sha256:K2qcWQT2IRDI4COINKyx25CK4Ese
 5PxRR5UQ738RBAprvf9fklJ0IN9t1BKkn8X5Sm8pXEe2Imj05lqBAw44x5YiML9YBj6zFPKyoXJ
 kdNkcqpwlwi6AwoxpZ/mrkT4mSr3IjnTfNAujvp+AaFl66MjqKBw3/PXb/i5LaqwxBXXh0/xy85
 OEoWclMvt1NCKDUwLiVk70uw8Ibkrq2502iDHjBWscXYd8zw4+eZ9BHrQ3FokHEAfEkFJ7tZDpB
 CLeN/5LB59+5tZThAPYeFi0sgUBve53ZfsSBy01UuEhsYrFaiDRnFAEuRV1QNk7JUsA3V5dVU8M
 rsNYhbA+Sswe1Q==;
Message-Instance: m=1; h=sha256: U4Ho0aIONNwi9C/mVGn1DB6yHfk49B6XNGgyT19LfOQ=:
 XZn1Q6W2cWoeQgATbwpkDqn9ZjRmfLby4Aznw2UnTWU=, sha512:
 js0LxrSUKHgyQm3o+uvHP8HftArEUVSz6BBx5sIxqevLkRubAb9O9foRsySwazZXs1ESRTTiT0ib9ptJIAKPQA==:
 wU3blz4hVsvKm5hQn2/e8+B32Z+oDCfHpC0jVUKEQCxMehJtgzBTi7qdu9euPMAoatO/ZRRmzOyErcpFMgqPAA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1796548002; x=1797152802; i=jan.claussen10@web.de;
 bh=XZn1Q6W2cWoeQgATbwpkDqn9ZjRmfLby4Aznw2UnTWU=;
 h=X-UI-Sender-Class:Date:From:To:Cc:Message-ID:In-Reply-To:
 References:Subject:MIME-Version:Content-Type:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=bcMfh0i4SdXeQ2XPF4HzCh1xz/iMDCvm8OGPBvVanJS8gswMyt9NjPUJGE34Lkpu
 bTIRucOR9MbB3wSz8+0IdMTCFrz4+v9NN+mH3BRby0bgbiWIHNWdeN2tmks3ijbtB
 6YovhmJnJKu213TG4VuPOBzgdE/5E5akWBgtDo4ke96HMF+Kfju7+RIIzwNNOo0/D
 bdx65sUuSf3JKiE+LRS4ZFReY0k5ElxTk3cObvLmN96NzPux3mEGM3WixZMnO5M20
 YGNOLw87aEdWDJNHut3Oua4p7w5EcfVSUJX1bLFyoWsOakMr5NPZeRYpuYIbxZ3bW
 eiEWxcsynbbGObcZjA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MkVwo-1yJt4m1wic-00fh60; Sun, 06
 Dec 2026 10:06:42 +0100
Date: Sun, 6 Dec 2026 10:06:39 +0100
From: =?utf-8?Q?Jan_Clau=C3=9Fen?= <jan.claussen10@web.de>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Dmitry
 Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Daniel Stone
 <daniels@collabora.com>, Cristian Ciocaltea
 <cristian.ciocaltea@collabora.com>, John Harrison
 <John.Harrison@igalia.com>, 
 "=?utf-8?Q?dri-devel=40lists.freedesktop.org?="
 <dri-devel@lists.freedesktop.org>, 
 "=?utf-8?Q?linux-kernel=40vger.kernel.org?=" <linux-kernel@vger.kernel.org>
Message-ID: <2D66C3A3-3C13-4D77-9CF1-F5CE580E6F13@getmailspring.com>
In-Reply-To: <8eSqdY4QQSOsnKpNfulqiA@collabora.com>
References: <8eSqdY4QQSOsnKpNfulqiA@collabora.com>
Subject: Re: Re: [PATCH v6 2/8] drm/display: hdmi-state-helper: Force
 modeset on colorspace change
X-Mailer: Mailspring
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="6b15259f_3ab9fd0a_26ff2"
X-Provags-ID: V03:K1:2YvhNmZ2eBUvdDulRbOy893y4Lx++2fWOZsDn5vzskuU18CBsPh
 GU4sLAvO4pn/k1ZRzSANYmjlZJhsUdhZeVvKiIA4dqFu9/uBBgBLeUzkc8EoMYoyAKO+hey
 FS5XizIm7E0Jp6NX3DIJr+Aa2h2WnccDhpYW84HsfvVgm/o2wK3Uwmw++YAYRxSm+z4CS1K
 0PYqskIIi178ZN5GaQomw==
UI-OutboundReport: notjunk:1;M01:P0:9Gd/4RRJ4c4=;twVCJHJonLHcpWIc+HXXSrdz5WY
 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
 i5f5Fa62Pw==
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--6b15259f_3ab9fd0a_26ff2
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi Nicolas,

I went for the modeset because that is what's done today: the same
check already forces one for broadcast RGB, and i915 and vc4 set
mode=5Fchanged on a color space change too.

Doing it without one would need new infrastructure, since the helpers
only write the infoframes from atomic=5Fenable and bridges have no hook
that runs on a commit without a modeset.

I consider that out of scope for this series, which is only meant to
get HDR working properly on the RK3588, so I'd prefer to keep the
modeset here.

Regards,
Jan

On Dez. 1 2026, at 4:08 pm, Nicolas =46rattaroli <nicolas.frattaroli=40co=
llabora.com> wrote:
> On Saturday, 21 November 2026 17:06:54 Central European Standard Time J=
an Clau=C3=9Fen wrote:
> > The colorimetry signalled to the sink is part of the AVI infoframe,
> > which is only updated on a modeset. A change of the colorspace
> > property therefore never reaches the sink.
> >
> > Treat a colorspace change like a change of the Broadcast RGB, output
> > bpc or output format, and force a modeset.
> >
> > Signed-off-by: Jan Clau=C3=9Fen <jan.claussen10=40web.de>
> > ---
> > drivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c =7C 3 ++-
> > 1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c b/=
drivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c
> > index 7cdb7ca3dc12..9368e53c5945 100644
> > --- a/drivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c
> > +++ b/drivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c
> > =40=40 -925,7 +925,8 =40=40 int drm=5Fatomic=5Fhelper=5Fconnector=5Fh=
dmi=5Fcheck(struct drm=5Fconnector *connector,
> >
> > if (old=5Fconn=5Fstate->hdmi.broadcast=5Frgb =21=3D new=5Fconn=5Fstat=
e->hdmi.broadcast=5Frgb =7C=7C
> > old=5Fconn=5Fstate->hdmi.output=5Fbpc =21=3D new=5Fconn=5Fstate->hdmi=
.output=5Fbpc =7C=7C
> > - old=5Fconn=5Fstate->hdmi.output=5Fformat =21=3D new=5Fconn=5Fstate-=
>hdmi.output=5Fformat) =7B
> > + old=5Fconn=5Fstate->hdmi.output=5Fformat =21=3D new=5Fconn=5Fstate-=
>hdmi.output=5Fformat =7C=7C
> > + old=5Fconn=5Fstate->colorspace =21=3D new=5Fconn=5Fstate->colorspac=
e) =7B
> > struct drm=5Fcrtc *crtc =3D new=5Fconn=5Fstate->crtc;
> > struct drm=5Fcrtc=5Fstate *crtc=5Fstate;
> >
> >
>
> =46orcing a modeset is quite a big hammer. Are we sure that a change in=
 AVI infoframes
> necessarily need a modeset=3F Can we update the AVI infoframes outside =
of connector's
> atomic=5Fenable instead=3F
>


--6b15259f_3ab9fd0a_26ff2
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<div>Hi Nicolas,</div><br><div>I went for the modeset because that is wha=
t's done today: the same</div><div>check already forces one for broadcast=
 RGB, and i915 and vc4 set</div><div>mode=5Fchanged on a color space chan=
ge too.</div><br><div>Doing it without one would need new infrastructure,=
 since the helpers</div><div>only write the infoframes from atomic=5Fenab=
le and bridges have no hook</div><div>that runs on a commit without a mod=
eset.</div><br><div>I consider that out of scope for this series, which i=
s only meant to</div><div>get HDR working properly on the RK3588, so I'd =
prefer to keep the</div><div>modeset here.</div><br><div>Regards,</div><d=
iv>Jan</div><br><div class=3D=22gmail=5Fquote=5Fattribution=22>On Dez. 1 =
2026, at 4:08 pm, Nicolas =46rattaroli &lt;nicolas.frattaroli=40collabora=
.com&gt; wrote:</div><blockquote spellcheck=3D=22false=22><div><div>On Sa=
turday, 21 November 2026 17:06:54 Central European Standard Time Jan Clau=
=C3=9Fen wrote:</div><div>&gt; The colorimetry signalled to the sink is p=
art of the AVI infoframe,</div><div>&gt; which is only updated on a modes=
et. A change of the colorspace</div><div>&gt; property therefore never re=
aches the sink.</div><div>&gt;</div><div>&gt; Treat a colorspace change l=
ike a change of the Broadcast RGB, output</div><div>&gt; bpc or output fo=
rmat, and force a modeset.</div><div>&gt;</div><div>&gt; Signed-off-by: J=
an Clau=C3=9Fen &lt;jan.claussen10=40web.de&gt;</div><div>&gt; ---</div><=
div>&gt; drivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c =7C 3 ++-<=
/div><div>&gt; 1 file changed, 2 insertions(+), 1 deletion(-)</div><div>&=
gt;</div><div>&gt; diff --git a/drivers/gpu/drm/display/drm=5Fhdmi=5Fstat=
e=5Fhelper.c b/drivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c</div=
><div>&gt; index 7cdb7ca3dc12..9368e53c5945 100644</div><div>&gt; --- a/d=
rivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c</div><div>&gt; +++ b=
/drivers/gpu/drm/display/drm=5Fhdmi=5Fstate=5Fhelper.c</div><div>&gt; =40=
=40 -925,7 +925,8 =40=40 int drm=5Fatomic=5Fhelper=5Fconnector=5Fhdmi=5Fc=
heck(struct drm=5Fconnector *connector,</div><div>&gt;</div><div>&gt; if =
(old=5Fconn=5Fstate-&gt;hdmi.broadcast=5Frgb =21=3D new=5Fconn=5Fstate-&g=
t;hdmi.broadcast=5Frgb =7C=7C</div><div>&gt; old=5Fconn=5Fstate-&gt;hdmi.=
output=5Fbpc =21=3D new=5Fconn=5Fstate-&gt;hdmi.output=5Fbpc =7C=7C</div>=
<div>&gt; - old=5Fconn=5Fstate-&gt;hdmi.output=5Fformat =21=3D new=5Fconn=
=5Fstate-&gt;hdmi.output=5Fformat) =7B</div><div>&gt; + old=5Fconn=5Fstat=
e-&gt;hdmi.output=5Fformat =21=3D new=5Fconn=5Fstate-&gt;hdmi.output=5Ffo=
rmat =7C=7C</div><div>&gt; + old=5Fconn=5Fstate-&gt;colorspace =21=3D new=
=5Fconn=5Fstate-&gt;colorspace) =7B</div><div>&gt; struct drm=5Fcrtc *crt=
c =3D new=5Fconn=5Fstate-&gt;crtc;</div><div>&gt; struct drm=5Fcrtc=5Fsta=
te *crtc=5Fstate;</div><div>&gt;</div><div>&gt;</div><br><div>=46orcing a=
 modeset is quite a big hammer. Are we sure that a change in AVI infofram=
es</div><div>necessarily need a modeset=3F Can we update the AVI infofram=
es outside of connector's</div><div>atomic=5Fenable instead=3F</div></div=
></blockquote>
--6b15259f_3ab9fd0a_26ff2--

