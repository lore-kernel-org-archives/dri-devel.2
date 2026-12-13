Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ABD606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cjlvM+yA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C68D810F880;
	Mon, 14 Dec 2026 17:23:42 +0000 (UTC)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 094F810E599
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:26:00 +0000 (UTC)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c55e81a5ecbso219639766b.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157558; x=1797762358;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
 b=cjlvM+yADILkYWtqRQ3tJa2aaMqEbPxEGKEz/3NF36iOf9TchbuH93I1TyL0F99Dqg
 lOornpfTZSLYdySEOTJAjGG3gIoG0qiylmC8ZNL2Bt3q9lT8bXpq1DYaUCAEiSLLrgFO
 2qfwmpq/4pUyetch2Ve64i83oX2e0dcljSb23OKNcYWvRX3Bmr4cP+F+66o0NftybYFK
 JOy4nG93tH3/+xaObIgff5r5BeCUrIcjAAJ/kcZ3Gxhe6FOZEH+zsS4eLh6s/XrrlAAc
 Ms4f2w35wF7jrqGett2H3ZNv23UaFmz9ry9cYUFzNCqt44K7/b2EH/SZzq7ybSsAfNHf
 2s9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797157558; x=1797762358;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
 b=tU8kM3qXSVKkrcE+oIVXIcghuM3sAZq0SEnQzsc3y9F/18QWJQVHKXoxfaNXqAMfqW
 y2DvMD+nP3DorSOTrW8n7vqCgZzUJB8c2+UENYBrjnFiogx3/chR9mYhjCeXMEQb3JBh
 P0ZPYSO8qkNYqhdc0RJNo7ALz9boE+ZhqAjChhX8Vo17IaM6lGrqFsvFAVbqVnErZsWc
 kCo/tmkSlKUVjBlHMkV7UjvcfreMstpGTwH91G/sWwF0isxzuBnGdHhDlZ0V04lIVr5G
 Nq+oXCnaCA3xaoFJj2f/uKedKZdPvIIVJ1VhaitgGqWx0NVaL4xBIhSg9KvbTnzSjZtu
 JHqg==
X-Forwarded-Encrypted: i=1;
 AL+hErEEOtX8rwtRNvKDtF9ks0+29U7aspTUsOHg6kQt1xwqIyYxguPeMtP4X6hPkHW6OwUso7wWCy/HiMo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9U1WoHx1pGmYgoEqutfBDtQC0pdtCmhX3RJ1XFvQk0+Ccnc8u
 rWyxeWmkucnXdFVsz7HYqUMLJaUKYu7hzborBHi5PdIMiMpTcpaIBpknMBBsWbOL8EY=
X-Gm-Gg: AZFdTZeOxFr3marVtPHCha061k+oGFCTch40rYUh0vo3u0uOjv8bFCzs96yv+5ljng5
 NIesTEZVL166rJhw3bF8/X23O5p74BdqOSh5/ruNp6cyqqqdIWKSFarYXDTbrrHYXhNTuPTB8oG
 545M5JFsWUDn6OSheLGq+DuMCRo0s1QsObINGtPBdNYa6NuzE8rOqmhZiKFuQee0KsSgd6Yw0xu
 oKZADKX723Vy9GkwxezfUdrm+LrwHf/N5jjMEOT/9LXTIJZQgLgFoCniFaDp72m+xDwTaTH+bI4
 TZnPNMKP3ESxpzwJ4ZfhFnrvRxNY6QoBVnhZpBUoW8jSoGR9wLSouhSCEAi6h8sKhPYIfbOG8ED
 MrjuBReUBKSXqbq9rIdu948rjDji4W/v0PCRINW4V0GeZ/ztIBZVorB5TQOV+q3URmYjVdr8mzu
 OYZU0bmPjT0+vyLiI4PHJM+9PpHMVV0QhCvnu5WSzrgIAO2LEKfLQTIILkTUg9K/41+L+3u42X/
 Fh/LI2Rpl4UXNLLZ4UKb+OYRIcmxtMaqrR4LyD8nvRx7K714f2RSklYEewG3i+Ynn/UAtC15ngJ
 LHKYnMQ7OLB7Q5vgSY9wM4Vy
X-Received: by 2002:a17:906:730f:b0:c55:78a0:cf5 with SMTP id
 a640c23a62f3a-c55f39aef10mr195321666b.36.1797157557909; 
 Sun, 13 Dec 2026 02:25:57 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.25.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:25:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, lumag@kernel.org,
 jonathan@marek.ca, freedreno@lists.freedesktop.org,
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH 0/2] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Sun, 13 Dec 2026 13:25:47 +0300
Message-ID: <20261213102549.870390-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Huawei MateBook E Go 2022 LTE, both DSI hosts bound but the
panel displayed noise. Selecting the v4.0 PHY configuration restored
readable 1600x2560 scanout at 60 Hz. A probe-time PLL warning remained.

The generic PHY binding already covers this configuration, but the
SC8180X MDSS binding restricts both PHYs to the v4.1 compatible.
Patch 1 updates that binding and its example while keeping the old
value as deprecated. Patch 2 switches both PHY nodes to v4.0 without
enabling them. Can both patches go through the Qualcomm tree after
DT and display review?

The visual comparison used local overlays on Ubuntu mainline v7.4-rc3.
A separate RAM boot on linux-qclaptops b46f2b89ca3d used patch 2
unchanged, with both board PHY overrides removed. The live DT showed
the v4.0 compatible on both PHYs. DRM reported DSI-1 connected and
enabled with an active 1600x2560 mode at 60 Hz. This second run had
no independent visual check.

Host checks covered the binding and the Primus and Flex 5G DTBs.
Neither board enables these DSI paths.

An OpenAI coding assistant compared the sources and hardware records,
prepared these changes and messages, and ran the host checks and
the automated RAM boot.

base-commit: 90a44fb36062b767370792952417b1bf5ba729dd
