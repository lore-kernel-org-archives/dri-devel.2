Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64843606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:45 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABFA810F876;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F53F10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:32 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc36c77d2cso5764515e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156271; x=1797761071;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
 b=p2aGB9UPn08jSPns7aJEhldVzV0AfbdGwtuvwnrfo+ztd4c6aEkrcXBCWf60hJQs7g
 MdXHB9bdb3jsPmRljyKIJtdpgeFQ8Z+BIe8YGWTV0CGPPTK9PKRfRHA8HqOKbef+m3MO
 K9ZVikT5kjhSZuQvseg+ovqOJzjLu/BZ2VpvGbFHQ8ypLLLsBX6hn4shKdNMkcEOXyW6
 xKTfobSdGlVMn5b5WT2mNn8WkOIlHbpbBnxGf0QQex8IqzhzeF5M847celiDWGZVnrS2
 78eNoVFRexe3uZaoXRaYthZf/jMTci0GhlSnvY1/uQ+2GCMsaw70+vzkFGFlL5pWnUrJ
 WTQw==
X-Forwarded-Encrypted: i=1;
 AL+hErFVuap8YLCA4/dgl3lqkygVYk5cXyWbjYJ8lJM+IoX77WXM7ndHtE/Of/MhCCZBlLzONlP9Xz71a+k=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ZYj+DlGzn/Z/S0XbjfqIddTBZmtLk6Kl05YJPNjLCXFKFFP0D
 +BGkKX46l1wtvk6GLTRoWUOJsWrl7abMzrRtmZdVnquMjUAFrhqhNR6q
X-Gm-Gg: AZFdTZcd53dkZWUjG6WBaLFjfNGZkz1wtel9+lwkLpSdqhPC1maw31v+rKjJgk6tjek
 RzR46H/zj6GAfmZkT/8H2mRon51Gk3atw6astHJCxRDf2MkLXhNEVC7mAkMvaYI+P7SSp+2miwT
 yxv8VKZuM8KPtEh1cZjmGLA2rxMi6AWsk9yOkMtJj/WX9ge74E8ehDWRLktDO/Kr0pwq4u18y+U
 WEJyeaMmOMuSXKudufL3o+tqqGupMV4VtCtmuvBTZQmZrpOBtqa06a5fXrQqoqb4TitqyM+ox+v
 sqGGaKUh9NYPIIo7b/+QrkkWeppCY2wMGZTCvPpvPmF0Vpn3tbaaZxgb7nqC80i4dQ1hIGly3jR
 pofn0DcwDhVLmhvbR9ZVrI9LZJMWOb1+52P7mxLrO8pRaW2R9VEhiNJ6EiBvJcJMcmfjxfY5o+W
 i3Nra4+KE+NLbo2l+vuEsm3IlaIYxZA5eZzKA6TTyngHl9mEqUyoB0zbExgLK+P4EjqYwcKiTR4
 oHmddhGIddmDD7EkxSMdN+sy9x/jp14TtmLTBNZHC7OqcWLQh33XdJsjimnpk9ctuwisn1hndko
 8T3NeT1tN5p7tBUqS+Nfhct5/BcNbHdgOGLNer8ke0++yfYaIOKAROfOuRXL8DfwCTJZEY1bxHv
 1mBhS3A7CwFKrfgDP1Ydom6GI
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id
 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714; 
 Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:30 -0800 (PST)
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
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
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

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1

