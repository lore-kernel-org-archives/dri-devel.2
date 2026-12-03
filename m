Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4816E60A3806
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RWAExSn/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41B1010EB63;
	Thu,  3 Dec 2026 19:37:00 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D99EF10EB3D
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:36:50 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so1014985e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326609; x=1796931409; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e6q/wZsW15JiMSY5LsHwC7Eyk5wcqer6J61V1gNUJG8=;
 b=RWAExSn/vfPqMBwZn8tW2A8o8Dfd5qcMuVjZC8UiRvWabG+eBqS/OD2d1lMxxwOxvN
 rfFa/cZhCaIgwmZM0bySFcvTAWdbowsrmAEZgp/fWTWb2I1ZoymLAPsfMAB4qelU0a2+
 N4qwiwrwRc/A1C7o0UMsS8Xqc4GdcI5G7AWX4+qEN4LaSwsRSdfwLqzUB2of+iX+uI3m
 DE+jW3yMitOLE13LFP0q6XNZQHneL2nXSpdWvQapHGm4g2ChM5E+KielwBqn5Quaufh2
 CeHFjtqOozaVX4y38P7GUS4rsXKJWTn3KX7IHq5WPsBA4y1njA4NnRiVTTerBzJYpqGZ
 Gqdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326609; x=1796931409;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e6q/wZsW15JiMSY5LsHwC7Eyk5wcqer6J61V1gNUJG8=;
 b=D1uRctmlb1aO4UMoFGvDGJ++xrPxebBSR+RzjorOXVORPz1lcKbh07z7hgxjrBXlvY
 SH9TWoLYrpUUVrjq364qSPLU0u4tEjCuuV4tkvW7wJ3+bbrRwJ/aV0g1YF8TumKUw8ei
 AYiaOL3UqWh5VdFuH5+LyBXuMmxpfWO0uZSaIto6NU58sY4kNEiC2fqeI0dJkzbtpvRN
 v6b9cWkR4e7wbOAPv+FrretpLGtF5pWANYh0wQm9Zb0a5PzJ3gA8lNbiCxj4uSuc/M3x
 WIH167eZxs2nxmSvoHIJ2y5l6kz6e5uZH5kl4STQVtRFw9EabPwKNIdcltovoiG+3PwS
 v0Bw==
X-Forwarded-Encrypted: i=1;
 AL+hErGESvQZQD2p5c1JJ6Ga9QvGtJdW1zrptyKENivlyhEwLSomMs3yV1rPivS6dsuO50CbYwe8rJWYd3w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+q9f90npIci9UTUAgW+UCf0wbKfyIZjI/M1xWKf4izVp5aFjvB
 EbQg4KY4nMTeBhZyxNOBLUSMhSXodq0GKgCjMWg0A54Y4Ue1/nxLNmEZpiC5Xpk2o2Q=
X-Gm-Gg: AZFdTZeSLhmB7THJghvQhXhOpsHNGecelRsal3px8hkt41gUYPOZU8HWAGWWPHpE0tz
 ES639wiiJJIthtPhZruvPxtLp6wX0AEh/u0yrMGrAqwzXOQcmzuUqOdJnJHWag17u1rKxNrOxjB
 mdSR4B+gmv8V+V0FsbzleVJe+pyI/0eLqq4IokRpKZaXLC0Q9GJCJQZ44EczH9cjzZdCQ7E/hsq
 qnivL9zFBsazXiOEBeUvVnMUq0ObLA4GL2O5tAIqTyrtqGOHm19N4NNUdtam6pte7kAVBwgfGcl
 mCo06qkyjfz56JB386RpyTnRqLQ9W3e3+/4ak8ShoGdx6QTYIGPFNgbsABAG39XaUUNQwzyKgYz
 d+w17qgffoY/pSIv+DPY6CLuzcCPT9ICa7ynVgj7er40pqfwHSSl/C45u3+Ae8ukXHGr2tmfBK4
 loimigdJF8ZhwTTcE8l8JXxEfwBPt/1F3/rIOpISyk5/pcgIn3l++51Dwvhomo9l0ocxCptnWfE
 HvPNFP6IjPYcHDgmutdsp+jYwZWP4V7LqyYK+MbdMGBnJRLVdXvptflMnjt2MSWdc2aI/2Y8BgF
 5m1n50RmnDi4dNwwBQP9X6ghkHhQbT51rsm5LWVUrLg9BIZ2lw==
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bb889234a7mr843008435e9.16.1796326609073; 
 Thu, 03 Dec 2026 11:36:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:36:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Jessica Zhang <jesszhan0024@gmail.com>, 
 Leonhard Hesse <leonhard.hesse@bshg.com>, simon.holesch@bshg.com, 
 Valeriy.Yatsenko@bshg.com, linux-amarula@amarulasolutions.com, 
 michael@amarulasolutions.com, David Airlie <airlied@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
Subject: Re: [PATCH 0/3] drm/panel: synaptics-r63353: Sharp LS068B3SX02 fixes
Message-Id: <179632660838.1541542.10856268164617313064.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, 02 Dec 2026 11:04:20 +0100, Dario Binacchi wrote:
> This series aligns the timings and the power off sequence of the
> Sharp LS068B3SX02 panel with the ones used on the BSH products.
> 
> Tested on i.MX8MN (BSH SMM S2 PRO).
> 
> 
> Leonhard Hesse (1):
>   drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] drm/panel: synaptics-r63353: Fix the last line of the display
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e3dd92c806fec753dafada1aea60008460cb05b2
[2/3] drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/bec8a39c855357393953ef754bb430f4e578802a
[3/3] drm/panel: synaptics-r63353: Fix the power off sequence
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/3979ad7d3c20448f7f38c1e78f33dcf7846413a0

-- 
Neil

