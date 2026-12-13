Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28FD606A339
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:10 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 805FD10F899;
	Mon, 14 Dec 2026 17:24:08 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9796410E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:48 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so16276045e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156287; x=1797761087;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
 b=XY7AfuvhbMRbK6OeByUk4LOXNlz5GZzC0AnS3QX7R4/aLLqglmXtRQZvcVZ/RBdS46
 va0FN5OaHWKf1fsMJhI+ch2BHwBU+8IutJW+FObQMxS3/4oZzwDES+2lKyb+CXMvhSPO
 /R66z69Q7cvDTsIyRCZB7Mh+IgvDkj/HlTW+j768A9iQAQzWhxlSF5gQnbFZ2c0FAyGb
 bySfq/GPtL7dxGLaUMRp36y235I9F1ba3TPUOgviXugCmAJKvfcWo1OqfvuUtakX70xS
 YH+1sPToI1D+Zf+qbfBTF0j2uEcB7X1VksROOtxCXaodmtsdYIcssF7MHY5fJ9+r0DI/
 BLDA==
X-Forwarded-Encrypted: i=1;
 AL+hErF1ZQs7zxCuxgk8AunRIrpaUzyahco2DLIFrn5tLF8QQpBkQRT9jxwurGJUUvuVCJfKBQId4I5Y7VU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+qptLXZz4+F4QM674Wk9SbWMizzMyEsZ6ul2Ygve03/x2VYUe+
 oZS0XBdn7CX4qzIEPn4LnlID8gx6LW+UoxUzS6KMHQB2qFP3Yj+vhV5m
X-Gm-Gg: AZFdTZeV8Fc5rWHMJFq1ioEkLQDiy2ILf6jnzJcr+PTFt+0yh2wWgivsIEzbijREDLa
 4XCShvlOhk2xcYrW/U/GcLyzc2EqFpa4M9QQVXGSFjSCWxLP3xw2+tzBjdy5F16S0LG3AFm6Qkw
 +QaOE+/+e9GjgUj1lBs88A/j/97KuFts8TFgOCKCE/oN+xMoXXsZzsWKdjZk1wJsBcJcYN7ih9U
 ZVu6AnC9uo4WEEKQh9is/WEQMysB3EiH0tcIkPl3yKFYIsxuiGbZO46OaAy+ekul5EY/XrCWeRs
 5AVr150+fHZmCEklXe2/mAJSFDRBHtIYdiFsgLYby4iIjhBwcTL9+FzpCsvsKCcYtcM5dx9rJCW
 gq1SPF5PSxXQIHl/+mg4wkX9PZChmtTExr5BTuAnpboh94rUzScvL/QjhjTCLLMqIGh3RFLF4Kx
 Hf8eBhFMp9oOjOQ+dmvVCg3KzxUFGadBb7ZbCnP0jwSgkCcAPX0giCNA1Z63ffsBwLCymnUaWmq
 qJa6tAuRnzgGjDPAPGlFVpiRzike4vyaTrZ/2TSTDGFiuoAUh7sWVyJ+BG7xVQNsk+P1En0Memn
 r89CEbOmoxO4H17hjI3y4h5ZIPeksWDQ4MDahmQwf2VPR89H+OGzAa+NVrVxcfTD/tXgHf656ib
 TCpj0bnta4KzaZXBEIuHZrN1j
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id
 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957; 
 Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:46 -0800 (PST)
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
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7
 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1

