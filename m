Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698D960A260D
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 11:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CxOAyk9H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA6AF10E67F;
	Sun, 29 Nov 2026 11:37:44 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 962C310E6F9
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:37:34 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso4325376f8f.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952253;
 x=1796557053; darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ddxZsXCeqw+0jgWQucJqtSUk4G/D5iTjYdy3ouKrvMI=;
 b=CxOAyk9HKD9AU7Ym58IogtZ4UbQxc+hBM2J328Vpbl8M/7Ne4jlg6vvXK/97DRCaCF
 Xeisbh6tntSVcDvRCWMcBTaynbQZuQpNiXvT6TDFenWLc+0mTtL2rc0XJPYghDKpILzj
 GJlx7BDhTU7xSI18o1DN0i20oMNHxpb2RU+fgU84DE835eUQyDAeeOaIO9xDn1reiA2Y
 SK1XV1qY3g+VoVwG3B6wkk9v0ONciZoafpo4i3b2JYx86Ehj7fio0FQtkwtSuncN9TAa
 4XxkDCmCnM03t76Pd0bHSfyHiOxTY4pvaNEBqloP0Xd+FoL1UNXqUdeH1DnTZMNDJsBl
 R9Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952253; x=1796557053;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ddxZsXCeqw+0jgWQucJqtSUk4G/D5iTjYdy3ouKrvMI=;
 b=OVS567WTHa657FJ2v07JdJN7gtSvTUseMabU0W+xZfNsC8f43kYXvvg70k6ZvDzw13
 j0MT42x7cDxLr2b9eQkZ+ChGakuJUQ3U1LoNHuKGEcyU4yDF4B6TSlWOdL4ENqF++hPs
 udgZ9dmT/tnwSQzl+hMpXA9R+/jkHKeoluUNqoliIPxcoVLFwfAIRCC9b6vnZxZ9Gb4J
 aZ/Y1P9ckhnaLGkMsqzTmfsE3wrpIX+1484xih7rYU72/Q9jX3PNy75L4FCWauuyaNLJ
 szZJPflT9a74Z4Y5IjMVkmk0/LOQHMzN67WM/kXsMW2nQfMkiiAsBLVt/7QICy0epGp0
 iRcw==
X-Forwarded-Encrypted: i=1;
 AL+hErGs5Z0AhRXjln8Lve02zMAWtv998djSZ80DMAInpNnFW7wIdOKMMPlI0TZyNgrw0NclGcvXQ15v0Yg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8KfSNl/pFIdopO/WcMdT6ecAmvAbr1lQKA5/OITGULDr0oPJow
 UpilN2E82yFHS12+JqH12TkTfk3SEUNDAej+IAHKNbD8lJkN/JHdiBetHbjGlWZ9iQw=
X-Gm-Gg: AZFdTZdqpwMJB0eMK9FrFQlTfyBZZJ8xLW9PI+sYBQUZqc39uh3Js8jgrpx1VLjayaU
 QpuU4/rSI6m5LcgnwMXBJoY8k5bUv++vjnnZlKuSJZuM6X0Q+BltJLZvH+K+bLHP3EsUv6N8TKl
 2uGZQW5qXIdYAdQL9rXpekScRsBGRpzOq5PhnekEXbAKA9+IB8DudrNdajcDKKCgmttBZSa+awi
 SVKfNOv9qyccDh4e8q0u0xXqln8+b4a4c6aIafKudDXuzAj9sFyEYprgZvJ+rKZG4J2lermISVg
 N4IN7wZzo3oaPA9WKdCwAemOssf2w1WEBTEt8TmERLv9erkIgtlcO39V0WLpBIvGSEOvgLzX9FB
 A/OMwnMTicFTN/S5P+xYGWbNKxGsYkckWHrSvIpnu1jnX/iTdqVW+z3awTPwgsOsQsC1Y7t4Cr7
 cGUfdomjwJSYKwgNaOB1b5Zk+HTn1rpMU3qUThWyZULFF344q0L9YxAxrLQh7Y/ZBv3UvVjpW/k
 FyShCMFgLiEGzmHwkxCvJaEv743CQZkJJswKVxQtTtPaZHFsbX+6qqMVIjec1KiQ4YCGM2oOEbD
 C09zBMhDQ1zVru0xd53te7tMmJLDGquntmEVyYtZ59LFWLvJ7NCNyWX51MJjUo2DUawA0c8x1pJ
 UyeXbkFKA1sy+tKh8JWRsIGu4500mk2Qf8UjzCZy7IYKe3j+e+RMJlzQRdoAvFbdQkrPJE/E=
