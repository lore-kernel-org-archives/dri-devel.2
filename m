Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D72B606AB50
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cuzSh/yd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E302F10F6D3;
	Mon, 14 Dec 2026 14:48:18 +0000 (UTC)
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com
 [74.125.224.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 501E510F6DD
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:48:13 +0000 (UTC)
Received: by mail-yx1-f42.google.com with SMTP id
 956f58d0204a3-67921b515a7so3481749d50.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:48:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259692; cv=none;
 d=google.com; s=arc-20260327;
 b=ADRodTJwT9FkjNQRQzDHBnb/hjXyAatt1hY5YLAaD6638iW9UIrv90A0iDj1BSbLQZ
 bxX374iyQQN0TuhngbcEyIA4IhS1uO0B1yGLrMVOktXOCGQdpE8kuuvZIBWELdPiUv87
 ZwoGhZZF1VeGnHROxm49YCsH7sM76ulVETnoZhSGTcJmXIGXSmpmt3acQ5N8iedRrYF7
 wQ0UA0SHE4ac7Wtb7N2eJnAeKYGlYgjXRhRiY1Oge8w+X2iEr/CNLSaP0DtQdnJd3GC8
 NVScC1xvzJUxgBL1gh6ONCfZnaoadtYIPyWbhu5we8JX8zJbMP5hCGdLCq4w7eA5g/hy
 ENDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1/b76zZfPZzAXaRXPb2p2Bp1QJp+xSCTGuUEo0k1iKs=;
 fh=iNOyy0v2Fyu/B4zfnjjdPJDR7rDnjgRA+dVqQw5rCxU=;
 b=P9Hm6mqwelAGqNR+8dCwf3JaHjtUSe2ipX+UeVJ5EY3W/m7bzUQpRBVqY7om88p/9y
 Zb3B+ghNYwGEJwM4EPnnvLQLiHvQA4PTZ9GHyMA9+1cd52AzfKz8Ch6apKD9TyJeY+5B
 SAysQRNYLkT3qWl6wgSVGq/vJrEiXRtLOlKzLEEAA0iUagM/W2VSq5bj9/ivgaKMvwNI
 8CNxVEnd3aSBisnh7nDpML4f+FKgo5BuXFzD281cokq20A3MMuqVq/hZ1+BBxxxq+fJE
 sUN2+Wcfo5w+JZaOjvQRhDMTVqnqdsaZD1x5/KVT3/5PLD6eW3sCeVhIWcvLuD/W2huL
 L/cQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797259692; x=1797864492; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1/b76zZfPZzAXaRXPb2p2Bp1QJp+xSCTGuUEo0k1iKs=;
 b=cuzSh/ydfZmwmVF6voJrlho5PeuJPJoUkrpt2zwUFF1ciIn+2nfaVw6nWT/xmIY9Ns
 zWLZz/eGYElph6G/pmsfR2MXikDZ0BdsPAIlgnTiMeVquiQE02c6BOazzMrVyife6KIi
 buZsdekMeiZy+YJ2TAFybGakRf7ZD3rKF7WEVJEicN1xKma0eN3V3awI+bZpeF4c1hvb
 x0v4U3TeXoq2tBiv2/7a7cjr+rGKo+jrs8Tj0nJlOQEyIb3la2s1Etg/EU9fdeOG4Xsl
 86FxsnC3h8TEHY6nWFqyqNjJyNqxo70cmRDrn4fTkXL9mbpSv8cHR6F3PysX+1ZkAgiT
 aRzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797259692; x=1797864492;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1/b76zZfPZzAXaRXPb2p2Bp1QJp+xSCTGuUEo0k1iKs=;
 b=a/lOeJceaK0EDqOCOZWsS7X4vVwH3z39jlHWDcDw+BT3aCpJMepO0wmOPRdYq4gNDk
 QMtqrrvSL0PoaQKNsSacCO4IvXIy+UnR5hS56D5KBCSq8btABJ+2PaB+DmF1eByX3+dq
 VB82PtxgbpdzyTEeJVZ7VShY9qevNmcu9B1qStVCJanAFTUL0efWk5QMOGeB6jdPwPmw
 FvjvUgKkKONjP3Glamq+d6pkLmLT2IBIZS1zFsOO4uO/hVMDXcfsqLu/13KAeqQ13ZjJ
 h4yWtk/YAEbYFhRRXdTlvf40BfbAo+CxRGzsekelZpb3sqE/P72+zahepDYKZahYDSFU
 8v4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF9SKHXUBHAfbOydSccPpIwJOUPpSiJZwH3PQoa2GbcM+O9jeb/fF1mEMzj2XzsW9LDyp6anesQSPs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEKNz6erz2VYKm2R8XS9+ZIFeVlo5WLbpT+IparmzZtD0/XLdVx
 +sJjUjwuHs9XrA8VXvUvgMIH8Sy9cKFKih8xj5DcMgQu7gHVu4fv4EESSA4FQiDiMjXjz5tXTAF
 NWv78puo1QncdTKjKt9Zk7wqBnG3qIrRhoUZv/nBzWg==
X-Gm-Gg: AZFdTZfM8ymthwazzNRrFRuS85C0i0CaYE81VHNl+btjEbp7H4Mzb2cxWVZ/MyMU5Xa
 V2g2tOKIQOY/M3WPhPu1xBXGFlCYWjeS+TuaXmDfIDoB9pXaZMDV23JX7OVNNmecb2KXJm1v6Uy
 QxwrKZeZHf2KEUX4DNOrpPRSPNZ98kG6W23oS7EAvoTL/W9sLfTgMSrfhkKFpqj9GBEwU946GvO
 +cY94fERFqkhUHCQ3ogVWAhVnbM6hxa0Y0FQ4xt4d/uH0cMDv3QRviPh1EmzD0cV4uXdk1DNU0e
 V0bPb7/19NOF8vOiODtWfXW2aJhcgch/JeclYXCpqieWuXo8qhbBlBlV4cwLLTgq3rVTCF8hli0
 UjFpXJTntBuR/PWI1irxRw2xVKDKd9vrSgQ74M1Bggg==
X-Received: by 2002:a05:690e:128a:b0:67d:a8d3:ec67 with SMTP id
 956f58d0204a3-68067e27549mr2478605d50.86.1797259692060; Mon, 14 Dec 2026
 06:48:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260727-sm8650-7-1-bonded-dsi-v5-0-c042266b9eeb@linaro.org>
 <20260727-sm8650-7-1-bonded-dsi-v5-4-c042266b9eeb@linaro.org>
 <jwlmzhhgpvbi47lt4biwn4razrvbf2rfi5uyyvfhjomzo7uqyh@ahf4ubqvegst>
 <CABymUCP7DMOqN9j2ZWEtDxWpZSbNWbrYzdJ57crsR03hys67mg@mail.gmail.com>
 <ojszylphvpite2r5hoihwcusm5xiun6rjgxsw5kdhvhh3yhq5x@s747ah6cxukd>
In-Reply-To: <ojszylphvpite2r5hoihwcusm5xiun6rjgxsw5kdhvhh3yhq5x@s747ah6cxukd>
From: Jun Nie <jun.nie@linaro.org>
Date: Mon, 14 Dec 2026 22:48:01 +0800
X-Gm-Features: Aa3M54p_W_2ibjoY-SxJ8awmpCg4AI2P4Ez7uIBW0POSLEB1ctIXFO9lx1xYEjQ
Message-ID: <CABymUCPe=+hsJWVW_suQ1KQU0M-26VdC-jPfNU+Teb3Bwv66DA@mail.gmail.com>
Subject: Re: [PATCH v5 4/6] drm/msm/dsi: Support dual panel use case with
 single CRTC
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B4=
10=E6=9C=881=E6=97=A5=E5=91=A8=E5=9B=9B 08:23=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, Oct 01, 2026 at 12:10:13AM +0800, Jun Nie wrote:
> > Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> =E4=BA=8E2026=E5=
=B9=B49=E6=9C=8830=E6=97=A5=E5=91=A8=E4=B8=89 00:20=E5=86=99=E9=81=93=EF=BC=
=9A
> > >
> > > On Mon, Jul 27, 2026 at 04:08:43PM +0800, Jun Nie wrote:
> > > > Support a hardware configuration where two independent DSI panels a=
re
> > > > driven by a single, synchronous CRTC. This configuration uses a bon=
ded
> > > > DSI link to provide a unified vblank for both displays.
> > > >
> > > > This allows application software to treat the two displays as a sin=
gle,
> > > > wide framebuffer with a synchronized refresh cycle, simplifying ren=
dering
> > > > logic for side-by-side panel arrangements.
> > > >
> > > > At the DSI host level, the frame width for each link must be that o=
f an
> > > > individual panel. The driver therefore halves the CRTC's horizontal
> > > > resolution before configuring the DSI host and any DSC encoders, en=
suring
> > > > each panel receives the correct half of the framebuffer.
> > >
> > > I guess, the flag from the previous patch should be coming from the D=
T
> > > node of the DSI host. The DSI should then get the mode from a single
> > > panel and then set the adjusted_mode for the CRTC (note sure how this
> > > will work for the compositors though).
> >
> > The original information comes from the panel. Panel driver exposes
> > the flag to dsi host. Because the panel driver hides all dual physical
> > panels stuff and exposes a single panel to DRM framework, so it exposes
> > the doubled mode to DRM framework level too. This simplifies the
> > handling of 2 physical panels in DRM level and compositors level.
>
> It simplifies the compositor, but it complicates the kernel code.
> Handling this exctra flag becomes non-obvious, sorry. Also, how does all
> of this map to any other vendor? Or to the case of non-DCS controlled
> DSI output?

Not sure what's the case of other SoC vendors. But this use case is only
a specific usage of bonded-DSI. So other SoC can support this case in
theory as long as bonded-DSI is supported. For non-DSC case, there is
just no extra DSC configuration. As the data is sent out by left/right tile=
,
wrapped in DSI packet. The VSYNC/HSYNC singal is sent on every
DSI port, no matter it is single panel with dual-DSI port, or dual panel
case.
>
> > >
> > >
> > > Also please note that the are other possible configurations. For
> > > example, for some time I've had a setup using two Raspberry panels
> > > attached to two DSI hosts for exactly the same purpose (please check,=
 I
> > > think Neil might still have it, or maybe somebody else from the team)=
.
> > > Each channel is an I2C-controlled DSI-to-DPI bridge + a DPI panel. I
> > > understand that it's not your target, but it's something to keep in
> > > mind. I'd say, the bare minimum would be to resolve a second bridge (=
be
> > > it a full bridge or a panel bridge), possibly create a second bridge
> > > chain (remember, bridges don't support branching, so you are a bit on
> > > your own here) and at least manually call the callbacks. This would
> > > ensure that the second panel (or a second bridge) is properly control=
led
> > > (and thus would get rid of the second reset GPIO from your patches).
> >
> > I asked Neil but he has no idea on this. Per your description, you have=
 2
