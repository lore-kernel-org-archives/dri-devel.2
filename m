Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE65606A688
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vg4/gUfJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BFEF10F788;
	Tue, 22 Dec 2026 08:35:27 +0000 (UTC)
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com
 [209.85.167.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFEE110F631
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:41:15 +0000 (UTC)
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5c3a3e8548fso2579155e87.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:41:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860474; cv=none;
 d=google.com; s=arc-20260327;
 b=Lt8ouRiPAFBbO1sJaoxMfD50bcXI8mshSvnM6mtOj8AyAbl9E9wkb5jFJl0Lc3aqA1
 FzhR1M9Wu/jelDSlRPH5bHRvgZu6w/jN5fsArbLL41Mu7nIZZ71HvXL1s993QX6hGBN7
 PILlR97uEnGxxZ/0npnmUssduYMYpHJACh0oQtS0JYRURtJ2u/kBaRHo+Ln9y4pb++G1
 cjhsHXa+nLhvhtZ2OMKrxCqtz1IRpvTq9KwvKobECcK4b9f39JD2VcBheweGo2KxmJln
 5me0l5Kn5BWfhG+ffrC2dREjzt2UomNdKJJrmpmPT7ftpI3UWnJRly3CbY/tLj6PLCcK
 V9KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=6Qtk7zhpRN4Rmvxz0WKKz+AzLxdV1kv1n5gXgvqnpLQ=;
 fh=3cILRXgYKpp3UMGwkcEWeGDJkl/3EJ1ObvDc8+qtF7Y=;
 b=Md4E4UOFESH4fqadpb/2yI2JK8hur+ODVece7OYWn+hrTgSKHcL5LUt+GpMRPc4wkc
 arfqFK5YB6fVjh3naQPYlWnOLv+noi7BYmDoQCJFuoKlT+iu/jKRrPh1gw3LAvl0Z5O/
 ST3cKGMM+F90bQB3OuDTpA9NYxcc/whR3ifgxHPy91UXj6ZyCPfeFfxaGiHB8Ol/1DNh
 3cc6604JG+a8Km78pObli8N33fgTkAfyxx1lwIAmme4+aOXZPeSFYyR5je3dVRpwY66f
 pxmjU8Z1DVK/yeaWII9aXkuIBIvpF1YvZG+rlfwEO7/BDYLYxhVza9t0SvODsm2AxDDh
 KaaA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797860474; x=1798465274; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6Qtk7zhpRN4Rmvxz0WKKz+AzLxdV1kv1n5gXgvqnpLQ=;
 b=vg4/gUfJnd4Z5dPRiS0lJ9wWx7FarJekdRwAIlpQO/VmeOvYOArEiU7P3N96y14AaX
 6tbVYQN3+ttFNt0QM9LpuhETfJQfzJ6pOHTz1EaCHhZt8Sohm2TRMY88eMso/6EyGTfy
 iFvGt90Ta2ichpbPXMZPaOCxFsMa1riTrd8xtGytUukQaIbs+jWqV3X2OD2VzGqa69bJ
 FOnhnvRmMN5qdkmzcAqfRLdq/WQKQrP9pquM1JIV2f25JeJSDSBRDjBPcVmcTly+TWgN
 mA/V/gORp2BSBo1oXyTW+wrCqGWqJxWSaKDRTPX6GPZNpO3o5k6QI9NmZhpYgdi1UVK6
 PEWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860474; x=1798465274;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6Qtk7zhpRN4Rmvxz0WKKz+AzLxdV1kv1n5gXgvqnpLQ=;
 b=k7fDIcG1r5Ma5Gf8u4T0xj7C8wqneZpPJ15+28JEO+TIlIXG7fKOYbhPopaK9kF6p8
 4tid4nKgSZ2bRS/bsCARdIdjr1yxqacriEIhPWs4LZvYed8pzRSnep60cL1KXdDmR57g
 XgtpuHVtmF7v18HrkeXYj1PNWLiZDsWQbFzeM8s4b7nb2eHe7vslW0s00XGCWflCxSVv
 PAMLsmPQjPjTGrks4UffRCg8GUw9vKHyEJA4uUY2CO4XSg9nIQBjyhCvq0MNbhJSglcy
 QMJwd4Iot9TB3rM5IdKNPTwRmYxUoV8O3i4eJPSresOuqJJzZC8dwgCtj7cOkt8/VqTS
 V5nw==
X-Forwarded-Encrypted: i=1;
 AL+hErHrIizKj7cfyANBPi2douJ+ULo//OJ7pJJJNLkHb1vDanbzlm00mCjexKz+rAQJSzySV3PQSXCX9sY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH813kkj9017osa27K6yZJdhZ23X8/GimwQuqGbdRSLv6dceeF/
 c8O+pg9J7kd1x3K4xXau2jG6QL/vS6tm0RcE/Zl8M39Z/7n/2l7O5L/Ecqf/nCFm7IZG6aXe7Dl
 8gZ8agIY3puDObP3616gS+MuoFHFekh8=
X-Gm-Gg: AZFdTZc3hZR20oDpN5BzcL4tS4qzq+BkQUpupIq+55Nvw98dclYE/3vfBB0Q/+ThahR
 bW49b6RPHEfjYrwmYnvnRzh1aulgmS9dFtlOErzA5lHsQAyRYGIxIsOIz3TlqEJAKrS2DU4TJyF
 6nO27u7dqQ7c8M7KtC0fIn1OBsvC3kyEP5r1OuGxL2g9mNBK+3PBYLGTNKYKeAYNjOb1ZMkUCC/
 CBdOjlg/xVkwImZxuuQO8zEZLTLC+9MM9xj7ZyJn9wA/Om7KAB88+7ujud/h2gGsW7T0agmZ37Z
 cLykkVGEgpZbNb2Um5sAgXDIMrEaJw5NBZAFzkJF9+0X2TUjXt55etnvWC+4e0oybPGPgTFXD5G
 7WO60RXUuFsqLtIwQy0HUBMXL72V4cWaRcbj1h5EVTpTuke7OZqdyAiWu
X-Received: by 2002:a05:6512:401f:b0:5c5:75e6:5029 with SMTP id
 2adb3069b0e04-5c580a5392amr1490423e87.48.1797860473107; Mon, 21 Dec 2026
 05:41:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211064810.26387-1-architmore303@gmail.com>
 <179785833791.209239.7171464894740135361.b4-ty@b4>
In-Reply-To: <179785833791.209239.7171464894740135361.b4-ty@b4>
From: archit more <architmore303@gmail.com>
Date: Mon, 21 Dec 2026 19:10:35 +0530
X-Gm-Features: Aa3M54peJ6-Wz12mZGpe0CfB9TzdXpv-z2X4lGkmAbPGC3-Fs3fmuF1ssYTAank
Message-ID: <CAL+btf3+oN6Ggwyvjs4O2QUi6A9ZF55HCa91DWGUn5B4cG-N6Q@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: ti-tdp158: stop using deprecated
 devm_drm_of_get_bridge()
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000dafaf1066325027b"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000dafaf1066325027b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you! :)
Wishing you a Merry Christmas and a Happy New Year!
Best Regards,
*Archit More*



On Mon, Dec 21, 2026 at 6:35=E2=80=AFPM Luca Ceresoli <luca.ceresoli@bootli=
n.com>
wrote:

>
> On Fri, 11 Dec 2026 12:18:09 +0530, Archit More wrote:
> > Switch from devm_drm_of_get_bridge() to of_drm_get_bridge_by_endpoint()
> > as deprecated
> >
> > Since of_drm_get_bridge_by_endpoint() returns a refcounted bridge,
> > store it in bridge.next_bridge instead of next in tdp158 struct,
> > so the bridge reference is automatically put.
> >
> > [...]
>
> Applied, thanks!
>
> [1/1] drm/bridge: ti-tdp158: stop using deprecated devm_drm_of_get_bridge=
()
>       commit: f05233fa66468635cbc88fcd024bedab199f7e96
>
> Best regards,
> --
> Luca Ceresoli, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
>
>
>

--000000000000dafaf1066325027b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thank you! :)<br>Wishing you a Merry Christmas and a =
Happy New Year!</div><div><div dir=3D"ltr" class=3D"gmail_signature" data-s=
martmail=3D"gmail_signature"><div dir=3D"ltr">Best Regards,<div><u>Archit M=
ore</u></div><div><br></div></div></div></div><br></div><br><div class=3D"g=
mail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On =
Mon, Dec 21, 2026 at 6:35=E2=80=AFPM Luca Ceresoli &lt;<a href=3D"mailto:lu=
ca.ceresoli@bootlin.com">luca.ceresoli@bootlin.com</a>&gt; wrote:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex"><br>
On Fri, 11 Dec 2026 12:18:09 +0530, Archit More wrote:<br>
&gt; Switch from devm_drm_of_get_bridge() to of_drm_get_bridge_by_endpoint(=
)<br>
&gt; as deprecated<br>
&gt; <br>
&gt; Since of_drm_get_bridge_by_endpoint() returns a refcounted bridge,<br>
&gt; store it in bridge.next_bridge instead of next in tdp158 struct,<br>
&gt; so the bridge reference is automatically put.<br>
&gt; <br>
&gt; [...]<br>
<br>
Applied, thanks!<br>
<br>
[1/1] drm/bridge: ti-tdp158: stop using deprecated devm_drm_of_get_bridge()=
<br>
=C2=A0 =C2=A0 =C2=A0 commit: f05233fa66468635cbc88fcd024bedab199f7e96<br>
<br>
Best regards,<br>
-- <br>
Luca Ceresoli, Bootlin<br>
Embedded Linux and Kernel engineering<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer" target=3D"_blank">https:=
//bootlin.com</a><br>
<br>
<br>
</blockquote></div>

--000000000000dafaf1066325027b--
