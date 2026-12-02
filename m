Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F92606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpzkHt1e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D74A10E59C;
	Wed,  2 Dec 2026 13:07:58 +0000 (UTC)
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B6F910E5C8
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:07:51 +0000 (UTC)
Received: by mail-pj2-f4.google.com with SMTP id
 d9443c01a7336-2f0440f49f4so90127095ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 05:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796216870; x=1796821670; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
 b=vpzkHt1eEaHLYTmymLEEUIeasXvdjP/uJYiXrbiSjx+sKSY+osqF2AXWUZmIg80uF0
 Ey6RXo/Mo+pUbrWxhJgWXoYV8V9tGWNvzd6Y13KIwZN+DZS3eM3Tk702JWhVT+40pm+m
 +HRJ9Fyd8Tyygz8xLl+zT1OSpOxXWeetOn32ZSP0hUHPnIYB9nsY+Js61JcMQAJjlIQz
 EyraPCpF0W8vLDykFHL/LVeh1y4JdFRF3zQIshccuHif67FVxTtJ/AlOhYKYbqkbj1qg
 74+C9tic4BPnO5Wm0uHyHFz+XeOBGeH2TLx5YIOfRHa+RLAL+Sw+J+aaHFtDjzDr/tGA
 zoMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796216870; x=1796821670;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
 b=ca8zjGZoj6XFgf2kCigOR+cZSLMsGN90Jmoo3mHGdm9mTwIJotSqYNp1FD0q61Or7u
 AZP1Rm+U/N5TBjeC2z9atIe++GBHuZvbG1Qx0//aKVWCV9IplIKsCWwI/owRhyYLMjdP
 EyliLTFKjTGfC6GqPLmDjvujEEsl3kwqkTQAR6cHQQFT50YAfSHYxzyjMH1XCMWfLFg5
 FgvchAhlZFn/lu2OS3D/HWyHh/1G9sIf4OIcxMbdDwxvHBq9ISY6hmESqg88l9a8Xx6T
 eamHFMXSiGM+hmMWykZkn9vt6tepI11oBH0iRltgnipfuhv+zN/OfaE+YGDiN+4k8BMP
 YbHA==
X-Gm-Message-State: APuU4Z8EF+2ceP2tbqg+bNTXSOWXqwHxbSfmuqIRBtP1Ncs926qvBUJk
 yhjTt49q5hJcRP0obvu7QlBk31HzV/0WMBXDR5+foo9JV5MGbilwyZxY
X-Gm-Gg: AZFdTZcvQNaHGbqlPDmlfdovHlqz3+OBiZI7fk36hLrO+c1pAbMllYJwyZQcSaT2SH/
 E7YEvev/+VKN/SRt0jsEuphJ9+1uLW4Nl0VWXo5kaBQgT/V7Po4doj2Ji+P+zNfALrsi4SbKcN7
 L+Ekdw5VWxNZy/bXvolbUU7LJROk0d4isEI5Jwgrm5XjXwMvhUUNEK51ajgyad6nAL492pTw/L+
 1gLBNtO086wAowTiznzlV+RZAIbyS7xBKfDJ5b97yUZTFso84rpqVQW1i0zMiLOV1xzaIaKZffQ
 oNJZ21YMxvybK4XQgXlIjYVM1u1sjVd+857sYEakaDjMwrHkGxCAgvulmjg2K/pIrobcSw2oaoN
 Q3brmLOSS4gHFU456iOCwCgsU6Z5mBrqZz7pJMoxXriNPi+n2e6K8Iu2ILgBAgBuPAAN2Rq/SWE
 uCtJUuwGGZhvEtwBFOYfT/5cNc/m1sCpF6iojKptXA8kQEN06B7Af0s3nH5/LoO7hZVVasmekAz
 frLEwrrqGyVfV05vbg8nF5gMucLED/u4sf4DQMLcrzkKJTLFTatHXgEb/sk4CdRI204sHXSkt7h
 fRoOYSolPz0rLiIV/90T9qsBl6q1blF8vnx2
X-Received: by 2002:a17:90b:4e8f:b0:3ad:a462:f07f with SMTP id
 98e67ed59e1d1-3b41c959e46mr45557107a91.45.1796216870562; 
 Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5a17a9bd1sm9206671a91.9.2026.12.02.05.07.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:44 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 03/16] dt-bindings: display: spacemit: add K3
 Innosilicon DP/eDP controller
Message-ID: <e4456300-9128-4a34-b951-e3991f598937@gmail.com>
In-Reply-To: <sashiko-outbox-239591@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-3-ce6cf7988202@gmail.com>
 <sashiko-outbox-239591@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 12:38:02 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but DT binding schemas and example nodes place clocks
> and clock-names before interrupts, following the canonical property order
> (compatible, reg, clocks, clock-names, interrupts). Could interrupts be
> moved after clock-names in properties, required, and the example node?

Won't fix: as on patch 1, there is no such canonical order.

Cody
