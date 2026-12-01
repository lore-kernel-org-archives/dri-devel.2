Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82598606A32A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kZhbg9YW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8E7D10E012;
	Tue,  1 Dec 2026 04:06:29 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4780410E188
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:06:24 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so21908025ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796097984; x=1796702784; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=t1Q+trVXjkDAoFert0TsYSYpUNsWsbWfHoKxlFqUn10=;
 b=kZhbg9YW0BCnxMwJdG/hbqXkRGrq3o13HI0meYhiEet7jpTSC3HCXiBeiJUN/eXwBc
 15zS/aBtTtN7tAGT8yX3rNcnPWOD4kWNFo2/NaDCtmN5e+iZ1EmI8i0liVDiGNQucW4a
 yIj+iBMmiYHbVLpCR4MnSXKRUf2hOs38zrqboK8CR/yjm+NWmgSzG6+nKNRYwQEcPH6I
 YfmHGnMHwgnFzzYt43hD1INvSjbHEfTKeKZvCg7eMF/SCpwQ3cBqxpkW/Szh7PuqK7ws
 EZZa1SgmaF2/NpArEeNF+REknHIgRS6ap1QyqYhSWp4uGe5kCh77AWapemyAu8mBngwf
 sLJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097984; x=1796702784;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t1Q+trVXjkDAoFert0TsYSYpUNsWsbWfHoKxlFqUn10=;
 b=Zqkm8K5kO8TjnqhBGipxsJmIJ0kT9IE6GACCTWL5dTD1tvgrpDnh+//UiAffbOCnNL
 5HSwMxXFA6VaNOvIT7i0WjsHWHR2Rmk+DBe79kqhF2W4pAjFYegM3l6wR7efuHFnw0D7
 ScjpbwR2Z8HaWp4RfsAFtb07FyZTp6UeSIhB0a8HsCdI9mqHJ36gnpKWEKDAvm3sJ0wA
 R4iOalIA1goa4VDlGynuEICjNLz3hG47tFXow3OacMZj8xgKrDFEkQseBYm3/WS/LRg3
 bThqSVWOcD9GHQeY1HSC/QYRXEI+C+43AVaK/W/bBzADGkP7PlMest+Te/iqE6GqDT4Z
 Uyuw==
X-Gm-Message-State: APuU4Z/4Cv6dvGoR3v4/PjBV+t1kSsY5mU1mRaZcpU/xJf5su0XpB0pb
 k9U2vm08zin90MMuaYA2lR5tvg7uYSgeT2KPauzXYY4dihHHX4fM8+wchOnJBLxzdvQ=
X-Gm-Gg: AZFdTZfdz64Mv/F+03jUvSJMjuTohwXI2SJnSiv8H0Z7iwPMYW0ut7/mNREywD2DfE4
 fg2x+8msJFMo7RciIefEZb08unYA13ShI4eeLqOaH+5BQmiiFtZZ6innEXRq3+u8oY10hQe0jLz
 33owmCfHfqUdR/Ha8pZeVgu+ZUjB4TER+zXUGbisqB32V7Y8/huJ0Hm6jvtJQmqfrXlFWfOaxZG
 1c92W6/ofS86iXoPe3cFS7rr7Eqqjgza4RDlkJAg/8ujO33Osd8YPwKFdAtdjH+TrfQKJm3mHtx
 iiq+hySig9yXeQ338/7+ym3GYM5LBh7pX6lg4KIQO9UeKWwhxKINr0w5V6nrVBXrdYE4MHzafvm
 lq4bfA9dHxlkk54rZ4stYsvm48YuChzbAMa6PKgzofQeWtjx2GC7tkkTzZ/2bCgr5a5U0i27S4K
 rGuLMbQs6BN6Zoz7E+SfwR04x/sD23eEsYE/2beT3J9PJHD+X8HPHJf5EYROOlk38DZpjRGAW3Y
 B+RNwx55XynqRPfittnqxACJA2gUX/0cwDx7fUVcsgDr/FMT+yttcLFqzIJyxedMpS5RXJI86pZ
 oJ4osprHehFp1mqtOAOS6AgUjqxfIPVgg7MIw74txE+1kXnvvreRBnX2Z0hEhDVJ+w0Yo0kDjL2
 43hLi6yvNeHudDO+ZZiwtqs6sOg==
X-Received: by 2002:a17:903:4586:b0:2df:9655:fe24 with SMTP id
 d9443c01a7336-2f03f14540emr329123875ad.30.1796097983657; 
 Mon, 30 Nov 2026 20:06:23 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0dc0f8sm174246255ad.27.2026.11.30.20.06.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:06:23 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 daniel@ffwll.ch, airlied@gmail.com,
 Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [V2] drm/panel-edp: Add edp panels used by mt8189 Chromebooks
Date: Tue,  1 Dec 2026 12:06:14 +0800
Message-Id: <20261201040614.570131-1-zhouhaikun5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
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

Add a few generic edp panels used by mt8189 chromebooks, For
BOE-NV122WU0-M40 the enable timing required 50ms and disable timing
required 100ms. For CMN-N122JCA-ENLC1 the enable timing required 80ms
and pre_unprepare timing 100ms. For CSW-MNC207QS3-2 the enable timing
required 50ms. For HKC-MB122DS01-1 the enable timing required 80ms.
For TMA-TM122VDXP01 the enable timing required 80ms and pre_unprepare
timing 100ms.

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
 drivers/gpu/drm/panel/panel-edp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 95c56226cedd5..432c5754e4740 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2181,6 +2181,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388c, &delay_200_500_e80, "NV116FH1-M30"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ae, &delay_200_500_e50, "NV140WU2-M70"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3902, &delay_200_500_e50_d100, "NV122WU0-M40"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
 
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
@@ -2207,6 +2208,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x117a, &delay_200_500_e80_d50, "N116BCL-EAK"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1247, &delay_200_500_e80_d50, "N120ACA-EA1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124c, &delay_200_500_e80_d50, "N122JCA-ENK"),
+	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124d, &delay_200_500_e80_pu100, "N122JCA-ENLC1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142b, &delay_200_500_e80_d50, "N140HCA-EAC"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142e, &delay_200_500_e80_d50, "N140BGA-EA4"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1441, &delay_200_500_e80_d50, "N140JCA-ELK"),
@@ -2231,6 +2233,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110a, &delay_200_500_e50, "PNB601LS1-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110d, &delay_200_500_e50, "MNB601LS1-8"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1110, &delay_200_500_e50, "PNB601LS1-3"),
+	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1206, &delay_200_500_e50, "MNC207QS3-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x143f, &delay_200_500_e50, "MNE007QS3-6"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1448, &delay_200_500_e50, "MNE007QS3-7"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x144b, &delay_200_500_e80, "MNE001BS1-4"),
@@ -2251,6 +2254,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d51, &delay_200_500_e200, "Unknown"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5b, &delay_200_500_e200, "MB116AN01"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5c, &delay_200_500_e200, "MB116AN01-2"),
+	EDP_PANEL_ENTRY('H', 'K', 'C', 0x3601, &delay_200_500_e80, "MB122DS01-1"),
 
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x048e, &delay_200_500_e200_d10, "M116NWR6 R5"),
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x057d, &delay_200_500_e200, "R140NWF5 RH"),
@@ -2295,6 +2299,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2094, &delay_200_500_e50_d100, "TL140VDMS03-01"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156VDXP25"),
+	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2161, &delay_200_500_e80_pu100, "TM122VDXP01"),
 
 	{ /* sentinal */ }
 };
-- 
2.34.1

