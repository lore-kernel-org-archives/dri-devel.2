Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF63606A334
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jdBp4+P2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE2A910E8DD;
	Wed,  2 Dec 2026 10:04:55 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A81710E452
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:04:49 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so103022915e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796205888; x=1796810688;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zfyAvsdT2GAU0sNcOvonuR0zg2PG65f7SO7vSXhJ7JA=;
 b=jdBp4+P2ta8ApGHxB5y+Yde7oYph6lXLO8ornylSmFHyGCl22b1j4Xf1hj1XiUEE1X
 JWUKn2iHolM6ufU3bY0MPSqKi0gEASjqDIJlBE5kwDQUVN8VhxWc905iFQb9WoEdr4tz
 4uLsodwhmNmRVbTcxW2sBDWLfsaUzRZLqaMt0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205888; x=1796810688;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zfyAvsdT2GAU0sNcOvonuR0zg2PG65f7SO7vSXhJ7JA=;
 b=Xo2RETGaF9O6kHWglGgDTddmzMahJyN67M/aL0CZv9B2okmHs5NzKN0G6yVu/CKDt5
 gxUsQcet5SZmnPEwkNVh6kTxeFiui33+xSQOHjrzH3ahXYAHO0NTuPZSN8X+bhut+lRb
 saq6eC1WbRUa4mPEwb6CK2rHgRYsM6XZPQGdhcQndYmqF57XQPMl4P0c2Rr9rmq5nx69
 H+c0AglDGinaRbjY7A4wtpZddYNP+SZd5JsD+O+1u0JyXagNaZ/psvgBa0gDifh3HjcE
 oqn/OW3sfztXp2xzf+FdS8S9BqZQVZmFD4xPCuS2L5/q7liUf0+sjYmBsPkr6Ho/3/Cr
 L4SQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHA88510dJLyIoVdttP6MQI+h1I9IoeXgHGk7/K0Rp/T4kOHgbFtei5XvMG5IJVyROXjiqicdVioyM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Sr18rq4UMPV660L4A4H/uGywevmGwQs2BuHM/BSYlHByOiq2o
 BX3EPxxedhmtKj9PjDQ14FotcxZl41yTYoa67ui4KbWpOM1brUV06GqdWF010PTNHTA=
X-Gm-Gg: AZFdTZfo3JT1dF5Nos10D3njoXm3cE9WKScY6Hw/Oz2NJfeyf9oqg9wK/E0QdH8i/Q4
 qLNQeho7u8/hBww0yGlphLGKTF98RMIN0xjGL9Dm9Jk4lmY3mwyRrfSzHadJJFYSGbsVHWjWK6I
 kff21ovqpZ2YYa9GXyCRCVnC6mpmeEAA8C4I6qV5m56QSSMDNvQL5Ma8pWK4PkupZPyaPrzdHgt
 URIAPrscEux8vqocOeMl/nhin9CW0SW83Rk2qWvlP7B6lZQl4/5ghsM+4H4qhlu6VxWz5xd47ub
 1YASWVHX8gH+8gnCSpp54fk9nADxpdzSMkDinnzPLUgkd5nf1sYDwLeQueB7+3tk3QTBwBjlDA8
 NiRBJM5o8dNxkxZhyL3eheFX7wJBJrzZnsDnAEHQm4TU51mHAfdTPQRgGfh9IZhdIwqO98I64B8
 sgCgUmxFysuU2OPKkZJPTDkekIQOEzdtkuftOvOPk5gGNKZdE48XBwOE7ebPyTU2GhTXZbh4SCf
 E3EKoFOhaV5WZCbk/Wt8/MOronYL3UrkwNnIisL8lPuSizT+boHXK9F8d6euM04CI37BB8gIAro
 3D1854IMH/s+pAXZuEqiwKQGhwHVsS5JRmjgv2WsqbaAILFsYtjFQ8y8POi564RG5cwaR93zacq
 5fqGk2BP8eqqs+7wQ19XP
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id
 5b1f17b1804b1-4bb8893ab9cmr846828575e9.29.1796205887478; 
 Wed, 02 Dec 2026 02:04:47 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm1337258585e9.6.2026.12.02.02.04.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:04:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Leonhard Hesse <leonhard.hesse@bshg.com>, simon.holesch@bshg.com,
 Valeriy.Yatsenko@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/panel: synaptics-r63353: Sharp LS068B3SX02 fixes
Date: Wed,  2 Dec 2026 11:04:20 +0100
Message-ID: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series aligns the timings and the power off sequence of the
Sharp LS068B3SX02 panel with the ones used on the BSH products.

Tested on i.MX8MN (BSH SMM S2 PRO).


Leonhard Hesse (1):
  drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz

Michael Trimarchi (2):
  drm/panel: synaptics-r63353: Fix the last line of the display
  drm/panel: synaptics-r63353: Fix the power off sequence

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
branch: r63353-timings

-- 
2.43.0

