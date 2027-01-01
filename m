Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36DF606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyq3HH62
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69DEE10ECAE;
	Sat,  2 Jan 2027 10:51:54 +0000 (UTC)
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com
 [209.85.222.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 902FA10E4FF
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 17:13:39 +0000 (UTC)
Received: by mail-qk1-f173.google.com with SMTP id
 af79cd13be357-952863b7614so1377554585a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 09:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798823618; x=1799428418; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:subject:date:cc
 :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
 b=qyq3HH62vQBADWPuRKc7hX/8IeP3UYguMCmRmHbBS5qInrfMTsvgXZBvDS0qSF9nZ3
 fWebEeUzEWhA2K36lb1F3mGeVHUvzsJ3RAfIGtHVSWTaX1Xog3mFXAoMMQc3PQJjuivu
 btpV3a24Q6mR7Ib0QwUUE/i6RS2mAvf40x4FK4I9SOHcPSEATL/QqHnvQNlRS+ZFaE0C
 0Z3NghkwHL3S5oKqUISW8BD5zhsXkc+WCTYXRhJFCLVjfIkt1akHm9uCVooTlz7xpnR+
 Q1jxtqa+AgpVY4TzdswR5BK9zeHYRALeuFJ/LatJtg1nf2mFdc2S9Je3jUigliGJesvU
 1BmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798823618; x=1799428418;
 h=content-transfer-encoding:content-type:mime-version:subject:date:cc
 :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
 b=JrhymkGT891/2iG5j7sR9RMDB8TMzuU4ch91ihjC7Jnpv2JpfFaFdwnFvpblMWB6LB
 C1170hO2pJ28/DZIkpAyME+pt/PSC70ZhZrANI5DIuARRudWMoTKFs8PoCut7k2Vc77s
 4Xh8rMJHU0VEGOLn0ocAdOq7tbFp+dU0mR4csrw0DXe3e8H6thOKDjBK55+9VoUEDQEc
 c7T8i/De1BvMZXKu2CXYoe6Yk1/BwP50cMbniQ7VqdOOn87id53L19iX2xi0ek0BHqB3
 oP7lqQBffx3+EIPY0009ldfh6MiodJN/RUkgV4VSRYczbyxXyBkLJ5nthPdOZLZ0InU7
 yOUA==
X-Gm-Message-State: AB4q+uFFju4tcegaC401n8zGwrOWssyMTkTeDUnoNauaHAr7IiQXrpHy
 oD/BvbTKAXGgafuQ9Z7flamp7ypBQNtdPPVMYv955iU985BEauYVJ0yz
X-Gm-Gg: AZFdTZdJPt/P8PoGkiIaO3DQXyTyt9mb3sFaxsvBf+OmkZDHvgMEcgt0XtJQF93yl1u
 SQHwIZp42X81Zj5yk79vNH1y3ZoFuWxls+5qSUMCdeE2GFZDNVxwU3EFnmFMxE3r13nFmWH7nag
 A8QFCQRdR4uMm76BK89Y+Gk9lNlIW8jPDD5Zk0wUCDjyyJHNGvueYVlTIWaMdnp52WT8C7UrNlV
 oIHfat3/o1IOZ2jIzguJkTReqTA4P+opZMxM5mXWU2ZlLH4BGUtPvOZPwp8ulZ1aYUWq+kQyTQD
 0BsP+GSbiqKeW5o4NK4vWngQ+Q7Nh0KkS4b+YKhgyyPEBCWSCp9OuR3219XQ69RxAAI+mC0677A
 qgLyEdEW8fm8wJ4g5vi2jx4Wo3XMtcQcFj62QS2TAmSvaiHoXrSRbcuOC2HL/hT6eTcWRM7shg5
 zdbQO0rSCNC//vDx9p3XzVTrAkY/FM4FsPwHTCbwuBVpPhMAFHGtENGlPxLLBPUnc4bySG/nNIA
 4Bp2UILEoYtr5oCYEuFLPT73Ew/EYt2Ueliy81d1LlLX6r5xlXZMEPaStjEyPZUVfbn+vKWWIHb
 IhtivshVmSPd1M0M0nWugHxtU7N16SatstODrHIYyv05tFODY7bWjlvZxVBVp4viJK5allLErst
 TcA==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id
 af79cd13be357-9562b5549c2mr6007732985a.15.1798823618317; 
 Fri, 01 Jan 2027 09:13:38 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9659dc0e2d7sm1066851885a.42.2027.01.01.09.13.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:13:37 -0800 (PST)
Message-ID: <af62689f06ab32d1b21c8b429a7ef6e9.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 17:10:02 +0000
Subject: [PATCH v2 0/2] leds: qcom-wled: add support for PM7325B
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2 of "leds: qcom-wled: add support for PM7325B" (first posted 2026-12-27,
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/)

Changes since v1:
- Split the DT binding change into its own patch (dt-bindings: prefix)
  ahead of the driver patch, per Documentation/devicetree/bindings/
  submitting-patches.rst.
- Rebased on latest mainline (4282ca8931bb).
- Ran scripts/checkpatch.pl and scripts/checkpatch.pl --strict on both
  patches: 0 errors, 0 warnings, 0 checks.
- Recipients regenerated with scripts/get_maintainer.pl on current
  mainline; devicetree list and DT binding maintainers added.
- Patch 1 explains in the commit message why qcom,pm7325b-wled is not
  a fallback of qcom,pm8150l-wled (different peripheral offsets and
  interrupt; the pm8150l compatible could not match and operate the
  block correctly).

The PM7325B/PM8350B PMIC (Motorola Edge 2021, "berlna") integrates a
WLED backlight controller sharing the PM8150L WLED5 programming
interface. Patch 1 documents the qcom,pm7325b-wled compatible, patch 2
binds it in the driver. Tested on Motorola Edge 2021 with a downstream
v7.2.9-based kernel carrying the same driver change.

Leonardo Brstilo (2):
  dt-bindings: backlight: qcom-wled: add qcom,pm7325b-wled compatible
  leds: qcom-wled: add support for PM7325B

 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 drivers/video/backlight/qcom-wled.c                             | 1 +
 2 files changed, 3 insertions(+)

-- 
2.47.3

