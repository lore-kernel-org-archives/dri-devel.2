Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468D9606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKR+6Wmn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9044D10EADE;
	Sat,  2 Jan 2027 10:50:09 +0000 (UTC)
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com
 [209.85.208.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D679010E1B4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 07:56:57 +0000 (UTC)
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3c50f9a4c51so41358501fa.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790216; x=1799395016; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yR7CCcxBu1OrV3OHp/QtZN95PHNIV4+REfo+qVt0+C8=;
 b=QKR+6Wmn/59iQ+/Y6AE3ddexl3GZi86/dZb0nH2TMSaerncmJAqzYD/4yjQp7Ip9Oa
 z/CTY6Gxmn3ocorr9+M3ddQxdqwqfnFauHbtHqL9p9zcFj5vtuKXpfpRHSyxIrjLSLvY
 IrtmUPZ++1x4EB8QOYbh0El5LStuvS15l6Fy37j8V8zdX+aF7aevQbvjff4cGQBjVFzV
 ZcOwhtxpi/xv7rotFnb4W4856h1OzpsvGZqkLlDhrD71Bfjd6Yo5nwnRCr+ifUPZpvmx
 NlPU4X1quOjppEFqMAL+d7iIAXDJcTtdMOlyNM7gD1FPq2FiRF8ZWCQ7c4tb27Ug/ZP3
 BWHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790216; x=1799395016;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yR7CCcxBu1OrV3OHp/QtZN95PHNIV4+REfo+qVt0+C8=;
 b=IMk+v4o5EtGJCKGwnDgoWu0PpTqHVQr9Th9lrTcU2a7SMu3FZmJJihWc8qVYF6dpCh
 Be9EZFd32qsopgm78HDw9LDhBKSSvVTZIClsD6wwCSMG1tUx6L28qmzu3MY3OUc/h6xl
 EbTAkWsqSXd0h1+lTfOdR7B8wsU0QEbbhqiYeR/clSatWTG8EyFjfeu1WBBvXLezjY6G
 hmYhKJ8/WDnFKQvdKMJ4CTZfG7JUQddSz3N8033cWccuTg3+sWSpp1BMsFKxJQeS/8ZN
 2Dm3tk3X6CXGI/7PknDYPoWPoKuf6f1Gj8rt/kYGzDVjwOHqoaAXDYnndxakg5KAzDB9
 hhew==
X-Forwarded-Encrypted: i=1;
 AL+hErFx8SEUrKCgvH7myCCmYUGR7Wxi5GbNhuJ1y6ShDO49u1g0NePKHa88zxPTeU0wPRvbRNZusQhCTAE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHmbwF7GXzQ4DHtjwBhRzBUjoX63k6pLhJSBFzdLOs1cjgoNJM9
 kzTpQPL0MDqqHqHOFsCwBFdiNb4u06nyPwqrAqcjrJjmeCbHZXaOhx4S7OXdZQzFI5eF4g==
X-Gm-Gg: AZFdTZebYzB6pASDSHhx02IG3vtBRA5u9tru7UJBHftliREmgEzixVVCsfjn9kVXYeg
 puMJ33ib3ZClAbvrgcjP6vEWhkYvQffQ9+UhJucd+loJzYmFjAE+kRsg8XFmUgHWNwNCaOPbFec
 D6k7XQYBD/zZV1wIZBC9s3IMm4MzC6KZWMBUYCx36Dm7muqxPSy4085efO1a/439/Hr+L6K/4n8
 dHGCYsN7De4Jd5OZdNiIlq0pl7YkpYmh2s2PJwLu62SL51tCzP+jeXBWeEtchRc3rvJYZEcFZR6
 2Oese5/agKOnb1pvAmIsRwXh69+ztHgCKryn7kbo4Qli2CCDm3bsm7YkMDbUiukwS0snotUaQII
 s8mJ1NmiK/5etPUunu8yDcVgMmFnDqrLODNKOKiqs3ST4mI0hpCzdszQs1l6EI03U21bPXisyh0
 bZ5Kq6MQPF/rvjo1bEafk6gHnClWMCDAyj+qyv5Bb9t7F/SA6FDSVk7+PVnwf217N3yRR4J/rpy
 6M+VFbFU2+tyUJ5wHMtTkQ6WQJscB/K1u1xwMwdgsfHepIQyx0uaUj7F+VWfCyTfZClqR9Gx3Ze
 hLrXFnYGdBl0BlDXIDb8b44CsI0FJheW6AuguQkoUJbnb0YFs/4=
X-Received: by 2002:a05:651c:a336:b0:3c0:d19e:a12c with SMTP id
 38308e7fff4ca-3c25367e765mr70386311fa.5.1798790215758; 
 Thu, 31 Dec 2026 23:56:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.56.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:56:54 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Liu Ying <victor.liu@nxp.com>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 1/2] drm/bridge: ite-it6263: check DDC transfers
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074556.154-2-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074556.154-1-liu1298662399@gmail.com>
References: <20270101074556.154-1-liu1298662399@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IT6263 EDID callback ignores DDC setup write and FIFO read errors.
A failed FIFO read can reuse an earlier byte and still return a full
EDID block; a failed setup write can leave the following read using
stale DDC state.

