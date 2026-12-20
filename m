Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AFB606A332
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 18:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkfipvUc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45CBE10E106;
	Sun, 20 Dec 2026 18:38:53 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A33DA10E1C7
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 18:38:47 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so494897366b.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797791926; x=1798396726; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
 b=mkfipvUcZaO/0H4UPwp7YKwapMFoKXAiutsWBCPwRKY3aRpuQQViImJDrb04BrPLG/
 biXv/n+COfvhlz2Boy6Jh83LVUAy+YwF7Vhc1CnfVcCD4OFiDixahOrUjzR5Go9ZWNW4
 alux+44RyhJHJPHFcR1PvFXN00jyAH/y4ZxyLZR6eHF+6Ow0KVWz8yVtxw6xsaSZaQCE
 MgdOEOmmWqk4LZdaJV1liN/TCZpcvOEdS5ZKWZfROTCPYBU/AAKDTbWDUF2kjwK45TOS
 72AfTzus+G9lWSUdZ2qYGzvyYnBpcfJzve5B45Dn38sI4zz20th74pL2S8pTmtcqO2oK
 ycpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797791926; x=1798396726;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
 b=xEKRUz1XdoaAAyxf3/JLXuWlIK7aNQ+j+OmxZ8W//PJedfoUHhWs2wJJKK+CUy2axv
 Zeh4rWrV0VPNBOosKQrvZI8Zy6WVIp2QBfEDYVEy3YGb61G09xQ2mD9HwH6JVprEbCTg
 E8NUxM2SZVEQ3yHudkMdfg4wW+gSuZ4QFuNAQT+NVHTRjsqAN63DJUkrmADVv+aovbVh
 47wZXIHYSyx0NpT6fC9OSXQWfOV1p+PbX4TKkYErdpgvlE5aNCPCNki01vgnjwDNG+20
 FpA1CMTroBvYK4AojqfRIk3uyUExz22EdxVShx49mGQbWpf14bLZONjQYCpwVw8wW62Y
 Tu6g==
X-Forwarded-Encrypted: i=1;
 AL+hErFXwCKUC6xrDtdnOwR3kFwd172L/OABReREM9ts9P5NRvanOYNx5c9q6ggAGy+GmiqXOua7IVYmoe4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE4VZTr3dkn8ClBH4FA0aqOOGnNLI2Y7cVMBbVCP1IUAmuK09NE
 tnUjufGkdPEbP5lg6iIa9rX0I9onR6Dv5ZWUafwXcgCv6NhOIFucy2r6
X-Gm-Gg: AZFdTZcWAT0i3/E/9gRBXU4LL7d7V7XILJ7TsR5DOjYP7H+SLhXyXOnGIWTA43gzGc9
 5sje7M0RUB5jnWlONLS2NfNBe2BPl5nU2Vss8OTPQHn9ZYBr3hM3fJl/de3d/EssscMts3oooox
 /Wxd5722p7j+U7VX448ccqmHAk78ykOAZjvkmYxnF44+0LT5n+vgp2gflNm0rl+DgLSwyPE8yoq
 XVgOd2mvxzbKe2SsftLEuCGI+JsyFxuWaX2HFGUrzdsVibjMNcMiYxvIExwwDQSmFDHx5iAwKbt
 Odi1cY2MjhGIEeyePsxI117nF8BLbkRmBDtmqEQ4sFosvYsfNKpyvsO4MoAef7YghDZQDXUZDTB
 ggs6JGiCvZ0CrrWjAgr0VHE5rX1OujJ2nzil1Cs324qXjPptsobhiJkMQR1J4fTspyDFdf+t+MX
 mw/VmNJ59ixg1blr7NaQMdB7CNxU5g4sb4x+NffbCAxv3fk+2H9+nrgJKrrAP3TYDyzd034tqun
 5s1Ol41iO6PRDJCU3ltyEDvwxK88r7Abkx2xNLXUew9WL83T0rEZl2prFQWTXaSmr3gJeL5RQw9
 Qka/kh1RwacKM065xu8XhZe02CLoyUvA/RFQYunmwo2mq1k99FlX+ZXqW6WizCksyNAUJ/lXt1R
 aVlFMyJS7TFOghnZbErXxmp3ft3Gsrw==
X-Received: by 2002:a17:907:72c5:b0:c25:afb6:2d91 with SMTP id
 a640c23a62f3a-c599c20066bmr273550166b.2.1797791926054; 
 Sun, 20 Dec 2026 10:38:46 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a633975sm121052966b.54.2026.12.20.10.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 10:38:45 -0800 (PST)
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
Subject: [PATCH v4 1/2] drm/amd/display: Apply requested TxFFE level right
 away in FRL training
Date: Sun, 20 Dec 2026 19:38:42 +0100
Message-ID: <20261220183843.344130-2-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
References: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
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

