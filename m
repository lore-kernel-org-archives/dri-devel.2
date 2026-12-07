Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20FC606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBZjqyOF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2207310F666;
	Mon,  7 Dec 2026 19:28:42 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A986110F655
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:28:35 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-385c497bf94so3034053eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 11:28:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671715; cv=none;
 d=google.com; s=arc-20260327;
 b=EPsAGEgqNBIeBOmvztyk97mH4xRx8hg+Gqoq7sI8wSmoAJMHkBKTorEZhZyO70ks1a
 az5WjFwbeUBqdKlzNwSfXr32j38vWSYJpmdbNzAjjeiARiQqS3WRV+6WcJs0TVl1PYYI
 fOXOl6aNYoupDo8v9DdzuT3OqLW5M8KIksOBM+gwWN6Tm5qw2DZEgpV3ug+TGIwq1V7n
 MO+MGL+uCtdX4HWwpmiaYXCoNBFJplRHWYfoLqtWFyhtYRWhBGnn+UA3jwZfw6SpUr3W
 T+YkSsMq1GEXdYD/dh2lCXiv3bkbjFpoBAoBvEmJJuUSv5/Zbke3kGuCXHj3bxRWeDtM
 xB8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
 fh=d+OKTqAAsoxUOmaTMr4n9NN40F3eG+6Kl60LwZkvVzg=;
 b=L+QT4H2SD6NLEqiPhzJutn7De/Nk4qlJoCC7qSihvn77HbqqQdT74bDa3VJMDbbu0z
 SvbTwPtGa8e5qtbvpwo4A7v9x30x6sDJWVpvZ5ruegn5F4OB+u6cZR5n8Daf7IgwUUuE
 02BdsVfu1k0HX/ZAR/tI3vYoqFTLlg8kaOp3i7PIDo43OdffGRMqudPcp2xoiYkdBYfl
 L+QA8ACJDxAXPtHC7nmi0/wFKkESPM+kHc834KouPbyLzZ46Xke1afR0N/uI+H+qmxMB
 S7wjwX3SAru1LUckNdfnuganvS7NhTa/CQJNTAAeIsl1uww3cAm/3IoAuRbZzPgRmfwb
 U2ag==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796671715; x=1797276515; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
 b=aBZjqyOFPrIXGdd0tl0c4KBHAgq4jC/UQfZ3kpLEva2F/Sa7Gim9gHGIO1NAUb4hR2
 r7i7W62lKeh+srM+0A6wyEgrpz53SbDRmyMegpO8yUdmkAX96M3PxHNbp1+GFOtQi3MX
 Odk7Hz1edDcUEvFGWCJEiUCxFhRk1V7n5ZmaseJsLiWDlMs3FaPb8AB2TeMXfji1rFAz
 17AU03iCCuDguTEbmPYXzjeWvYZtjXfycXJyrHS6ao2qdLiY5L9/GM4cUqXB70+id2ZL
 0AYHaASrmTnhBHyOFryL7EWneLDsu6RJxRuyrDF6ISZavfw2wP4eYi5y1/lL+Jjeuoci
 JBtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671715; x=1797276515;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
 b=pxPTthbNDfBGGvBE/jJxHQdWzBE+8NDyF/SKZHpm+eqnvwA7VVtNBt2ro6hYXPzjyY
 vMKNG4nHe4C5qvYYIbX2PUWxs/naU/bh2IRlrvannoDz0H8PdGL5prDNHWuN8XEwfSXw
 YhDUwem5kARyrEnmdyPPtr9m5bczj1HUqAThQFpIveMi41KGI7UUA2mr76zoFp9swD2r
 bUtuR46gWkwbsqUXvpLTL8SWFIGDDvDrsOALrZ/bsRcHC9Moz9ca9YvV/6iAliy6dYWZ
 l60huIaVKw9SGjUv0retIzcrWxqVkwhyASwj3dXBtSwJeolDTSIVkGHjx/zHNi4T/0Dm
 yNQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF8nL53c9zdtHAGw2XeW1y9Pqz8adngL06pZ1yFDLuINDrf8Z6S1jSUQtG5oBiGRAWbbcqxN+pw5qY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4yZyedQS35e3nv4zXRSKZllTqNcVsyqklgBU4lFV2wJH5ZDxF
 UwwsdQ4s9kfZtk/MYozWv2jf7O+yygvpxYsaG8S0vTx//IRi4TlZ/UQy5YrWlIHPGDGpBVPRqT5
 rKB6osIx+co1HDhKD74dpavVRxYWJXeg=
