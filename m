Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81A8606A684
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 22:36:44 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16FBB10E1CC;
	Wed, 30 Dec 2026 22:36:44 +0000 (UTC)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com
 [74.125.224.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B741310E1CC
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 22:36:42 +0000 (UTC)
Received: by mail-yx1-f48.google.com with SMTP id
 956f58d0204a3-683842e70adso845771d50.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:36:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798670201; cv=none;
 d=google.com; s=arc-20260327;
 b=j5fbZwNcVwMt4CWgg3PMcAlpK92zyEMS+Sta67FQ0qHqceCi6KFm/j6UP50RGaJR/J
 +ib6DL3/NIteJ2VrA33VsrHYV1qhJuipzPK2EhyJd+f6wF0W9NECM7j68Ub4OXLxHh5G
 jTXYjYkoNPKiCa+NMcwSiiQe0OA7RVSyFCGC+tfJByzkYKm4IqNG9QjWZ5eQ6lt2Ophk
 6sBQRDTS4K+UYgX99fZgJIN6DFEXX2kxC0zl/nl/2eU6blsdq2MFwaUINML+RU+6rqBA
 shfxlSl2Zfz5za9hW5lk4qA0EossFSPGf8J6BwWrXiFTAOYAtPhmxUGqXar/kOGF3ePA
 agKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version;
 bh=jE6HV3oozC/+oUPj5N7YIuD7mUUpBPNjgG6HAywxvJc=;
 fh=jaye88s5jtQ8nvqnyL/q81cMS+iJdYCw2SCD7UYb+NU=;
 b=LLxmk/mgd/I9EEZdOv3bQrLMeHS65GxZ9ZvPkMKvMd+8nVQPeowXQ+SuzNKHx2qby1
 tG21RRhA6iZypFI/lOibPz2ssJBuUtoTPj2b/Q9ygPZS8otqXXSJeoKjUgkxoUODQ+eE
 7Nx5NwnWYdbjG8R/B2rhJBYDpUpz7nvY2mkKeVi9S7Pou3UCrexkkUdbcHNCsOHc0gH9
 iFtBOO/wIeoy8r84SBiISui+/nw3kCbrHVzGQZJV7OILTziJC3vsX8PfyJgHq4bu34gG
 N5kaxvADU94hlFGPYF/ekxpK8UfQuELoltJDjsTsxIiIbmMa91C5fZcPUSvseofOMmWy
 j0+Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798670201; x=1799275001;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jE6HV3oozC/+oUPj5N7YIuD7mUUpBPNjgG6HAywxvJc=;
 b=AKqKvpdPKjbF6wN1vMxmkoO5Q1gRELtaJdoogHP8WlhwnK0ngVDAvtN3W32SXqVK7g
 +i26Sd6fdQAIB7yMYLagBeoHyN33DoyPUYW3mykxtWwh0FOyNoG8PnbUFfgUt0mzma8G
 MFyz/h5qw0xDWl4oLLQbvzJsufF3T+5tv5iKruFxA92rmE28SQ3Hx1EeovzXVdU3paIX
 0ahVCetfsx6PLRwqMxsuxHmb9OY8cdL3tqWhCV8PaTZ+m0TbnD66kb4nCAdk7PkpK2Rl
 qd5CEpbUHWZfECPU2+V9a2jlHvSOIkTu0zobVL689afRZor0GnP8JS50bLqReA9ft03Q
 cm7g==
X-Forwarded-Encrypted: i=1;
 AL+hErHDU0yF61OvE1H/1GDrQ2uuiRxPnbWmjxMgXfIyb/eJyBmX7chYKT/mFlu+u51N4kqvYKu93LEiSc8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG0w9Z9I/w8HXThpojWksrG+pLqw3YtF1wNaKrKnQI61Zv6Gdrn
 1ifV6oNkkKWJnERquxZJ016ZVuvGTKHHUKz5t96L/fXUiaH1ie0gV56TIWgCsQ4S0mTerYU0nKl
 RXDvINJq/AQlvwPMZjSZdbaayJyK574o=
X-Gm-Gg: AZFdTZeBc9iwwk+K5SL2e89/OE/wqCepMIsZhlm2ACjwgQlqMkf9QTGWpWFrPsaS+D9
 9i1Jgx7hP91vMikVIv91i6AGoNWOuUy8127A69yYamLTem7VDoNj+STOUYwoXwJNKoBMYrdGpRz
 50BiY/3/W/0GFfse+3RJG6HQGQ5YTAQWg3lbUrt1HOZklCxDrV/E7wikEMeBWLUad8q/WLL1FhN
 mOFvMgiP8uvbH+jCaugKqVkbkLYvMEXzeVonIuA9JgXE3ODn1AEUO0jVd1uJutaoAfIn0sjh+m+
 L249BihzdVP7C1x9nFvE91dUbNQus3/gTaqVXxOLjZZ92qBwhpdGkgc3vF0iMSanLkGeYMpItK/
 640TUJQ6Un9UfIxUaGW+i/KMV5TjLSt6AWZUhIVR8ta2FOs/MT49WCW6KoURn6HaZ2+tl7D00r2
 VyOzmurcAFPaMVFqoFjh8qutn2EnTurnd5rYvo980q2y79zQ==
X-Received: by 2002:a05:690e:4411:b0:67c:1e37:2a8a with SMTP id
 956f58d0204a3-6820eb7e213mr5449200d50.41.1798670201557; Wed, 30 Dec 2026
 14:36:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
 <20261230-bradfitz-vop2-endpoint-interface-id-v5-1-b5e00755bbb9@danga.com>
 <sashiko-outbox-293063@kernel.org>
In-Reply-To: <sashiko-outbox-293063@kernel.org>
From: Brad Fitzpatrick <brad@danga.com>
Date: Wed, 30 Dec 2026 14:36:30 -0800
X-Gm-Features: Aa3M54p648qsSLTyKJhS5lvqScD_kne1JYTNgdeXW_q2md_ExpV0C0g3RWL-23A
Message-ID: <CAKPOmqNea1V0y+ZeKArxK7moRJ9aHb7e9vNzOBn13qyVAbLirg@mail.gmail.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: display: vop2: require the output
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

On Wed, Dec 30, 2026 at 8:25=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: display: vop2: missing upper bound on endpoint reg
> --
>
> commit 26a315a6ca99c8ee4441526c9c70b36a3805a1f9
> Author: Brad Fitzpatrick <brad@danga.com>
>
> dt-bindings: display: vop2: require the output interface id in port endpo=
ints
>
> This patch adds an endpoint subschema under VOP2 video ports requiring a =
reg
> property with a minimum value of 1 to match the ROCKCHIP_VOP2_EP_* output
> interface IDs.
>
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..0ad3a7ba79425 100644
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
> > +              The reg value is the VOP2 output interface id, one of th=
e
> > +              ROCKCHIP_VOP2_EP_* defines from
> > +              dt-bindings/soc/rockchip,vop2.h.
> > +            properties:
> > +              reg:
> > +                minimum: 1
> > +            required:
> > +              - reg
>
> [Severity: Low]
> Should reg also have an upper bound such as maximum: 11?
>
> include/dt-bindings/soc/rockchip,vop2.h only defines interface IDs 1 thro=
ugh
> 11.  Without a maximum (or per-SoC constraints in allOf), an out-of-range
> endpoint reg still passes dtbs_check and hits the default branch in
> rk3568_set_intf_mux(), leaving the interface mux unprogrammed at runtime.

I answered this question already on a previous patchset version.

It'd be nice if the bot remembered context.

(I tried it but it wasn't worth the maintenance cost. Protecting
against zero is the best bang for the maintenance buck.)
