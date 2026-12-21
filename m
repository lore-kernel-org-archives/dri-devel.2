Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D92B606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27E6810F65B;
	Tue, 22 Dec 2026 08:35:22 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32EC210F95C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:50:05 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so2296100f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:50:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797875403; x=1798480203;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
 b=Q3VTsLZjFXXlJ3BqnHGzLEDR2Dmh4ieBnhrNvWjkQs4v3KJcO6RvtnuUgGfWw/oCdY
 AxakCy+UXxaGfGMVOrGQfy+DVivCmcPCjIabmEtD7PlfS74eZr9zRFXKqRkEwcIpvjgQ
 JPcB64QMubQHOaFoyTvSZddfPbnP0YE/z46151p2RDikjyGNRxaNsw3jWWUKmvPBtP0B
 VtMpLnvhKaNLvMcGxMeo7woIzX7Oryc8TctXVLjB7aIvWSo5qXG40d7F5h5JYJxlO5la
 oNedQ7X6zH9v5nmjfbJ77LRAgCbWA8E/FTC5SnnPda4iYBiN3OwANDPgqjQGv2ibN9HM
 R/KA==
X-Forwarded-Encrypted: i=1;
 AL+hErE5VVVWbAVZiKx/P0ZZXZU8DmHGPlUjgTiciMHySPYj06GqkoJKj4OaYSVocG4pf5B+I5p0+wcC6Pc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGE0cwN7UPXzzCD862HCL0h73HZyi/XIeFFJ9+efmrBL/JOy+xm
 KSJrKQ4k2/XZYzmNfL684+LHTExOaCLw879TFBATQW0ubcOIgA8JwcZc
X-Gm-Gg: AZFdTZfLEWW7vCKXODSBMm3lURtBNwBunI8UC8l18/lmsqu7jNOVTrfNmLlFOiuV4oQ
 PDpG6mqWUorDMvozu+MFtoMeRsdmpBS+8zZT6kVNwe/VZiG201nzN86Q96KWAUMA87/UWPTqyhl
 C8WGTXO9u33qV6449ccB7Wfzidb2k4/a4flNhGziP+cC4Ucf7UdHWD7fSE0RjUXC4UdtBF9cLd7
 n1BGm+Z9mZzfgP7Q3QZVZZcGcb7695L9eBS+cc+A6B2OpW/abOp9BydgfK8bzU0nSKZLuWo3THS
 Y7PhrVn6g/adW9ySgbFnSbkDR/7EdTBXnuzUo0CGMnjO76StrScEJiUqtKgZt+C+fHUafomWM7k
 gvXQReWR32bv+vohzZ0tOibPRSP8SFKo8n8SuDtFW2dlRBu9w3l2tfKFpQsoD5qazJ6Xwo86qJ6
 w3eco1ZIBLV6hIAahw4VSqeeoNXR+w/nuB6GR11eoES2MFAHD3ZdUFQD97xmj9l2yESqUrgw91P
 kAuonAR+Fke2bcX9Brojgb0Wmb/9NdY2Gm/mVoFj7KFpkZDuflNH2IxhpTY2mpG3qFQziI7uztA
 NMUYQyvUDKE6N3EC496OmwQyF7e/lLZ5nO1FjlXASwm8eZmoSAfh7Dw3trVQR3oR0MCbN+p/x30
 VRNZ8t7FLifMig5lZ7iyZLiIubwtZq4MR5mFguXMhNyvTuQ==
X-Received: by 2002:adf:e186:0:b0:4e8:c223:fad5 with SMTP id
 ffacd0b85a97d-4eee36c834cmr13461703f8f.22.1797875403544; 
 Mon, 21 Dec 2026 09:50:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:50:03 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 3/3] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Mon, 21 Dec 2026 17:49:58 +0000
Message-ID: <20261221174958.478862-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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
index 91f81f7949bf..7ebd0cbac227 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -337,6 +337,11 @@ khadas_mcu: system-controller@18 {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &nna_thermal {
 	trips {
 		nna_active: nna-active {
-- 
2.56.1

