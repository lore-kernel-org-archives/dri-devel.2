Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0178606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfF4ti+4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5A6410E619;
	Thu, 17 Dec 2026 19:38:52 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B1F710F02A
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:38:46 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c5258ab8cf2so210106566b.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797536325; x=1798141125; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
 b=MfF4ti+4qiAXIUc1fLxw3jWN76EBKgk9zo/1pei1nbQ4aaVS9WYUdoYR2BT7lJkrqZ
 mT9UWBzubFfMdpHfbRwoIvqEweAJ60Zzm5rV5ZEDP16Wk0KDvpnFLWSco+50pJBUOuOl
 rFjwj/Xl8ybVL0TPr/vRSvgANH/aOoVRti8QYJi4rOts/BB4AgAiseJ8brmqYTjX5YKz
 q0CqChYISqpmj4xQCDTtgscAQ/0V4343k0JGkdrU7dDjcjvJTvpwhmg246Hld4zflkHc
 eozgqMlPhxvsPDG0fzodqtCo7/wVlYyLppiDYyMjM0XcS7dbp2Vb30gwCpNvTRm7/0Oe
 jvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797536325; x=1798141125;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
 b=LLs9B4cDcHvu1cXFC5M61vqUK6l3U6UdFsZeibZDNIG3pJNHbyQsBANenECnFnsSqC
 FFS3WpbHWNynNATORiyuKrscrDJb+GRDKy+c/72KiY4Yhm9mrHUp8TjiBtyVL0ADTywH
 yRY0M3ibdiMOFOp8t20561EKVYezn4w8k/O2s2QhqhRrXEObpTkkC9GCklVEbuhMELJC
 uU0I/7WkesPiNXBrID4ruskcPVJnVV2s448O066KNopYc2l2pqCIeHe6m9wieMAnWDqL
 JCkrIUg3gq1gZtqAywstwGIHXCBDIdKBAcqM7O1CCKzHVeh1suMncwOncGSBgYQ1ETxo
 dpsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3tHE7cozTmXz8448H2y+K7oXOfqfx+WfcVm2+sVEO2/4cOZNV5AVsPmsp2zrefztr5CqB5TSlvT4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF6074GzYWRNST6Q7dW8s0pdn5R+njpwoh14w28Ce9ix9SYCJqx
 8ztjM+swqaNqGno2iV3JBND1bwFC5vPIR7DOJBGHdh5QodECK2O1WeIw
X-Gm-Gg: AZFdTZdBJZqJQyF73zMxaqSS3Tc5trvfjfw+GcM4THYHs4w8ffb9nOiIN6fe8E6LmGM
 BsLzBLysy/ruvLnBKPL+hZpmGz0Gi8ls3kmI2pJpuOiYkz4JgTaeRQNnypB1QV31BdxMjXCzOpg
 yNM4/U6TOlaxLNLijgouksA7bOzw8WGGeRjhowADqiZxezSvKoRClA4aYs89oRHdBK6Vbe7yT1/
 +/Df8IeMROzhWJXpaKRw4v0tR92cUjK5PZJV7D5ExldAEYetTfqA/U39xo3GXsX7wzzwcYEshJr
 n2YcqFU5/3++vYkYPhe8d6BAKjMZt71Sg39XDs/E3ckxAiwXAuCILj1mHTj4nreBBSnPZMJBHs6
 4T8AueH3AOnFaAqnDzIerDSDQCPHRQ0AYu86DtHaIyDuMKvNwTqMnd/4F5bkq18ElDvy6xa0e75
 D1nzuT+Q87hsZnRHut4/9Mno+iVUWOEDlBQwnmWl6gHhnPW5fO4DECARa13DgXSO/bDvZzuLnxK
 SQkPlUzaIEenXt0FJbsMyHlZZNR6S11JeSGS5k44u41rOVwlO2d8Py0O5hIdJWIoOtFcVeYUuh2
 EHEjd+tPX9cvm3kZ3awr9NZ3mQekkOc55wN7y61WCfNxx62KCr3GX0Befr6innrnNQGCJO8HbcG
 xKIa6rxznaWljRGziNuRnFAzRYMWb9e4=
