Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C675B606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tljsZcGX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DFB410F001;
	Thu, 17 Dec 2026 17:36:04 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEE0C10EB86
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:35:57 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so660872a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797528957; x=1798133757; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
 b=tljsZcGXM5EyzawlqWigyyL6NNGQCC7aWgtnrzG0mbehtPfe685WVwe/GEK92dpDZT
 3NV3TB438n4HpHoRLdz/QCj8SFxXxnGEMsXPjCGZ4H+LfAGz9O6b8PblH1gpE6W37cME
 it9yyZx6Nbs1sXO08TVys/JYG28TlQrG5CLQQVofG9e2c6lFzBvhZdPDFm9GJRhs0VSj
 J2BFkL53t8MudXA6mauON5eUhcl0T3YglZuYGaI+rMm1K9ShZyh/jA3SSCZx4swG44GJ
 iavBw8O97FA8aJ87CTo7fIMdbkqRA/mKI5LP5GnfkjK+VDQC7BTa1l11itFf4z61CHyC
 1CBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797528957; x=1798133757;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
 b=kW46f/fJ9O6VC6FrKH3NnhO6p+aNw6zkCjVpMOA6s4qd/i21Zp6x5OVyCfNvNS+zNc
 jPQTIStm0cXh4fhUMI348vTBrhXTshiylgfBo4RIOzN1A7G96E2h/XzNPysAJ/QvBM40
 3LBf6PXF4dbE34UdFuTAW4Jmc31IUnPYJPafUeQ0HO0FiyuKxfKgXAyB4fOJtutOFqcG
 ASf1ryzKmNRy5LW64daPe1Gg6ouFjZPMVqEihb0nGwkqsC8nB33AqWkqPKB5C1lrRz/p
 9OiZkq7L8DJnNPMhg0c+BKdylK7GD4Ipki+X3zM0FCOdT8pXUINwIo86YFGRQk+pr5EM
 /FRA==
X-Forwarded-Encrypted: i=1;
 AL+hErFOonCOl6DY/jdUgxjVGisp+pueCG6tbP69p5H0pDOKWSlll6sH86Rgt32fCAjgg/GsvSG+LppIgZg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbUi5WMYRnxfRF7IyZMUqW0ngDSgwCzHvREeyQLujAHU+8eu4x
 UPbIkS2AJ78KNX89eNej1g8NU1AlktHp7lyZJE58+zi0P2oyenY3fwrH
X-Gm-Gg: AZFdTZcXqixWSmdYoEV/aoclB+ykj5n8JAJZnRKq+BvC/zlb+u1PA5V4nEirCqZgMgf
 6mv3ayXKyUHCqlwEMwZkkzBrYGJC7YVZbNQ30Si5A897u9hYSo61qoZCw35lr6rA0P3oZ0UnsIl
 QKsZglZ7iNvKBAcNfRTUP50z+DpJkbpOdxKgkrYFMtSfaMbyJE2k5r4hK/svHKOMDzRbVOgbUO4
 pLUg6AqoFfHLYvEMDw6hY/7DKzwRnlGlrdVNS4NV6zPuxtcngdAXIANKK/+Bf2aa0UhAjqG+rL/
 dPjUWi1oC1G6q7D0MhIMjKwDzWG43coUz3QgslUUlRnU9KrnhN4zee7CV8OCaXif+5Yh69Nkmhm
 9Qb12zz9BkOLY3kAHUYFC9MmWQiNkTl8ZlpRv18Cw0ECRE2xaH8NM2kMrdgAi8O8t5f6G6/WsvC
 dvy1KrmG/MtF3f9ITUnDpkXJXaEhMD+B4VJeP6sN0Vjv4l8Rrf3nGltWDuRYIdUmsE4ChSIPsZL
 N8IPL9zmTePxOF1xpLW7+gFJav5syW/ps5kn6Xfij1MaN6q4i6an7NMojlq76VTgoDSgToqpjLn
 Jir3G3e5/rmJYScJQLo+vqqgU3TUpL0D+A9C2Gq8e3uMSxjQcIKUl2ZwA+04xOlSZkDc7XAdNSx
 Eyhznw/dx
X-Received: by 2002:a17:90a:1189:b0:3b9:86c9:3997 with SMTP id
 98e67ed59e1d1-3b986c939f0mr344844a91.19.1797528957340; 
 Thu, 17 Dec 2026 09:35:57 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b93531d3d9sm17071573a91.17.2026.12.17.09.35.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 09:35:56 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management
 changes
Date: Thu, 17 Dec 2026 22:35:36 +0500
Message-ID: <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I hit this on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8. The tablet
has a dual-DSI panel, and a 4K TV at 30 Hz is connected over DP through
a USB-C hub. GNOME is set to use only the external display.

After login, GNOME turned the panel off. About a second later the MDSS
started taking SMMU context faults at an IOVA inside the greeter's DP
framebuffer, in its UBWC metadata. The register dump showed the old DP
pipe still pointing at that buffer. In the same dump the DP CRTC state
already had ctl_0 and LM0/1, while the encoder's last flush had gone
through ctl_1 with an empty mask. The faults did not stop, both screens
stayed black and the compositor hung.

Without the series this happened on both cold boots with the TV
attached that I tried. Warm reboots were clean. My kernel also carried
a local patch that kept the CRTC resources on colour-only updates when
the DSPP need did not change, and the faults happened with it in place.

With both patches applied, and that local patch dropped, the same
sequence was clean 4 times out of 4: cold boot with the TV attached,
login, the picture moves to the TV, no SMMU faults. Replugging the hub
in a running session, which turns the panel off the same way, was also
clean.

I did not test colour changes on their own, such as toggling Night
Light.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # SM8250 (Xiaomi Pad 6), DSI + DP
