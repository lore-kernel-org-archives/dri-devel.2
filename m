Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608A9606A339
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1SRZzoYL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9470F1138AC;
	Fri, 18 Dec 2026 16:40:38 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82A0B11389E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:39:59 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so375128266b.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797611998; x=1798216798; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
 b=1SRZzoYL9SbqQEg9RHLyjZd75Jw0QZknamp/3nCczqfiyJw+6hJhNHzJDPgyDq9RRA
 lEBZsW9YeGOm1i8guHMNAPg7Xs4QFrjt8VNDencdH0hpzqC0pvVNKSw5HgEq+uKGAJJw
 Fd1Lhnvup5BdbW16mWmtAGgQWQA77uKIhKKkuvCdOHEWDIv1ThNBSjTOgoEUEHr1l4NE
 gxGPu1hkkAp3N1o0Wt4hcsnBeyFmNvHp1xtlFoUgIw3iPa4pXQGVVP5FosIfbgGU30Gp
 q605NRO5RO7wJYVWnBWuxvdQQK09GyEZq2dToS6icGLskC5GaXn6FPjUYIIjnnMnN5NM
 Yowg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611998; x=1798216798;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
 b=S++yqwN5bNm/iXP8Yg4X89kWZbGbEqDrIirQBc3trE7Jx/ewbggJVvq2IkZYxtX494
 Fc4GAwHdnYBfBOg7WTjoqv6AWcScGCjQi76wM32jYRcKO2GQof+Y4rNxmpZOW2SfRP7t
 W3VmKGoD8X5u18A/Eg3u2hE8r05kdUjCYqLycxvE3LRYgZtygjzMqAHDgMcP2tujxJFu
 EKpsxxLA8sMZ6bQrxkjSYVwZxt62a+owtJwsVdTbYPqsxis7VLBfUHRHt8CGCTs4jidh
 ZY/6qHtz53z1PBMo9ng65xmQsLXj7V0biMMWUvAkcxEH5D5+MSE9MN9Bgg9n3oOa5niv
 8gNw==
X-Forwarded-Encrypted: i=1;
 AL+hErFp+4zLLVdq+3VPjKPNv2ovUh1VdyLGtvM4SDc05FKVU74vPNPdYctExNujgKW+WFDHDQS3amwSRI0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGkOOOlwCis7shi2UOT7VyIxt3NmnLU1DyTSUBfn4/3efd69DoL
 jSpHiBb8LN343F2r9xb8BlebRGlI/ZLf2+33VO7+IkEoPRuh+Z3WFj4ji4I+4Ci0xOI=
X-Gm-Gg: AZFdTZcQ193yqxtHXTgSRWVdm/NnOlOXjno5E4HM42d92Ee1HIW5UzshZ26dqYUhbLJ
 lqaapyHtFQuuLwv/6ilTPTo2tPZ/VdQvFYEck4/zmGMiFPZoAi9UBbrOIFCTd8hCuDX6bMo6c4f
 k6fLRzBgRymd+vTQ/rlHBalqtSWaIdNQnWsVNHRcC8LL1xjcaYPlQFubYzkcMa7M73kSG2tLUFM
 QpWleRaNcOiWY8Hi0uW68UrWxTPUFmdXCDBdEBrT9PRNcxQ+0PEqLzNTN/MuYx2ZSxn0TM6Gtnn
 goyfmvpuCN8o6WFA/yq7jgQ+u4A2trwdnKXW/f8XjtXEyLgg+yGtltbQA8VyT3yqVU5hfzbfOHl
 +yxgTZPliVuXU1Fo6cLxsBN/v1h9+o7d+8NtKk5Q08cDq4Qp6nkJdpWO44z3zlSHFmNsPh4VHJU
 3NPp5V9I0FAzxPlb/RxEaTWkDyl7mE+/8NrTXrC3HMHK1LQrRm3eeHQMZvCfNTgk+GC806IonmN
 T8IQDFOTt8cq/tNFBf/QRwV0/i4mM65ngVNSxRhGnS0ibw0BzOaMDANMnT/f3ZNx+su2IV9u6J8
 9aQybvZ4uVwljwSS9h7pgDJrbBkA4EIeIG3AQVqLCp6/CS3wl7rM7JZaTRWQy9VLrzGy0p+Muct
 6Zj9zJOOHsR5qE2JDTeo35wI55XTZ
X-Received: by 2002:a17:907:9624:b0:c51:cbde:cbd7 with SMTP id
 a640c23a62f3a-c56a356b625mr473095566b.17.1797611998003; 
 Fri, 18 Dec 2026 08:39:58 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:39:57 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:46 +0100
Subject: [PATCH 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=740;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=MHfM2pO6WfAvVVaXukpgds8K4hj8Z9/KKyfitRzX2v8=;
 b=kv5ynzZ8AtzxFoBz2NgQtZuVTfqDMx9nrzbPzwfCj6N9Y2RUrCV/Nr9lYdTYlGD1HnXFm+QGY
 OwXxPOy1pe3DkYecw1tax8WqsPlbkAalBxtgssntyP3EMvA36cQTr3k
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5b96c852b4d9 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m

-- 
2.56.1

