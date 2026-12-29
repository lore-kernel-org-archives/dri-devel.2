Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE328606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mcBm1+K3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 835DB10EA11;
	Wed, 30 Dec 2026 10:09:06 +0000 (UTC)
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com
 [209.85.222.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A91510F812
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:34:41 +0000 (UTC)
Received: by mail-qk1-f176.google.com with SMTP id
 af79cd13be357-953020da262so952380385a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798562080; cv=none;
 d=google.com; s=arc-20260327;
 b=neNSuUJz4cdnJO40ZfVZf9gaJmcHTkUaavhVQt6t8gsVIs1ApU7ldmOei6jAXiKSml
 eSXvzSoKcmmn76Jy92T9j7NmF1nUC22WGf+V2R77Sy1LsC2azLkQkMPOZmlmS0Fvt4h+
 4ZVuz78Apa6zQEd+RG/9xp/HGY8ZZDJwbjr0Jpnek+9wAy933FHh3DCWFoo4PuEk2VoW
 RKyfqmQX/DdtuVo25Oamk8zyOyEmQQ8cXVC4zGckm0r3Z2Nk6hlpcmGHAe5yEbwjBopH
 thId7q5lHfhvJwD71z4R4meAcA6wQPdVlmjKGnhS7euzEEWY+sIdisDyT9sKK/wJ9mv5
 gbhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
 fh=fS8P1Vl3teRgeQtAzujv2TbLffvaRJLkWV+kE8dZDR8=;
 b=sI9NU7mHRyo3XXGlN5JD9B9C/aIzw3DBGYlhWNzDJT+4UhBsqwmzXqYmY2vhUzhsWh
 uAQ/LKirrxmLSJCpa9gh/omxJxdPJ8aPeoTH0agvjBqkfANxRa8jdIyv0nNMcSM5lbdx
 DnZC2Uky9UwFMVMEadXkhCzvPPq/At2i4as7xojPJ2CGYONj9rtBy1M37PfyNB+PPD/h
 2K97cuVvF0KShZVqyLjZkqQmxZ2TEkLvEypo2ajDGMSbXMMYx/dZhTJSX5jk1YyJeG3p
 tIA8n/EhMIc6xy0MXWanbzzv9fSNRA5wDSrsTx/iO4gtserjxlLSG0CiyQYlyZxRTKD8
 dG3w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gaarai-com.20260707.gappssmtp.com; s=20260707; t=1798562080; x=1799166880;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
 b=mcBm1+K3O3gZa34CMJdDuix01C9psCvlCnKc7iZ3LTbxWdFsI7ngGUWQkCCMGrJKfU
 qqB79NOd+6GiXRKyCPyVpAIEeXV4068D0SoMQ1u6Hx7sgGNmr8fFgorBnhf6Nl7YEKOQ
 I0Ut2GCS9TiOJQ+LKm467rfFAndWlRI9BnQ509rwFLQL+RLqm03qBr10wjvlaqmwdhhI
 aQjaSbWbXKsTIdvaI7RVXuHuNk61CIP6u6SU0gp2t/APbEp7DHBuBIt9QhNF/thqhY4o
 WI8yLz+143LXObXC1SsGmsFxRJgdma918HIuRughfSpw3VP1yx2WQOntnYcnBAHMIg96
 Gcyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562080; x=1799166880;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
 b=BMlvq1L48FKh/E12043KP4p+jFLrXPPxFEsISDONskKL/VJ703fddKGJfwxMXKhs49
 a0IXNyPUO6hS/2M8yewRsX99uMNKxT1V3MDvEgxfp8m75KaNbu9nKn1JciCjK85y17ec
 OHE50RSRVOP2fa7lzhfKM98AaMYTxiUBwRWqA7eWw+XZv+uxEGIMDcx1JQYMxblvTpaK
 WVU5sM6xGI+zHF4lEwINYGugManWRROlUjmntM1vbuZHFXVmpVaz2+kQ09sS9jKOGC/V
 8mJ7v90daQU+FkgzOIhh8Sezy/pzaBhgp4K1U+UKQlc8cJ0SWBH0OY+CIaJ8O36R3YtI
 Db4w==
X-Forwarded-Encrypted: i=1;
 AL+hErEVtmjs4DGP8h4cBblCneGiVDbCb/Ajujili9S8W1dz1aFZEIDhlGTSNv/cszFGeSsiHYWqUP8BcmM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGlB2sDTaix0AsFV51BkVVCOI8kmjtj/JIpdjClushklI87tkc/
 PweN4sJDLXGIWmEdUiU87L7oJirTO0s2JfyDABDHHQKNjBPIz/O2kHyecMuV/8yDxooAJ22Kj6e
 h5vZ1+UEK1ThMsrtSkIaiQnpwMNUO5iXG2+D2dCLL
X-Gm-Gg: AZFdTZc2j6s4z0s0oowIOqARvFowE5dhlljg/m79N/S6BadOqa2qXSCNp0WbGGaq7c9
 dqSeEddyFcYglSsIQxSbVjjl/ZiQt1h6/lse/mBDyGs4LylnCGGK5lPMQJTxq/9DE0Tt5Av3LpW
 P7G/l5n5hMa5ZUTJK3jA+PtTOoPBjPygOJm+6lt94tSTMtgLXlZTftWFPlGJHsfX5SHwuyuYPLi
 cKiqtr9P3ke/zohYhV4pay85s+XX0OWNh5yBU4TvkWLOvDD2Hks0/QqCnntr2dt+hW48XTpPu3d
 RbkuCS/MJtcUVHQL9Be0s2smSTpKse+nyP+tzPP+g6tKB3rQcoMfWH5icyJ1GE9EqvwlROA8U00
 XSkForvZLmhu1Xl+K7bbLVnTd/sisMHjx9bZXBcEep4FdkpgRfBPappxTo4/kOqNy97YO6JHcaJ
 QjGqKKk0y2u75yDr19
X-Received: by 2002:a05:620a:4409:b0:949:70ec:7e98 with SMTP id
 af79cd13be357-9562ad92145mr4149950985a.40.1798562080518; Tue, 29 Dec 2026
 08:34:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com>
 <179846220666.103090.17846600133109144060.b4-reply@b4>
In-Reply-To: <179846220666.103090.17846600133109144060.b4-reply@b4>
From: Chris Jean <gaarai@gaarai.com>
Date: Tue, 29 Dec 2026 10:34:29 -0600
X-Gm-Features: Aa3M54q_XD-8LagyzlVVSebD7voANP2RbTLzttNM-awNrUNgd1P0C_U9MN482s0
Message-ID: <CALNFm-ACK3HwygiO4Q_9nFTZ9tFQbWUUo8ydYdwNDX-MLVuF7A@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Aislpc
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 6:50=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
> This does not belong to commit msg, but changelog.

Thanks, will move it below the --- line in v2.

Chris
