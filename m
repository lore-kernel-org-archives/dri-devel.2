Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F075606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Iz1vqkFy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2508113181;
	Fri, 11 Dec 2026 08:00:20 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A837112C52
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:15:04 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so19492745e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796919302; x=1797524102; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
 b=Iz1vqkFyTFRl+HSdboxWr9lltt+NaJVbGUPlJoMzX+GD0BSn9QzsxSkXuPainpaZsF
 3QzHwDkEkyZaDq8WjfxevlO9Di76OWqU+Q4hIe2mCeU93jxfhE6586ELp/5SsUlrG79I
 Kn8CbSDBzBbc76vHejFNTrtzzHJdb+qKiFTYM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919302; x=1797524102;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
 b=ZYpQHMik54DSC1H2Fc9l6b0AiWkt2Giiq+x4lQbi8SsPPVYPL/4SZbt97BRFAAEcyZ
 lO+cs6y+6tmXv2YpMjC9iGLTEuDNXK5UfD6Kv9G1xlDv9x+yvlygnk489a5H4+/07m4a
 WvKxAVr9g4kPPH7sGWw80Qog1MBANQ5mtht6Pr170KQAfH+fvOaW8G2xiuqEIB1h4BjK
 kNBKLihrmasrOdosxZPrjbnvh0P1HUVeSnwkcf7AURG3B9JJSCWt6Bh19q+6i0h4ygpG
 /hJMw0Fk7eRamknpWyF3d31rSWUYpHP075FCHyH4JembKS5asSkK9DlNEEWsVY8yD2Tt
 9RdA==
X-Forwarded-Encrypted: i=1;
 AL+hErEgUy42uKhMr3DjIK876xWmsdH5ElckILqDmc3TnHFy+1l25ofMsNzD681E8sVNH550owxq47mZQqY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+pHxtyPHUUqKd/Ntdd7/Y9UoKCSb069bGXGlRvHDSwCzgbqTqa
 FfITQG3Zzzn2tFNu1iWlkp9jw7/SeJtSPaMGjYsn12UlJOfWRLBmFp0gUr4uCeCr7WE=
X-Gm-Gg: AZFdTZetcc4+IaRuS3+yqezmsl7At2CKDxAnYNh0JNPBfv5Nzj0LgG79wqSbiCHu5kH
 bJcOdDn7SVBQtDzvYzQlIyZZls5RavbyU0GT1ldRMPH57xmlm9RMiafpGvhdzpWToMxFAsLYnrA
 LuluB4tPKASypO67NaJifiTM0GcJcX6HNFSQxh4ues6lrPjDUOUtIOtLwp/taaHqI6ZXzCNMRqk
 nT1HGc6X2QWIuSMF1p5IfULYsN2z6T46NzayGAdjJezqMZWlraJ+H31voSlUvPgqMriRrTTEHPo
 UDm1/F3bnnWBkvAMJ7pfxTj5RboJsC73SDmsJoqmaY9m38J1e9JvyCG17FKAL88tx/5nZAEsFhp
 hfD3Wtiyq2T/XC1zoTThSTBi4gEgydhzCM6b+eK038QXJ0qJ+YtHFVIUAtDxFDHp8otA+f9znGR
 5r0lvBBBXueVOa7+213s7eXJBde9drCvXUg0kzL6CNh2w3aC6l0WjntZwYGfP4AFdswxjQPKz57
 qQAhCtSZwKROe5BcCqzgqcOmXogDe7lfoW533Ohtq5H5iqDblGsLWD/Hwe6TURVkKMUktfGBbQ8
 MI861+ILtd4l9812dTruUd+A1cj69KAyxHEgZ1a3KMvSOdioNgsmhSIhQjjgqg==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id
 5b1f17b1804b1-4bc0ed409d2mr114965175e9.5.1796919302441; 
 Thu, 10 Dec 2026 08:15:02 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:15:02 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
 Srinivas Kandagatla <srini@kernel.org>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Alexey Klimov <alexey.klimov@linaro.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] dt-bindings: display: bridge: analogix,
 anx7625: add #sound-dai-cells
Date: Thu, 10 Dec 2026 17:14:55 +0100
Message-ID: <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Riccardo Mereu <r.mereu@arduino.cc>

The ANX7625 driver registers an hdmi-codec device when
analogix,audio-enable is set, so boards wire the bridge into a sound
card as a DAI provider. The binding does not allow #sound-dai-cells,
and with additionalProperties: false any DT doing this fails
dtbs_check.

Allow #sound-dai-cells with a value of 1. The cell selects the
hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
today. This matches other hdmi-codec bridges such as lontium,lt9611.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
index 6ad466952c02..e9eff7b43806 100644
--- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
@@ -21,6 +21,9 @@ properties:
   reg:
     maxItems: 1
 
+  "#sound-dai-cells":
+    const: 1
+
   interrupts:
     description: used for interrupt pin B8.
     maxItems: 1
@@ -226,6 +229,7 @@ examples:
             vdd10-supply = <&pp1000_mipibrdg>;
             vdd18-supply = <&pp1800_mipibrdg>;
             vdd33-supply = <&pp3300_mipibrdg>;
+            #sound-dai-cells = <1>;
             analogix,audio-enable;
             analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
             analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
-- 
2.56.1

