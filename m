Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FD5606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:45:49 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 824E510E157;
	Thu, 31 Dec 2026 06:45:48 +0000 (UTC)
X-Greylist: delayed 73324 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 06:45:46 UTC
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEED310E157
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 06:45:46 +0000 (UTC)
X-QQ-mid: zesmtpip4t1798699499ta5b6aa4b
X-QQ-Originating-IP: QPcoFTb+LKlJYOcKcygSRLz0XY1xienz8WU3uzhxhfI=
Received: from [192.168.30.32] ( [localhost]) by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 31 Dec 2026 14:44:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13786721105705643570
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:30 +0800
Subject: [PATCH v2 1/5] dt-bindings: arm: qcom: add Radxa DragonStation 6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-b4-ps786-dts-v2-1-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=880; i=sophon@radxa.com;
 h=from:subject:message-id; bh=yDNnWEtzrheRQMXLuDGZTSCKfCjQVi6d01iZ0iRXg6g=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmPx/33J/v9WhqtYu557rtutnfDz5Ikmxrd6iae3n5X
 BGmiVasHaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACaSv4mRYY/c8eQdNkb7OnZZ
 Me/counq87bgl3VE9eNC35nzdrw/6MzIsE356MeTD/eu2zyjg+HcXb49zgW7/FinMQTu3JC9yG/
 rTW4A
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MfQnJH+7WKv6sgXHy/ZzwHeC/6Rkm0qA5l35mrnmkeTkMJXfDNDacoZJ
 CTHdj/5XU1Df3e8Hkw4qtKByh5oeGJQTtHUtL6KMWc4Wd/H3xZ4ok5wBfO8KQAobtxEP/hc
 qrSTeK6hxv2X6d7SziYgNVvr4J95uPzCPvb+VZL2mYSDi6M/gLFfoeIfKmYohMijRhxwmZv
 QIKvdgNAQ9rSVKEccBi9Xu3omcd/o1bTuXuW/F9RxpHgHcscDnc45ujzhneI7Ke+QzMQx0d
 xinHBuCA1n8J2sNm5TdmgvZP+JJL7f7CH7S/UUKt5l6bltCcbZEGNCeYa7oEtR6+T95qWDV
 cSMW1sPt/a8OuayeUTK21azWuZ/jVAslT0pAs94kfawDUu5cnCVgvJ5jWweBRpRGtYjqRVH
 vz8DSFzCM6RaT3mqCbJQyMFqh+4M6frvE8O5OfHUh9qBZY4p4UlyD+VxkWL1dTNBSV6L0s4
 VxJpzpFNi9CJj49MsnEK4ZINMK79WjnwBWSaljZsRD57zc2pB50yRrqIXZsm0voxRtS45GR
 +Xy74NtPGdfhe1BAMKUzCTY49YbkX/DkqAD2qIXts3dNSQVqAFsKjgx03mS9ZmUz65dYZHu
 rIVteKtGK9I4zu4uSrT1DrY81BlrN30HdQLncSZJwNx/qkWUGdrr0/k5ksc060yuU/AqkTf
 gZW0SddoAc+Zpi3BqfHbjyqATjB9IF+QSDdF/DQLLhaw8ofSlZbGOrwqtText4Me8Xl8M6O
 Y3aySWLS1nkCxcCnE432iSkWD5O5LRe3F3Uflv19ZFmxL8ZSm10BECEvcyK6vy426Ob2YL/
 Ppb1gIwbFlB/0aI5HK3cxJss0xc1Pg1aX7uF1aqrIdho58uWkOKtlw3coAeowxhAGJfH6I8
 lax4S9YCFB2Q+0ntQgaPyxUIx6NL2N0Y/dRQ/eDqnSnjTs7f/WiUKJCEst1vIpTTM+Vm/U4
 l9IHROcboBrpodHPLbzpRK9yNo3Day9bsptBCejo7J4/vj+NNeM56V+2NXKTimEA4JXdsY+
 zgpc4t19UfQtvMUmfS
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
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

DragonStation 6 combines the rCore-Q8280 system-on-module with a carrier.
Add the board and module compatibles for this SC8280XP system.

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

