Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDEC606A338
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Fy8/nJK+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BF3F10E0A0;
	Wed,  2 Dec 2026 07:19:19 +0000 (UTC)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 174F810E0A0
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 07:19:14 +0000 (UTC)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8d2d4cdb478so2719087b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 23:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796195953; x=1796800753; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bjkVGTGIBACr/UkrJJr4l/nJ8dqhDJVPg6RBue7+7bs=;
 b=Fy8/nJK+JbDKgI/7VmzyB6m/wFmReCIXwbVlRsm9noF2bw1gMLUsSwlh4HMgbh/Rhj
 5OeUwn+3WGsmhJ/26dRmlpGvM2A/KAQJR1xKNmBDfHFJXE138nmKRniInkjZmPmGKfmE
 damn5Yncb8y/NvVFdXmt+zvFylnRSn+wlKP3cJb1417NPytUbkPKoNiKKwLhc9huLGvR
 QGhbjSMlxQJtEz+tGk4As/KmQYErxvI+zvbmzjIbnpHcSg1O7q0H+jqkdVlZESn0aRiu
 M7eElLD9eX0NxZ98vAuH4ECK26eAQq9TmlZmHTfQF9hYGGpxspnyZhiKJxX3arSKfpMU
 EScg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796195953; x=1796800753;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bjkVGTGIBACr/UkrJJr4l/nJ8dqhDJVPg6RBue7+7bs=;
 b=bZsGZd4PRlSVn/MZ49aDcW9bgRk/ktA514dPfyo+oHXTLOWAPjlIWD1b2s24eJJcAh
 8qsTmDF/JeCiHzCSbZD4nqzx529zTlAcM5MYkbJk8DVSnpLFY+f8t0Lncu7JxS3daTBH
 ATOycwA2YAYmJEnac6WY+DSO1DFbifUAsst9tlq0mqiAnjzT1CdNnBesGcjhMwbme63G
 DDBmQGymRr1JKc0UE+FiHA2Joxd7vZIumXgAWIfzdgZYr2eqzi2zrN5lq5Zzcc9osw+C
 kxhqrHfdNOGVyFiS0n4zGSQdrd6O986h8xyTOQEhdJpnM2Bu46EACqsMohEze7AAMxdk
 QgiQ==
X-Gm-Message-State: APuU4Z/6VrWWPZV+V5tsrarBMMopxj+INFkDzCa2bCcRZOG5yX4oA+Vl
 41+kkI+Jh+AqjcXoKy5iX27E07qo4rstdrTgjtT2ZSDc8TZuAr2yu5YxCQxWpjnJLew=
X-Gm-Gg: AZFdTZdHYcqUBk1YXBt8w+NwfzRPDImX7zvPExQybch7g9HfUvBbe/WHwUQ8HXunPOD
 s2Cj5b/bW+qCYFgHWPHjSQ17sLsxC/YmvEoI+IeWNaznl4Kmx4Ri+C4UpMSJSrnc7+NLQU8gWKD
 eXPtoRqoi83m3mAkFOTYwHEH8ipYxauo+Urg+E7hoVVBQmDn+xVELnT3WDRpQB0si/kPt4EPola
 n2HVjNZPgcYnz6ZA2vXYLB4iERkPqB+6kmo0JfxjQZZyo9Iw4SulbExoLDnlp/h//pFj0n2pRbL
 NxMcEOxrUQritMsRma2fHVaeRA6S/GB7cpDhAvCCtdJVxCm99O5yj9GnW3zH4qMjKCoiWeJweOI
 KLGUbQFVAkEWd9918KZOGWTLO3npOqqyiA0GMdoqcSkOfyONCShLP7C9G3qitC7ANr4pmfHU50Z
 pp9IsKmM2SP90432VuXMK9BfODS2064MDZoosI97KaFzcOj0RTyIy+UgRTDIhocVMMmFZyci5Om
 LBMLUpl6+n5g827R5I9GcK+RPEILjhkDrq+aALxpWpLZx1G7koheYyqdIVw7pCc3fUZp2O4UB/D
 7y9br7si9V/LnWxkzktaDgZR2GNIguokjs+Mc5UTJXOZjvTjnpiXf5+SkhnoUbIDNkkoSGcwxVc
 aBccS
