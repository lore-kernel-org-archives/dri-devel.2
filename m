Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1284606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 08:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JxaScGg8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4CF710E4BC;
	Sun, 29 Nov 2026 08:49:30 +0000 (UTC)
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com
 [209.85.222.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3CEE10E4BC
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 08:49:22 +0000 (UTC)
Received: by mail-qk1-f177.google.com with SMTP id
 af79cd13be357-9497a167a6aso1214830285a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 00:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942162; cv=none;
 d=google.com; s=arc-20260327;
 b=GFT/FDZRjhA2zQLL5U6Zl0VoWPGUq5QcrA2feEWK1e5YMp/KfpaMqTBfClLbW+tR21
 gTXcV2sxkJc98d0UWmiPg2p6HUox++6IVXgfWeZrPUJodWgbvoxeauhjo2xiuWvS2CNq
 u88ycEr5oawDpWOkaB3XNTbHvRfzVkiG8KrmsalM7mdqfPct4ksVN2B/YqFgnozuPNXQ
 prh4TvZTFsqX8t/SaZmKPtnv98sSfyW64RqOQwCcs2prb0N22mRaVW6rTUXxydsx1Xz6
 kjRG/ErJMhoi0pxcnMDfNnXzP9Hjs5KzbifjPYQhMVts4r/Hq05sw+zHTG+0CE5xiXEo
 ZQvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
 fh=xY7VMhvvzsQkoYoE8IIPDnR1q4rPoEcRKR+ZW3XfwXA=;
 b=Q/VFfQhujl8GScaKwyQxk+TQ8Gg2tB8/c9uXWRrpZg/uv57gz6I6M+NcuEVnpDxy9p
 Yb9auwGscvRam5gLuh7+lYBgnCW0k9chxXGydGEmIsXVQAFhFBvtX9k9BXRqH3eL3OD0
 nsFOrxgoT5/CIeLcmwjc11KX+cs0E+BBFBSzr9HtcYsBGnsuKw/Q62wLCMMrmdKRDOYH
 H4pMoteWcZCw4Np63YaxWJzWelP8+dm64WsqS1NVbaMLY45HXgiutMkM1qN1vOJ9ZkC1
 naG+yPoEQfa2Jb1/sbMsjjlm9CbhpHp3Y1KEiQfM5uRi05OXjhSxJEcZhd1onkLrmiCE
 NihA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795942162;
 x=1796546962; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
 b=JxaScGg8/0EjP14rDxPyW8cTumOVrxlm9VBlhASR+rYZ3Ok2bvlSQN+TdafE0cfswz
 f9K3vtHIT2SG9aGugHAZ1dJ8T8QcCqyDvWFhXyd9MNVE1qghvFzULxMHOIQeaQhl4WRP
 Hf379nwSId2QODNHIOPOFyBDX92sZAqUwZc1VeoybymWTeIqNnVY7leWar3215XwxcAe
 7jax69NvjJO90Vq3Jq1FvaDe1VpqBtIQwJdjQajsGfqps5BC/aD5oB5tYt7VBZQx13Fs
 jsyTab8hA538RKYTHSi18edh8GQ+fNaktoRXfXEaTvOs3MHIemfwTSDUh97XDlWUUOpx
 XkGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795942162; x=1796546962;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
 b=tpqOGmekCx4yJGuEu7dPYw6xBKPQhmFJATktdo4whgNW0gkWMRXBKmcgeEFBXIQHbP
 LUvX+T8Cb6EPf6D8XluEP3O+ZVakyjPPj6lgKjNZEjJ91XYlzc6re+NZDXWNWYEwgiiw
 mgHHrOcpvGBciu7oRSSAkumy7+bLeA5gUf7Mo2ChY0xUW7H/zcv70QsjrG9z+aQRNwx/
 vmJt6EMlR43CrnDOuc7bK5HeeKgLQXnjTN5XNa68p3yKSVoNwb2Qtlajrau0XdoTVzDX
 +9sZSXHczCOc8az1FckktBZlXEHsJJrVEYtAjvvUtqBiuV4EKluWHpOrEqy2PhZoISHo
 9l4A==
X-Forwarded-Encrypted: i=1;
 AL+hErGojwG3Y9GyGd7p4MO4X4HIXI7vAJ5VMXwF0QbaVGsrdcZGkLhsSZ5OrGaJnVmAE1fticM1V4WaQZI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Wlk/5t0joqEMzY3bnqnw5ReMFEDjVDO7Qtj4XpNehHQxLImHr
 GkYAtABDba7aRfXpCeOnnc4AlHa1Gp/vCF+jg9q1DVJYkRt7WhI/NghoVDzeMRQlIE6LKnz/iXU
 bb3xp2UQ5rVYJKOu1N0bGm3KB67l2t/e/0Is+FZmBaw==
X-Gm-Gg: AZFdTZelSg9L1hId/XiLqSFg9sPXEO4VDOLWHXfLMOlOI4vL6cqZeWtb9XSWbd7qYAP
 ILNw+IwRhUbGc4Y1AJ1GFKCMnXdv07uDhfRbndxY+yhEt4wCNwXupTZbLNaOjpNLAF6wfiNRJIy
 jZ0WNYl9R4yx3FkKg5pTlWxIv85YCL+UDfC4t8IdcGvt8wvJpgBOyOfZ/5+cJqzXzkrD5JNg2tB
 ys7ckjnoyI1UfToQiLeYus57G1JbEdKs5q5SgUtwVPreHjFKTWPTY3RMvPOcJD1xvj1zO+Nf6oD
 YrMzg3epoJXVAioDw3E0HwYcsTEn+wJ75Y3o1tjrRDJvTpia2ezXMIEkL8j6smtoUMQwOLH5+hm
 RlGUTgSafbjdeIdCeOEK9/OsLGYcXOOSdt5k2nViqe+Tzw0/Tzqpeq1rnrvucGxVgdEBCiakxs/
 buCGUPLz0ICwLrga1TIVs=
X-Received: by 2002:a05:620a:29c8:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-949baa09d3cmr5138971285a.35.1795942161665; Sun, 29 Nov 2026
 00:49:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-2-3ab40aa17157@tomeuvizoso.net>
 <20261026-illegal-gifted-rooster-047a1a@quoll>
In-Reply-To: <20261026-illegal-gifted-rooster-047a1a@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 09:49:10 +0100
X-Gm-Features: Aa3M54p7GJ5Ss2cjXAcaMR3h4-G0ruol84bIbd8RXtmKmjpssIV0-_V6Q9_Kr50
Message-ID: <CAPsqS2Q=ykF35p-W0QQQYKqt6VoZYtux2QEZU78Ys7gb-1iEbg@mail.gmail.com>
Subject: Re: [PATCH v3 02/16] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>,
 "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>,
 Andrei Aldea <a-aldea@ti.com>, 
 Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>,
 Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 26, 2026 at 8:49=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:27AM +0200, Tomeu Vizoso wrote:
> > Allow specifying a second sub-mailbox that could be used by the firmwar=
e
> > in addition to the first one, which is taken by remoteproc.
> >
> > This is required by firmware that doesn't use rpmsg for their
> > communication with the Linux kernel.
> >
> > Assisted-by: LLM
>
> Drop
>
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
>
> DCO mismatch.
>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml        | 10 ++=
++++----
> >  1 file changed, 6 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index 278b88b7f906..d6319c8e96f8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -51,10 +51,12 @@ properties:
> >
> >    mboxes:
> >      description: |
> > -      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
> > -      communication with the remote processor. This property should ma=
tch
> > -      with the sub-mailbox node used in the firmware image.
> > -    maxItems: 1
> > +      OMAP Mailbox specifiers denoting the sub-mailboxes allotted to
> > +      communication with the remote processor. The first is the one th=
e
> > +      remoteproc core uses and should match the sub-mailbox node used =
in the
> > +      firmware image. The second is optional.
>
> Instead list the items with description and minItems: 1. Don't repeat
> constraints in free form text.

All feedback taken in v4, thanks.

Tomeu

> > +    minItems: 1
>
> Best regards,
> Krzysztof
>
