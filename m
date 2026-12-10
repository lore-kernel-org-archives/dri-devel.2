Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB3D606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 05:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DH4o7MF5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D01610EC53;
	Thu, 10 Dec 2026 05:49:04 +0000 (UTC)
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com
 [209.85.210.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03FC210E1B0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 05:48:58 +0000 (UTC)
Received: by mail-ot1-f72.google.com with SMTP id
 46e09a7af769-8642772b78fso994393a34.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 21:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796881737; x=1797486537;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
 b=DH4o7MF5xdDgWzoVsblRIhpiEWMSO3aVhXf7tr2SLelsHzpJT/wf/ZIWtOtJiyp5ca
 ypfOojTykwXmdqJRXPpm9d5yc2rNtYQO74lw+07KWrRNpQacFHEqHTaOaVff1GOgRyss
 FOZvhvUVa7ChvcmSiqAAony/0g0y/0sgr1Lo495Cp+D+EkMEGxlJ1FZuLMLtZSjVKStp
 yWTSJ9sfNaNv9OU3JG1lrzgpG+owCaA+5QamfBk01AS1Hi1qFSDzw8ZfDz6uP2uvwuew
 HeR2Jl/zoew9209LMhHtm6LMpTLP5qrfIrYQoEsyzAkcCLJcx498kJMP5EVCMP9z9SZc
 d1bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796881737; x=1797486537;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
 b=dk7cDVA4BWf8eyOrZVTS0C3tsXtvoX/aI8fdnRosFwjpyuQavg/x2uXojzmvU7FeWA
 pfqrJEVeSEa0FWYa4YQgWOpNTHu5fU3SC4ZWzyNQeM6xhz8gjlf8D7jIZmqxEF9m4O0s
 iRVzVfZl5OMMSa8slMiCE2NbyvtTvZMxKEKySC5wDLo9+EvHu/f8cXER4NU3tPMYJNFx
 VzbYg/N/5PW++SorhfO95KA4LlZI1gATH69nQQS1reIiZ/eacpIfUB+v/Oh/Msbslvtc
 f5TqL66qs3nFDxXMjqQiavyG5J0O1QaUHoXmWvuLiv78NKpMC2n3nh/q5iUUInLSQmTB
 HFIw==
X-Forwarded-Encrypted: i=1;
 AL+hErFn9NdIhVjR0JLSol5poJdun8KojUuFtyGVQJSdVXQjc9/2b7XPAkmIyeuvlj3UCL/xOiqkZMCBRjU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ummtahpokcu9fEYgp+UikVonyv0x96rx+TvqNyRkq6raKAJz3
 Jn24tYQZlfG5DDCIMkyt3QJCInqKjh1oKAYXyImcal9mwDjH3FAuHk40uGlDlUa5M6/doXl0K+G
 tV2fGoL/g7A==
X-Received: from oiya19-n1.prod.google.com
 ([2002:a05:6809:2013:10b0:56d:b7b4:fabf])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3ea:b0:4cb:ae51:5971
 with SMTP id 5614622812f47-57f93edf345mr4734357b6e.32.1796881736786; Wed, 09
 Dec 2026 21:48:56 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:44 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-2-yidilin@google.com>
Subject: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_dp_aux_wait_for_completion() only takes AUX_RX_AUX_RECV_COMPLETE as
the sign that the reply has been received. For an I2C-over-AUX reply
with I2C_NACK, the controller raises AUX_RX_EDID_RECV_COMPLETE but not
AUX_RX_AUX_RECV_COMPLETE, and the 400 us timeout status is not raised
either. The driver then waits until its retry loop runs out and returns
-ETIMEDOUT, so the NACK is reported as a timeout several milliseconds
later, e.g. when an I2C address without a device behind the sink is
accessed through the DP AUX DDC adapter. I2C_DEFER replies raise the
same status as I2C_NACK.

Which receive-complete status is raised depends on the reply code.
AUX_NACK and AUX_DEFER replies only raise AUX_RX_AUX_RECV_COMPLETE.
I2C_NACK and I2C_DEFER replies raise AUX_RX_EDID_RECV_COMPLETE but not
AUX_RX_AUX_RECV_COMPLETE. ACK replies raise both, and also
AUX_RX_MCCS_RECV_COMPLETE. Accept any of the three. In our tests the
MCCS status was always raised together with the EDID one, including for
transactions to the MCCS I2C address, but it is accepted as well in case
a reply only raises it.

Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
Signed-off-by: Yidi Lin <yidilin@google.com>
---
New in v2.

 drivers/gpu/drm/mediatek/mtk_dp.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index f656b85b84212..bb1c323a6ad3c 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -46,6 +46,9 @@
 #define MTK_DP_HDE 2
 #define MTK_DP_PIX_PER_ADDR 2
 #define MTK_DP_AUX_WAIT_REPLY_COUNT 20
+#define MTK_DP_AUX_RECV_DONE (AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
+			      AUX_RX_EDID_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
+			      AUX_RX_MCCS_RECV_COMPLETE_IRQ_AUX_TX_P0)
 #define MTK_DP_TBC_BUF_READ_START_ADDR 0x8
 #define MTK_DP_TRAIN_VOLTAGE_LEVEL_RETRY 5
 #define MTK_DP_TRAIN_DOWNSCALE_RETRY 10
@@ -882,7 +885,13 @@ static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp, bool is_read)
 		}
 
 		aux_irq_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3640);
-		if (aux_irq_status & AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0)
+		/*
+		 * Which receive-complete status is raised depends on the reply code:
+		 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
+		 * I2C_DEFER replies do not raise it, and ACK replies raise all of them.
+		 * Accept any of them.
+		 */
+		if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
 			return 0;
 
 		if (aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0)
-- 
2.56.1.987.g2ec0ab4260-goog

