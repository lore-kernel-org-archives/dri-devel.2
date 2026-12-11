Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7B4606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rhGR1SV8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E7251132F9;
	Fri, 11 Dec 2026 10:16:39 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6A5E1132F9
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:16:33 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso6184025e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796984192; x=1797588992;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
 b=rhGR1SV8hUio/YfuS8pfARHC2nc2Kte7gP74P+DAACu1ebfMI23G32Vk/QeV19Ud19
 5X+jVHWqTzL5TNyyB+MdU3xMtfA74V0xr2DrZy5giq1cYjbM9swkP+kRo8r5guQ5BVBy
 ywZaBnenR0tb51tiG/1wGcHNPYqQIGG6EXFj8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796984192; x=1797588992;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
 b=KTbHcixPRD74Uzk/JLJTVXthyEbxmvAtBpQxA7p+sq+6G+gCh3Vmh4jb+2JQeiRc+q
 ftv3LNQ3Cu95XRcZQV/pG6eJMzPATg5HQwEgOuuIslsMdePl/Y3i2DwRPQpciX5gyG1A
 DwjUh4rRsElXJnB+Arf8Eo7nv0lnRG+l4nwHbIJ8rq+szgUQ83/lTALEkgkCVrmbNRQa
 380QUeK7ksHHJ3lC59n37GDE0AMG/vq8lWLX4ydp323DoM3hVlGWqaEe6EKuGcSB9Dbt
 Yaks3X21c1OZwsV3mkPy/1KCLBc8fb+JhcNu5FG22IvfYHpZEeIC/BIdMegb1lGLJJaQ
 OLPw==
X-Forwarded-Encrypted: i=1;
 AL+hErFHBjk2/sdaR0xCS+nGOBbPgx9fOZqAJnN2+MrNpma21+4TA7vQMVq4EtncGCvMsIoWgXk7oT1+aY8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ILvc4o7/PvUn8lz8DZj4+zdwEhquHFAHt6G2r/Hxuy4EHAH3Y
 Y27zUvshTe85FKlMn0XMT+/QzkK4N6fP0WpB8X+a2yOPYVyxO/2XEJeF0y4QTL4KmAI=
X-Gm-Gg: AZFdTZdOTegr9vOpI+dO1apQkDp2OrJ6aZxOadiyY+Wi+1x9ccp1QAmECLHxNfNrWBE
 hfZEFQNY4VJYZnrjDgUPbw9ElU6ESF6wI4+oR8XRs6m3n75oCsaEFIJehzhSCRku+AcJT9pwHKR
 ZMqoi8fqS+rU4IRiKOb1p8gAp5YFdxR5rWhMgSIdBDGT1vNVtWkiVls37YHdWY+1GzVM9y7aI7b
 EUpxAHtNG4/VIssB8VDPGbIkqYDaBJk8aTZM9crfA2jRsxMq8iqm0rydAWVEDloJdyzeGhyWx43
 W6u2VYCviDVRCIxIOZNtsz78TGaU//1Pt+mtKteXrxlcXYoCLXD3UeZ5l1FltO2uzpW61mzjPKx
 r5zCDhfKco2QH2w4HNZkJQZvYCDeRPodi43imdta6wdjsK3PWPUtFwoEYovbOyJi24QO1Mw1NU9
 rPv6rIHjEGswusy135Rq0A9vR0k+b4RMvPsxiuBe+ppOPwITxJ2y/zEfgO6XNHleI8P3ZHk5MU3
 nbrxsogVi92M2X/TFaaiShXZ2saBFTU8Rcy2bB7vP7voxP5f8kDpoYF+TzpNFc2+Jq/ZiGRrez0
 GDk86TpZOJkDo6IKOpXQeY+caFfKj4QvlaWt7y+XrsL9s9VX1xXtYYK0LAq4iB7ZF1seTl+WlsY
 qO80D41vmBG7CytvEoNGgVJPnyUiOSAuKV/0bpo8pk1KfeQRvCNk=
X-Received: by 2002:a05:600c:3f18:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bc27b7486dmr33876785e9.16.1796984192029; 
 Fri, 11 Dec 2026 02:16:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:16:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Shawn Guo <shawnguo@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 11:16:13 +0100
Message-ID: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The two patches depend on each other, since the panel stays
in reset when only one of them is applied. The board is the only user
of the driver in mainline.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/


Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity-misc

-- 
2.43.0

