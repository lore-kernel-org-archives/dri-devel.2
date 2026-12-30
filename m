Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F958606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:14:22 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E89B010E030;
	Wed, 30 Dec 2026 16:14:21 +0000 (UTC)
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com
 [74.125.224.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 278B110E030
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:14:21 +0000 (UTC)
Received: by mail-yx1-f46.google.com with SMTP id
 956f58d0204a3-681fc996204so5924700d50.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 08:14:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798647260; cv=none;
 d=google.com; s=arc-20260327;
 b=LiibTjBJ6UmtjqjVgdRTG+GhH+AhNVD3ESJmxBbMdZr7FoKSc2jr8Gu7Zu+TUnA00w
 UMLbPEwMvB5Zj9E2FnOGKorwL/Pc64oZB52r4veaFgdH8knaiVCMcTJKj/kWib8OrQIV
 Sd8oxq9el/aB5HuuvvbJNDm4qnLjOOeL+4DMVVDYkL41+eH++aEMCMK0aoGzvIJG5ZW+
 egNp43D0Py9KUmbYzga7rUOkg9XKOIbTGnMxLUDUxln2iwXncElRN00WJc5oLQKHXcv0
 7hjQ1YKn52sdYyp2hn+BNXsMg9UhRyAb5nMOrYelDKgPleNPEZIhO4XQgvXUD9eFyMJO
 PRlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version;
 bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
 fh=QxwxrWkNbHAxU8tlC9LsF5Ky1roLRUIndYxHVjyJYW4=;
 b=oiDJjktn4NXgKXnFeXXddiWFnnqfgFMUISKpGt0l7kejHBHGBHa1WUa/Sf+x8rbgd5
 H7SJjQ9yX5tkIs0f0bn36u3VikG7bvH3QPc1AU0sPzJ4VbgBBp5lEZC1ujGT096Qk8bZ
 zTAXuEcvRu/FINWlL33l80PjR4RCOq2FJzdFGrZ+umi2lRigL0MXuXbEm3WkAw6/3hv2
 1GvEajl7+kfKnPVi+746madqvr/4DrnsrBWBZr+HmyXKQ7Q5swxCycz6po6nLTpKaFQo
 KR6LNRLZ+MZCtjaJO2Bfm7bZHkFhkFrwVr/trAf/u4h+c4c2T7bfUV+EJZyROHIVrzbN
 f8Tg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798647260; x=1799252060;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
 b=t6medYscVGjjvZ1wMkVYWrlQXILVdH/zoatha+CffBNDzGM/zuAtWUNOP0dau4GREu
 iH66DE3R5TalhM1PICBLnmODjWG+pXBywi80mksjf+CuR3PqUgzzSjRS+Dlp8f/+u4hV
 vUgh3jrktoYfTLmG/9T7XHDRP0ZKNkdYCDS0MG9/N5f19mRA9TPZKBxRHgfBwL/8jtCd
 Leud5ax/3MPOdE9YC90eXiXDZIg6pJR1EAG2/BI/H7pvFgzT1VZEkK6AtRNxHQUAEePl
 0ftlwKS4V31+loqCGlbbicfCHSuQNCqUcH8M78ttNSQgv4qsp0OaFDHhQy6yR/KYec5Q
 Gnnw==
X-Forwarded-Encrypted: i=1;
 AL+hErGjF1WbSDozrj7yN9pIugNizNoBq6gJSJ6okyuPyn23iTSDxMy9z61+n1W6R5br+Dqh1kgZErHM8cA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG2FdyKAsTnOIfgO1S22bRa3V+lq9LEW6oZLOi0EyJOTMaxt4zb
 uN1h09R6N7Ow8IKHxA2O5qBaoocITrDQFUyzU/eauFFwF1N0Nktj/UZx7lKdSnKgAS0DxkBK1FW
 itQj63Rl1fkqUFMDfGgit90gYvXYjbMo=
X-Gm-Gg: AZFdTZcFN8gAqKMuMbBemDNtO7WIpz5J7O1NX0NT2QheSLB38LRzaxwFwiUe/Fl41Dn
 PC81W5G5/Jv23r9TrMwVIIg6WxIRcUYRXqwyG7d9raJlXmVVohaIxubbMt5oravJtfw6yKViI+B
 6ImJkrf0aIyXM45AOB8bDRVqgp2lWeSdEp/SLdSDbjZoyqce8+TnWf1/lmayoc5HDWXUWRbeGRD
 snJ/PgUOVP27wcraOw2bOlhSVZqvIpjRuWWFEmf3CevdFcQ2I6a6yrXE9JHFo+copZhL5r0vDwi
 zHPMMJPrSbCB7hcORm7WLhNraJjwUE/00bD2xnHeUJwb+xO1onW8dB/Alg+m+sIzAGG+wf1ohVr
 HCumqiyK6eRTxoxNdDfTMDWRv/lpWW1XvxEBWOcHwo+7jSFM4JzhTACNrMHVXCmRej29Z5BE+0D
 yEdquh5PHMxnnt2sSKYzCmLKA6FlyRVGszs0CVUOfE5IbyFg==
X-Received: by 2002:a05:690e:1c1d:b0:680:380a:1125 with SMTP id
 956f58d0204a3-6820eb7da14mr7846288d50.90.1798647259795; Wed, 30 Dec 2026
 08:14:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
 <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com>
 <20261230-new-sympathetic-frog-b5ddc3@quoll>
In-Reply-To: <20261230-new-sympathetic-frog-b5ddc3@quoll>
From: Brad Fitzpatrick <brad@danga.com>
Date: Wed, 30 Dec 2026 08:14:08 -0800
X-Gm-Features: Aa3M54oSWuZd6pcf8XI-92xzZP3BezXBtm6fvDr_gD6j-lsQ6fcNDqUg2i2lzEw
Message-ID: <CAKPOmqMcSewOktpYhf8qtBgBzbKSAdwoUzisaf6DBuDQW-h_qQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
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

On Wed, Dec 30, 2026 at 12:33=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On Tue, Dec 29, 2026 at 05:46:47PM +0000, Brad Fitzpatrick wrote:
> > The reg of an endpoint under a VOP2 video port is the output interface
> > id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> > not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> > parses it to decide which interface mux to program, and id 0 is not a
> > valid interface.
> >
> > The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> > endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> > reg =3D <0> instead of the interface id. It had passed dtbs_check, but =
at
> > runtime the interface mux was never programmed and instead I was left
> > debugging a mysterious port mux done timeouts and flip_done warnings
> > that look like a VOP2 timing bug.
> >
> > I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> > a vop2.
>
> This does not belong to commit msg. It's obvious that you need to test
> the binding, no need to write it.

Dropped in v5.

> >
> > Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> > ---
> >  .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 13 +++++=
++++++++
> >  1 file changed, 13 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..21a2b1248232a 100644
> > --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > @@ -112,6 +112,19 @@ properties:
> >          $ref: /schemas/graph.yaml#/properties/port
> >          description: Output endpoint of VP0/1/2/3.
> >
> > +        patternProperties:
> > +          "^endpoint(@[0-9a-f]+)?$":
> > +            $ref: /schemas/graph.yaml#/properties/endpoint
> > +            description: |
> > +              Connection to one of the VOP2 output interfaces. The reg
> > +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> > +              defines from dt-bindings/soc/rockchip,vop2.h.
>
> Unfortunately this feels wrong. The endpoing address rather defines
> hardware port on this device side, not the remote.

Reworded in v5.
