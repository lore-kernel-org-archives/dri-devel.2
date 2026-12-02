Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F06606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avTdvGiN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0257C1125C4;
	Wed,  2 Dec 2026 21:24:17 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C1711125C3
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:24:11 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso2235855e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 13:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796246650; x=1796851450; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
 b=avTdvGiNCCpKvUhl8D/R118IGwunDt8oAGXb9MmMUanBdiuF2Hco4aHUbBdSLVeubM
 RvTHnF+PUq7F9+D4hxx5Je4gALI/ZDQzP4+a8SixGbM+KzgThkW+b99OgQTCMmHR1vEB
 xHplrtAqh3TyLy9Lg8m3o6tSeZjrnwGI5AzN8H/NKaNh1v/fO4Qlki7nNVAkqcK4ZS0x
 sMbiXvK+kRrjWvdvvQTJJxlxvvWM57Ui6avzV+fcLNtWry1XErmbnVeHit5DEXJElPox
 0Ze4Loy/90xi+kUSrSCmbcMO2pIyueXjOZ9yZGmdQpQxxJv+4V8m+tbEHinPToFGW5+M
 Rc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796246650; x=1796851450;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
 b=G08S0lsFdZbLNEAS62z5h/hd8qu4H1CUB0U052gbLeiHA6wpOr3lbPMmeCzUqDA8W9
 TONRPOs1/LgVhu+oiV2sXOSgc+CP/iwzujvYSEnGHbTYbZQ8kguLWdPiSXqELhuQOI9t
 i8Axq/gASQ0n0GzXwZbtAE98alWTnebzBhrMHj3330ZlZaM1swHAwGIHHQpUhPPFBT4L
 zq3Ohf2aHP+7j8D5/QscMz1KZtSrI+ejJZf3GNzwZXMgHnDz3cTubzY/d8IhPvT+ic79
 Z/uAkO9BTzv/upkSddEwAsU//mo6J5LPy5TMFqk+xqYV22Xcdgp6g4OtsPii+lbeihU/
 RF6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFq/YPOAwbLvt0evNvmkmLkv4ljTJESrJskNwpHCy2LMuRBiZuFaHKdVdjvtvtX40HBjssvGygr6Pc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8hpJnwL6XlvyhSGafVfyBm4jCWI/TtKKuP8XvEa6VHkHyVaMeN
 h9VdkRfiNBa6PHcZuHjGiJFVxfKW2BMhucNFD8OVsUtxR35/SlaISVC+
X-Gm-Gg: AZFdTZcpXTtvt7odFI0eXKAuaKU1LZlYkMr148F2tCPHUVjHNREbmgpCaZnrlbdYxDK
 hskl3jN+8f6EciyQhJypmNRrOyBbJAcZVP0uXQOTUxLAVhsXIxuHUj31eqvZBUClyxj7Wg9piEW
 KrdGwWtGirvF+X1O4b/R9qtonTwPAXj4erpGA/gJC1ZZT0lndDYGF2EdAQf+nlFN8TCSKl+O0xZ
 xo5KgilfEFtxddRn1vUtuiHq/zfUC+Tn9/oWkcr00MuXFMSKbNxGyr4blx3N/RTauLdqomJwuiY
 FYRwXC8LP8ZYE/VUb9FwfGe3M1M1S5OZ22l8LzUTB+p48Le1kZRuELtQueDtIq+w99bynJ8/RmF
 8yxfs0BGS80HhV8/l2JeuqDkDK0u9zkSOEjblW3wpaA7ogqZmvK4igicP41pCy8kzlAPPQ9m36f
 X5GSfgloykfetFFbU0sgIP42CaHiarwHRbwQkIYu8lT49J+PQTVw5oF2uJZnuqkz4ICi1tEDEdu
 wGQCdhoEvuJctvvT8npZ0ol8Iuxd5XF6O5bMspJ9KRZVrEHO70EmlKgfESNamlPSYF8a/9v6L+C
 /Co4ZxuMSYQALAOTnGtmzD5QPMazeFV55gE8U+0HBqextRhiPT8Bf0xvgSCtyGZkTfyUlYzcoDU
 ko3Lp5/piKqqyw2CUPRBtjJQNSZnHmU9jUw/eo3J0VYDZnOFfnwUJaiilY86UdTvkPoTie0Gn0g
 obuX2BlLLrWWe9MA==
X-Received: by 2002:a05:600c:46d4:b0:4a0:20b4:ba93 with SMTP id
 5b1f17b1804b1-4bbe19926c2mr554795e9.16.1796246649761; 
 Wed, 02 Dec 2026 13:24:09 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net
 (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm17200045e9.5.2026.12.02.13.24.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:24:09 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Icenowy Zheng <uwu@icenowy.me>
Cc: Igor Reznichenko <igor@reznichenko.net>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 1/3] dt-bindings: display: panel: ilitek,
 ili9488: make the port optional
Date: Wed,  2 Dec 2026 22:23:55 +0100
Message-ID: <20261202212408.3031755-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
References: <20261109160706.2272332-1-romain.tisserand@gmail.com>
 <20261109160706.2272332-2-romain.tisserand@gmail.com>
 <20261110-comical-adder-from-saturn-8c8fbb@quoll>
 <68b5a51d767248a71c050110d5faf6c50c964d50.camel@icenowy.me>
 <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/11/2026 11:28, Krzysztof Kozlowski wrote:
> Yes, the same for Qualcomm. So I actually wonder who needs the change here.

Sorry for the late answer. The Allwinner sun6i-a31-mipi-dsi host needs
it, and the PocketGo S30 of patch 3 uses that host (A33). Its binding
has only the input port, no output port for a panel endpoint, and the
driver finds the panel from the DSI child node with
of_drm_find_panel(device->dev.of_node), as Icenowy described. Panels on
this host are described that way upstream today, e.g. the PinePhone
one in sun50i-a64-pinephone.dtsi, without a port.

The S30 board devicetree is not posted yet; it will follow with the
panel as a child of the DSI host in the same way. With the port
required, it could not pass dtbs_check, as there is nothing on this
host for the port to point at.

The Rockchip and Qualcomm hosts keep linking their panel through the
graph; panel-common still allows the port for them.

Thanks,
Romain
