Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A020606A696
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXV/rCGn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F303110E33D;
	Sat, 19 Dec 2026 04:30:47 +0000 (UTC)
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com
 [209.85.208.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7CA810E33D
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 04:30:41 +0000 (UTC)
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3bd7eed7e58so7713301fa.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 20:30:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797654640; cv=none;
 d=google.com; s=arc-20260327;
 b=jZOOLbRgjvb8+9+Gigz3fs3r6JWM641/JiMpYl6/eGT+4BnhgiI9bB9RZHgGW0Tsb3
 oS//G1rNSgCJ/mrZmYamfQG5dD2bl4bqYiT7cVFPs7enHmelJbcgA7ODiqIwV8GjaF6j
 cY3CImwzyPbQ2pCe6vxdCiFlu62PSJKVjEL9j/K3+Kf64tDRYtcEEdq+s/KgUnfIAaNY
 EagTZh1E1YN3g0JnisXhdAjrGNgNTIj0QMFzzUx1SXnkwOlwquM8Llm8JjJtjmma8j2v
 vj95ez995Fnn5DB0s7MuW4n/aX/yXB32hGerFeouB1hRHqg7PUOErEGpCXieAPtB4bj/
 EvYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
 fh=xr05et8UppqFLN2KXE0DoGGj0BUtBrPFGsCnkZQQGso=;
 b=I3IQtkuz46UonVO02HNlfbA4l/yXz9ktkFkb4xSBKPB8N2qTAPseQGqz4rkgbGvNOq
 2MdnPzJjNCqV4tVNk3jBWoGs15ILzC7Sr9TLd3aodScHLbuNpuqZ+zJrMTlMHDyvrMnP
 /47+SIb6q0rCtl2CwDahV3bmuTPNpvhF9Il4mi9mI57FZd5lQFUQw0xUgZ6IO8YoMdcz
 OLvfm3D5XjNc3X+vsPjNQTYqrsG9eg1QFgRlkaPH4kWiqsD3/cLgnbz/7H7WOyP/3VG+
 Rm7MCwPQEhm4RYI5l5T2HiY9QrzV1f3/sxa1IHZe0iGslNrS+wrbNllWiCDKVfCbaVd/
 zSjA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797654640; x=1798259440; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
 b=YXV/rCGnjvPc+sIu9ix9ER1m+7YIK5lQ1g01vi1TJoenIZPDF09jzDcN22tGuZ5+4i
 gj1TkuG+Px2qN9OGRd3thx0XOM8+j3GgAaLRGWAlnRFGKaBe6RDFGshS6HPXNb2kbK2i
 h8/g38CKr5SG8bXIrU3aRXZI582ZzmqJ/BKiSFX1nc6wAxUh8perMN9qI6fEsy85B6Oh
 B0RIXWzpuN0OpdaHTv0bG9eHf5iOrHHE1nb+71vfEOAkDlzIM8tCd0mmaEGgiECL/wCs
 EFwsONZycd2DyPNy9DxWOPLwGa77pKTJL7o61TgSOVnI1peIAeRSqJ5Rk5Jik24FH9r3
 pYig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797654640; x=1798259440;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
 b=ghdRRJW5jUznzrfX5eN0y/IgFWfMYcjwa6VFfZSKYdD6V7mncV1s94p1oHiEMc6L6q
 Y4uAwsl8rUN3ElMdJfGVtAfZae3BOca7DU0dx052QzxdzcgWdGygIE3oQNK9J6w1tWK2
 dlx30iyvm9MnRJ88OACKNsotVljSs8Aw5Q6gUPNe5+wGbjKFgCzyxuMcmGEwR+45VkAe
 7WYiM3O8VXpJg7/6FNZJzDMujvXHTSmHjHQxzbmqU/l0Jv3BSLpAM2WCQgKlexgmirfV
 eQpEKx96bYpUtsCw0LzV5gobknDz4W0XtwnpaYl3FegKW545yR+b2puqoDdgsrHXBrwb
 itUw==
X-Forwarded-Encrypted: i=1;
 AL+hErHueVKCXNa19a190ZbQtrOnXTEEMR7PdW/3kH3WaNd0oPTdPZy8lgkujMfFskSaCvqIzChnJ2PefcQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGkLTLQGtr5ndaC7TkKXbJmVz2CtlGuFUc6F2G6YprxVQts+rEP
 SbaJjgvTKy9SomBs4GYaKyLateNLI7bc3333JR5WdpJ1wm7Nihn6a+MS+TpMAgwZPIdRGvwaZDa
 wSGuxdEIJavXRjYUzMl1k0c1rixssI6o=
X-Gm-Gg: AZFdTZfghmUGGRrVdZ2tgmdyKUus26DC55PCw+TLqYvjHJ9ZIx9uLENyZUdN/jDrjuc
 JE2jzYAmPichQ4uLsXs7Zmtk+xq7cXWeggbYOucuuvbH81rW07iNNTs1wXJ08IesaZ3GYR74fVN
 57vw0pe1eqvr3moPea+hn4/YJ7LMcQnw+ZrXgM4wtLc8RJxZtQEwPk1ETV3HsglvAOqS9lbC96B
 X/y3zwUtj2NCy2wqa/7lzTJF8kdMIHr0cV0m4DukbbbKVzYh5x5y7tSvfjtBTYUBAl1HQ+XnbH+
 a8omYJ7w2fqPFBH7AN6RW5dBDluJb/m/IDV73rt+QVjOBpHkdWSF9K77IlqaBPd9389PswIl1l1
 kTB1QCIJs+pFYfqW4hGXFjQLxzyAEQqo61M4C8OflRoEYoirWd6F1iAJSyNtfqFeFBw5EG1FNw/
 j4KM3nWn8V0B0EwvbCeE0=
X-Received: by 2002:a05:651c:3136:b0:3b0:2257:511e with SMTP id
 38308e7fff4ca-3be735cc149mr891191fa.14.1797654639927; Fri, 18 Dec 2026
 20:30:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-2-holofermes@gmail.com>
 <20261030-dynamic-oarfish-of-dignity-feaef6@quoll>
 <CAB3Lz5a67uvP3+1fXd8iUeJWzH8wUoPdauu8zVW4t4KXMbTN8A@mail.gmail.com>
 <xlv1wlqgsx3g.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
In-Reply-To: <xlv1wlqgsx3g.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
From: Fabio Piparo <holofermes@gmail.com>
Date: Fri, 18 Dec 2026 23:30:12 -0500
X-Gm-Features: Aa3M54rkqVijroQgNs6QYTQQf2rD2XbVp2rzF4-nER6MYuwbz9r0ALxg3681L3g
Message-ID: <CAB3Lz5Y3h-xTo6wBQYoDb8xEU2dCjyhKf3Wwcf5bwWZWzktORQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: display: solomon, ssd132x: Add col-offset
 and dclk properties for the SSD1322
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Amit Barzilai <amit.barzilai22@gmail.com>,
 Mario Limonciello <mario.limonciello@amd.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Javier,

Sorry for the late reply.

On Fri, Nov 13, 2026 at 8:02 AM Javier Martinez Canillas
<javierm@redhat.com> wrote:
> Fabio, I suggest to just drop this patch and as a first step just
> set a default_dclk_{div,freq} in the SSD1322 struct deviceinfo.
>
> That way, your driver changes won't be blocked by the DT binding
> schema changes. Later, once your driver changes land, we can figure
> out what to do to make all this configurable from DT.

Sounds good. I'll drop this patch in v2 and keep the clock defaults
in deviceinfo for now. Once the driver changes land, I'll start a
separate thread on adding the refresh rate control.

Thanks,
Fabio/
