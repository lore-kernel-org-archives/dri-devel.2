Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9439A606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISURdZSt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BD4610F18E;
	Mon, 30 Nov 2026 15:15:26 +0000 (UTC)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9E3910E081
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:44:48 +0000 (UTC)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so5947956b3a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 23:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796024688; x=1796629488; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WtbLLbqjnJn6eHx9MV1hEZhRfPr9ozWJOX2F6g3nTPM=;
 b=ISURdZStoFD3/DQpLVZh0SeI6k5N8M84qk4GqLtvsOcqlee2/66u7Obhbk3MjhMD9n
 6lZAilWwuNODbHKjRgi6xOjVerbTylCcfJHGk8TSnafZtEXISheUnaQxDbVMMrAP8x50
 KUT8OH9xtezrF6NmtztPMz7BtG9U/JE8rZ516gxyMoZRklGBpRTUAYN3m2xG2uD2qRrp
 TQSEDj9UTX77Zp+8zT2q/WAiG3Qi0QtDfXjkJtV9iUOmMSEulra6Bq5KC9TYrenbdsKJ
 F1HOCFqJKxYgmlM9d0bq1Z4PJrTYC/tlNPaa825S44AIkMFghRf/sINHEwFp1jbSmCjO
 1Uyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796024688; x=1796629488;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WtbLLbqjnJn6eHx9MV1hEZhRfPr9ozWJOX2F6g3nTPM=;
 b=B14fKssMb2dYwwgNuwhh/uxjtJTppoSkLbRTpHdQOwwpX/bV5D5lw/XY5YpiTq1Llt
 VpwR30AeSIvhZmMC2TMk+9FbI/kY4qgJE3J2lgIBomEW/A+bhOzmAX0H0T17qECEx3xN
 UggMlENX9unerTWD8Gl1AKC+Evef4EsxD8bLFlOrkyv4VfI+n3MG14T11KJ6boCoLRf8
 PYFWzlWdaqHNJk6CcQYjUkGUVBtPwj/UnJ99FqwAJEehPoluR1Xva2uvdtlTX6q+Dg2J
 f8s9UQ79G3iC3zE1Afo3Qs7Zvl/Xzo/PKfOR2FaA+ElOfvWs23F96lf2Wfvl59d9ygXJ
 mDXg==
X-Gm-Message-State: APuU4Z9rlTeIssdwdxucl0f9RxiN20QaMXMK7Wjty1NaVj55UlV0E95o
 uVCWffXXlHk7sLMxkcUfk9z9TfGDDKOphbH9FcOZD0w6qnHviyPkt6HL+tHN4A==
X-Gm-Gg: AZFdTZe1GK6G/e+s9lwL289IRWWMcQPKtYq5At2kyk+u8GuAJ6VHxc/Txyw7y0X83gV
 nZR1BLJ5R1+k8N4QuAsaOs1MQaO96BLbeOGYa3qC9pTdnLRMXMFEtemTz+jh7FuLht8ApASMLBe
 0w1Pv5SCXxsCWym8cVE8noZgAZwf0D6pXqxBk2Bb2lR3GDLgOPx0jBb4IsoucvYun8EXpbT0YRQ
 S0HLjOsTSVK6IVJMIvZBun+tIRAbsjxVn3b5SjfA5TlmBm2wxuCrk+1oJIiPy3ySlB2MFHPrc9s
 GI0r3tDpsc/C4PkBkqx+4ug1y/F2it9Aj641dtxJMaGT1lpgDsc9cL3GSkIVVcXjir2UK/AtyPb
 Io/QMComiapbRsTxIP9ouiuze84Kedhj2gfs5R/pddWh/KVFhJrTEQc9A0nkTOVspCtw9WuCxxJ
 YHGk8rQi+qI1gBRcM1VCb/COoGRjgmCVQwjuPpsNsSCPnGcpk0VO8IsIg/dl7rNPhAPvXw7AKZX
 CTM99NJxCuG4+s5ZYKSxqKaIz3jIkJrafPj7fCpjuQOMXSwwb50gkXxkt3URe4WPLcm/0kDX2H/
 VfCuozqmmBuvIjA4KGInYRZOI+aPuXFD+6CeONQslQihm01ObT+v+S3kcf1CtBbS6vjPr5q9U+O
 khOON7nSDVNKWXsBrJmsQnaE=
X-Received: by 2002:a05:6a00:2eaa:b0:8b5:fbd0:cb49 with SMTP id
 d2e1a72fcca58-8c7dd9d6a22mr23073079b3a.21.1796024688297; 
 Sun, 29 Nov 2026 23:44:48 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87343f83dsm17267692b3a.39.2026.11.29.23.44.44
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 29 Nov 2026 23:44:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Jagan Teki <jagan@amarulasolutions.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 2/4] drm/bridge: lt9611uxc: put DSI nodes on bridge lookup
 failure
Date: Mon, 30 Nov 2026 15:44:30 +0800
Message-ID: <20261130074432.98185-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130074432.98185-1-zhiqizhangg@gmail.com>
References: <20261130074432.98185-1-zhiqizhangg@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lt9611uxc_parse_dt() stores remote DSI node references for the attach
step, and the probe error path releases them after parse_dt() succeeds.

When the next bridge lookup fails, parse_dt() returns before probe can
reach err_of_put. That leaks the DSI node references, including the
common -EPROBE_DEFER path while the next bridge is not ready.

Release the acquired DSI nodes before returning the lookup error from
parse_dt().

Fixes: 7c5537cee9a8 ("drm/bridge: lt9611uxc: properly attach to a next bridge")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index b3bb7f2ceb..5bf2bcec43 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -490,8 +490,11 @@ static int lt9611uxc_parse_dt(struct device *dev,
 	lt9611uxc->dsi1_node = of_graph_get_remote_node(dev->of_node, 1, -1);
 
 	lt9611uxc->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 2, -1);
-	if (IS_ERR(lt9611uxc->bridge.next_bridge))
+	if (IS_ERR(lt9611uxc->bridge.next_bridge)) {
+		of_node_put(lt9611uxc->dsi1_node);
+		of_node_put(lt9611uxc->dsi0_node);
 		return PTR_ERR(lt9611uxc->bridge.next_bridge);
+	}
 
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)

