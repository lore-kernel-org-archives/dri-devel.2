Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464DD606A6B5
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:23:58 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1B0910E60C;
	Wed, 30 Dec 2026 10:23:57 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 034AD10E60C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:23:53 +0000 (UTC)
X-QQ-mid: zesmtpip3t1798626190td7c8c293
X-QQ-Originating-IP: SXHniuG5M39HMLWF9xiHZ0OXRPI8FY5OOmDzt8YwkC8=
Received: from [192.168.30.32] ( [localhost]) by bizesmtp.qq.com (ESMTP) with 
 id ; Wed, 30 Dec 2026 18:23:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 303016137356488464
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 18:22:54 +0800
Subject: [PATCH 1/5] dt-bindings: arm: qcom: add Radxa DragonStation 6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-b4-ps786-dts-v1-1-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
In-Reply-To: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=888; i=sophon@radxa.com;
 h=from:subject:message-id; bh=3v1EPBnAwgiAUcaAn/zGnAW3amfGxp7MhMEyWYeqfTk=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt9sVG3L/hr1erzn/lZnDFvmDl5vncTW+eOlw6bbtr
 75TUV0HO0pZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEyEwYfhf0iJyEvJU2W6yUL/
 a0QOqr4ryF56tluuV5DjVHuhh5fiPUaGMw2/X0VdendF9KbAAZbtewyeNN1j3h3RVcv8Rzzourk
 bCwA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OOkIcXXGmR+0xnhijN0o/8yqMLdaEJ3tGqQgwLnGEuF9IZKl3YsH3tCY
 CsMb6Uig7y/sq4tE+64yhhp3ohmbUGXiIQjsLAVAFPTVJ1wz0HshdyN/1bA5iYk0zLK4z8F
 326YW/hmISJXvcw7z18x1s09wzQsB3LDdw3lGKS0Lr1HCB4BeZ0pHaRbU4lMTLRCIAYLuP4
 69xC8qiXso3RX+Y8XlYEQGuhelpSTc30YSXXwsvuy+jhU50j73Ik/Na4WW2xIfKB6JxYBNP
 J61SeLnjOsGF82cEDw2l2DWfyp7pPfMvQsVt9+rpJlm+zBIw29woEFaxffngC5C/k2Pq21Q
 Brr+4/LCyjY2eaCKxpLG+n2JHSd+ndTV09Cs95pXyTNphTYtRvboYxRpFpfSqn0DcDllwFK
 qXRmvg63bF86SFyx7YwEOmitmloy0MQl4i15T7B17QGhm6JNade/4WfsRvHdvXYvPtkmAF1
 6DAQV8o+Ye8PEbmsClHBQepYidYOQgFCikrFzv4xymLHTqHXLUIJ9rTR+U9Y9R4IDnzdX0W
 ub/+XRjFSOFAv/VHJjYEb0jr2vIa7xKam4JfotmyS6h52mx0CM6t7mJ4kO18QVyd/d2d05/
 KU+gK+WTTdt9O/C9+izCfAqFxuDIybfI+gt6lAC+GhnM7vpwaeQmu38M/BwjA0lRuTg6SEa
 J6Yjgek1zhOSJtUojefIGItVbFaWUNW9F+jvSuGXUPKCM7jHlGcRHl76KX1vkSN80aAif51
 EEZlRJWhtYx5WU0Bm+nLiZfUm61XCfSnhW2wNz5Frvn+dmajMtlUF9yDdIJue6j7qGMkQ1x
 k5P17Ms1keL5qxlNz5Cxhq5j4YvEdYjW5TAQJTDaBgFmkgvtDqTlYHklRquddVqDS4OKB04
 lInulnrQ8Hmz+X6EZTx3/H52qddZfIShEuoogsefJk9jiINEuyQ1PfPHZOPZRc2Wm+BdBXN
 PRD93xM5uxCbzFqjslHylDaJt8MHcz3h7u52081m4BnxSk+w9KpfbBksXHmcVrjLT+/Z+fn
 kRlI6T8UHp/QOcasCba2Jhl/tq9rYu7zOsV6wJTzMYM+pZ+Aavy3mBrXYsxx1cYmmP0u5SD
 lfvLuZy7ftv
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DragonStation 6 combines the rCore-Q8280 system-on-module with the RC786
carrier. Add the board and module compatibles for this SC8280XP system.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..33a99ddb915e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -980,6 +980,11 @@ properties:
               - qcom,sc8280xp-qrd
           - const: qcom,sc8280xp
 
+      - items:
+          - const: radxa,dragonstation-6
+          - const: radxa,rcore-q8280
+          - const: qcom,sc8280xp
+
       - items:
           - enum:
               - inforce,ifc6560

-- 
2.56.1