X-Received: by 2002:a05:6300:4086:b0:3e2:8b69:eef0 with SMTP id
 adf61e73a8af0-4014d25474fmr43259425637.19.1796195953593; 
 Tue, 01 Dec 2026 23:19:13 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm21300663b3a.52.2026.12.01.23.19.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 23:19:13 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 daniel@ffwll.ch, airlied@gmail.com,
 Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH v1 3/3] drm/panel-edp: Support MB122DS01-1 and TM122VDXP01 edp
 panel
Date: Wed,  2 Dec 2026 15:18:14 +0800
Message-Id: <20261202071814.2318525-4-zhouhaikun5@huaqin.corp-partner.google.com>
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

For HKC-MB122DS01-1 the enable timing required 80ms.For TMA-TM122VDXP01
the enable timing required 80ms and pre_unprepare timing 100ms.

HKC MB122DS01-1:
edid-decode (hex):
00 ff ff ff ff ff ff 00 21 63 01 36 00 00 00 00
00 24 01 04 a5 1b 11 78 03 20 85 9f 5c 59 93 26
22 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
46 00 0d ae 10 00 00 18 00 00 00 fd 00 28 3c 4a
4a 0f 01 0a 20 20 20 20 20 20 00 00 00 fe 00 48
4b 43 20 4d 59 0a 20 20 20 20 20 20 00 00 00 fc
00 4d 42 31 32 32 44 53 30 31 2d 31 0a 20 01 df

70 20 79 02 00 20 00 0c a1 37 f0 01 36 00 00 00
00 00 1a 00 21 00 1d 82 0a cc 06 80 07 b0 04 00
f0 79 5c 91 f5 92 66 12 22 02 45 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 8b 5a 02 e5 7f 07 9f 00 2f 00 1f 00 af
04 23 00 03 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 34 90

TMA TM122VDXP01:
edid-decode (hex):
00 ff ff ff ff ff ff 00 51 a1 61 21 00 00 00 00
1b 24 01 04 a5 1a 10 78 03 cd 4a 99 5b 55 94 27
1f 50 55 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 6d 3d 80 a0 70 b0 3c 40 30 20
36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
4c 10 01 0a 20 20 20 20 20 20 00 00 00 10 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
00 54 4d 31 32 32 56 44 58 50 30 31 0a 20 01 70

70 20 79 02 00 20 00 0c dc 36 43 61 21 00 00 00
00 00 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 00
9e e9 5a 5c 45 94 73 02 1f 06 85 55 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 41 66 02 85 7f 07 9f 00 2f 00 1f 00 af
04 3b 00 02 00 05 00 2b 00 06 27 00 28 3b 00 00
81 00 15 74 1a 00 00 03 01 28 3c 00 00 00 00 00
00 3c 00 00 00 00 8d 00 00 00 00 00 00 00 70 90

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 8b91cb56f7d37..432c5754e4740 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2254,6 +2254,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d51, &delay_200_500_e200, "Unknown"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5b, &delay_200_500_e200, "MB116AN01"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5c, &delay_200_500_e200, "MB116AN01-2"),
+	EDP_PANEL_ENTRY('H', 'K', 'C', 0x3601, &delay_200_500_e80, "MB122DS01-1"),
 
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x048e, &delay_200_500_e200_d10, "M116NWR6 R5"),
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x057d, &delay_200_500_e200, "R140NWF5 RH"),
@@ -2298,6 +2299,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2094, &delay_200_500_e50_d100, "TL140VDMS03-01"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156VDXP25"),
+	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2161, &delay_200_500_e80_pu100, "TM122VDXP01"),
 
 	{ /* sentinal */ }
 };
-- 
2.34.1

