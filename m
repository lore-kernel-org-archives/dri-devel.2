Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDF0606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr7Z+X9/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9B1610E634;
	Mon,  7 Dec 2026 19:07:13 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F0AF10E634
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:07:07 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-170135e43c7so115141c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 11:07:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796670427; cv=none;
 d=google.com; s=arc-20260327;
 b=bJFaLAD6aykCS8vBio5p6zzyja3aIr8BAn0TTfHBNcuTTJIjJ+dOaoORd+6XUZrGVF
 IdkcRV2FtohjKb1z0ycFGXs3tZLJbKbZsLGsuBr4sqfsWuHOX1Es3KY9W2ZYL3mqVIMI
 vumopMTkFP7x7xl+qhWPj4ZxODn+u6B6PTLBseePt72mNEIyRuMVogpW73eC/RyAxuom
 7gvkwnj8rqSkVZGLHrfDZ+WqwTgjTq3Snokop8dlLdyB7tksWOGHa/mZY7L6TvroIBQB
 9V8Bi4O7E4PY/vc51qsiBKD5RM93mFSIT3Z69yGOzr2BFJnkRIrfoCYBUI3zS9nlfY61
 gftQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
 fh=RXd+BiXG0VvpCga5pot9T+b+uhJ47SKPJNKSXQRqE1o=;
 b=cCYXzO1EcXgUtL+un6EB0J2nujG+/SsM9k7yP6wXkPs0tYqcHHWSVAy+9OP8nGimo0
 azcfB8jlESuoH1ruGWOkWrEVeUmJBYmALClGS+BjOVmTcRoDz+JJolNnoMJ19lDspJON
 XLcp/UCMWRtMlSBAOP5stM4Kh7V+Gns5OxdP8Fp+pxfwSImcXs5QpXMIf/CR+VAR59Lu
 hTZ+BPkzqIu+ESRRrAEfu9MfsQIrxBVzYxpShezGQ7BOFuByJ37T3nTUM1wX4zjBHoBf
 3JdWc94Bcxdu5wdLOzdMsZ/x91IrvFpjxxkJP6sGRVKCjzDO1fOm85K2e7yCnVYERMfZ
 Mc5Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796670427; x=1797275227; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
 b=Zr7Z+X9/HMrDEO9GKwfIXAoW9EitVHB7RJhYvnfq/1oIhdB2CG84t5PG8bnfwTnMQD
 8dgTPLFaKlH8LAx/imZZC3dwInn03nIhQNn0rMJoBSGOVuxmRGV+7vByQLvM6GYu/fKk
 lQhF8n8LoDwiNQRrU1r77DfvrVjQMzt33/lTa6MvRAsqc6hjEETbUuhMyUfCcJATvg1/
 zkE7yicKx10bPzfKpsAdv5mRoYoXscKWVoN7DI4F307U0zR4Lh/TueVR7Ig5ZaehjbMK
 bZWJ+K5CD6agLIhBMCsJ3Ddr3DIm/A1PQQTXaNdVdD27RMmKR3gmvEtl4rEoX9qOSZJH
 HFUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796670427; x=1797275227;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
 b=zkisFRNtYWCSkRpGNRBFzW3I65aiuTl+1FrcFJz4yoK0atl1J4KOI4V17JzCGnrmQh
 5O817kvJqGDebZpoFPOne5L6KIICkiXwO1/itnCHC+PVbNPSXnpggwXEy/PjAeyS/QeF
 4oKTm7fTRz/+zDlBFSZ1LNm+SG4P9YFwl+QnvAAbDza0G9R9Rn2tuA3klXAC+MJ1ULhm
 6YWWAFa04UwQWNTryBsuy+cFQtbX0GIqxPgTCJWUyLlQ/+h+CilyvIOd+lhwc3ghkYuX
 0+8/h2wADs7UR+nrvS61U5lufH1Fbt/7n6DOQO51oUJKXB9HVbuPeFhOO5GiP09jLZkt
 WJCA==
X-Forwarded-Encrypted: i=1;
 AL+hErHYsGDlctrL6LqD5DTlhQ5f9Rss1I80KwNP0l5yA/GzNIgN0qQkHuPqm2GR7JCc1+KpmafR9tiHUwc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/dkT3rOmF7OKi7nq3AAY4g+xVh9ayEV5d1ccQ+XPDpDS4LdSum
 76ENvO9Z7lQOWzTgc7AAEeR5Xl8OnHe+1b93t4UVFSz7G2Nvyym3NBsg3UmHi63buociaVRmE+p
 g1JEtLDvLyIZkNHksHHjQIkQVHdUnEac=
