Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F3160A2608
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qhRUCjQq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9749810FE5D;
	Wed,  2 Dec 2026 07:19:16 +0000 (UTC)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DB6F10FE8B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 07:19:11 +0000 (UTC)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso7117066b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 23:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796195951; x=1796800751; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SdBbl7r28xpb+hGMjAeA6rP8V27pdWmSy/q1qurRONk=;
 b=qhRUCjQqN2sPI0VKEXNhMXFHgR8tIdHmPsU48Ochs1ey5dFdl6q2IWm32Iv9sAhyK8
 vIp8W8COgB4lk+Csn2cj5TH21JLpAQ2LnYbYtB2YIg76hrDwu2YErW6DEacQtmyS3m3j
 XUfnyCmwutqpLz+csEpv35jhBgKYO5XCOazRee8O/HkBqnzEopI1LjcOUAkaarBBKCjk
 U+Q3iSiu5OF/+071v74aW1WeAiqvNh2V9dmF5jSUTK1sL+kLYw0Ed+saKkA3wjCwap20
 K1hjNnzjcZsYaW+IuTRN9o1lSVbWH9IlCb0jQrSwTIlohxVTfYWjNQJsK5n8Wbxbk4K9
 YCmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796195951; x=1796800751;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SdBbl7r28xpb+hGMjAeA6rP8V27pdWmSy/q1qurRONk=;
 b=dQNYiB/08qumWxzTmGFQmqiT2/2q1Q9ZmWBtY4om+ySVV8TK1BXaR58IsSyd8HV6q4
 fhUbQjlpYCveIUWn4XdIuLapVKUk+QsV5JbmgYvJymIKSxcE+cFhQDTyQcU5WVWIsDpl
 E02WZamX3bDTJriGPonEzpu9Cx+BoHSOED8Q092RNSymN2wyrCXMp+VZFVYun6fwOMX6
 1gNzBOgGlQna5+nPt3+xW8FGW6V+Td1QH1kwuCN1c3kNke+MOzzUo8jGGZpYANrLlR9B
 qinTMnb81i8VHigq1p26q7exYRcw1dvQ0fCs7QAtYBb75NOxoH56yxGqcGmGLchlB2EF
 aTgQ==
X-Gm-Message-State: APuU4Z8kCV+CzlKX6yIWElz4Sak4F97gpzteUku+fP+mYaKEppwk3/cc
 yETLIUc0k26faVwnSgqaIM53q/1TMWkhWwdO7UjsfscRz8T+xfZGH9Mfj87vQyNekwY=
X-Gm-Gg: AZFdTZd9RejfIhjjvTyPG1Oc71M2QkiHF0R3YCRkdGqAUVJRgArrLQRk3tcOtB5lZbM
 KBZH7qQzdeiI8JXV5J7vCOKUHLtKgkAMPqrHA2PT8CKU47h8YFPanmXxySeVynhWKQ4wog8Kz2L
 z+52111ufuO4FXKBWasI0blz952N5Cjvf/53OwCKJATYXVqgyqv430hyiVWjRGQT8FLHYJVm0H3
 cqHP+ZxUq9akMQMWZLvJjCBauebBQOV7VrTFuP64zoItUdxV2iiOwyJDbK4tocjaKJVTYgUazq2
 mEsue6pX23THl0jpktRBxJNq24Ah6mjQHdr6e5IlDtptCmzAulU6RHH+DuLTBQ7z1wfn3O3zvPD
 YByDeqazvowsDn14OtLNdZJjbCiXXIUTVHMbkA48UCVTL4/8uoQCfLgW3sVbVWFOQJ47Z6tpwBi
 c8TsEvun/eD0h7qv/rbz/vXvw1yHt/5UIN6eQkG/v9NC56vMLymlqD0tCYbt2Mbqw9xJDphaFIv
 Wsa9m6QsPqwfgz2RiuTeXnj0hEG2AxyHF8yGxo8ogJ5gMgXqZc4/IYUNL4RQjLUOQxTDjRNt9bW
 7j7ytkJqyUh1e1JGZt5AimFQ/RxMsFoeTalcWEe9vTKgvnOOX8q5WKJYDw4IFT+nK7PwAccvINm
 cIW+8