X-Received: by 2002:a05:6000:4a0e:b0:48b:451:4f19 with SMTP id
 ffacd0b85a97d-4abb7971c1dmr56505853f8f.51.1795952252982; 
 Sun, 29 Nov 2026 03:37:32 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz.
 [46.135.55.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:37:32 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:46 +0100
Subject: [PATCH v4 13/14] arm64: dts: ti: k3-j722s: Add the AUX L2 SRAM and
 DRU regions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-13-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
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

The DRM accel Thames driver maps each core's auxiliary L2 SRAM and the
DRU's channel registers into the Contexts it creates, so the DSP nodes
carry these two regions besides the L2 SRAM, and the bus gains ranges
for them. The auxiliary L2 is 256 KiB of SRAM in a 512 KiB aperture; a
read past it faults, so the reg entry covers the SRAM only.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi | 16 ++++++++++++----
 arch/arm64/boot/dts/ti/k3-j722s.dtsi      |  4 ++++
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
index 5a5b9a1bfd9e..b6c951a1dd74 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
@@ -385,10 +385,16 @@ main_r5fss0_core0: r5f@78400000 {
 		};
 	};
 
+	/*
+	 * The auxiliary L2 is 256 KiB of SRAM in a 512 KiB aperture; a read
+	 * past it faults.
+	 */
 	c7x_0: dsp@7e000000 {
 		compatible = "ti,am62a-c7xv-dsp";
-		reg = <0x00 0x7e000000 0x00 0x00200000>;
-		reg-names = "l2sram";
+		reg = <0x00 0x7e000000 0x00 0x00200000>,
+		      <0x00 0x7f000000 0x00 0x00040000>,
+		      <0x00 0x7c460000 0x00 0x00020000>;
+		reg-names = "l2sram", "l2aux", "dru";
 		resets = <&k3_reset 208 1>;
 		firmware-name = "j722s-c71_0-fw";
 		ti,sci = <&dmsc>;
@@ -399,8 +405,10 @@ c7x_0: dsp@7e000000 {
 
 	c7x_1: dsp@7e200000 {
 		compatible = "ti,am62a-c7xv-dsp";
-		reg = <0x00 0x7e200000 0x00 0x00200000>;
-		reg-names = "l2sram";
+		reg = <0x00 0x7e200000 0x00 0x00200000>,
+		      <0x00 0x7f800000 0x00 0x00040000>,
+		      <0x00 0x7d460000 0x00 0x00020000>;
+		reg-names = "l2sram", "l2aux", "dru";
 		resets = <&k3_reset 268 1>;
 		firmware-name = "j722s-c71_1-fw";
 		ti,sci = <&dmsc>;
diff --git a/arch/arm64/boot/dts/ti/k3-j722s.dtsi b/arch/arm64/boot/dts/ti/k3-j722s.dtsi
index ca10c6904b69..6c0d2ee94290 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s.dtsi
@@ -185,6 +185,10 @@ cbass_main: bus@f0000 {
 			 <0x00 0x78500000 0x00 0x78500000 0x00 0x00008000>, /* MAIN R5FSS0 BTCM */
 			 <0x00 0x7e000000 0x00 0x7e000000 0x00 0x00200000>, /* C7X_0 L2SRAM */
 			 <0x00 0x7e200000 0x00 0x7e200000 0x00 0x00200000>, /* C7X_1 L2SRAM */
+			 <0x00 0x7f000000 0x00 0x7f000000 0x00 0x00080000>, /* C7X_0 L2 aux */
+			 <0x00 0x7f800000 0x00 0x7f800000 0x00 0x00080000>, /* C7X_1 L2 aux */
+			 <0x00 0x7c460000 0x00 0x7c460000 0x00 0x00020000>, /* C7X_0 DRU */
+			 <0x00 0x7d460000 0x00 0x7d460000 0x00 0x00020000>, /* C7X_1 DRU */
 			 <0x01 0x00000000 0x01 0x00000000 0x00 0x00310000>, /* A53 PERIPHBASE */
 			 <0x05 0x00000000 0x05 0x00000000 0x01 0x00000000>, /* FSS0 DAT3 */
 			 <0x06 0x00000000 0x06 0x00000000 0x01 0x00000000>, /* PCIe0 DAT1 */

-- 
2.54.0

