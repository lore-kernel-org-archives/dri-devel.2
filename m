Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAF7606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlWJHAjf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65A1B10EC9F;
	Sat,  2 Jan 2027 10:51:54 +0000 (UTC)
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com
 [209.85.208.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C79E510E2A1
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 08:01:32 +0000 (UTC)
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3c4a50a7f89so60824371fa.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 00:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790491; x=1799395291; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jxe5dlK3JGaZUGduLX/pX4UJqyDfh5TZSl65w7uTk+4=;
 b=BlWJHAjfUuKaaNMLLOubIT7e9oY617UEmDsn2zNV5r85/yT86HGCQ8ugwTDo5fBmir
 p0RGFrRPf8NZd5vfNv+POykim9t2XDigY8eNqAyiGYnnZ5YV5F3VKI9BIBfkhRryD58t
 Zq5j8UK9U4OOl3OzLwrlOv2Vu3DK0QcvfyB2IiZx3El2iwSOuB66aeLex2OBaXDNgTVO
 me+olNi+mUc1+I1g49Rs3tMBYJM7XrFxn2ygPV8IVemvmwT/PTKoMWiAzJ3ipw9z3RWT
 rNZwL0YjKo12NVqxbr+pZds9/5RLNEZhIzhrHVPlc1sKFkj+FkOqKke9xoUhHQN8iLhZ
 IUIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790491; x=1799395291;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jxe5dlK3JGaZUGduLX/pX4UJqyDfh5TZSl65w7uTk+4=;
 b=wGkbAK0NfRUCaq0Xb5Ulf1J9LyjoV3OG1b7M14kHzgSMerLXinCWSsN73XVA+8sVYk
 9+xoWmF14QqswhGTBbDziAdbred0L1JZXAuxXmOyIdA2P4kFvI3hRd/0XCr63omB1zW5
 DiJXYPNG/EMG7mklqc6PyDuM+bql4/Qxn/Bz1J1gRY0O0q2LPreRIDaGkC/9i5BwQTDB
 bm6NmIrdbmQlS1lBP7IcaDXsUlBW/iJIlibtpsFcRaAMxwknTD4PlpXo5mwQ+dHSqJzg
 RsswogYbyEHMZ0uo+e61huUEbPtkg00EhFEruQ2yv6mZ8tZcoE9GijKkYT7waXt0fRUb
 lR4A==
X-Forwarded-Encrypted: i=1;
 AL+hErHYuh5B1xs2rq/WnqYoOriucvs21EhGHPFOpkK9dg/FjlhiUX+3f0BHVSkmiNslv/Fe9ItYEMtM9IY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uETAE0hAsOE15TFLlejysjFD2pR3PwtXaz84bjU1NfumdxnvG04
 f1dQBEnCt8ZRB6kkcO9y/6UdZy9v4Gf3ih5UDxIxzs9SPp9520TaMEsi
X-Gm-Gg: AZFdTZfUQry2M6gyf/r1yowp++TW7wC4rmFoYcs9Ko5/8CnzEmBrHyDylrl5deqNEJC
 Mi1QJo77FBdSTLF/k/qG7/U6adFlzE/VFn7ZUDo3vvKWraamInCRFdwKos6uKBKL9kvLwbCCB9c
 R39JsZ/DW1nF7kHd75E9thMGTjUJiBmqxk42WX3qIZkdxOm07rdEivxGV30OJZqmjDOIYjwqGTD
 02Ac9+SyOBf2fCkoK9JR4zEL27vSQYhB7zbX0CztPw7Z1KRm29v74nnxjWxWIMlgd/Yb8TmYxNh
 pX3BM+QXfEWK7e9eqUSDbDzYC1BSbR2DEeFRU1M1sjM/yGoegyXX/+yoL4WOcysHgImmjTEpw8Z
 RPkJ0tubXtIcxCuWdUbPoD4sGVx2BDBEPaUbyBnjwvjIJtar9bodDSBhqc+tAeMYuNJccnnCDWN
 ZP7fCptVuVeYvrffRlwJDQ2kn6TgC2DEWjbDi3ahQETZab5K5h5uS7x8PGDwXoxrf7dD6S0G8Yp
 524gthdDP2rOriaWQUYCD3ysnKuhctgjYSC14FhSPPprxYllqjwRk73e31Dc+Ldz+dIytzmIOWj
 IwILBYvPpej+iGDF+cpKuO/wIWnK3QW3qy1Yn6voV7026yVH5Vg=
X-Received: by 2002:a05:651c:2124:b0:3c6:222a:7d19 with SMTP id
 38308e7fff4ca-3c6222a7e63mr51776731fa.27.1798790490856; 
 Fri, 01 Jan 2027 00:01:30 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.01.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 00:01:30 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/bridge: lt9611: report unknown on HPD read error
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.464-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

LT9611 detect starts its status value at zero and ignores a failed
regmap read. An I2C error therefore looks like a disconnected HDMI
sink, even though the connection state was not observed.

Return connector_status_unknown on that error and leave the cached
status unchanged. Successful HPD reads retain their existing result.

AI helped review and draft the changes. QEMU/KUnit used synthetic I2C to
inject an HPD read failure.

Fixes: 23278bf54afe ("drm/bridge: Introduce LT9611 DSI to HDMI bridge")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 object and SDM845 DB845c DTB; QEMU/KUnit regmap with
synthetic I2C HPD read. No DB845c board test.

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611.c b/drivers/gpu/drm/bridge/lontium-lt9611.c
index 619ee6e95c51..58cc51f0ac66 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611.c
@@ -564,8 +564,12 @@ lt9611_bridge_detect(struct drm_bridge *bridge, struct drm_connector *connector)
 	struct lt9611 *lt9611 = bridge_to_lt9611(bridge);
 	unsigned int reg_val = 0;
 	int connected = 0;
+	int ret;
+
+	ret = regmap_read(lt9611->regmap, 0x825e, &reg_val);
+	if (ret)
+		return connector_status_unknown;
 
-	regmap_read(lt9611->regmap, 0x825e, &reg_val);
 	connected  = (reg_val & (BIT(2) | BIT(0)));
 
 	lt9611->status = connected ?  connector_status_connected :


