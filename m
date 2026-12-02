Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AAE606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1rWFSED
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB230112527;
	Wed,  2 Dec 2026 21:12:43 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAC5D112502
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:12:37 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso69808185e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 13:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796245956; x=1796850756; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
 b=W1rWFSEDu7eUMWQa9YIXqlVVPkin9l4S5tnmKUbMkj9mCb3bd3pbvSqPM111wx3uUt
 uNg23GQ9RsVMc/JLpHgh6NwL7zURsRmnpe7B/k7jbcU+ye7QNoIwly7NGqvh2nSX94eQ
 IjGJpp8LLIl1pJNDAT7rEaCBvtlizk01NTLyhm/a+oKOnHrUWqXRuTLlWebBCmnDATaV
 w0GOcxDV9xQU0KWvv4qYRIM4/zywGiTWDWnyrZhwYVJ0M9xWvFqtWA8HdrWyuGL0K9ja
 kn0q3pyF+jB9ACIiBB5/fRCi71XZnR2Ldkl8ezF+s1nymbQHGwiKCFPM69E9RJFEDfKR
 EK+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245956; x=1796850756;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
 b=CB44vSiHhww18DSvWt9BYPHBxjLo/YunRm+fEWh6GX0U6vS8XhGXLjl00sul5grNme
 PcsNFiDr6Lyzlks6tG7nmk/Zc6USJKhpNnqebATR5J/OKUtqb99N1eRAzg2hxk2wecaX
 XXHGg/WJjA+CuplC8q29USfMU6SxdDhm0pIGJ/vO4oL2+biaUDcrFxBpBrDH8p3nVZMy
 lDcUfBegMacXxw4p/IJIxj22SPFSkjdKhRmLy1QpKzlIuLUw9lerVJm8/apP+Nougk23
 dCv5MVvYic3qQ8U4Q1SdzrWi0QofEXj0WJw0rLflg8/krSq1LASV1urbukayxUcJmdlk
 iSig==
X-Forwarded-Encrypted: i=1;
 AL+hErHfwiOKW8hU9XMVnvvux6oJpYQ0Hh85WgQ9vSDhjhVAV5WlU8dqpGzHawwe5QfA2KJLOnbDokLuCaY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/yChpwY2jFdrS9Hy17Q36b9hLfUS5x91joJ40adBJTFYv8Z59m
 3SwhnfUrg1/NUUen5NehGNpMpMf/+ttBjT+FAgHVmzMZqD3jln+Wfjgy
X-Gm-Gg: AZFdTZf3dUglAiOTmrZTY6CYbHJurPqtx8R8FqS7AoSI9Ibt7PSEvMfIvc5RrIlfiXx
 aJVrWyaDVvIJj+0t2jtdqiyIOTSRCUI2RqTOArQMYALxw0tA8xKiWXQ5FU+AWqWw9h2O4Y1Jkcn
 RBKSXNd3ffvDAkSU5w/QNd5nIxWYGRGQoxHeCXzQVgZBgLqZB92WP7D71DzQTjgqzd8Q4LfTo8z
 KMlKXtMOYfjElRHTwIe8uHlOAWD4M8Zt71dY4y2DxtdmNrl9TVf32hVhk+ZtR9YuJhjISeGFHEH
 gbVtiJ0E6Es2meWzJFG9x2Fz1A3c+6EVYECwHzd/d12ZhSo3XjCMlw4JSLv0k+bm7oqSLaT+xIp
 B8dP0dN5UojuWr0tKO6ecEsWeBp9E7muQ+1kmQ4j2QQP2eVI6I8R1x5Wgxj1ZfDHeYC5A0kvIMY
 xUeN7VTuq3rFDRijmGu9FDwT+Mr86GPpYGRLmk0nOdgEc1pwW5kkxDENovfCUt7rPk+YBaKHmcK
 n6xfkzaP/3lgEaiKaeGOu2UbuyT+HLz8vOz4VQK0clZK843USTviqVaVPy7eTGGGBJkq4pXKLxE
 jkFFBnYsExl1R5Gis//nrqfVCkYN3oJM73j9kSRG7TcCOkirEIrYcbx9vIx0oPNJUZ13O0Fh9oT
 4jQtAQ2sEnK+GE4x7i3K/oRIZu30cY5I6FRlNsNPgAYaOMfcusKAU0tgX4vVLzzO+gqgD6iQwdz
 1AfSbt4Fgxr1pW
X-Received: by 2002:a05:600c:8709:b0:4bb:d24b:91da with SMTP id
 5b1f17b1804b1-4bbd24b94dbmr107202405e9.33.1796245956145; 
 Wed, 02 Dec 2026 13:12:36 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net
 (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:12:35 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Pierre-Hugues Husson <phh@phh.me>,
 Icenowy Zheng <zhengxingda@iscas.ac.cn>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Shenzhen GPD Technology
Date: Wed,  2 Dec 2026 22:12:31 +0100
Message-ID: <20261202211233.3024959-2-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GPD (Shenzhen GPD Technology Co., Ltd.) makes handheld game consoles and
small laptops, such as the RK3288-based GPD XD.

Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 0c94832f4f47..821071c54fd0 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -702,6 +702,8 @@ patternProperties:
     description: Google, Inc.
   "^goramo,.*":
     description: Goramo Gorecki
+  "^gpd,.*":
+    description: Shenzhen GPD Technology Co., Ltd.
   "^gplus,.*":
     description: GPLUS
   "^graperain,.*":
-- 
2.43.0