X-Received: by 2002:a05:6a00:ac8:b0:899:529e:dc9d with SMTP id
 d2e1a72fcca58-8c8792bf45amr27368821b3a.1.1796195950656; 
 Tue, 01 Dec 2026 23:19:10 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm21300663b3a.52.2026.12.01.23.19.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 23:19:10 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 daniel@ffwll.ch, airlied@gmail.com,
 Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH v1 2/3] drm/panel-edp: Support N122JCA-ENLC1 and MNC207QS3-2
 edp panel
Date: Wed,  2 Dec 2026 15:18:13 +0800
Message-Id: <20261202071814.2318525-3-zhouhaikun5@huaqin.corp-partner.google.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For CMN-N122JCA-ENLC1 the enable timing required 80ms and pre_unprepare
timing 100ms. For CSW-MNC207QS3-2 the enable timing required 50ms.

CMN N122JCA-ENLC1:
edid-decode (hex):
00 ff ff ff ff ff ff 00 0d ae 4d 12 00 00 00 00
1a 24 01 04 a5 1a 10 78 03 0a f5 9e 5c 52 8b 24
1e 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
a6 00 06 a4 10 00 00 18 00 00 00 fd 00 28 3c 4b
4b 10 01 0a 20 20 20 20 20 20 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
00 4e 31 32 32 4a 43 41 2d 45 4e 4c 43 31 01 a9

70 20 79 02 00 20 00 0c 44 93 8d 4d 12 00 00 00
00 1a 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 80
df e9 5b 26 85 8b 4d b2 1e 02 35 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 94 5a 02 05 7f 07 9f 00 2f 00 1f 00 af
04 23 00 09 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 8d 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 78 90

CSW MNC207QS3-2:
edid-decode (hex):
00 ff ff ff ff ff ff 00 0e 77 06 12 00 00 00 00
10 24 01 04 a5 1a 10 78 03 8a d5 9c 5e 59 90 25
1b 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 ae 3f 80 18 71 b0 23 40 30 20
36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4b
4b 11 01 0a 20 20 20 20 20 20 00 00 00 fe 00 43
53 4f 54 20 54 39 0a 20 20 20 20 20 00 00 00 fc
00 4d 4e 43 32 30 37 51 53 33 2d 32 0a 20 01 17

70 20 79 02 00 20 00 0c 40 8b f6 06 12 00 00 00
00 10 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 80
c7 f9 5d 9a 65 90 5a 22 1b 02 45 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 cc 7c 02 05 7f 07 17 01 2f 80 1f 00 af
04 22 00 02 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 80 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 51 90

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 7c23f34dbe566..8b91cb56f7d37 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2208,6 +2208,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x117a, &delay_200_500_e80_d50, "N116BCL-EAK"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1247, &delay_200_500_e80_d50, "N120ACA-EA1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124c, &delay_200_500_e80_d50, "N122JCA-ENK"),
+	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124d, &delay_200_500_e80_pu100, "N122JCA-ENLC1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142b, &delay_200_500_e80_d50, "N140HCA-EAC"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142e, &delay_200_500_e80_d50, "N140BGA-EA4"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1441, &delay_200_500_e80_d50, "N140JCA-ELK"),
@@ -2232,6 +2233,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110a, &delay_200_500_e50, "PNB601LS1-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110d, &delay_200_500_e50, "MNB601LS1-8"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1110, &delay_200_500_e50, "PNB601LS1-3"),
+	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1206, &delay_200_500_e50, "MNC207QS3-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x143f, &delay_200_500_e50, "MNE007QS3-6"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1448, &delay_200_500_e50, "MNE007QS3-7"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x144b, &delay_200_500_e80, "MNE001BS1-4"),
-- 
2.34.1