X-Received: by 2002:a17:906:478e:b0:c55:8652:d12c with SMTP id
 a640c23a62f3a-c56a37b9358mr194249366b.9.1797536324573; 
 Thu, 17 Dec 2026 11:38:44 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670cae2f2sm205512066b.9.2026.12.17.11.38.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 11:38:44 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Ilya Bakoulin <Ilya.Bakoulin@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Alex Hung <alex.hung@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v2 1/2] drm/amd/display: Apply requested TxFFE level right
 away in FRL training
Date: Thu, 17 Dec 2026 20:38:41 +0100
Message-ID: <20261217193842.1626986-2-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
References: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the sink requests the next TxFFE level (LTP request 0xE) in LTS:3,
hdmi_frl_perform_link_training() increments current_FFE, but the next
poll programs a non-zero level only if FLT_update is set again by then.
The driver has just cleared FLT_update, so the PHY mostly stays at
level 0 while the sink keeps asking and current_FFE keeps advancing.

A Samsung QE65Q80T (2020) needs one TxFFE step at 10 Gbps x 4, so its
link mostly ends up at 6 Gbps x 3.

Program the requested level as soon as the request is read, as
hdmi_frl_poll_status_flag() already does, and drop the deferred
programming.

Fixes: cbb8e2044b9e ("drm/amd/display: Add DC link support for FRL")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Andrzej Piątyszek <andrzej.piatyszek@gmail.com>
---
 .../display/dc/link/protocols/link_hdmi_frl.c | 30 +++++++------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
index 235588174..e9f002f51 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
@@ -640,26 +640,6 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 				prev_flt_update = scdc_update.fields.FLT_UPDATE;
 			}
 
-			/*Set TxFFE = TxFFE0*/
-			/*Program FFE_Levels - scdc_config has this field at 0 */
-			if (override_FFE) {
-				if (current_FFE == 0)
-					dio_link_enc->funcs->prog_eq_setting(dio_link_enc, current_FFE,
-							test_req.fields.TXFFE_DEEMPHASIS,
-							test_req.fields.TXFFE_PRESHOOT,
-							test_req.fields.TXFFE_NOFFE,
-							link_settings);
-				else {
-					if (scdc_update.fields.FLT_UPDATE)
-						dio_link_enc->funcs->prog_eq_setting(dio_link_enc, current_FFE,
-								test_req.fields.TXFFE_DEEMPHASIS,
-								test_req.fields.TXFFE_PRESHOOT,
-								test_req.fields.TXFFE_NOFFE,
-								link_settings);
-				}
-				FRL_INFO("FRL LINK TRAINING:  TxFFE = %d.\n", current_FFE);
-				override_FFE = false;
-			}
 			if (scdc_update.fields.FLT_UPDATE) {
 				offset = HDMI_SCDC_LTP_REQ;
 				link_query_ddc_data(ddc_service, slave_address,
@@ -749,6 +729,16 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 					ln1_pattern = pre_ln1_pattern;
 					ln2_pattern = pre_ln2_pattern;
 					ln3_pattern = pre_ln3_pattern;
+
+					/* Program the requested level now */
+					dio_link_enc->funcs->prog_eq_setting(
+						dio_link_enc, current_FFE,
+						test_req.fields.TXFFE_DEEMPHASIS,
+						test_req.fields.TXFFE_PRESHOOT,
+						test_req.fields.TXFFE_NOFFE,
+						link_settings);
+					FRL_INFO("FRL LINK TRAINING:  TxFFE = %d.\n", current_FFE);
+					override_FFE = false;
 				}
 
 				FRL_INFO("FRL LINK TRAINING:  Setting Training Pattern [ln0,ln1,ln2,ln3] = [%d,%d,%d,%d].\n",
-- 
2.56.1