> > DRM connectors/bridges for 2 physical panels. I guess you have topology=
:
> > 1 CRTC + 2*(encoder / connector / bridge). The handling of 2 physical
> > panels falls into DRM level, not inside panel driver as this patch set.
> > This 2 methodology does not conflict in theory. Do you see and conflict=
 in
> > implementation?
>
> Frankly, I don't think that the fake-double-panel sould land. The device
> has two actual panels, tiled into L+R. So, exporting that information
> would sounds like a better choice (I might be wrong here, though).
> It feels like your patchset is trying to cover a single usecase, which
> is understandable, but it's not a typical way we work (or accept
> patches).
>
> I *think* that the fact that having two panels should be visible.
>
> BUT, there is a more important part. From the userspace point of view,
> you have a stereo monitor, supporting the 3D SBS full mode (and
> hopefully a single non-3D mode).
>
> The compositors need to set DRM_CLIENT_CAP_STEREO_3D, then it will see
> the 3D mode, etc. All other compositors will see a non-3D mode,
> outputting the same image to both eyes.

I am confused about this. Having two panels visible to user space, do you
mean we just exposing the 3D capability of a single panel or just expose
2 panels? DRM_CLIENT_CAP_STEREO_3D is the flag to notify monitor
to display content with 3D mode, not for 2 panels use case.