X-Gm-Gg: AZFdTZchFxcvOjeLoy20ikJQwzKsxZ0LGRLdaT6wOlJbmAOSy4g9kKrW0ntRx0xPihB
 peY0Fu2DHdzv6BtG3vs9BZpbrIv9Gh8FFC7WbdzHv44RbpzOCVyG7DI1M6jVTXVneBLmFfATOTr
 m+vI5MHR8Pz7Y5NpjsC6dFhj2la1ImeL91P5L0HEK39pvRvhzShgte039fRKErFSbsQclSrTiGz
 YHMX0v8aZUK1XgBZMEVBo7eNTSuo3Xw8PLJ33KSQvNxZ25H1xLefkqEztRUie7GYlVn/XmAHD1g
 KPjbSbHRx1X8lFfHMUyVrI6qHUCOiLuUcRopBIvpxSP2Lp2U26yomiyZ99yKqDhUK+wymBAa8Zw
 MWmYkPdwIfW7NY0/XyQkxbkCmVjA0sWiRVZ9u526Qc5IWO445mcn84zSiTliRUYUOR43Y+7E1aI
 sDg0VWuHc0QP8ZmjIxCkech7u9aanqCg==
X-Received: by 2002:a05:693c:41d7:20b0:387:6345:48b0 with SMTP id
 5a478bee46e88-38763454b30mr9211878eec.31.1796671714865; Mon, 07 Dec 2026
 11:28:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-11-clamor95@gmail.com>
 <20261203134100.GA2375065-robh@kernel.org>
In-Reply-To: <20261203134100.GA2375065-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:28:23 +0200
X-Gm-Features: Aa3M54oH3fIYhwj6L7lWfC2fFT1hosy9F1XrpDrAdTnGpSM1RypASyAK6HEwR60
Message-ID: <CAPVz0n0VNW-ovCRB6=iZjDjC7HJLvEqnRiM0Y7cNQV22__vKYA@mail.gmail.com>
Subject: Re: [PATCH v9 10/13] dt-bindings: display: tegra: Document
 nvidia,contiguous-rgb-pins property
To: Rob Herring <robh@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Mikko Perttunen <mperttunen@nvidia.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org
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

=D1=87=D1=82, 3 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:41=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Nov 30, 2026 at 01:41:51PM +0200, Svyatoslav Ryhel wrote:
> > Document nvidia,contiguous-rgb-pins, which describes the type of panel
> > wiring used for RGB.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra=
20-dc.yaml
> > index 69be95afd5627..4d14fae3d606a 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc=
.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc=
.yaml
> > @@ -127,6 +127,18 @@ allOf:
> >                $ref: /schemas/types.yaml#/definitions/phandle
> >                description: phandle of a display panel
> >
> > +            nvidia,contiguous-rgb-pins:
> > +              type: boolean
> > +              description: |
> > +                Type of panel wiring used on the board.
> > +
> > +                Default is MSB, which corresponds to:
> > +                LD[23:0] =3D {R[1:0], G[1:0], B[1:0],
> > +                            R[7:2], G[7:2], B[7:2]}
> > +
> > +                If the property is set, corresponds to LSB:
> > +                LD[23:0] =3D {R[7:0], G[7:0], B[7:0]}
>
> My default position on this kind of property is every display controller
> needs to describe the format of the pins, so we don't need any more
> vendor specific properties and need a common set of properties to
> describe it. Maybe this one is unique enough. Maybe not. We probably
> need either a mapping that could define any component bit on any pin or
> a property with values that encode specific formats (much like pixel
> formats).
>

Hm, this seems to be used in some parallel bridges, but does not have
a particular standard, unless I am missing smth. If you have any ideas
how to describe this configuration, let me know.

> Rob
