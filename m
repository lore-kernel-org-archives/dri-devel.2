Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE30606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=NncwqaGl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD14E112A76;
	Fri, 11 Dec 2026 08:00:25 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CD4A112C4E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:15:05 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bc1cb35093so6145645e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796919304; x=1797524104; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
 b=NncwqaGl7rGfzb5Jb6ZNNsbDKMpYAFSWgVe6UYP+79QoUazNM7vouG92B+Uvm2txiA
 Jw1qtugnaO/EegjUMZt8ciDBfVibgF8v2tlGnCEsk+QQiEg3z2Tkah2nij2vD9Z+uP4p
 qUg/34lYzXeDx8crHNUbsW/YcLjvBZtnIfU+4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919304; x=1797524104;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
 b=hs8pzP9vFOkVkigID9Bb3rX4rkS8pDSjIoXHudiD1xSZAM8rlwn4dhjbnEjXcP7WCC
 dP/Qr8A0oCk0gKOqY3d4RYOjpqtwumvr0MB8VeRN9jSQO5BfSCBQIX129+DDe1Vxwa5x
 5VLtfnAnBaMrE845AN4HKujFLxrqDB58xQRhxjM3fP9Be53z8p4zxU9H1tEsA/STEhRU
 IlPzL1qBH0IgoXVWqHecu/jRIUjNVGpMHmdvqd5cEL8CVaQzY8ymRsFsYCqlOGyRiBvf
 OYj9+RNu1COZcBnF3j4RDrNODEsuFPaf5BOon6WmziwAAuy50aVSYpuyMukzuhaAd3jc
 dM9A==
X-Forwarded-Encrypted: i=1;
 AL+hErFWt9hO2lcGEV3Uv6iFeVJ5w+92G8dbySBJUJYVEdJMh0qD7eqYDUGjhjZ6NEozVQpcfqgUrqkuyHE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+0nzW3+E3o6Gm0yRoVD699tN/nS7Egdb/uT/i9SqjAAB4TVZXB
 6XRrpi29ONGmYGto0VRKxZ/XYtMYF33uajjSm9wNCFHN/m9dSPCXv2UIc9frIphvVN0=
X-Gm-Gg: AZFdTZfCDu7FCqEF/Qx//uG4FbaJkt4Nf3Fi2aGOOKxCIjKxL7OAhC5icnkD+AnqtRZ
 IkQQMyjzaPdWVUjlZgALsnBrya0gVUzs6Z8rWXHTq7y9YSPKDpPZ2GKq7FO4bCbIZ2doEWzKLUL
 Cgo/bL3gHCYkjKNRDKDdRAOV58za042xY1QgxtrorIkpzAeN4J7eqOwGOLfWc+RsfYHy5ImOl+f
 YaQ5KXHqyBdRm7n9yZCUpEMkGu2ws7M6lAUli0veVuBnqYoPOd/M/mYPgxJzL7BPuUgdokMr3aw
 3qR2TETxIahh6ao4e3g+2tVgC8cjGhvnfqWh+CxYObR0D59vJEsibeHUgPBBLHvnMv5ftOITq0m
 wVx38WOhl7shzKOfx6cDon5htUp0wvQOo208mnM1Kplfp26jtimVn5jOK+2JNKllSe20qXIRa7p
 cyicoC6f1Oh7MT/t9RnsSj1RpPXioaNbyDJ/oZu1DvkRjzMTF+ir16Mpl+r1Y25prtIJ+l+1B2S
 CFc67IIc9ly2uoxCfNW31P2fvOY2SggseHAojbDEfJuzuIboB3jFlKmdNfTJ75O4QlUv1ydErWp
 H821SCtctcB6Z1cB7CCkdEBM/ewkDGdWJXn2cL2YJCPeI4rnwmcF3IOeQ8L8Vfs=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id
 5b1f17b1804b1-4bc2434d488mr18894755e9.5.1796919303754; 
 Thu, 10 Dec 2026 08:15:03 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:15:03 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Alexey Klimov <alexey.klimov@linaro.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Thu, 10 Dec 2026 17:14:56 +0100
Message-ID: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