If exposing 2 panels to user space, we need 2 DSI encoders. While only clon=
e
mode is supported with single CRTC. So we have to use 2 CRTC pipeline
for the 2 panels, which is complicated for composer. And not sure the 2
pipelines can be aligned in vsync timing, sharing DSI0 clock to DSI1 is
enough?

Wrapping 2 panels under a single panel device, and exposing 3D capability
looks more promising. It is a very specific case for bonded-DSI, but
VR/XR is ubiquitous and can be matched to this bonded-DSI use case perfectl=
y.

>
> > >
> > > > The pic_width is used to calculated DSC parameter for DPU DSC contr=
oller
> > > >  together with panel's parameter. While panel driver that support d=
ual
> > > > panel shall provide slice_width parameter of single panel. This pat=
ch
> > > > only impact DSC configuration, so crtc is not aware of it and not i=
mpacted
> > > > by it.
> > > >
> > > > While the DSI panel driver should manage two panels togehter.
> > > > 1. During probe, the driver finds the sibling dsi host via device t=
ree
> > > > phandle and register the 2nd panel to get another mipi_dsi_device.
> > > > 2. Set dual_panel flag on both mipi_dsi_device.
> > > > 3. Prepare DSC data per requirement from single panel.
> > > > 4. All DSI commands should be send on every DSI link.
> > >
> > > broadcasting of DSI commands is controlled by the DT flag.
> >
> > Do you mean the property, qcom,sync-dual-dsi? It is QCOM specific
> > feature to send DSI commands twice in host driver. It can be done
> > in panel side as well. The bonus to do in panel side is that the
> > panel driver is more generic and can work with other SoC in theory.
> > And the DSI commands can be handled together with regulators
> > etc for 2 physical panels in a centric way. The panel driver is
> > more self-contained, minimizing dependency on the dsi host.
>
> And then the panel driver becomes specific to the L+R configuration.
>
> >
> > >
> > > > 5. Handle power supply for 2 panels in one shot, the same is true t=
o
> > > >    brightness.
> > > > 6. From the CRTC's perspective, the two panels appear as one wide d=
isplay.
> > > >    The driver exposes a DRM mode where the horizontal timings (hdis=
play,
> > > >    hsync_start, etc.) are doubled, while the vertical timings remai=
n those
> > > >    of a single panel. Because 2 panels are expected to be mounted i=
n
> > > >    left/right position.
> > > >
>
> --
> With best wishes
> Dmitry