X-Gm-Gg: AZFdTZezUImlyGQ6+1fOAsms3Ks59hvDh/bqDocM0k94RYbUuDCRxcyLwQJ7VfH4kZW
 X6HBbSExL8aWQZ3Bec4bKwqZBlVR5GT4upswKKhdUZabpFib0w0B7LGXMBz6SBtheseYmQAtdUn
 /PApGuCmkmgVDjPdF4qcKliwo5s8pryNvWaRZsLdp0SABmu4a827GKI8AmsN1p9/Qb/Cu0E1THd
 K7/me9FxvEqFFtP9fKAYXLh6Cb2Zio7Ll5lWBc1Q6ZroH7OpSVfnoc3HN31bDKIUJsDBsg594Tc
 SN97ovibeBtGZ369kmD/xhzWctK2WCPp7q1hFytEH1ZkYVLjo2kDX2ZG6AJQ1sOCulaCzuAYD/a
 cNCuNgM2iN48HCYGO6ullWKF145WjtI1DG/x6FdtdJdffuNWgsHAUcT1Ggdbr6wth4qbn0HUJnB
 43CcVq+EFlE4eiWOJLLjcyB90KC5oQQg==
X-Received: by 2002:a05:7300:c011:20b0:386:c4f1:bbdb with SMTP id
 5a478bee46e88-38752130003mr14328413eec.21.1796670426535; Mon, 07 Dec 2026
 11:07:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125112613.237333-1-clamor95@gmail.com>
 <20261125112613.237333-5-clamor95@gmail.com>
 <20261207153749.GA474919-robh@kernel.org>
In-Reply-To: <20261207153749.GA474919-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:06:55 +0200
X-Gm-Features: Aa3M54oERPlvWfBhXkyd4C2PARFnazsA8y3zt0px9z4tsoYCHR5eM3zHizuzPg8
Message-ID: <CAPVz0n3JoBfP-F47TGpXZZBZ6S+sigCdEiNBiM2ybo3iPtkd2A@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] dt-bindings: display: tegra: Document Tegra114 CSI
To: Rob Herring <robh@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Sowjanya Komatineni <skomatineni@nvidia.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, 
 linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:37=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, Nov 25, 2026 at 01:26:10PM +0200, Svyatoslav Ryhel wrote:
> > Add a separate compatible string for the Tegra114 CSI, as it has a
> > different programming model, uses three additional clocks, and does not
> > contain MIPI calibration logic.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../display/tegra/nvidia,tegra20-csi.yaml     | 37 ++++++++++++++++---
> >  1 file changed, 32 insertions(+), 5 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-csi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegr=
a20-csi.yaml
> > index a1aea9590769f..6296f3ab1d0ce 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > @@ -14,6 +14,7 @@ properties:
> >      enum:
> >        - nvidia,tegra20-csi
> >        - nvidia,tegra30-csi
> > +      - nvidia,tegra114-csi
> >
> >    reg:
> >      maxItems: 1
> > @@ -24,12 +25,12 @@ properties:
> >        - description: module clock
> >        - description: PAD A clock
> >        - description: PAD B clock
> > +      - description: A/B lanes clock
> > +      - description: C/D lanes clock
> > +      - description: E lane clock
> >
> >    clock-names:
> > -    items:
> > -      - const: csi
> > -      - const: csia-pad
> > -      - const: csib-pad
> > +    minItems: 3
> >
> >    avdd-dsi-csi-supply:
> >      description: DSI/CSI power supply. Must supply 1.2 V.
> > @@ -121,9 +122,35 @@ allOf:
> >        properties:
> >          clocks:
> >            minItems: 3
> > +          maxItems: 3
> >
> >          clock-names:
> > -          minItems: 3
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            enum:
> > +              - nvidia,tegra114-csi
> > +    then:
> > +      properties:
> > +        "#nvidia,mipi-calibrate-cells": false
> > +
> > +        clocks:
> > +          minItems: 6
> > +
> > +        clock-names:
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +            - const: cilab
> > +            - const: cilcd
> > +            - const: cile
>
> Keep the names defined in the top-level and just limit the number of
> entries in the if/then schemas.
>

I know about this preference and I have tried every possible combo of
limiting items in the condition section, none worked. It seems like
items list has priority over limiting with min/maxItems in condition
section. Maybe you can suggest how to resolve this?

> Rob