Return the first failed transfer and check the poll result before its
output value. Do not return an EDID block assembled after an I2C error.

AI helped review and draft the changes. QEMU/KUnit injected failures
into seven writes and one FIFO read.

Fixes: 049723628716 ("drm/bridge: Add ITE IT6263 LVDS to HDMI converter")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 object and i.MX93 FRDM DTB; QEMU/KUnit seven DDC
writes and one FIFO read injection. No IT6263 board test.

diff --git a/drivers/gpu/drm/bridge/ite-it6263.c b/drivers/gpu/drm/bridge/ite-it6263.c
index e8e0197171e1..7fbab47aa832 100644
--- a/drivers/gpu/drm/bridge/ite-it6263.c
+++ b/drivers/gpu/drm/bridge/ite-it6263.c
@@ -529,13 +529,21 @@ static int it6263_read_edid(void *data, u8 *buf, unsigned int block, size_t len)
 	unsigned int count, val;
 	int ret;
 
-	regmap_write(regmap, HDMI_REG_DDC_MASTER_CTRL, MASTER_SEL_HOST);
-	regmap_write(regmap, HDMI_REG_DDC_HEADER, DDC_ADDR << 1);
-	regmap_write(regmap, HDMI_REG_DDC_EDIDSEG, segment);
+	ret = regmap_write(regmap, HDMI_REG_DDC_MASTER_CTRL, MASTER_SEL_HOST);
+	if (ret)
+		return ret;
+	ret = regmap_write(regmap, HDMI_REG_DDC_HEADER, DDC_ADDR << 1);
+	if (ret)
+		return ret;
+	ret = regmap_write(regmap, HDMI_REG_DDC_EDIDSEG, segment);
+	if (ret)
+		return ret;
 
 	while (len) {
 		/* clear DDC FIFO */
-		regmap_write(regmap, HDMI_REG_DDC_CMD, DDC_CMD_FIFO_CLR);
+		ret = regmap_write(regmap, HDMI_REG_DDC_CMD, DDC_CMD_FIFO_CLR);
+		if (ret)
+			return ret;
 
 		ret = regmap_read_poll_timeout(regmap, HDMI_REG_DDC_STATUS,
 					       val, val & DDC_DONE,
@@ -548,9 +556,15 @@ static int it6263_read_edid(void *data, u8 *buf, unsigned int block, size_t len)
 		count = len > HDMI_DDC_FIFO_BYTES ? HDMI_DDC_FIFO_BYTES : len;
 
 		/* fire the read command */
-		regmap_write(regmap, HDMI_REG_DDC_REQOFF, start);
-		regmap_write(regmap, HDMI_REG_DDC_REQCOUNT, count);
-		regmap_write(regmap, HDMI_REG_DDC_CMD, DDC_CMD_EDID_READ);
+		ret = regmap_write(regmap, HDMI_REG_DDC_REQOFF, start);
+		if (ret)
+			return ret;
+		ret = regmap_write(regmap, HDMI_REG_DDC_REQCOUNT, count);
+		if (ret)
+			return ret;
+		ret = regmap_write(regmap, HDMI_REG_DDC_CMD, DDC_CMD_EDID_READ);
+		if (ret)
+			return ret;
 
 		start += count;
 		len -= count;
@@ -558,7 +572,7 @@ static int it6263_read_edid(void *data, u8 *buf, unsigned int block, size_t len)
 		ret = regmap_read_poll_timeout(regmap, HDMI_REG_DDC_STATUS, val,
 					       val & (DDC_DONE | DDC_ERROR),
 					       20000, 250000);
-		if (ret && !(val & DDC_ERROR)) {
+		if (ret) {
 			dev_err(it->dev, "failed to read EDID:%d\n", ret);
 			return ret;
 		}
@@ -570,7 +584,9 @@ static int it6263_read_edid(void *data, u8 *buf, unsigned int block, size_t len)
 
 		/* cache to buffer */
 		for (; count > 0; count--) {
-			regmap_read(regmap, HDMI_REG_DDC_READFIFO, &val);
+			ret = regmap_read(regmap, HDMI_REG_DDC_READFIFO, &val);
+			if (ret)
+				return ret;
 			*(buf++) = val;
 		}
 	}

