Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536F6606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFsbQfhu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BACE110E568;
	Mon,  7 Dec 2026 13:46:30 +0000 (UTC)
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com
 [209.85.215.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B610810E568
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:46:24 +0000 (UTC)
Received: by mail-pg1-f180.google.com with SMTP id
 41be03b00d2f7-ce16016c6faso100447a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796651184; x=1797255984; darn=lists.freedesktop.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
 b=JFsbQfhuExXAt3OH3Ym9to0x/ANIDOozhhdPnJe5J+hCdtHXSlityviK8LK+6tBJgL
 GdATwt32L6RgEkZ5fTwbax3eSIxMGA8koROGpP9FjO3MRr1oAcvAlnS9Y2TnQPYAKAZ0
 RmfDWJz82vkEmpFhj/S+0sOsfU8YXBbGmjkVK171ekXtteauwyo0S1cFgau15/j8xH9Y
 X8lCp61c0W5Ji3Ma35gJZmWtR9Q2Xd+lpsDrt/vE/1PQ2nHiqsX7tzFmWOFciST21b3C
 2cvq4g8UnV7HlpiK9s3nVx+d+s8nPUYfnRhDC1TgVQxiU3sVjYeEFOyhdY4JozkpP06b
 0E5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796651184; x=1797255984;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
 b=ttpX5bSxupGybGqzEF4G4kXJPu9Ejv+0zMiQF11HHb5szKwdBjhpGFCLxIMI6gksWb
 Y0rpS5u3MYIwJTl5eQoXCTj1NlRkR0e+qERC7cNiWmuUNHMZQWhgPzTGn5E+ry30T2Zg
 LS+xFQtULZ6xe2hbnShAObA4sqS8K3ySahyC0EfxLY3FxPspatavMNbXYMbqNQ6N0oCb
 nCcTJ8E7fYOeQSgKxtfrk71mKp5D1KTw/+GyuO51W9dJcglV7A0JbhiGUQ6++PaIbwDc
 OQanLStBYiQOXFUXniy6j1EdpnVGuXaAUwFozgbMrNxrvZlU2OBx28AkMGZFykSeTHTF
 mnbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErERK/PWmDfOzyGpsD14KdQlcPsXqYhEqyz/b0Olb75S3F7PxgLnvECdwqpxj9HOz6/cGCYYiLutZn4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9y1RbC14YBbGzWPQCnlLC2sugPHFznk7TXlANdpu1YQCQrcALs
 zgmQ2mI3xksqNu911MxuibCrXfAdx5LRSIaqEW0mfQ+vFDPeOjuZ4aoW
X-Gm-Gg: AZFdTZccBDgweQhx0mT3Tp4w2cRfErNgkTkj0dFTIZood6QTeoTTpOAX+e8knMj/tEc
 USyVefV4WCMCF9O5BrrcwjJOs1kwE3hRj/Uhppj2C2nV9SQi4MSuMjSDO85lhxl3NVVK++bAONw
 7ygnqfMmNNXcy7wkbZGpG9moY9wZbcPcAsitUNCBFRIcPlIwBzlo6CmqUnz0CoEkQVlGIyxoury
 dV25Q4UwJS+CnuNVW3aEMsLYKHXQyREZXzyfFg3tPY5S8u6+gXUQl/ItDpp0R/R/59z7mVDNKGc
 p8y28pg55jmf1Qbv83dKQL+4gFmIdBojU3tBWYPoaGSgXuF2Zl1lDP9m4ubrn84v6noUXLbXdMM
 GCrXfkSGr3hU4i8DbZT08FHEmyp8u2L/nIAzWhijj4p5tcrGjyIM7fs0RD+WAPpbR21d3cV8p1N
 mT9dWTq/2W0Fkfy8woBrvnDRrpw2A+3NYgXY1gg487bZIOiBWSpBHGLV9TXHPdMS2JbF0gWfh4Y
 rtXQvH9y/5dSj25AT0sbCm0XjppYRIImKNKTAr2Rc+/OWc6qr9BHddP3XEaPbVkIeY5iCcOCqIG
 n6SnJjkKuapw74+MpOLkFroJ9ZdxMWnZs3KeG/DNoa7XapC+E625
X-Received: by 2002:a05:6a21:9189:b0:3e2:1823:2b46 with SMTP id
 adf61e73a8af0-4155ef152e2mr11642998637.6.1796651184134; 
 Mon, 07 Dec 2026 05:46:24 -0800 (PST)
Received: from localhost.localdomain ([2406:da1e:b54:9800:fc97:524d:6edf:6a7c])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce12355c744sm5242451a12.8.2026.12.07.05.46.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:46:23 -0800 (PST)
Date: Mon, 7 Dec 2026 21:46:10 +0800
From: Jianhua Lu <lujianhua000@gmail.com>
To: me@dawidwrobel.com
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 2/3] dt-bindings: arm: qcom: add the Xiaomi Mi Pad 5
 Pro 5G
Message-ID: <axa4omOh4AzbW2LP@localhost.localdomain>
References: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
 <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>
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

On Sun, Dec 06, 2026 at 09:24:14PM +0100, Dawid Wr??bel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> The Mi Pad 5 Pro 5G (enuma) is the modem-equipped variant of the Mi Pad
> 5 Pro (elish) and shares its board design, so it falls back to the elish
> compatible.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
> index 23d12e07e20f..872c5b49816f 100644
> --- a/Documentation/devicetree/bindings/arm/qcom.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom.yaml
> @@ -1200,6 +1200,11 @@ properties:
>        items:
>          - enum:
>              - xiaomi,elish-boe
>              - xiaomi,elish-csot

I would like you add xiaomi,enuma here instead of creating a new item entry.

>            - const: xiaomi,elish
>            - const: qcom,sm8250
>  
> +      - items:
> +          - const: xiaomi,enuma
> +          - const: xiaomi,elish
> +          - const: qcom,sm8250
> +
>        - items:
>            - enum:
>                - microsoft,surface-duo2
> 
> -- 
> 2.56.1
> 
> 
