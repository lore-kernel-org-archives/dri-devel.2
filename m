Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D51606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4f5ADinf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5499A10E167;
	Thu, 31 Dec 2026 08:14:23 +0000 (UTC)
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com
 [209.85.208.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A518C10E167
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:14:12 +0000 (UTC)
Received: by mail-ed1-f51.google.com with SMTP id
 4fb4d7f45d1cf-6c9883dbd62so8806535a12.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1798704851; x=1799309651; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
 b=4f5ADinfNgq+iBXQmWicMcVQ//L1wa2ryckwV9gmGdmuPNEHLTWiqp3UgJTe053aDk
 v4hb0g3Ok5/TK4cjpkmbteSJuf6qkPO0gBVDXU4EKSBvROR13wvCqymO2PIrmxUDb/5n
 wLRKdScMkFNmBhku06LhkrQVBqiKjOEmvmU+o3rF9D7iHmvAMG0iEWs1B0tyavI1JOCN
 7O8NQ7qbBSFG2jgQyauCaQBfQOTaQLEnu1MEdD+014clda+fPcIuwryxtIugHECYLbop
 xSvUlz9dadBIvUcouu+TFVns9NRIfVR7Z65nqpq0rpcFek66A0BOuQcjd1wf367rOPD8
 PL/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704851; x=1799309651;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
 b=BZUmkFACQLMlQ20Betnw/FcapVfQtzmBXPj/uAJahcOx20Yh9bjHOUg7X45/OcCmOP
 bkpDemu3/b/tuKV8z6/jUTTtNCTxVTJYVGcIxixB1y198Bo+pBBq2EmJjYSm/BP0VvJ5
 7TWsKDKWOTSCOzLCSlygszzA3gaWo6BZGDOKQOdMaaZwYcnbGzzi+RnQ0VG3E15eJ6YX
 LL6fQ7lRoJzRlTGN+pHr9LcWZ7dnUdIK298YvgDO7lUzwqNORn33Hrk1e27meFn/SPwR
 a94JoFGg83nwdyO38T/bOOTMXEv6p7puVyJ/yQNiiDZuFjzFKrjYi8ijNtxZgkPxtu7A
 hJ8w==
X-Forwarded-Encrypted: i=1;
 AL+hErFS8ROwBdWrki04aAMjtezcTb7RICdUwSN6UQa9Hkt6lWPKYkEUE0ff9SY1N+ut56iDn3HKkZXvSoU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAMxDq437BdnhNjmWBLkdgzg9xmq/wzJzv3R7nYZsew74NnlPS
 7TV/OPSKiQnI1SQGueCEbXu9nWKymd9NOjAkdaouybmAipHFtHS37WO/7hukcuvUdR4=
X-Gm-Gg: AZFdTZcBV0yt3xcFLBheJTG/ecOZIHbIxV6KZ82clxrY7VsJEAHPvygm0j6rkrf+Cqi
 ggJqwXeq8g3TiXX7T4YOSmdk9NsLzFQInoLpfDr9s7RvJ88UK3d6vAlBoAs1exfZt8vM3jlrrrq
 rxicO1ZmIGeaj0sH7Yd2xoOvjUtHjx8b0FZNcNu5VTYhkPD1xNXyQqIkmRfUDukvtknauc6thG5
 0fnrU3GcgDHw2uJz/vqAlFTvpnAa+BdhMEeNEmPsZoOCf3pzFiICTW06C+ZQSMXTrygzWTK4xAZ
 xxtPmzt2CLGQaDXvoMqDvBQwwbI8VuU6pQUkofnJfVPjOeXG/Tu741dkOTue5o2DfBK0wp4BOn3
 4aK7xbUYZQHDqkNKVmtOfUYlRKjzqhxSmlW2OHEOZoTGNM7HygthDyoGkXeE/K0urND6ZQvYS4B
 4OcotZ4B8PD6BT1jtDfIT00sjBWloaxdrNw6bBB4A6uXLyFkLAMvRKMS1gbFpLf0WJSxUd4vzAX
 +uUxa3jJSpqojLVhqwRt+eSiG/D0hkhm0JnTf2Lf/pw6NKZlyyrSJIz5K8g10IOSb7uOO3CaZni
 EBjMAFUiO58oRFROxoAc4WotN7Qyy7cRFBs84xLR4souJUqjHvqdqn346LsEwVOG5Lk/2nlJvUv
 vzk59FqwC5JhgRfqbvyQafFVfX0tmpuAzhSGRcZVM2Fb4q5IWC5xyH0udpvb06vmp89jq3h2hl1
 PEg1xPahR8xC4WGrpk
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id
 4fb4d7f45d1cf-6d378fb1ed3mr11416278a12.2.1798704850964; 
 Thu, 31 Dec 2026 00:14:10 -0800 (PST)
Received: from [192.168.178.182]
 (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:14:10 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:01 +0100
Subject: [PATCH v3 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-3-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vEtV52/8F2sIlj/b6nF2o5Ncaqw2YKh3e4tsnIC+U1I=;
 b=L4SGe7MI7fpp9dvhgpWfnG3T1dLx/2fZOA7tk+kQagjzh1VxUTgQNDVbT4FPnzAGjbDd3XA1e
 O48CzvwgrdjB/TahtDNCDvDcKgODOjTKsUnf3YJn/I4/sg+GnVbJT+E
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.98.0

