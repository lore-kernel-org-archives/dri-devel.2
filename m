Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF0B606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bd87CObU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EEC610FBCB;
	Tue,  8 Dec 2026 15:43:42 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CAE6113227
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:51:42 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so1283460f8f.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 16:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796431901; x=1797036701; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
 b=Bd87CObUMqTcuF26MVOEKcVzpWhu+gHh7tCWMundekWsU26gmQMsq2D85j+fYUuLxo
 pMPqp0MTQUMppddVY7DpGeifM5cyHTc5xak3klGClIHIh21nNzBa/WzGpS2sKyPP9xj2
 Np0t7cPnYgc2DLOiX17mF3s6RVZxSZiXbrciYV0/Gl8XYLC1Rwlx2cIMFjXw8A1DxTf8
 L3GBKg/u0RGXN+VnkUefpIqOFItuAwDeO1c1Pzz3kk2MrP95e8Zq+835VyPX7vxgEKbY
 WM1N528zLngoCSoKlMxuh6drZWe/wveZCmZjU3ydY6hpih6d16CHO5XpqptFkBIyFdmp
 CzFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796431901; x=1797036701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
 b=ls/zBQ/gZwQesW/F8kxtITPy7ltj6tRpgLtdvHahs3z9axPqf2wqCNmZiJvoCm1Bzf
 LGovt9XHAYLHytUbbvCstDAtswdWLrNT3QjaPX8jAEsCVhwY4zPjUZnVEnyjvpdsqjOC
 v3tou9xJU8/ft9q/u65muy3d3xC4wVylAPxCOZFwzcZxRdh7sxQDqIQxNglU77MKs7t8
 G2bKpa2J6nJ+giW4cTJ3nNwQPc3abi9FwULda+ioJAJpTvZ61+jrjqQRTIwS6gKN6Lse
 Uy+8nicaI9J5tkKkRs2qSKtMkvhS1Eue0ImWAKUJOU7jLEqXzg0C9TN7Y/LyBi41RPkt
 yaBA==
X-Forwarded-Encrypted: i=1;
 AL+hErFLy3Tr3qb2lbCmDjCjGMDcSyVMLGNWP8jMK5Nta5meDjHx4ns1LvWVIA6FLCUUf/OXOqgiNO3O//M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHr5j6tcWwGlP3RcrHCiqk+h3yR/lSYm5P+wvbeFcIteMxqtZXk
 fo1jylmAByai6N+1fKMFHGIlGveoimGPbtEUjuDP9UkNmLmrIqTEBnrg
X-Gm-Gg: AZFdTZdlEWoD40YTROxkafmNrRAV07nwVwK5OGbFKRbRIjBd096ac/gGwLRTnlOoYqA
 euX+ESsLU3zumUNH5p50oWUbJZ/mrKqD5MTElheWUWaOpuW88CR2Lz836nwztmrxvcKoWzKD5pQ
 e/9EWyWXDGzhL9bFmQUkOpR9NqYP+2P4WSJQGg7EX1yCS16YKwHzBobfEaRywhZ4u9EbjE6DXRu
 M+2IS+d38JMi0P+WOjhU3WCP6+D+eaU8JCsZsNTYY3QyQOKNgUm8hjrFB8DAnxhEvoz7Vz6k7tP
 tZO7HBsAd2cN2nGcVK2LW4I0r1lS1lNcIMmh9be6T5+17zkMuPfGZ1bhZfj4NMtNVj3O5jQinSL
 A0kxd+HxCrRySmSlO62KSp8N141VaJt+53SEIDHMQIJwCy26ZqYXKhX9f7SkIFYhHQFMjYYJ+z6
 9iv0IDPDdx+par3KJvv5WL2loEMTNaUTzmhPaLVb0GSCQfZsrb3RdFcrM5G2futOP6AeU+1PK54
 YI65O3O1rHSgJn8yVeAskF+1bCDIEFhovJUJ2Fd0ruiklebW7C2a68iQx1zVlizJsQwr7zyS0xX
 Ny+zYVUhO0G0ubJU3HujZJpmlerKuGDaqWd8vRuDj/UOOekLuk2zhPvbxwTNBJ/U8EZ8r7Dd4Xv
 VuIWAuwpBtOSmzFRGuevdzbueoTdcBxue0CtKJAtIvlFdxLnwuUvMGJ1xO2kVyVKZk16BSxpSKZ
 t3wGo=
X-Received: by 2002:adf:ffd0:0:b0:4b3:f000:1bdc with SMTP id
 ffacd0b85a97d-4d1eb8cc6eemr5795933f8f.45.1796431900718; 
 Fri, 04 Dec 2026 16:51:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 16:51:39 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, andreas@kemnade.info,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 5/6] backlight: aw99706: Support the led-max-microamp
 property
Date: Sat,  5 Dec 2026 01:51:17 +0100
Message-ID: <20261205005118.884885-6-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index db12ee1c979d..5e0f8ccd3c88 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -77,6 +77,7 @@ static const u32 aw99706_ulvo_thres_tbl[] = {
 
 struct aw99706_dt_prop {
 	const char * const name;
+	const char * const legacy_name;
 	int (*lookup)(const struct aw99706_dt_prop *prop, u32 dt_val, u8 *val);
 	const u32 * const lookup_tbl;
 	u8 tbl_size;
@@ -147,7 +148,8 @@ static const struct aw99706_dt_prop aw99706_dt_props[] = {
 		.def_val = 3000000,
 	},
 	{
-		.name = "awinic,iled-max-microamp",
+		.name = "led-max-microamp",
+		.legacy_name = "awinic,iled-max-microamp",
 		.lookup = aw99706_dt_property_range,
 		.min = 5000, .max = 50000, .step = 500,
 		.reg = AW99706_CFG2_REG, .mask = AW99706_ILED_MAX_MASK,
@@ -291,6 +293,10 @@ static void aw99706_dt_parse(struct aw99706_device *aw,
 	for (i = 0; i < chip->num_dt_props; i++) {
 		prop = &chip->dt_props[i];
 		ret = device_property_read_u32(aw->dev, prop->name, &dt_val);
+		if (ret < 0 && prop->legacy_name)
+			ret = device_property_read_u32(aw->dev,
+						       prop->legacy_name,
+						       &dt_val);
 		if (ret < 0)
 			dt_val = prop->def_val;
 
-- 
2.55.0

