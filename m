Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3B7606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Bsv+vNu3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EAD910FFCC;
	Wed,  2 Dec 2026 09:30:27 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5F1910E0FF
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:12:35 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-491971ac844so10225900f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796130754; x=1796735554; darn=lists.freedesktop.org;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
 b=Bsv+vNu303113XuX4ViVeVqE2SIJVYCQLnDJT3Qmxblsmj6s8YPXdI8165850ID8Hn
 +mFAw4RELJI5LBRh31Xz9aRP9K9FADRMtxvJu3jClwlWy5q9Jx+eJNlbBN9asUgg5o9y
 hRofg4V0upM/nXDwkz8iVxCAfBP/ovY3Nwu4U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130754; x=1796735554;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
 b=viL1QozeAU5Ok79l9+yPSR2IWkEzHKqMNC1Cmc4aYaLCw4XWtI6D8k8d90YcXbUURj
 cbiqXfGhmKOpMBLtmAbxSgmhWwowvlrQ7ADqpl7T6/2oUVKoZLoR+i/LDjmQukaxmReq
 CJ4bCTilOZYwaO73tZalLxpjDsk8hgvIrweI0ELST3KA8CDnL6pgMY0ZY6cYQKId/VCN
 yvuSNEzzoxwdTCDcWpdrdJLiadnC/yj4nuYQ8Hw+r1q47rD9rxao51X3YLGDRtpmws9x
 XYVrQg/iCMYG3AnWr1IIGkVtUQczNZVk+tsLKja07lyzApEQFWhlL+YF/SDcihSANDov
 HTNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErENRvm1Jc+f0LHWO/B4MtVLUcaP/98Kgjjvv+n9QpYlg4rfWlHstNwLnPv3XVfWuuR1RjOEUxgtFgU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+xPf+abO2nz+ym2f/w9VwKzj1SFsEZU4P9cyB3Y4k6F0+qKqS5
 DB7Zz3FDbIsaG2egba9gPOuhdojmEyRvaSgxKseGbLgFLzn0ZK7I08dpGrrR6Q3ljCMSRbjzl2r
 xrkFgiZfZJ1QS8LyWswofLGU9Xl71saHqKtMN73auU/lCI+eH2ZoqiT8uReOLx2I=
X-Gm-Gg: AZFdTZc1MFwtbccf7QvB8t2dnLFJWFpjpEJk33RVKqgHb267mJh+XlyHBSZMgQrqxsN
 1/1q3t0NG7FWCMwkKUF6q3Mf/IzqGo529AUFCtJi004I72thyS6iXUegFJrOWLZUSc0NdJzxeGa
 d5PUwvdL7A0n6Rm5opIyr0OZ1v4xK/gcV3MeB/mPjtSnOvCKXrwG6G21zuamiTRS4TZ/tYwfu4T
 Nuo+JDeY9ykrN5LkK6ylQAIeMLYPhYGYveQllpkakT5gcxXci3gsLQ0N2QG21WHzEsA38uGIKjP
 Ne9G9xhF/WDgsplOdD/c4Qswa7YsIXygR2kW1Bt0FjNATHkYRWIgXrLbc93WVJvUf7OFAAKRCoP
 XpIQI+1QAZSg+ymHYHYRLzIiHRFhMn33sFn4bD6eUNPgeyjSoNHPeG9k/ROsQ603aBq/FThJPeC
 4mTSqkfbqU6C2XwySGDQemAx1mt8QTye9H352QJflsPU6A0u0RLT8MiJHKzfpad/p4AeDdMfUGi
 C88+Vpb2si2a/WioeCfr5n3vzKiL0NjCSEhHcRae5UvomUWRHxT7L88NVc3sGBUb9aeR3URHe8K
 DO1YOQkoBcrQpnucQMVdh2gopyPv9DPKqpWNN2Im590Mye8G/ysK4rW45Yagnw==
X-Received: by 2002:a5d:64cc:0:b0:4b6:28a0:2b2c with SMTP id
 ffacd0b85a97d-4b628a02b39mr48960651f8f.21.1796130753945; 
 Tue, 01 Dec 2026 05:12:33 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:12:33 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 5/6] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Tue,  1 Dec 2026 14:12:08 +0100
Message-ID: <20261201131212.161224-6-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
from each slot. Right now hw_params turns down a 32-bit width with
-EINVAL, so these hosts get no audio at all.

Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
widest word length the chip has.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..cc76000c0888 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *dev, void *data,
 		wl = AUDIO_W_LEN_20_20MAX;
 		break;
 	case 24:
+	case 32:
 		wl = AUDIO_W_LEN_24_24MAX;
 		break;
 	default:
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
