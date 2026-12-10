Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AE2606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 05:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZlA44VS1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0796210E778;
	Thu, 10 Dec 2026 05:48:58 +0000 (UTC)
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com
 [209.85.167.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1865B10E1B0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 05:48:52 +0000 (UTC)
Received: by mail-oi1-f199.google.com with SMTP id
 5614622812f47-55bf11583d9so908526b6e.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 21:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796881731; x=1797486531;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6QhHzLS/HrYYQsmrOBtlk2x5MY9VElIImgCc7HSRywg=;
 b=ZlA44VS1HyWIrV2267AIOsGc4Dvo+0/MTnibaKd+VhNu9KYmIqL8uhhMe5pMgxDUOX
 gIYd8AvmB3YnqjDi4L0tqdDweXYxcZVMUaerwLCxG+2/aPaeHfz65idLOVYtgC6p9DAw
 uujHm9llSn8fWcU8ayv+fPDeoHHno+JamotRysSGx+eS9ef9Qx3qkJCxryBdJ9ps0fLj
 P0Z33IYqcfu0Sa+EiV478vmGge8A3/D4aT0oItD1H0acVsuuEtjwYVwP+SjapCj6NcZ0
 5Lzzx9ZtS7vab+IEsOeOqQMZEj+ubi4loFV84nP9LhCQ85vdmwpbvTPqQT11jbI4yPxz
 zc2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796881731; x=1797486531;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6QhHzLS/HrYYQsmrOBtlk2x5MY9VElIImgCc7HSRywg=;
 b=O2QNNKXavg0KlKfcYuWtilO/mc0FSSdw4LcfapWlWkIj58cDxX87JKr/NjytjxTI9e
 CGtsi1DAwjTgtnAWKJMN60NpUh+Z6WgPr4MVa6Pn6ECkyR3cq4NAAD+UrM3iaOJRrlRh
 J9XORXUWVg9e6xpK+qvqZj1e8CoNo1n9RBDR6Zc6vXS16n6ex688lAvVZOs95GRhQRBm
 KKUqCoZ0trrI6efqN9Nut7vMfxJ5o4bw2vkEyCQAJnxNOP4N/QjSdKr03YzRrMsmmlHy
 sWJkDzeP2FCOcVxkEnWHw2yK24BTrnCwTz49pqsM5SjZHw91JtPdWbBpnPwdqbt4IYtf
 Oosg==
X-Forwarded-Encrypted: i=1;
 AL+hErHSCPPpRAPnc5QMJrOP+bUvvD+gmnPBF7Mky63p/h0JuUzLiF8U8dfM2p/Ms4V7ftsM/E/2HiJ39Zo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z90H6hQSHW/JisB+M8+9djCXY5K/2GNqxWTMAsH1I0bZIbSnh8P
 1CIFvMjA9xLAndepKLWxPAGavmrvZomA5zuuFTH4c0iXHB+UOtAhcBMnUW10QcwSGCIcjgcGdUT
 ggJ/RaWg7Zg==
X-Received: from jabko1.prod.google.com ([2002:a05:6638:8f01:b0:622:9529:ee52])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2387:b0:4d6:9133:cfed
 with SMTP id 5614622812f47-57fab15b082mr1315532b6e.50.1796881730918; Wed, 09
 Dec 2026 21:48:50 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:43 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-1-yidilin@google.com>
Subject: [PATCH v2 0/2] drm/mediatek: dp: Fix AUX reply handling
From: Yidi Lin <yidilin@google.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Fei Shao <fshao@chromium.org>, 
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Yidi Lin <yidilin@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes how mtk_dp waits for AUX replies.

Patch 1 fixes I2C-over-AUX NACK (and I2C_DEFER) replies being reported
as timeouts. The controller raises a different receive-complete status
depending on the reply code, and the driver only waited for one of
them.

Patch 2 is v2 of "drm/mediatek: dp: Wait for the complete AUX reply
before reading it" [1]. v1 waited for receive-complete or the 400 us
timeout status, and treated the timeout as a failure. That broke AUX
reads with a CSOT MNB601LS1-6 eDP panel on MT8189. The panel starts its
reply ~275 us after the request, within the 300 us the DP spec allows,
but a 16-byte reply ends ~440 us after the request. The controller's
timeout counter runs from the end of the request to the end of the
reply (confirmed by MediaTek), so with the default threshold (~425 us)
it expired while the reply was still being received. v2 only treats the
timeout as a failure if no reply has started.

Tested on ChromeOS kernels (v6.6; v6.1 for MT8188) with the series
applied:
- MT8189 eDP: CSOT MNB601LS1-6, CMN 0x1162, BOE 0x0e08, BOE 0x0b34
- MT8196 eDP: AUO 0xfeb9 (defers 16-byte EDID reads)
- MT8188 external DP: 4K monitor with DDC/CI, displayed at 3840x2160@60
- MT8195 eDP and external DP: AUX transfers only (EDID, DPCD, I2C,
  DDC/CI); the display was not enabled in that setup

EDID and DPCD reads returned the same data as before on all of them, and
there were no AUX errors. Before -> after:

| | EDID via the DDC adapter | I2C NACK |
| --- | --- | --- |
| MT8189, BOE 0x0b34 | 256 B: 266 -> 6.5 ms | -ETIMEDOUT (10-20 ms) -> -EREMOTEIO (~0.5 ms) |
| MT8189, CSOT MNB601LS1-6 | 256 B: 275 -> 12 ms | -ETIMEDOUT -> -EREMOTEIO (~0.9 ms) |
| MT8196, AUO 0xfeb9 | 256 B: 547 -> 23 ms | -ETIMEDOUT -> -EREMOTEIO (~0.5 ms) |
| MT8188, external | 256 B: 268 -> 10.8 ms | -ETIMEDOUT (19 ms) -> -EREMOTEIO (0.8 ms) |
| MT8195, eDP | 128 B: 148 -> 3.1 ms | - |
| MT8195, external | 256 B: 276-547 -> 10.5 ms | -EIO -> -EREMOTEIO (0.8 ms) |

[1] https://lore.kernel.org/r/20261112061736.4014993-1-yidilin@google.com

An AI coding assistant helped with the analysis, the test tools and drafting
the commit messages. I reviewed and tested all of it and take
responsibility for the series.

Yidi Lin (2):
  drm/mediatek: dp: Handle I2C-over-AUX NACK replies
  drm/mediatek: dp: Wait for the complete AUX reply before reading it

 drivers/gpu/drm/mediatek/mtk_dp.c | 91 +++++++++++++++++++------------
 1 file changed, 56 insertions(+), 35 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

