Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222B2606A696
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PLo8xXET
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24ECC10EB6D;
	Wed, 30 Dec 2026 10:09:07 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE84710F6C2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:35:51 +0000 (UTC)
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-5602618c178so76033411cf.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:35:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798562150; cv=none;
 d=google.com; s=arc-20260327;
 b=gWGg2+4Q96P3KhioHQREfhPWOQSbCKQe3Z9SaUY4eixx6l14DKJAMp6GYe6FDxmJ04
 pJPK+LmURosxEOSKp1zaUsCWFWDEApC10N3i87fPstB2ximkOCItuXscko6efa304bxZ
 V5N96rN3tnDDEiB+66oDYhbel2nBAxiRTA4RmWH6j2hiJwREZb8Q2Oc0t5yds0nUEDPK
 YcLYq0AyNoh3XRa/+4FWpmO41A3crYKU4QNLII+8Ycu0WEpFaybrVGxdpo0m1ZOZNlPF
 CgoV2kAFcp24TiRhFVCzxI5Z5tviPiNTNkZ5480Y/YU+/QcnFH5adlupe12TH5tUh23X
 QUig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
 fh=u/CSYhAzoGpUcyl8eW3FkiIJGpqBqhcTZ/WM3UvKbKc=;
 b=njV9bfG9Q2HtgcOqorekvasdDOi/SQ9lvszbhO6NP24N1nIwnsfydy9wJoAJVWlAFn
 buTcKTIZOKoCmL+E256DzWdjmcEO5IPaLGAa68FA1O52dek0DALeduh54dyiOqc/EnFM
 YCkiZvOKXSa0GFp4SyqkJopkf1seu7iCLYC4rnaw5Kea4OU2HQprnauqBMppRDZYmi/Z
 8SOg31IbjnoRGZe0r9tM9ZBO7e2PLOmOWKAZgrSohgN7PTEWY51drQPgLYHT1hf7tV4S
 YITdgVq+y7tdxzl5pYx+F/9frjInHaol6IK4L3xpBkIpS1T1VcZHsWTZdMGQtvPyKw3Q
 VfXw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gaarai-com.20260707.gappssmtp.com; s=20260707; t=1798562150; x=1799166950;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
 b=PLo8xXETmFfX5BllEd2j25wLMsLKDZex7lR+mtVFnG/aVRtoVsJOSF0BU6+ZfV8BUb
 /ZXQsWIEKEm0LX/TlZgsVm4r9MUuLT2TvjUM86TQr9kxYqywGhHLfHrlkR8y8QxE/0ls
 PgBSqn74VvKMoP0T6xmlbI5KKB3tSNQj+5CXPWEe9jYIpkWDMiOQT+jEMhR3RTw46kBZ
 ddYVmaEAE7+FagJ9voshxUrOWV4Ca20H7gYhv/rfGsjCdWgWCCTonGmeW03P4WOUR49m
 DrLE50451XbIOm4NOKvrKtCa9/gvTClZgQXruaxn2Js16t75QklIfoLp3B0KHMiEsVql
 kLcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562150; x=1799166950;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
 b=r0/9+16wEEJFFFXGY4v5ZAedsnJ6JPXOwFol8+nydaierpYo9YdU3jZTVgmXqKKBCZ
 4R+mWcX/tllTpTvFhusFAz57ERRxSU7oFN6M2iAU9c8Xvqqdurd41UyqIsdhgWyly29I
 zdV+Zhc44cjbK/AIa08AAcJcDXsrHw0v5We75KEmeK/HlnJ2ov4nvQyV3CbjgnlZhUkk
 ROaeKnKGeAnBl4+JK4ov0hBUNOIzGZ2cz10SCD13A8WYCQgKeTkDe54BIDA5t03cgD6B
 xy8Hd3+pBbt/w1og6GC6xkw+XCFbvUsZmTRUQ4tCjeHc8fqMmYOK+Vsd2y70yeVeHO7c
 iJ7w==
X-Forwarded-Encrypted: i=1;
 AL+hErHvBQMo6emJPHUvedIwAajpry517UZLn/YhfR7oOlpO3QJYdoUF3Cgrp+C/rfMoyd66hfayGiLy0dc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2qLlzPOnEu6ypT3HZJLF0V5LQWko2imccU94Us2h/HnFZ6Oku
 HsnTCz25ebGlZS0h3wjXzm2Z764KwxfyvZs57p/5Ut1sh8nUcQUXQTUSD8t9fg4EksAvbkM80me
 v0Ffv2Auaz5/RTUggaf4QzOGuREUH1+o1n23luVaJ
X-Gm-Gg: AZFdTZdd3WWRVouT1Bmcr9O8kJVoz5HQPRqcaT4gS4BlPs+GN7HUVH9GeuNDCtUYumX
 HwCU6rpkmUeWO/J/2qqzHvWc49ByRJF5FjZ0VpwOr6s0WbCkQETEVIm+VIQ4WGZeUFdgzO0B8K/
 9ODjcPozvUYRhvr3eNh+9KVul1lQcRm9fQpPgHqLE7Ui4kElHaVK9vFqtrf3nSaMMLnpgsH+NgI
 RKMb/Jgk7QaxiiXgbX6rujoUgVznEUHIKmURkDeuPjBTIaRTBn2Me+BJWWjUgN4GaC4woekhWWB
 7tFvf/6o9zuOtOAsxz9hr6vr6roHeBD+lDLP6Gg/5SkpbvIW0oLYMGtoDRYq2Tvnwsuu7HSrTOI
 DX6p2ac6biioLd20yAZ/BcpD98yRyagFMPecwu4DGhJ8DQNpy9GliaCRJCRaSDZWbCtBNmXd/NQ
 6VRv8hDT4PbYsuvjg=
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id
 af79cd13be357-9562a6c6051mr4258820785a.26.1798562150481; Tue, 29 Dec 2026
 08:35:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com>
 <179846223331.103090.6686467249933278709.b4-reply@b4>
In-Reply-To: <179846223331.103090.6686467249933278709.b4-reply@b4>
From: Chris Jean <gaarai@gaarai.com>
Date: Tue, 29 Dec 2026 10:35:38 -0600
X-Gm-Features: Aa3M54ozT8eCS9tlHspi7wtgYwSb2Qi74vrOwIGucezDFO93nusScGUaZw37qG4
Message-ID: <CALNFm-AD64sjExD-GPwJAdmsQhHULo41SmvgysEWaO3c=rwHOw@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: display: panel: rocktech,jh057n00900:
 Add Aislpc R36Max panel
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
> You should not trust your LLM in such case.

Understood, that line goes below the --- in v2 as well. If you also
see a problem with the binding change itself, please let me know and
I will fix it in v2.

Chris
