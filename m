Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B321606A330
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DWg7/gNO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42C8A10EA04;
	Mon, 21 Dec 2026 22:31:50 +0000 (UTC)
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com
 [209.85.208.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8513E10EA10
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 22:31:43 +0000 (UTC)
Received: by mail-lj1-f179.google.com with SMTP id
 38308e7fff4ca-3ae7d1ce1bfso2930201fa.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797892302; cv=none;
 d=google.com; s=arc-20260327;
 b=kl8iHAVQDPaNkiBW0K2jq91xhvw/ojTTbBvX0AM4+xq0fuaIYsXgN/GtMWhzlh3/hh
 1/o1eGQz0P1qCJJbX/X0s/0+gtMAC/h4PYsutf6g34K0D84JJB1ZEG7hBWQYcSanHBBC
 cTY9iSkTwy7gM6SHDC3XU5hfy1A7SwMA2GmR3m662Rt8GKHwi2YIH2j4PqqAg98EB91a
 KN7umrPd1PVcPm2kkU2NZJ7WJpiwJF5b+/XVqpP6/5ssapUwLpKCcbrV3iPul+0G41Pr
 zPbU1v5DEGUdnVwM+emwo4dyQu+OFfmPAad+GGYQqQOd7TnfEzbtikyOk1siaCa/5xQq
 Lx8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
 fh=fCv0Wv9nmajl5+2DN/EOBT5nX7qOt8QM/7h/yclhKmM=;
 b=hYPJjIJXUClDhHHP+lIqlMPM0F2EmCv8z+aBcf/7/m1rEhvyL3SPquB8A2drucG1lU
 4yUhj1JbHseY2B/zZesgZmBrBy5lnO9WM02SGuhGVzTQF0buckU+YclMDvSRkcaMrwNu
 vr6mn0IYnje5S/r+/6CUXIz/Ut1hx4t+l1X4Itz9oLRy0uFUs3i7pdzuwywagRVTf7F9
 FlMAwHkx874uEEdDsYtSuYW0gQZ9uqZ6hzYGKkfz+oGQllkhodIlXJXYZDM46xj0VlQA
 ksK/s/LUXsAZsKU0LaLDXAyLnlWXbUUBCc2RFHjTJQ2G654FYeSZ3RYI7MfAljBx9cnk
 wBWw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797892302; x=1798497102;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
 b=DWg7/gNO+eM4g10fEvNKv1JcX6bsjOkl2D1UF6TQjOC63yMrSQv4Yki5V9SThwc2Ty
 b5oomg8OD7MzAd1V5JdW+tupzEnQHMUos4Gz34EvwilTz3M8d2TY1C74OJfW3ncZ7ooM
 59XNwoXqMMfGFrHsf8R34FUerfSA7ziQrKUwetkpl1lqxyq4amXQV4Z04pG0E5cde1y3
 gL7ZGU7B+6xBMdQ8HSorEwpDqKLjYI8lSuk3NyX8fA6oTAGVzhQ5e/X36ra4s1vmyq11
 MUQgZoifrl7zQV8N/m9JAGKloTE75zuGWWV8T/7kXqwxPKJoil3LnOmdSZpQMVFedrq1
 dUlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797892302; x=1798497102;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
 b=1uuSzqmWo6b/kD5vYq9tQG75SN1lAh3yEWrwtvbnxEM6Xh1u7PRzfCEnsQbiPRNLhP
 R3w7KHeL+8mvHb1kspnK1boq2ZDI4WYyjcz18EFl6wYuaTZlZE4mS2EaGuF6gmO8tFrE
 sDnQRwFLFR2BZEY3DZv9ZAXhvUlLrmZhEcdVFxtfLWUDFNX83DNh96VU5vpY7/llfnL3
 xIoffdYg42Vy4SAZjHJ10RirRqBTg42E6JiOTc3O5L19NkFPOXrjCIXcz0IrZ6yKDLqY
 Ay/N/aEX3Mgm6yvF5hMt6usig/EluLj3tN71dkOrWZdxIIfwxS8MCaZ+HCVLmIHELCm5
 fjJg==
X-Forwarded-Encrypted: i=1;
 AL+hErEj1GqD36gaDlt8R+UEsb6pRWp3gE8JW045bteld21uj1r/qZkR39aRaO/EnvQuM6feW3aibVkfG+E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH57uNlyjr0qZ13nGtSlKpey9iufJnAaDLxONS+2N1wTcBe4qks
 SEw3paUFKIguuvy4h1CBivugOEoD0OdKH6gl4xBkKknTBxwiVL3umOc5xmR77So2ND7TNc8+WzK
 +y5WF1x/iNulELlcxAekwDsFkOZVQ9mTTJZ7VIPYi
X-Gm-Gg: AZFdTZcurHwcJo862l4/ir4fY+UPpqCJf/DkJLhHpNseV33HyL/SkERdYvYhn3fUIag
 fh9eciR9OiITXZvHeuOmuS674Sppf97NMw5xTBkd4ZAnNhZioNPJQDYh+4LpeX29xYfs9++TOiD
 wR4j5GgFN4ETayBj6BdCgmAwIlDR2Z9ACwuGTzI83YiouwV1mIe+UHpolTgEaYkQw1BTNc1z3F7
 IlGohm8AIQQcdM35AH0E9zKpkLfOQjJEfKyHEOO2zTTUpB8rOoTX63wXfzdtyyjTWBV3HZWEl/Q
 xIn+TuqwKIPpp69C8BKaNS6wjlb6CsxUBGJHL/dZ+MexI5w/jD0+q3TuIgRizFHA0VHjA0tg+2D
 oOaIyQLt7wdsFSfUCXlT+lVZQ2aGICXJ4raEct41YuHE8vWE/IyaA7gd12cWzZ2YV7CvUVFaY5h
 AFganctsRpEN4ExOlhkAGWyomGKGK7/RYO07jgb5SyxloqSYzPHYs+0Ypb
X-Received: by 2002:a05:651c:b08:b0:3b0:277b:5632 with SMTP id
 38308e7fff4ca-3c253f37dbemr380271fa.15.1797892301075; Mon, 21 Dec 2026
 14:31:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261012-feat_link_cap-v3-0-7517f4aba0f3@bootlin.com>
 <51ec15feef9a88e460ab6fefc48b5b982f4857c0@intel.com>
 <dfe3ce17-8153-4cd1-b9df-fe0d61cec9c4@bootlin.com>
 <20261116154931.GA1763340@killaraus.ideasonboard.com>
 <20261117091117.GA1851633@killaraus.ideasonboard.com>
In-Reply-To: <20261117091117.GA1851633@killaraus.ideasonboard.com>
From: Manasi Navare <navaremanasi@google.com>
Date: Mon, 21 Dec 2026 14:31:29 -0800
X-Gm-Features: Aa3M54ri7kI0B-Z5kRK7HgzeuIXXB0nK4xz2iZBWWBK4Q7B6xN3viOUvGX79HYQ
Message-ID: <CAMNLLoRuiwJiRnYKwCDcffmVSp8i8xp5_S9ZRRmNQmcABfWGeg@mail.gmail.com>
Subject: Re: [PATCH RFC v3 0/8] Add support for DisplayPort link training
 information report
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>,
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>,
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Daniel Stone <daniels@collabora.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Mark Yacoub <markyacoub@google.com>, 
 Sean Paul <seanpaul@google.com>, Drew Davenport <ddavenport@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you @K=C3=B6ry Maincent  for the RFC patch and thank you @Jani Nikula
 and @Laurent Pinchart  for your feedback here.
I think the effort started here as a requirement for our userspace to
get more diagnostics after the kernel has successfully link trained
after certain fallback.
This is useful to even just pass it to our UI in a diagnostic/debug mode.

So to keep it simple, we would want the link info link rate and lane
count at which the link was trained and as Jani suggested
it would be good to have info like max available bandwidth per
connector exposed to usersapce, this will be far better useful
since the userspace can request a mode based on this rather than
playing a fallback based on atomic check rejections.

Regards
Manasi

On Tue, Nov 17, 2026 at 1:11=E2=80=AFAM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Mon, Nov 16, 2026 at 05:49:31PM +0200, Laurent Pinchart wrote:
> > On Mon, Nov 16, 2026 at 04:13:52PM +0100, Kory Maincent wrote:
> > > On 11/16/26 14:10, Jani Nikula wrote:
> > > > On Mon, 12 Oct 2026, Kory Maincent <kory.maincent@bootlin.com> wrot=
e:
> > > >> DisplayPort link training negotiates the physical-layer parameters=
 needed
> > > >> for a reliable connection: lane count, link rate, and optionally D=
isplay
> > > >> Stream Compression (DSC). Currently, each driver exposes this stat=
e in
> > > >> its own way, often through driver-specific debugfs entries, with n=
o
> > > >> standard interface for userspace diagnostic and monitoring tools.
> > > >>
> > > >> This series introduces generic helpers, for exposing DP link capab=
ilities
> > > >> and state as standard sysfs entries.
> > > >
> > > > So how did we end up with sysfs here?
> > >
> > > In the first RFC it was in DRM properties. I presented it in the disp=
lay
> > > hackfest in Nice last years. People suggested to use sysfs instead bu=
t
> > > if the need appears later in the development move back to DRM
> > > properties. I first though DRM properties seems better as it is the u=
ser
> > > interface used by distros but I had no strong argument about the chan=
ge
> > > to sysfs, so I moved on to it.
> > >
> > > >> The aim of such development is to guide users to select the most s=
uitable
> > > >> DisplayPort connector for their needs. For example, if you have a =
USB-C
> > > >> hub with lesser capabilities than your computer=E2=80=99s native D=
isplayPort
> > > >> connector (such as HBR2 versus HBR3 support), the system could rec=
ommend
> > > >> connecting high-resolution displays directly to the computer=E2=80=
=99s port
> > > >> instead of through the hub to ensure optimal performance.
> > > >
> > > > I do wonder how all this is supposed to work in more complex real w=
orld
> > > > scenarios, though.
> > > >
> > > > I believe the user primarily cares about *modes*. Which display mod=
es
> > > > can be used with each display/connector pair.
> > > >
> > > > With the low level link information, are you proposing to compute t=
he
> > > > required bandwidth for modes in userspace? I think it's going to be=
 a
> > > > lot of work to compute the bandwidth requirements, taking into acco=
unt
> > > > DP SST vs. MST vs. UHBR and DSC and bit depth and everything, and y=
ou'll
> > > > still miss any driver/GPU specific contraints. Or are you just prop=
osing
> > > > to match the physical characteristics only?
> > >
> > > This is a requirement from Google, yes they want to compute the
> > > bandwidth for modes in the userspace side.
> > > @Manasi could describe in detail how would you implement it?
> > >
> > > > Given all the connectors and displays and their modes on a system, =
you
> > > > could estimate a) for each display, what modes could be used on eac=
h
> > > > connector, and b) for each connector, what modes could be used on a
> > > > display, if connected. From the user POV, they could be shown why s=
ome
> > > > display mode is not available on the current connector, and crucial=
ly,
> > > > on which connector it could be available.
> > > >
> > > > In general, I'm wondering if you're really after higher level
> > > > information, something like "connector max available bandwidth
> > > > with/without DSC", that would more directly map to the user needs a=
s I
> > > > see them than low level link details.
> > > >
> > > > Do you have the userspace somewhere? That's needed for merging UABI
> > > > anyway [1].
> > > >
> > > > [1] https://docs.kernel.org/gpu/drm-uapi.html#open-source-userspace=
-requirements
> > >
> > > I wanted to add it to IGT GPU tools, but I was hopping for community
> > > review on this RFC before the IGT development.
> >
> > Note the following requirement:
> >
> >   The open-source userspace must not be a toy/test application, but the
> >   real thing. Specifically it needs to handle all the usual error and
> >   corner cases. These are often the places where new uAPI falls apart
> >   and hence essential to assess the fitness of a proposed interface.
> >
> > I think think IGT qualifies. An implementation in a desktop environment
>
> I meant I *don't* think IGT qualifies.
>
> > would likely be needed.
> >
> > > >> The new drm_dp_source_set_caps and drm_dp_sink_set_caps helper exp=
ose
> > > >> source and sink training capabilities to userspace via sysfs attri=
butes
> > > >> under dp_link. Finally drm_dp_set_cur_link_params helper is provid=
ed to
> > > >> report current link information at runtime.
> > > >>
> > > >> Three drivers are updated as reference implementations: i915 (dire=
ct
> > > >> connector path), ANX7625 and MediaTek (via the bridge connector fr=
amework
> > > >> using a new DRM_BRIDGE_OP_DP flag).
> > > >>
> > > >> Here is a sysfs example:
> > > >>
> > > >> cur_link_info_dsc            sink_link_caps_nlanes
> > > >> cur_link_info_link_rate      source_link_caps_dsc
> > > >> cur_link_info_nlanes         source_link_caps_link_rates
> > > >> sink_link_caps_dsc           source_link_caps_nlanes
> > > >> sink_link_caps_link_rates
> > > >>
> > > >> 1620000 2160000 2700000 3240000 4320000 5400000
> > > >>
> > > >> 1620000 2700000 5400000 10000000 20000000
> > > >>
> > > >> 5400000
> > > >>
> > > >> This series is rebased on top of drm-misc and may conflict with th=
e
> > > >> current state of the drm i915 tree. Which tree should pick this up=
,
> > > >> given that it mixes core development with driver changes?
> > > >
> > > > For development, please just base your work on top of drm-tip, and =
the
> > > > tree(s) will be sorted out later.
> > >
> > > Oh, ok, thanks you.
>
> --
> Regards,
>
> Laurent Pinchart
