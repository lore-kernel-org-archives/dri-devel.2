Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5B6606A322
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4v/G73J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D08310EA39;
	Tue,  1 Dec 2026 14:59:02 +0000 (UTC)
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com
 [209.85.167.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 701AB10F9AA
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:58:55 +0000 (UTC)
Received: by mail-oi1-f177.google.com with SMTP id
 5614622812f47-4c1ff2eabc0so389280b6e.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137134; cv=none;
 d=google.com; s=arc-20260327;
 b=JcimUpbFQP9h7F2rp0yHsTWynpTtdYcwr1Vu0skrsu1fSnnmV+HkarhiPkfh2cLppF
 n1ur7H6FOuym54vOWK1nJeq2WcMUnLg7+4k6mlPIjiGkGV77XGJPSRlxEdFkSDWBtgBE
 W9LJ4ffOrqJvztlErgRzMX2yMYVe5WkOvcduJG4S4rAcPFppalXGNUSEAuSbVlQUH7Qx
 nfqwV9TFSZPCTHvYrt/Obl2+Mb34MMulrXs2zGZTmgZXl2iGLtHHPiEL6+HnEfHZ5mUa
 0GppctORU+gTB72n0J2C6nVLx2LJdqVgWN2FlXY7WG0MLIkSEhK7P95a1DWNRpPj684X
 v8tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
 fh=6BivCaajtiGG61XFSecRmUoDhpI4r7Yq9NxRlsgWN90=;
 b=T2rmdj1s6GALERhbdEcSdOp+gcpkzKizQnTC+//uGUzc6ubGZETmMDGxsTnK4uGk/c
 0ZU4B1re64iehLku/wWeXUdhePrPZ7SMo+3s/6aHi77Y8hJg+Fzlq4QJ//Oi6MC8q7LG
 3/5OHm/HFXZ5JFxhUCS3PvjQ93i3AygfUw52iV3rTCUJ+C6838mrg1r5LSdxHUG3tnaW
 WQwhIhW62sRRHreJYCTxmMaav10M8VLCq2/rX/6N+0OZLOvZFsU76ES1Dz6OYZfxTBhO
 uVirpCmDO6V4p4U/3gGOZTCPLoBqDPsmK1TDf4diRzqF/lEpJn6fzwYeEzUUly823eUJ
 GxsA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137134; x=1796741934; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
 b=U4v/G73J+fX55wA4arH1vhbTWCtlyNUWYO7577CD4UELQn5jA8KMMIwpLkVCMlkdUh
 Kk51wx87+y0z1JF8a4vdyEmcRZI9yvvAuIX9HXyE7N/VfsWt/lZhsLvUreOQSWyNxOM5
 mmh+ivMqml0xXgn0gYOeOytVN/5ODltw0CbrJuvFlDa1sDVyAvp4DMrW8DhXYCcWvYQL
 Gkn9OxDYR1zUrm+IEJqdP3Ng0o/4DtBpRr9GmHXRdPjN64MQTOlxIqYNHjSWW/6vLzKR
 QKQqQga2q1BmxR8jz2Mmh6S6yFG3XFf7ame7IhKP1cXb2t+BxGr42Xgs47+EpVyCh6ye
 6pbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137134; x=1796741934;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
 b=khq18vnxptWKa3MEw8H5ukGXsUKfvadVyUDRqMfN1NRdyxdaSt79N8FscoyL+yCLpc
 HkPeJrgey8Yjm1Lu5grC+eud9ws3pU7kGQTjJmNcpwKWh/5hm6SzItT6fm3Z1fwa7ovm
 x+LhEqwDZ1xJU8JGfrwLqqIQn0zUN2aYtq1oSSuuUcePSEplvprxqJkfJKR+UcB/e40p
 /Q0dmWB+lzPLtNXXh9CX1MuQh0iQ/EJrG56VxVKX+T93MJW36Bacv1L9E2/yTOHeFR8h
 JOzK2GaO2h4wCt3VVteF3idj98a/UB4337nHNSV/Ybe21kwMA8VY+W/0aMmkoBN5kXe9
 b+6w==
X-Forwarded-Encrypted: i=1;
 AL+hErH0DrJ82e2rd9RBRSGXjIGhN5cigrriI/rj6vQRhi2wxpF2uSit2O2xLRtaUBJZSn+FUVGldBpJn/o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+6g9G30/JQdZunn9Jtxqh7gaFXQrcTOHH4KYmojEMHbLyOlvpH
 nd7c9MMqJA3y3uDzRTBrj4SBoTyRjGj4C7utFzXCQIsqU8CWQkKnhs5hb2FhtjK6mmZ0t5ov6cO
 UvaSGW1S8m5Xi8z26IM99eaiqCDFBSa0=
X-Gm-Gg: AZFdTZeg87tSt4FK+/OXti9J5AYDEmVk6O+rfat0Y9y9RqCEbBjyHb0OKavo/d25itc
 bNgqgJ00JY9avg/XxWMO5Xdv0D71vdkFgNIsXtO8Ic3eALBLp401YcTtr4FFeUBCBi1vRJ6IcjM
 KB0yZWIqkTNlmp/4NyEf16+afoMTMPGY7ltVrNFVU6vavHhB5KJOuU2brFKurgTCE0on+wAvFCo
 H9fsmmGaOzMWFut+g4+w8G82TFgQt/icToESnuijetqkhLV7Tj1Ha+DK9UCwknzF8Dc59S2mb4+
 eBIbpMKIBdBvCoWfSwzOQ5Jvv0uG3v7I9hs3b0d/BO2tjudJjOg+bSTz4uRTzikP6t5ZX+z0Jfj
 +SnvIErXtskmbANGCtruxVkG0GHGHVYXj71IHJC+FOunJIYec9mql3n239vtfq7fPKPQ1/3ULFR
 AiUVQ7bytCNrwN+fvpXxvIUEy1JUZcywDh4uJ3qfyYUOHbiARMQlpr04kyQiY=
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id
 5614622812f47-57a0bb52760mr55855061b6e.6.1796137134559; Tue, 01 Dec 2026
 06:58:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <e859ee87f857611a51494e2ff0184e7370b3321e.1796131563.git.barant@fastmail.com>
In-Reply-To: <e859ee87f857611a51494e2ff0184e7370b3321e.1796131563.git.barant@fastmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 09:58:43 -0500
X-Gm-Features: Aa3M54oTGFHhYGnmbdn32p17EolkfhPYZitUrOCJjWXSVq0HRr6u0qsl2ABpLe8
Message-ID: <CADnq5_OGd9LyxfE8UGVVe3_5GsFiwT6yvXFWTKoAsfcm+uLu6Q@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: Document DM IRQ return values
To: Baran Tuna <barant@fastmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel-janitors@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Thanks!

On Tue, Dec 1, 2026 at 8:46=E2=80=AFAM Baran Tuna <barant@fastmail.com> wro=
te:
>
> Add Return sections for amdgpu_dm_irq_init() and
> amdgpu_dm_irq_handler() to address two kernel-doc warnings.
>
> The initializer returns -ENOMEM if either workqueue allocation
> fails and 0 on success. The handler returns 0 both after dispatching
> a valid interrupt and after logging and ignoring an invalid source.
>
> Signed-off-by: Baran Tuna <barant@fastmail.com>
> ---
>  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 5b4ff079cd55..067632ba5f70 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -387,6 +387,8 @@ EXPORT_IF_KUNIT(amdgpu_dm_irq_unregister_interrupt);
>   *
>   * The low context table requires special steps to initialize, since han=
dlers
>   * will be deferred to a workqueue. See &struct irq_list_head.
> + *
> + * Return: 0 on success or -ENOMEM if workqueue allocation fails.
>   */
>  int amdgpu_dm_irq_init(struct amdgpu_device *adev)
>  {
> @@ -719,6 +721,8 @@ EXPORT_IF_KUNIT(amdgpu_dm_irq_ack);
>   *
>   * Calls all registered high irq work immediately, and schedules work fo=
r low
>   * irq. The DM IRQ table is used to find the corresponding handlers.
> + *
> + * Return: 0 after processing a valid interrupt or ignoring an invalid I=
RQ source.
>   */
>  STATIC_IFN_KUNIT int amdgpu_dm_irq_handler(struct amdgpu_device *adev,
>                                  struct amdgpu_irq_src *source,
>
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> --
> 2.53.0
>
