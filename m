Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262C4606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9YAAkTe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 976BF10E529;
	Wed,  2 Dec 2026 13:07:27 +0000 (UTC)
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com
 [74.125.227.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBC7B10E529
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:07:21 +0000 (UTC)
Received: by mail-pj2-f11.google.com with SMTP id
 d9443c01a7336-2f138cc0a18so13380455ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 05:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796216841; x=1796821641; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
 b=w9YAAkTeoSzR4GAvbh83uf2aHf+pAF5NoBZ5mi0DSOWNW/zrs3OwM/uPuso3/1vRnc
 OuZ/xnYtvA7Jr9FLU+SegsOW6TilUvcXsfeaMDri7fvqP7d08vWwIqkX1M5YRsuK0ZB5
 Z9eP0hD5EfhlglVXnuDx8vvCC1xBmMIad03b/sTBTDzn2aSuafK7/cGNeoFdcnJjrhNq
 j6MTnbq8AorKhSnd7TxRF1u5B2gkp+knOKolx6hxaMLUzDhqJM+UvznPvdkDF/V8DF4H
 yxUDHmouKfgkIN9o84k99hXLSmKnlZhDOca+AfK/M6b+grPDouuv5nU337VNqYmjJUOm
 7weg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796216841; x=1796821641;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
 b=AydVyRwvJg9SFAYrLr2Ci+XtDT11kCNPiO1RqkMHefQ2VRhJASewHTVPpqkhvp5AN3
 oWPpRe4/CyHEiGHfDaWm+PpP8LknGNrPbtHj8KhkzpdyJI0QMweRhQdn5m/k55tYWavw
 EpfEzQ23zyyS0ejX73nBvMBEkJuFYQ1GFcftzQ34KVQqOA05YwUXt2FcyEYwvgFBPedC
 hhpCyNWU6IE3QzfuBSPqvl6ih2p/hTvKXpIWWYr+y4azNZL0QA54TOmiOoHx4MxFdhc1
 a5lmnA0PZW/eHwb/QIhAlLuGK9ib7SMdAj9DkQy4iQb3Tgokic0gwBk7qNBuO8Y6QPjs
 lpWQ==
X-Gm-Message-State: APuU4Z8TYzZRXRTqJb/jxbgEeWD+iZHMqaULWJ99qATQy1z/IEfrWODw
 WMhar2lJaaQw146NlWox5ZDy/VSEPXGrGSqVgxixeN+eqSF/N/hqO3DW
X-Gm-Gg: AZFdTZf5321Y7CZHCIlENBV6N7G/2EoRt0dpFbT1M1Zcjiw741+rVGvv6BlN4IziEkY
 yZhELFr2CfiJweEzWTyN/9jIK5jNKl1SDxqBwuBaHk+jf4l0y8FJtNjuhTM6FABH/IM2poda5g3
 qNfiVbmphrZdQrybDr28HM6I6/wyefyI7GmzfFBZemajzYcoB5+Kq+HYDLw7bHq5aQK2FhJOpt3
 Qlc6KpnX9U8IwI8u+6NpwpCErjc1Ph+tu9/wb+BOYGVfSSMNz1cTaO/l5eNyZVIPMddVSRmCGXb
 rX0krSUBEwrrb27zVYfJOYpYxSM21VY/pZpbiBNRpfV11wFkMMBHtLt/fhlPfHIOzFcvlMnflkM
 He1l28uk3/9WOknArfPN1vtMCge8xNbKdZODNNg8c1o419TSMgAflcLKm6apgTEnxfWVKNk23YO
 bkVufSgF3x+hw+0yCwByq5TCCoAJx7O4hs3T+EEoAxVmwZRXy2mSr+RKQcGTCRSuDR/NBQOue9g
 8fgfO+9nIDUtWTPtLFasYufVvMfndeK5RXBu5dq6xQY+LoQw96A7wP3S2QDbX0lw1VgjqTNI7cu
 Sq9zu7bwrm4O6TsK42/XMbpRPLpKdlcpcb4w
X-Received: by 2002:a17:903:2984:b0:2ed:e22b:77a2 with SMTP id
 d9443c01a7336-2f03f1ea587mr410109805ad.55.1796216841227; 
 Wed, 02 Dec 2026 05:07:21 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f120769sm203363875ad.57.2026.12.02.05.07.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:07:20 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:16 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 01/16] dt-bindings: display: spacemit: add K3 Saturn
 DPU controller
Message-ID: <6fff3e7d-fa23-46ca-a537-3c696212a731@gmail.com>
In-Reply-To: <sashiko-outbox-239590@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
 <sashiko-outbox-239590@kernel.org>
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

On Sun, 29 Nov 2026 12:36:55 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but clocks and clock-names are normally listed before
> interrupts and interrupt-names in the properties, required, and examples
> sections to match the canonical property order across DT bindings.

Won't fix: there is no such canonical order. Most in-tree DTS nodes and
bindings list interrupts before clocks, and scripts/dtc/dt-check-style
passes on this binding.

Cody
