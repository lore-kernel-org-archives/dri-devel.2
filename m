Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDA4606A32F
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C0A910F89C;
	Mon, 14 Dec 2026 17:24:08 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C52CF10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:50 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so3507035e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156289; x=1797761089;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
 b=qTLyEfAo4J8rdXwIjP50+pmGi5phcmsHxLZTXjarY3kb6hz/UrxH5CDNLS+G28NcL7
 uSJnHrqgpDX3KrdlZ5m4k0DosjycjtpeKsrGGCHMZB3zAUP5Mdp8hKQBprVND8gogtOZ
 wsrRTx4DFkUSKyNMOcuhJpEZ5nlkPe8GCfLg1A2QfYU710PwswsJu+oC2y8mIjz/ngRR
 CZBbq0LQGbVf6ly7k3udm3J/ybibQ1qaIjUCpIhrbLtj0tc9Iji79PVI45dGf9qzGf5g
 QocMtJfdSAilJrGJ4PQoap9t37yID7hnwD42JWmW31Y2xJV1d3ZxxUoSPba3j8RCn2ef
 ZJAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFLedFmm7tQWVXjqax7Pe7NBUwD6hUucCvRna130E6svSbqrAq7NNXpD27e5rZ/PE34/cHEiXcw8qY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+I8y27oveeRErZJUe4G/LjvPQUea6+/Qh5CKwGRYpWDwtz2K92
 6f/xXG8vbQ5j+GXQIj0YcwWys0nO1OSTY96Xsq88SS+kRqJBVAvfGH4x
X-Gm-Gg: AZFdTZd0Z2zimHCy3G1FsS2wAI7XDWg5K8T9trWlkiUNtEObSbfYky6rrl+tj3C0sLb
 LYvxYWJHlZ3XjpkdtHZ6AZ/ose1AD3CYBjWZOGWBk/q3mi/oH5NwaY3m0+5qvhabgm6kdDL4rQ0
 AGooBUk7YzR5otz+MJ/UtzDPkQnf82iNgOThgv5shm5Zr1/CxfqD+z8STK3T+NHyOCwriMaJwVx
 vPKjiAn4FNRixJbGoZVyTdU1N+0zowW6pJPVf7pg8ozzCc9hXE/4Lze+/Nk3tcZ78XxwMVSySXY
 zdRG50NXoTQbigzpCU8rgfnF4KBtOsImt/wcAVm2iKyaFKVCCXbOusebFmtNVSHDt1k7wdFrMlE
 zHbjHAxR31j8vWQ0UvAW7EaJEZk6OOT7QxcTKMQ0ZEKX0QC0BXgmbSn5IAOwCacEMANP7NGPoad
 OSF4xjl5jY0awpxQQmntIJcfdMWKcJomKc1QHir0iY220LnUcZrVlFRWjWSz80ydQQcHqcyuoc7
 8OR+PgUEbNZnKpgDaaj/16EHACzMjEKj0rv/B8RcgFNEl+QtkkD6zKwYxVZuXTdrn3XIqmlSYAF
 VRbEMwzDqnovtTrHzM3BsNtJEz5MLuPPq2HVJa2gNW2UeqFdFuoKdyUyTXJLXog7K1q4NhWSMph
 BOVsuQKlDk+pc33E1RvoE/J4GPAoxge3SxFnDHZdAWTzZdw==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id
 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052; 
 Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:48 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1

