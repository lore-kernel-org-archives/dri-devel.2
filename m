Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D9F606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=kYauywyo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F41710FB29;
	Tue, 22 Dec 2026 14:33:07 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F028B10EFF5
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:32:25 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so136427266b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797949944; x=1798554744; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
 b=kYauywyookpm5pD33D8LpL0flApEw8P3LjrxKWoPXHZYfaimPbw6BbbihUe1ER351Z
 Xz0sEr1JSxO0aYeDeI8HuHMSgb3Lzglf0Kc+RxGMWMnnumbw8s/5zQoNxU+Wmypoajga
 oOmSrRf6oxdFxf2mwJiSurQxFZ50oQ2ETcgjaQpozEyA34RtTW97ttlkPLWzTe2sNPD0
 A3jhw1XO+4V96vSWslGKO70Bjo9gfVMUaXKOJFRFewk8PYakwM5sHaL9tKNDQ2LYCzvC
 nbFEltIdHv7gFtN83azY+XMbPx8Ll8aoo14kptGBef6MZcp4FZZxwc78qVD6li+wff58
 yNgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949944; x=1798554744;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
 b=NU9HpdrV07NFksU/fM/UMN5cpeRKGnZjg5zFE1cfY5Akj3p9YmkEKvqv68bO4JUClv
 OhU0p9y0l2zPURL7TLemEhr/TkP4hvihnybk2806ePpLSNokG0DlAgisvAl16Pmmv8Je
 3fyGmDHkmnDQSHrdmUy3V7625aKApRS7N5++xwpR3yPd9XCPXZjfZh6Z7U/NN+qV50RG
 jMO37MC/qldskIIokezklcKfpgV+CqLWXVDNDz7RNtsTMsP295sTp435yhvS4BaR/Pkk
 4tx0JsmHKYwV0rUGeAgZb4tTCwvKrW8d7IOrGLKm5yxYT1SQxdkl2gW9H+b5E3iD89qu
 Xrgw==
X-Forwarded-Encrypted: i=1;
 AL+hErFgvUSoNhuR6UDcxMW0d59GmjizUhdRo99JE2Nxz3E2WUdXnj1ZdRoOmX0T5lIqUqChOBfhUBp4egE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHUbK3UqcOMZKwKLlHCiOBMcWV4yR0/K4xUchX6ed1zvR3Mbkpn
 dBXq8XJkGFYCQiuW6H+8ZUkU5Fi2wJClFIla45aJP3d/7WqwGubUv98IKNwOrG3sLiA=
X-Gm-Gg: AZFdTZflMv+ALMN7saIE1FBK/loOzRumL2LxI0Kt8MXzDvlOV7kO2nCaD1CYL5KTN1f
 WTLIUwXDCwK9VWizNOHqz9kwQBzoNHMQh23cnxfocAoBOAk87T4MYIadh525g8KiToLYcyLTBsT
 AndcjjeRVncP794ICXXmn+8XlEjMtO31gTtTuu2ivbpCrq6ZOD599i9oxhYr9OJlUxgKFAOaywI
 Z1GLlFDQr2ZrAZtKFSSSb/Wmr85mJDmuCx1DHiySgkCdv8lSyvUDURm0BCEv57a4TzVeP5D9lrW
 TuEjh+tGdrT8bzE5g3Mzj+SS+pBEHRwnUBTSTER4xERVcu53v3CN6SCvvByx0pCsNJAaccpZdBF
 eZWTuc4Se5kfONnFfcEZoGhk42Zwlif19RilyxUA3ymC1CUQV/O9GssFhmETXij6hF3EnU5A7qI
 ECnrfDxesVUWDyVjIFLk5OMqgwC26Us1nAXIUPjYI6zbEKh+CU0N/A+J/qLRDz6s37fkrpVO2tr
 SrA6kocNZFdP0Yz2jJAvdsm5FQ9tWcWJ3j6Y516RGbgboohxIWm4vYSkvGnDuaGB3kVxbfzeSnL
 Db7Zj9K3OdFE7jnztdJuR8q5qFyx7kZ+gg2Zsv4z67ga5inqEGYAW3EZhkpn4NY0ERcWTBFTKlY
 y4danVaN7tcUJQoadmGF+itisTQi2
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id
 a640c23a62f3a-c59ea82e4e1mr154022966b.37.1797949944121; 
 Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:17 +0100
Subject: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1039;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=31rIq73et/52UiPHyB9Y488Wmutm6BZXLlJTXRH2AfI=;
 b=ldN7Br/mJFiOUtH07YjjqL8sKJJUEg6Ad2iUmOgGkuW6ZhQrx74F0OROrJZbJTR+3oYbXmK5V
 es32g1pkYQfCPuw28xoEsJhNRWuVvU2PBm9vTNkbUM2yttTXoMxLGVW
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

