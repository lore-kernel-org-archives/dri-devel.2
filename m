Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD24606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 00:49:01 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A487E10EB5E;
	Tue, 29 Dec 2026 00:49:00 +0000 (UTC)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C017410EB5E
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 00:48:59 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b7d6fd7eb6so46782537b3.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:48:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798505338; cv=none;
 d=google.com; s=arc-20260327;
 b=kdWVkuldMT4A2bdb64LIXmTJ2kbXIvlht+Iyfv+vEEV3acZSm32BAMS09ruRbZftMh
 Z1gND8gH/hrO5xrKGyGntrgU8bZPwbV3bjXNQKnSBNOcm0bOOMOIqJZ4pWPSaM5ZFQ13
 wz0H4qOBWuLovytoOmXGxyDcrqaBwu5UimvgwaPwMLZbD2a2ZhzozfWTL9gajT3NcBLV
 l/eUWFHGN2ROg2bZhOxEO8ltcTXeMvfAp7we60vHJBw1xdgzo16CUgdl6DRYhzAKYsPK
 EGWrLwfBEbmdsjf9znCl2amc1UEoaevj7EQpenEESaxqYJmAAxtTcYdEKtZjyj99qLDd
 b0EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version;
 bh=Yx3Jtc56Cng5hrBblqpjyGQUnKYY4ksAQkCpvRhIY34=;
 fh=O51svsEl9ZkT5QGXtEiqBLzkfo6Bi3KgiJENt8yLUmM=;
 b=jahv5dL2Wi8YQgLDS+62q8UgC0k2HIcXAyTWTnElJP/iU5JXhCaSHxQaEh/h/HG2cf
 iFio++Ze6RnXaQ3m329zB6vD1txyON/DAm5+qdT+6wLFSRqdeaqp+nf8sZGGD0KhM2Gf
 5CSseMPZklLFaGpDFhL6NK/aJ/SqX3kebbshaIRNcaS8/9LvLx6hi+7jSoAmtpNxKESf
 Kzf1zrRPDqYYyL7ji16yPTzwcDVzpZ994m9D5MjgB788lUmj/H4ToP7AFZ+MN8Nio1LM
 OtYrA2ycfyxYcuEtNi/SHc2Vej5sXfXgsVq5MvtzKLbiP1EdB4eC/Um3saoGN73MI4R6
 lInA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798505338; x=1799110138;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yx3Jtc56Cng5hrBblqpjyGQUnKYY4ksAQkCpvRhIY34=;
 b=RxiV7U23hQNZ/rnjevCKLt9DEoK0dNvaG/UOhuFENRZtkFdWZ2gieuho+uonsu0v4x
 2v0EeraGnyGHEqM6yMaulukj6BQG5eW1ALi4AMgXuj6J7N2cmxKSu7T1Tcaf5wWJJdQJ
 PSOVI/C/zbCLtttTzjGH8+ZUQdbfiudvZPTARwjqUaOUkQ7zFa2bgkaG7JgN9i8kpMRJ
 QYttL9eZWJ3hiaNjoHJG/LZ/UUEGxrnELHaeHpibSmTkpA93gteaB707QtCaZQ5Xgfcl
 XKBS3dmXmWVCod2l12ppWct8pZK9PvcRDh8nOiQUZZh2c8nG1QL+GV9MWgp4mkPLrhb3
 TWWw==
X-Forwarded-Encrypted: i=1;
 AL+hErESEbIcuD+sesalAcdBg5pNpnZjhwpy4d+iutzEfw77J1oATRVrupIBAk+WD2IkIuL0uuWW/VziUBA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uElRossps2t8OzssCHUYwthfs0siDNXWE4zQzk9XpzkE6a35nJN
 WhbKwVyUrx5APSXTg5+hJmR9bVsyz7um0JBpu3XQuqZgNhD4VVf+sc0HfQYT+9Q2t20t4NHwzES
 HmQRB2Gu2H3QFG/nnRU3NHGjo+gk7mqc=
X-Gm-Gg: AZFdTZeaSCMICbyFhT6eNhnF91eUNFGQSiN3kvWF+UwY7A5IMOy50aNrVaYwKzGCPlW
 9ZcmVOuUAv0DoA3q8jrWlcUpB+jF/YLq9Nm8rNDoZv4YiNEaVFjx72arINA00JdxUegX4+72jWz
 pgspA+DDyf5au8H6qAERGGw3V6v6zrWlXH40B5bPwaBEqYPAoF+H/Fx+lytc0gS0Ty8Os9lMQFS
 FNT+sjUZKX9MFWjCdBKbhKP1/WUYAuU4fTXldqkH8qHzx7PdB6RIkYSNLAXJ1wkqm5rSRjytvgz
 2c7QR7J2TqSF+L5kS/s9vD6tou2KC+/ZSB6q+GcYrsMtLMF61C9r95/KdOdqBJPV0Zqj/eniL43
 Dt1OB4ffqYUPi4jRjfF+SNvtcKPFRgmu6F0cyF/VfkhDM3cX0hrGbrtuX+Z8rafWJiZIT4F9Al1
 /gKCb28kOqA07yAMHyi79/NIzuIoze0yHruCGbp8aN5n2bfg==
X-Received: by 2002:a05:690e:408c:b0:682:2717:8e16 with SMTP id
 956f58d0204a3-6822717939fmr3787966d50.68.1798505337598; Mon, 28 Dec 2026
 16:48:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
 <20261228-bradfitz-vop2-endpoint-interface-id-v3-1-71187a4b0368@danga.com>
 <sashiko-outbox-290931@kernel.org>
In-Reply-To: <sashiko-outbox-290931@kernel.org>
From: Brad Fitzpatrick <brad@danga.com>
Date: Mon, 28 Dec 2026 16:48:46 -0800
X-Gm-Features: Aa3M54roh3W3pHGZujFK1glkJCYJgf4PY-KncoNDlvJxEZvTlFiC5Uygna2JQ5M
Message-ID: <CAKPOmqOFGmuLYM2J1dYAAAw6u2Q8=oe6iu5juvP14Gia-j+KyQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 robh@kernel.org, conor+dt@kernel.org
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 2:34=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] dt-bindings: display: vop2: missing Signed-off-by trailer in
>   commit message
> - [Low] dt-bindings: display: vop2: endpoint reg lacks upper bound and
>   per-SoC IDs
> --
>
> commit 0ae5405589bc50b32e4233160717e794186d4341
> Author: Brad Fitzpatrick <brad@danga.com>
>
> > dt-bindings: display: vop2: require the output interface id in port end=
points
> >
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
> [Severity: High]
> This patch is missing a Signed-off-by trailer as required by
> Documentation/process/submitting-patches.rst.

Ugh, whoops. I had it earlier and lost it during a git fail. :(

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
> > +            properties:
> > +              reg:
> > +                minimum: 1
> > +            required:
> > +              - reg
>
> [Severity: Low]
> Should reg also have an upper bound and per-SoC constraints?

I tried that earlier on (with an enum of acceptable values) but then
looking at git history, it looks too fragile for its value, requiring
maintenance when new values get added, which has happened.
Checking nonzero seems to be the sweet spot value-wise.
