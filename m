Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF0C606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 004E411254B;
	Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEB4E10FD5A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:36:18 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so312235f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:36:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797330977; x=1797935777;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
 b=uT6bl1bnh/dVgxgMraUhTsTugL2wamMfmhtasdrwhNLXSQqi3rGgRDOBm/VlMEwKrU
 GhOrQoBf3w+LNNLiLGyw+PvpqcLAIEccTrpJj2pOaKMx3CcQhuUBj2M31vvILT6QwVrD
 9RiyHnGF2vGqzPZyWHaDzxpjpdNzifT2sOwjro7bUMWkuHzx4ga1ZeGiq2mc3NyQMkhT
 UQaA69+PuHn4/x1lT8ZGKW15DmO+887L80fP647c/ULgr4vc3CdPDlCj/Z3xPqpMviU0
 TtUFVqdvJ+zbFBD03vx1UuB8N0a5R/PzZAq4FvJO5MMMtXFR/N8W4waLHHNl6/eaSFFq
 IqAg==
X-Forwarded-Encrypted: i=1;
 AL+hErGkcxBfVklrfNpjDRp+MozhbaOhH9uHSJVx1QL5VKPtc09PYyJ0LhBn5xPvZag1RJptvwNak9KZyFQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4h4xowadt8Y49hrFFBRELwBbPvnP0N0mUyi0GRJAMC3MmKMaZ
 B2GW54dQ8pWNrqoOutFxOO0aAXtDuYQGUFjQoapKOPhKy+Lco62V1t++
X-Gm-Gg: AZFdTZdwPqISxiDI1SGDm/fTXHHL2lnN1WDzDE3NqH25hfWu9Yd4br3jN6IhnoEtQ4U
 nuX8Xjp2VL6XfRlfp0zW5mTfTD5eU0dbE/tTH5ySgn57qCEtpYIqOFjLu6ZyaCLuTxpcOHP+GyU
 AzruUQz+L69QDfroNXHbTwVg3S9oFGyOR79aGy9BwP8EJaB8qMDtj5gl81mx+dUAPvA4nc/gbFp
 sAwbubpGJBJ5BAm8o1hAgTN+ZhE/hPUNFu9bMcWofHmj7Ui5+FZbVvIJ4Bf7rfbuIo0iYCbaXbC
 3SHYL1f3or7zOId0hQA8sMI56BI2nQ8S0mseqT7+tzi/+LDwwiprTBKQW0S7LVt4Vo46rhICzD0
 8h8HfwhCbKWLONymhuW5F5GxYlOMRJHo6qSAznBCRaSlLCeCKjjRCE0UOCambT6FUQvT8lTDEpG
 JmVc4O8VZxeiPwo6z2K+M8H1jLq/JO2FTMWdEK3XAupGcou98eh1vlYjyUO95afgnlSmk8YRL7z
 G6lkcaB/kc3dfKeY6Oz6bUS4dP4EztB/ilcrydb/lx3/gPFX7dUrNquz3Oq43MLA36UlKqKMCse
 Zjm7Wgx/C33OW52gNIyq8O5jC4eRqNSjoCBQj0KGF4ZraH9sva9f/WRli3dOLuY7//m3kAaWqJg
 EFZQS5x5QYQA5hsxWDtYaerZb
X-Received: by 2002:a05:6000:3c7:b0:4a7:518f:bec2 with SMTP id
 ffacd0b85a97d-4e92496ecd0mr3034441f8f.28.1797330977207; 
 Tue, 15 Dec 2026 02:36:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:36:16 -0800 (PST)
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
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Subject: [PATCH 3/3] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Tue, 15 Dec 2026 10:36:11 +0000
Message-ID: <20261215103611.49320-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

