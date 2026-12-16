Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD87D606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iid8EVPQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3757C112A0A;
	Wed, 16 Dec 2026 15:13:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0A2F112A0E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 455D36288F;
 Wed, 16 Dec 2026 15:13:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334661F00936;
 Wed, 16 Dec 2026 15:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797434001;
 bh=4S61gMDZGHIzJr5Q4gDjQgjQ/JWaJ9zfTbNr+R5/H44=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=iid8EVPQ4C+4HzdfqXbVaVt4EmW+IdL2g2GAS/YrZA9EqYcvcFcZ0i+TV/6tsIVKT
 2Hz0rJuopA0GS2h6ptISf1izFkeqcaJAyRIK3/skyXKV5D4GXhNYdLvmLPJPYftoPT
 eQ30RvwdlUAVQbpjHAlgaidk4m4MhA7pAI5uAz6lw3FrkwXTTLfyxfnWzKIOEdO14N
 ysvvKep9H3bx1C6dp/R4jPmcUQ0UTvesq3cxlWWZ+ASfHG1O2cAO1zcrwRtzrt41p5
 z7zvcBOvZ+0o7NIBnoHMR2AdpCk1Rc8UmLl0BhPoDg0+ybmR2IJXg/DVoXzWybeqx7
 APofkDSUNQOAw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/6] dt-bindings: display: panel: novatek,nt36536: Add
 CSOT XN251
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Maksym Holovach <nergzd@nergzd723.xyz>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>, Markuss Broks <markuss.broks@gmail.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-iceland-upstream-v1-2-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-2-2476ee171ea2@nergzd723.xyz>
Date: Wed, 16 Dec 2026 16:13:17 +0100
Message-Id: <179743399750.49586.14305500158939507683.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 12:27 +0200, Maksym Holovach wrote:
> Document the CSOT XN251, a 3392x2400 dual-link DSI LCD panel driven by
> a Novatek NT36536, used in the OnePlus Pad 4.
> 
> Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>
> ---
>  Documentation/devicetree/bindings/display/panel/novatek,nt36536.yaml | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
