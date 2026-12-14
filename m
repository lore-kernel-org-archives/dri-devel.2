Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF86606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIf3vvs3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A9C710E086;
	Mon, 14 Dec 2026 07:01:38 +0000 (UTC)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com
 [209.85.208.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEE8810E086
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:01:32 +0000 (UTC)
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1f1so2428276a12.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 23:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797231690; x=1797836490; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
 b=yIf3vvs3Bk/uHzYbHAtz9hZ5F+mBKKIASeCOJuxW8D0gV0P85whQm1X7gSFBUZOmAz
 0WSydd9yIHCTKxn4TZZf5k7I3VG+JSRh95EgjidjBycGE953nHGlPhOcIad2H05iUPPv
 fm2vk6YsS6SYji3HZH4j/UxKLbga7QrTMoJdhKyICwvsC6sYavQHz6nQViLRJT+ET5qG
 cESPBsyOaRyO87jfo9/HgLYvvWzW1kEPtFMa44Oy05Or/F7IxfO/JwyF2GNLlrmUOLht
 +Ui9kOEqmN5XjZBS2Bhvx0Vvt71/BeFQ0bFRTdpdXWyTz1ziRFBni6YCND0ptoYl3Akg
 tuaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797231690; x=1797836490;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
 b=0JM4YoGMHh42MUVu34n1+SNnkR5KE8l9SBcNTK/IjxZXgNNXgjut4nYEdyUDjinFhM
 8rHaUXrMdaD5+kFTXe2yZmPTSl6K1xXkhua1XSpTU2xAyz371wW2ACmy8SJrStg4biA1
 s6xGhRtWD3XtZpXdhFlKDIMEuuX/0NQ9xDcQkKscVNeP5qF+3VU7jufpXuIXkZpYrnVC
 ZfKn8nLL1dE9AEAhIgWHmIcDZ3Z313fVj0kEZODQoRhm8j7WS8h2tBYZASBj86bEBy6y
 5MPbZu8yUN1+F9dZnmhKGt4i0VbycCkwN8XCuRk33gvguXxXlmZkfBtid8ATIcUdfgQE
 OpdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFfX+jQWc1ix0KToF/Fs8Icvl1pODDv/5tuVpoh/zouoIFyNJCN3nsc6/0T7SYs2+td0cigUMNZuxo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF+UUtBFU0OFp1qaWT5xPFbUP0pMai89QCHW377AhhpnJHpMy6P
 I3oYkT+YnFpUlj9LTr6pdloVnlmrGLNo5GZZtaWCRdGH2Lr7fEH+bqVP
X-Gm-Gg: AZFdTZfok2NdHfB44gDXpAmooby2efa6NaJGf/dBtrjHq2YnrzDq4JDGyCl1XP1FHPm
 IglSfht48wiwgbhMGi5y5+WmVVghNX9CE0IeuUUne5osFuTGI61Zr9HpUZKrNqZsWTycmAuD2dp
 tillWEDRAcKMFtXfGXzgLW+bohA3wo7glXXev+t4j7c1MPQBGHXtmelxMbsq6BlXVKCFGeiVUUv
 jBBHmPS18Yc8Lgw2camHMkBF9JIPLULij9gDja8/1+Yy7wBpxaZ6VPN0s3DZtjdWctr92UbJZXu
 mHkOD9OfdLytoSt/oXJALIYj8aJDBueYMqhXnC/wS3rJD4ri6J9rP7PoUxcPMJfKsbCocxnBE2A
 gDj0jgtFD77XZrLp77LwmWyiBdTZeLXW3IoOHQuTLMkMnPMpmXKkSgXv577uEF5nRwZly9MKz5K
 AwWPR2uR6gRNia++A9MqrLjJxASB6SiRz5c86nLUBDmxz+JAXbh6jJfOmj3HOgjdR/tSUrc3dmh
 WbYcKsC6pR8Nq0hGAJX6Hng2kvpzuGVCTVAm3OskrbHOV4XT/IXu5NwaMmAuSl908Wh7pZyRRE8
 ab0cl5VRQgSiSci4hUqAEDz6X1QM+PIrbw1LZlJnWwLsQNyOcK+QoTJRnbl3SUtBpQ==
X-Received: by 2002:a05:6402:cd91:b0:6c4:cc13:7f33 with SMTP id
 4fb4d7f45d1cf-6c4cc13814amr1010402a12.24.1797231690543; 
 Sun, 13 Dec 2026 23:01:30 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d97c4sm7467983f8f.29.2026.12.13.23.01.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 23:01:29 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Michael McAllister <me@michaelmcallister.org>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 phone-devel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: display: panel: novatek,
 nt36672a: Add NT36525 CSOT panel
Date: Mon, 14 Dec 2026 10:01:27 +0300
Message-ID: <20261214070127.1263971-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
References: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
 <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 02:04, Alexey Minnekhanov wrote:
> Isn't it a bit strange to drop "port" from common "required:" section,
> and leave it required only for nt36672a fammily?

It is a little awkward, agreed. The reason is backward compatibility:
the existing binding made "port" required for every panel it describes,
and I didn't want to relax that for the NT36672A-family panels already
here - that would change their schema for no reason.

The NT36525 on the XCover5 has no OF graph: it's only a child node of
the DSI host, whose binding doesn't require an output port, so it can't
carry a "port". Hence the conditional - keep "port" required for the
existing novatek,nt36672a compatibles, don't require it for the new one.

If the maintainers would rather it be uniform, the alternative is to
drop "port" from the common required: list for the whole family and lean
on panel-common / the DSI host binding, at the cost of loosening the
requirement for the existing panels. Happy to go whichever way
Krzysztof / Rob prefer.

Regards,
Adil
