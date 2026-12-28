Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3067A606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:00:32 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A87B10F226;
	Mon, 28 Dec 2026 22:00:31 +0000 (UTC)
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com
 [74.125.224.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2833210F226
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:00:29 +0000 (UTC)
Received: by mail-yx1-f54.google.com with SMTP id
 956f58d0204a3-681ed1a6cf0so5120344d50.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:00:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495229; cv=none;
 d=google.com; s=arc-20260327;
 b=fRCwge3C7ZhqE+7tWn/hFFMJ/p7fmqcFkKRXHlo91ItywNjATKc1YrGeOW/eJbzV5k
 CvS/PlJo1KGt4g1fRM2xOO3L11YNQMQPDOKRrAilW5sK4ADYATnslg1FuloD8J4m3yG5
 v4obuIpKeb9M0eyuIahVmqSctT1YFmlCCMEvEm5T48tECNYxehfSPunxDDJwho2Du62q
 Jd695sLsMAHfkliLZdDWkd+R5ucs213J18V9ahf2JjWCZhWetGfU4rjMJGL7gbVcZkpY
 48bXl9hD+4AbYm+rqtUKV21apcgaWKPAOedIqX4qUOZte7G+kIY8uB8q/sN+fM7UQk1r
 jjeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version;
 bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
 fh=Me9cRwU6LHHUfzRe+HM153mcNJzShu9Od8xpLMoI3MY=;
 b=PF0ZXeEkGWzsmIzFfYljZCAOpqfGarNZxjmKR8NziPJC4GE627Hnog0slminKvvcLl
 xWyctU1rtT/KQ/YPcByfM7l1rVWol3R8EAldgX1+e6QmUGZbgxWqVedpTrsqTHA9hNwP
 ZRhZWxFFA46McnTwIOBDVFum6vioTEcdJA+ZxqpUIFvvH6bdE2w34woBgpAs1QUZjFRj
 WpqVM5wCbEKOllmQd4osgcX8aFAr/XmE7Mol5x4hNKSQi7uqTaEjqiXu5kUQatGc9pRw
 dsGlKcryom0BdEhx0LxeE6B/SoZ7O/wn6aBIm+sg/SVEg0+M1/ZCOFa/swQWn+ZWVAl7
 jGfw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798495229; x=1799100029;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
 b=vIT++JN/yKTjMhj4OV1tT1UNusAuYC31U5gS3Kx+MJCTTGth31I2rXrS8Lzp8AhKIF
 Sumgmrr9GgWu6pVS1b1gNTdmlvS3TAO9aggzUOAMjW7Lur9oJDZJbqGtjRWNHRWN3q7i
 BuyFbLnTOJAB6yMfDosIW8mmzL4pIwBY7+wzcJZ3ZldgyY6a2QGx6IY3MGE1mgo9/vBr
 tOwj0DB6X96gc0YZj2HXART9PbWaIRIy6T1TpDVrOCDb37Ou4su2Zda99A9PJSX31voE
 zW45fht4SrN+UzoTbCEq+EG1f3zONd1q+kcMFKvhMfkA9nEjQzvF+nqaMWIFalKbgaqZ
 mNKg==
X-Forwarded-Encrypted: i=1;
 AL+hErHNtVaWObryLKBs81lDkHN5gwgejcw8Kr/MD0yIwC65SlODNAKPCUx+mA4x3JK+s7FVd/23cIwPTLQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH427tFIbhxKTxDoGw2FVRU2A2Zo9OFzRW3eNU16zZWdy1z7yhN
 lCCwL/RXkpvwf4h8+bQjTHPONFsJI5fSb7wtLVaAB8GUWeaMo9ncHFTjaetY9daKOadGoEW1Crd
 SBnEc6v5m0FdFCeTePpeW93b/O5dz3YQ=
X-Gm-Gg: AZFdTZcqwIICWmYHkJ58PNEY7D3/fD/Tu271ktiN5IzcZlAuuB/ZvOzSAlPFRsNsL6l
 uYH8kFkZDJ5cQ4lfDIAffyOFmyx1Wo4SAkOH9Nq3AiaFvTECkSWuKJ2Mu73N00Qporp2yeefXU+
 6AZbOu4bnFIkR86HCLlEq8UfNu0Mqkc/fVxBDh6tBbISbAsg/que8B6/Bpo/qlqV41U9hd2u3N5
 9crQiGhwdD0pj+xMKG/PKcsi3+n832di//ko6p34QHQyWgohmKqvBd8EC3d2+wqfh3G1sqoRwCN
 v5XRlea9xY7bPAbYnxhcUHLF0eh5ex6BGSEJqqsKGPx2Cc70j7fn6VkWK/LsXHnAjpXIWi6Yytx
 PYqcm1XmdJs7rzd9Oxc2w3nKP+2Ajc8RtfGHQ0YDi0JCFR61JkM5dnE+HaO5eNvUYvJllh3xq51
 xFxrfJ9jxluBh4CzpGceuNOclNWOn8BpMHWSSy0LDyqhjY4z22RmKdqKpa6O4wYhQmhqk=
X-Received: by 2002:a05:690e:128b:b0:682:1040:ea69 with SMTP id
 956f58d0204a3-6821040f627mr4874632d50.139.1798495228573; Mon, 28 Dec 2026
 14:00:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
 <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
In-Reply-To: <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
From: Brad Fitzpatrick <brad@danga.com>
Date: Mon, 28 Dec 2026 14:00:15 -0800
X-Gm-Features: Aa3M54pieVlu4RcTgm85otEe9cpue1I0jfdJYnsgwBeYzoqMl9WtOdUfzZs1Z0k
Message-ID: <CAKPOmqNFA12TXr_KGP4eG5y8WoMbtRFwgM5NRJctxbT_EAQOew@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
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
Reply-To: brad@danga.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 5:19=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips=
.com> wrote:
>
> Hi Brad,
>
> On 12/28/2026 12:14 AM, Brad Fitzpatrick via B4 Relay wrote:
> > From: Brad Fitzpatrick <brad@danga.com>
> >
> > The reg of an endpoint under a VOP2 video port is the output interface
> > id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> > not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> > parses it to decide which interface mux to program, and id 0 is not a
> > valid interface.
> >
> > The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> > endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> > reg =3D <0> instead of the interface id. It passes dtbs_check, but at
> > runtime the interface mux is never programmed and the real cause hides
> > behind "Invalid interface id 0 on vp0" followed by port mux done
> > timeouts and flip_done warnings that look like a VOP2 timing bug.
> >
> > I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> > a vop2.
> >
> > Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> > ---
> >  .../bindings/display/rockchip/rockchip-vop2.yaml       | 18 ++++++++++=
++++++++
> >  1 file changed, 18 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..4805b4a49e7f7 100644
> > --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > @@ -112,6 +112,24 @@ properties:
> >          $ref: /schemas/graph.yaml#/properties/port
> >          description: Output endpoint of VP0/1/2/3.
> >
> > +        patternProperties:
> > +          "^endpoint(@[0-9a-f]+)?$":
> > +            $ref: /schemas/graph.yaml#/properties/endpoint
> > +            description: |
> > +              Connection to one of the VOP2 output interfaces. The reg
> > +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> > +              defines from dt-bindings/soc/rockchip,vop2.h, and not an
>
> > +              endpoint index: the rockchip DRM code parses it to decid=
e
> > +              which interface mux to program. Interface id 0 is not
> > +              valid, and a missing reg parses as 0, so both leave the
> > +              interface never enabled behind a misleading port mux
> > +              timeout.
>
> Please drop these comment.
>
> You don't need to explain what happens if an incorrect value is entered.

Will do.
