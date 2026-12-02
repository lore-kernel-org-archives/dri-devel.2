Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB10606A6B8
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=griQRNqJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96EB010FE29;
	Wed,  2 Dec 2026 07:19:14 +0000 (UTC)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B09310FE5D
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 07:19:08 +0000 (UTC)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so8028817b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 23:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796195948; x=1796800748; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dJnhzqKeRbXBwDSWCBOINkGgtjl1ECSVUtfyfIkNDcQ=;
 b=griQRNqJmVXQilHZkMsKSxSouH7LPpnFLi8wYhuCNYwvmWzyJUYyA+DBlBoLPcMtqL
 gmMsJcMPYiyCCBPol9/QTYjPKoJaYjN1YqhSQprPURGcPEc3aSjqqW+P4OUZpelqlGVJ
 aytfW1w7L0Gz6O36mKnJqOQ85A11Qwc/3lzaJbqxlvoqmG2uXEsxwQDIZ7LcZtjrwKok
 7eaYj0e+anicaJ5bNc8btZhRA6EOySkZ19p4z+Qb2DQqvhsVPf84FYAR68WsLXLKpaQA
 AAhGidPKDYNERsDWZRVB0uOC5gzy3wqO0Nj3/f7KdJhUAAoOniE0x0ksgGc1J0GhLROC
 z0iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796195948; x=1796800748;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dJnhzqKeRbXBwDSWCBOINkGgtjl1ECSVUtfyfIkNDcQ=;
 b=IR4C09yBP4atqDMRanbs3MFm146IB7Lv2zt9puzDAoX47SyLxFmo5B3jztOa+d7yYf
 wKta71ilwjekGBUkSjM7qaDvSsmgMv5ONEI3SfqxwANN406UkNdY5JnjMsgacZdFD8tL
 SDEPb3+O5bmDrZmyGvjPraAKS3aXgyrFBdiVOp2L0LVqDNx/VxOxvQkILHGYpv2kmST+
 VXbP0BwjvJ594EhK96TRTEhN+ViXGnm0U9TKLKsSOhCMs9KjXz9Q+fS1OMau3iGTAQnH
 AZAAaGEPvUKnex8u7XkfMtA/1A+MjCPkK/euQ8SXh0BvJpyfEs3dMy+iCmHnI30FHJqz
 fgYg==
X-Gm-Message-State: APuU4Z8JBl7Dqn4y0fFjRFGmS7V26DLXiLvVQNEuCTZvxmuSMBB66W8+
 QqWU2DFocFf5unAllc4KxnenQijPxwZDBcRaSimZVg7LtZwBGDZ9UMGkKG8e3HMyx5w=
X-Gm-Gg: AZFdTZfInIM47OaY/4P3O93fr/hG606AyIFqHxIb/9V0097LKrYrZ3a4Pe0U7UfryJQ
 97HOSZRvnCurr8WagLZM7Oxehp0AHoMay20Zf4n/hmRc/IV/MZn0KtQ3m0Ae9BzH/2EH2n7wCvO
 M7G9yhxGfZPYGV5q0YBy4pQmuP4QceYtoMwvKteuw/skKEeGkJpBUzpN6BdpsiQz+21OeNzUvca
 nhfXpLqbNlXaxmbJIZ31vcSBq54CPgfoCLDGCHyEMqpDWTC8N5KG5EkJzo6HVddEZihC4Kk/+ZZ
 19MMTM4VfZk4s9o7RTji3hC8sGwvAEoeKMgzLAvHzikRiHY0VZuyLpqyOur1um8+J8FQNHXi69V
 MHKn9U0W7rk6YxEwImcwIcrnjHCoGEso16S/VgqXkCSABsBC/qLnBhIFPhsCa2fJbKrEqzUc6BD
 OTdL7bP00dqVsnCn/+71hyK5C8OpRqcmfYu0JUnLJEabi2jQfGUJjqnSZirPyam8Z6xB4BRH/N2
 os7cj5gjNF9ygR8g67998NUfwhW6PmW2HUZu5TrwzxMkBtFi/K1QjGwmnZtlKafPHfx0PdDF5Bg
 N8EuaxvZf64fEhZkZCSr4bhmw5sYkpUUa5vwhDxoAkamxUEvWXKHyOJt3vbEtJ7IDQSsNXVIoc+
 kK7/pWA==
X-Received: by 2002:a05:6a00:1703:b0:898:664:446 with SMTP id
 d2e1a72fcca58-8c87d32460emr41342659b3a.54.1796195947679; 
 Tue, 01 Dec 2026 23:19:07 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm21300663b3a.52.2026.12.01.23.19.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 23:19:07 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 daniel@ffwll.ch, airlied@gmail.com,
 Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH v1 1/3] drm/panel-edp: Support NV122WU0-M40 edp panel
Date: Wed,  2 Dec 2026 15:18:12 +0800
Message-Id: <20261202071814.2318525-2-zhouhaikun5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202071814.2318525-1-zhouhaikun5@huaqin.corp-partner.google.com>
References: <20261202071814.2318525-1-zhouhaikun5@huaqin.corp-partner.google.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BOE-NV122WU0-M40 the enable timing required 50ms and disable timing
required 100ms.

BOE NV122WU0-M40:
edid-decode (hex):
00 ff ff ff ff ff ff 00 09 e5 02 39 00 00 00 00
29 24 01 04 a5 1a 10 78 03 04 83 9b 5e 57 94 25
1e 4f 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 9c 3e 80 c8 70 b0 3c 40 30 20
36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
4c 10 01 0a 20 20 20 20 20 20 00 00 00 fe 00 42
4f 45 20 43 51 0a 20 20 20 20 20 20 00 00 00 fc
00 4e 56 31 32 32 57 55 30 2d 4d 34 30 0a 01 a7

70 20 79 02 00 20 00 0c 9a 0e 00 02 39 00 00 00
00 29 1a 00 21 01 1d 44 0a 6a 06 80 07 b0 04 80
ae 79 5d 85 e5 91 5a e2 1b 02 35 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 0f 72 02 85 7f 07 c7 00 2f 00 1f 00 af
04 3b 00 02 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 7c 90

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 95c56226cedd5..7c23f34dbe566 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2181,6 +2181,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388c, &delay_200_500_e80, "NV116FH1-M30"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ae, &delay_200_500_e50, "NV140WU2-M70"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3902, &delay_200_500_e50_d100, "NV122WU0-M40"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
 
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
-- 
2.34.1

