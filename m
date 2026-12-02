Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC83606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8C0jWmy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 828B710E5DE;
	Wed,  2 Dec 2026 14:42:30 +0000 (UTC)
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com
 [74.125.227.203])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A9DB112254
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 14:42:24 +0000 (UTC)
Received: by mail-pi2-f11.google.com with SMTP id
 41be03b00d2f7-cde795fea95so3655463a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 06:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796222544; x=1796827344; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
 b=d8C0jWmy1e3LU/MQUaN9s3RFcA+AjOsIsk/94CQDBXsdg/w31svvNHRVXG1GWAIYHt
 qO/fA6epgU4swGyD5jbYHIEjb/utfol8xT67mr+XFIXZnN4AMZmTcGPVtthMzJ1iCCNl
 jFIKrNwYlKbrDH1gSyyPKWw9zDm5Q7rFttmNOGUHCo7omWpGUs6lQFLBqND2WZ64zHCV
 acrkjN9koHy9PbZKVmLxNNqrrbFwH3GYLVy9aFqWz1FQW1PfF8EfxF7/RXk4/C5ukzvG
 XHB7wqjA9lVah4N1JowXhauO/70yMGbUI+fklvMijWVhxmEeAE8EEPjXoHQdB89ZMAPQ
 KunA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796222544; x=1796827344;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
 b=Lyl17kBLxgyFzluUDbAAjQe94/RUZxPm7FLFBZbDOmFQf51YryFydqBx4QZqW4tYeB
 vg+ckt+PEeFt3m8o36BAA0x+a9/CIj8izO9Hnf4y+UjizPn0WeYmzNgQtJLKY4zv0hLh
 p1afl1Pepo0Ifua0KT7MGZ41SYoITTkG/dtl7da5jGSoKcnodKHsIg06IMJDKJJCnhu7
 vBf3OKiLGi7rKJUuVaSNReFysDP1HkwGKpnAglkHr1Mkw7juX7o+yso4pXrL48KpdYdZ
 3US73UtFcGCOSePPczm3Io+s+ONVJCx+18zBps66R3bsEKcO9pY76nk7m5CsLdK29cPT
 VoGQ==
X-Gm-Message-State: APuU4Z+wh9lvLZew18CEXzSl/KYMDTQojaxpOgR4y2MlzbLnEDCJsiDr
 mNtmvu/YgrV7sBItgjVIe5/35QD00yi6W3OnrPkz/QWCmJnjmsFRB+4h
X-Gm-Gg: AZFdTZf44E6jziAcO2e0sRA/KX1Gf3mYYuXw2u+6PkcyK4rav0vGuhWxJl3XsreAake
 rLkBmav5irCMrDp6C1kZKqmVtqAs5KfwETvrilJqJapL+/j5pGVUNJyXUg31voxRHryIXQtHJcJ
 RPjbtGlT9RL3km9pZQq6zktZ07l2hHX1jusCquwEOiG/BXb83T9iLegmlGDp3ODRIVPNSobwssi
 aHMcPV2Tsgnl1yzSZ53+p1/MpPeHCHbkLiEXzaZQF9fsJhoWkP8eFX6nTXGF/EPmoHjKnCsm3eY
 XjzpRZFKD2ufQQb0yzbNvQyedANMYv9oUL8k+udjROULOb7qjIwp58gCVzYFOBVVYrOMoerYk8a
 At1UQF5UNdlND59nFW5bYE+24jLObcbZuxgWCzuduZjlaspyQcluDRt7EKPBxBrKjdsBJ1psB9i
 oD3rIgWnmA+ainHClbLv+JYsrN1zmu5UHSwt7NemJMfxhCJ1nBXe/4sTvnFa+APgiay/ummri3L
 ArWxWvWeawq5jzfFfQS/lQ8V1dxpjwYbAuNEY+r5IUYEJGGgHjbjQrmgeQuLVq2kL0c1p4/p/zP
 rXxOSTu5U/Hhz7567/wNJhGNL355JcBpIfSsTWSoDCneTRss2mhj9Wbt
X-Received: by 2002:a05:6a00:288c:b0:874:705d:f64e with SMTP id
 d2e1a72fcca58-8c87c6712dcmr38317569b3a.28.1796222543628; 
 Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87077fe3fsm22699638b3a.4.2026.12.02.06.42.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Date: Wed, 02 Dec 2026 22:42:18 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
Message-ID: <954d28a9-094c-48a0-b97e-fff1777b6600@gmail.com>
In-Reply-To: <sashiko-outbox-239606@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
 <sashiko-outbox-239606@kernel.org>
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

On Sun, 29 Nov 2026 12:48:20 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	regmap_write_bits(rm, DPTX_ANA_TX_CTRL7, DPTX_ANA_BG_EN_RCAL,
> > +			  FIELD_PREP(DPTX_ANA_BG_EN_RCAL, 0));

[...]
> [Severity: Medium]
> Should k3_inno_dp_phy_init() (or k3_inno_dp_phy_calibrate()) re-enable
> DPTX_ANA_BG_EN_RCAL in DPTX_ANA_TX_CTRL7?  k3_inno_dp_phy_exit() clears
> it, and neither k3_inno_dp_phy_init() nor k3_inno_dp_phy_calibrate() sets
> it back, leaving the resistor-calibration reference disabled if the PHY is
> re-initialized after phy_exit().

So double checked the code, the write in k3_inno_dp_phy_exit() is not
needed, will drop it in v5.

Cody
