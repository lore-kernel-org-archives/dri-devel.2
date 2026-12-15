Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A52606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=A5TZdH5P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21E38112561;
	Wed, 16 Dec 2026 08:34:48 +0000 (UTC)
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com
 [209.85.208.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C38B110FE29
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:58:37 +0000 (UTC)
Received: by mail-ed1-f51.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbce3d1so653277a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335916; x=1797940716;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rP05S8ekExJy6JWthGUR0O2HB+XFkT4ApZm6bPpOUFg=;
 b=A5TZdH5PobCjhPVjV0wofb+nYM3Vs33zu/gG4k1VL7T7QexlBLzEY3LGub2GBuH0Z+
 fiyBqxzH/eRNdb9+/cYMuwTS+QdctP0TUr1SOJ8gW+xqooxQzK+P8yTrJ7jXkNYq6nNK
 iekiIRt16pzIFq6lJyR2R9X05D4w6+G5CTpWytCt75jBnTu9ZgrbR0UI3YecG41yhIll
 xliXkKEjoT2VLV+MA9fYXA8Xzb0GU2W+WpV7v1TmAJQEoahEiaaO5JRl2fnudY080hyo
 A2ORkSIOj7YS0Myt/qO0l09HUOqR3snCCJp0yXfI8wIYVsemF00CLyhn3Mx4oRX76XXz
 2xyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797335916; x=1797940716;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rP05S8ekExJy6JWthGUR0O2HB+XFkT4ApZm6bPpOUFg=;
 b=xTVS9fBtH4rmao+VNH8LezLux3FTqFGmC3Vbf6D5BU3QaRrhUXqlAPqg9b/fdLeHFz
 jSPsJsnK5N5sZrop9BAx8E55gmrPGv5DAlrPpyt3w2veJS1tkIlbyvnJn32Ckz3tvaC6
 2jc5yKtBhDAdHyKBE5qaXJ5QLqetY/WA4W9CsLH2/GEZqwDB6gvDcoSVbEpFWJdAh7o6
 lvBEcdXbplUKsE4jC+IkOK8yEFUA9UpVC9JBQ2FQ3PswSbm6QOntxqxS8ieEdGCdXN3t
 J+NjV3xq9HXwEtAVwcjKv9vDf9fPq7XurcuhDy9+z+3JjYFpyi9p22uczF9H5cKNG0BO
 n+vw==
X-Forwarded-Encrypted: i=1;
 AL+hErE1KUmk/m05nZJPrerX2wDXZUOGdLOTjy6ZVK/H0/lVlfg7l5412oaRHbt7AJTejhRvuDL9DJx3wJk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+s5n7kjPxuCOaoBMOgVOpaOw5XMGsRpgMWvi1n4lnFqqgJWLKr
 f5OakYawJ4sZS7YP6aJ9wmnTpsqm6XPG+OhToqagYDvWMKx/xZTcdQSe3VVsUUoLV/w=
X-Gm-Gg: AZFdTZcHyZUa5inkprmhDUUPZj4k6h2Fi9UFxDnF1t2S8fMKWGABkRfNAZ49POpZlf7
 DV3J2JmGheUBJKUP24OYPYirms0pGIf7ZexAzaYQgWZsAkMSHBXu52n6HBVw+BtkTjhY3dr3t2h
 5O6lCR7O0Jl9ZmdfzLnmaMSZBsS/LhoQtZ/xsN8sRIaxM2Gc4p7/LEk1tFkY8UjdNZFLGomm7xn
 gR9W56VIbBEUbKHZUxUJxs28PAOw69Y5+Rg/TYHorL61eFxgwMpF+ikAuCU5tC+dfUOoHLT+EKx
 7TaYmpr3RCoewnKTNIJRYRFOg4k4yXDRQWGTYERraxVf/oAmmQX7GuB82NPYrNBogCjkFzPa0L4
 04J0XX2LTf+S1pvxHRs/ztXgmyW861EMIfjcPZ5f4nOq/JjFbqRR7xkVpQDtFl2YZCvxsmHUbvx
 04HilSR837FsqzrZiXzGbKwsDkt+dXuJDYk23MnYNv9V8pS+U6V5SiM2CfS+YElewuyyiLJjem3
 F4xjEu+EFnFMK/6iRQriu1KoXCara53Smna9WtiJWx64xGj9i4ukRB/U+T7VaOehoTMvv+kWJVU
 msnrZrt5KadzBe/S8eGqB5obaLq74lBce0i0fw==
X-Received: by 2002:a17:906:7310:b0:c52:750d:881c with SMTP id
 a640c23a62f3a-c55f3bf1f61mr657035366b.42.1797335915628; 
 Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:58:35 -0800 (PST)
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
Subject: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Tue, 15 Dec 2026 14:58:27 +0300
Message-ID: <20261215115827.1302369-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215115827.1302369-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe both SC8180X DSI PHYs as v4.0, as identified by the
downstream SDMshrike device tree.

The generic qcom,dsi-phy-7nm compatible selects the v4.1
configuration in the MSM DSI PHY driver. On the Huawei MateBook E
Go LTE (gaokun2), this results in a noisy image despite both DSI
hosts binding and the CRTC being active.

Use qcom,dsi-phy-7nm-8150 for both PHYs to select the existing
v4.0 configuration. This restores readable display output at
1600x2560 at 60 Hz.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

The visual comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
matched the patched Qualcomm tree byte for byte. The live DT showed
qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
and enabled at 1600x2560, 60 Hz. The second run did not independently
verify the image on the panel.

A probe-time PLL lock warning remained during the visual comparison.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,7 @@
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3253,7 @@
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
